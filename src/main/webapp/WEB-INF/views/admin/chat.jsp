<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<title>Hỗ trợ khách hàng (WebSocket)</title>

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h4 class="mb-0 fw-bold">
            <i class="bi bi-headset me-2 text-primary"></i>Trung Tâm Hỗ Trợ Khách Hàng (Real-time)
        </h4>
        <small class="text-muted">Nhận và phản hồi tin nhắn khách hàng tức thời qua WebSocket STOMP</small>
    </div>
    <span id="adminWsStatus" class="badge bg-warning text-dark">Đang kết nối...</span>
</div>

<div class="row g-3">
    <div class="col-md-4">
        <div class="card shadow-sm h-100">
            <div class="card-header bg-dark text-white fw-semibold d-flex justify-content-between align-items-center">
                <span><i class="bi bi-people-fill me-2"></i>Danh sách hội thoại</span>
                <span id="roomCountBadge" class="badge bg-primary">0</span>
            </div>
            <div id="roomList" class="list-group list-group-flush" style="max-height: 500px; overflow-y: auto;">
                <div class="p-3 text-center text-muted small">
                    Chưa có khách hàng nào nhắn tin.
                </div>
            </div>
        </div>
    </div>

    <div class="col-md-8">
        <div class="card shadow-sm h-100">
            <div class="card-header bg-white fw-semibold d-flex justify-content-between align-items-center">
                <span id="activeRoomTitle">
                    <i class="bi bi-chat-left-text me-2 text-primary"></i>Chọn một hội thoại bên trái để bắt đầu
                </span>
                <small id="activeRoomIdBadge" class="text-muted"></small>
            </div>
            <div id="adminChatMessages" class="card-body bg-light" style="height: 420px; overflow-y: auto;">
                <div class="text-center text-muted mt-5">
                    <i class="bi bi-chat-square-dots fs-1 d-block mb-2"></i>
                    Chưa chọn phòng chat nào.
                </div>
            </div>
            <div class="card-footer bg-white">
                <form id="adminChatForm" class="input-group">
                    <input type="text" id="adminMessageInput" class="form-control"
                           placeholder="Nhập nội dung phản hồi khách hàng..." disabled autocomplete="off">
                    <button type="submit" id="adminSendBtn" class="btn btn-primary px-4" disabled>
                        <i class="bi bi-send-fill me-1"></i>Gửi phản hồi
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sockjs-client@1/dist/sockjs.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/stompjs@2.3.3/lib/stomp.min.js"></script>
<script>
    (function () {
        var contextPath = '${pageContext.request.contextPath}';
        var adminName = '<c:out value="${not empty sessionScope.currentUser ? sessionScope.currentUser.fullname : \'Nhân viên hỗ trợ\'}"/>';

        var statusBadge = document.getElementById('adminWsStatus');
        var roomListEl = document.getElementById('roomList');
        var roomCountBadge = document.getElementById('roomCountBadge');
        var activeRoomTitle = document.getElementById('activeRoomTitle');
        var activeRoomIdBadge = document.getElementById('activeRoomIdBadge');
        var messagesEl = document.getElementById('adminChatMessages');
        var chatForm = document.getElementById('adminChatForm');
        var messageInput = document.getElementById('adminMessageInput');
        var sendBtn = document.getElementById('adminSendBtn');

        var stompClient = null;
        var currentRoomId = null;
        var currentRoomSubscription = null;

        function setStatus(connected) {
            if (connected) {
                statusBadge.className = 'badge bg-success';
                statusBadge.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i>Đã kết nối WebSocket';
            } else {
                statusBadge.className = 'badge bg-danger';
                statusBadge.innerHTML = '<i class="bi bi-x-circle-fill me-1"></i>Mất kết nối';
            }
        }

        function escapeHtml(text) {
            var div = document.createElement('div');
            div.appendChild(document.createTextNode(text || ''));
            return div.innerHTML;
        }

        function renderRooms(rooms) {
            roomCountBadge.textContent = rooms ? rooms.length : 0;
            if (!rooms || rooms.length === 0) {
                roomListEl.innerHTML = '<div class="p-3 text-center text-muted small">Chưa có khách hàng nào nhắn tin.</div>';
                return;
            }
            roomListEl.innerHTML = '';
            rooms.forEach(function (room) {
                var item = document.createElement('button');
                item.type = 'button';
                item.className = 'list-group-item list-group-item-action text-start ' +
                    (room.roomId === currentRoomId ? 'active' : '');

                var badgeHtml = room.unreadCount > 0
                    ? '<span class="badge bg-danger rounded-pill">' + room.unreadCount + '</span>'
                    : '';

                item.innerHTML =
                    '<div class="d-flex justify-content-between align-items-center">' +
                        '<strong class="text-truncate">' + escapeHtml(room.customerName) + '</strong>' +
                        badgeHtml +
                    '</div>' +
                    '<div class="small text-truncate opacity-75">' + escapeHtml(room.lastMessage || '') + '</div>' +
                    '<div class="small opacity-50">' + escapeHtml(room.lastTime || '') + '</div>';

                item.addEventListener('click', function () {
                    selectRoom(room.roomId, room.customerName);
                });
                roomListEl.appendChild(item);
            });
        }

        function appendMessage(msg) {
            var wrapper = document.createElement('div');
            if (msg.type === 'JOIN' || msg.type === 'LEAVE') {
                wrapper.className = 'text-center text-muted small my-2';
                wrapper.innerHTML = '<span class="badge bg-white text-secondary border">' +
                    escapeHtml(msg.content) + ' (' + escapeHtml(msg.timestamp || '') + ')</span>';
            } else {
                var isSupport = msg.senderRole === 'SUPPORT';
                wrapper.className = 'd-flex flex-column mb-3 ' + (isSupport ? 'align-items-end' : 'align-items-start');

                var meta = document.createElement('div');
                meta.className = 'small text-muted mb-1';
                meta.textContent = msg.sender + (isSupport ? ' (Bạn)' : ' (Khách)') + ' • ' + (msg.timestamp || '');

                var bubble = document.createElement('div');
                bubble.className = 'px-3 py-2 rounded-3 shadow-sm ' +
                    (isSupport ? 'bg-primary text-white' : 'bg-white text-dark border');
                bubble.style.maxWidth = '75%';
                bubble.style.whiteSpace = 'pre-wrap';
                bubble.textContent = msg.content;

                wrapper.appendChild(meta);
                wrapper.appendChild(bubble);
            }
            messagesEl.appendChild(wrapper);
            messagesEl.scrollTop = messagesEl.scrollHeight;
        }

        function selectRoom(roomId, customerName) {
            currentRoomId = roomId;
            activeRoomTitle.innerHTML = '<i class="bi bi-person-circle me-2 text-primary"></i>' + escapeHtml(customerName);
            activeRoomIdBadge.textContent = 'Room: ' + roomId;
            messageInput.disabled = false;
            sendBtn.disabled = false;

            if (currentRoomSubscription) {
                currentRoomSubscription.unsubscribe();
            }
            currentRoomSubscription = stompClient.subscribe('/topic/room/' + roomId, function (frame) {
                appendMessage(JSON.parse(frame.body));
            });

            fetch(contextPath + '/api/chat/history/' + encodeURIComponent(roomId) + '?markRead=true')
                .then(function (res) { return res.json(); })
                .then(function (list) {
                    messagesEl.innerHTML = '';
                    if (list && list.length > 0) {
                        list.forEach(appendMessage);
                    }
                    messageInput.focus();
                });
        }

        function loadRooms() {
            fetch(contextPath + '/api/chat/rooms')
                .then(function (res) { return res.json(); })
                .then(renderRooms);
        }

        function connect() {
            var socket = new SockJS(contextPath + '/ws-chat');
            stompClient = Stomp.over(socket);
            stompClient.debug = null;

            stompClient.connect({}, function () {
                setStatus(true);
                loadRooms();
                stompClient.subscribe('/topic/support/rooms', function (frame) {
                    renderRooms(JSON.parse(frame.body));
                });
            }, function () {
                setStatus(false);
            });
        }

        chatForm.addEventListener('submit', function (e) {
            e.preventDefault();
            var content = messageInput.value.trim();
            if (!content || !currentRoomId || !stompClient || !stompClient.connected) {
                return;
            }
            stompClient.send('/app/chat.send/' + currentRoomId, {}, JSON.stringify({
                sender: adminName,
                senderRole: 'SUPPORT',
                content: content,
                type: 'CHAT'
            }));
            messageInput.value = '';
            messageInput.focus();
        });

        connect();
    })();
</script>
