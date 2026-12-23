<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<title>Hỗ trợ khách hàng trực tuyến</title>

<div class="row justify-content-center">
    <div class="col-lg-9">
        <div class="card shadow-sm border-0">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center py-3">
                <div>
                    <h5 class="mb-0 fw-bold">
                        <i class="bi bi-chat-dots-fill me-2"></i>Hỗ Trợ Khách Hàng Trực Tuyến
                    </h5>
                    <small class="opacity-75">Kết nối trực tiếp với nhân viên UTE Online Shop qua WebSocket</small>
                </div>
                <span id="wsStatusBadge" class="badge bg-warning text-dark">
                    <i class="bi bi-arrow-repeat me-1"></i>Đang kết nối...
                </span>
            </div>

            <div class="card-body bg-light">
                <div class="row g-2 align-items-center mb-3 p-2 bg-white rounded border">
                    <div class="col-sm-6">
                        <label class="form-label small text-muted mb-1">Tên hiển thị của bạn</label>
                        <input type="text" id="customerNameInput" class="form-control form-control-sm"
                               value="<c:out value='${not empty sessionScope.currentUser ? sessionScope.currentUser.fullname : ""}'/>"
                               placeholder="Nhập tên của bạn...">
                    </div>
                    <div class="col-sm-6">
                        <label class="form-label small text-muted mb-1">Mã phòng hỗ trợ (Room ID)</label>
                        <div class="input-group input-group-sm">
                            <input type="text" id="roomIdDisplay" class="form-control bg-light" readonly>
                            <button class="btn btn-outline-primary" type="button" id="btnReconnect">
                                <i class="bi bi-plug me-1"></i>Kết nối lại
                            </button>
                        </div>
                    </div>
                </div>

                <div id="chatMessages" class="bg-white border rounded p-3 mb-3"
                     style="height: 400px; overflow-y: auto;">
                    <div class="text-center text-muted small my-3">
                        Đang tải lịch sử hội thoại...
                    </div>
                </div>

                <div class="mb-2 d-flex flex-wrap gap-2">
                    <button type="button" class="btn btn-outline-secondary btn-sm quick-msg">
                        Xin chào, mình cần tư vấn sản phẩm
                    </button>
                    <button type="button" class="btn btn-outline-secondary btn-sm quick-msg">
                        Kiểm tra giúp mình tình trạng đơn hàng
                    </button>
                    <button type="button" class="btn btn-outline-secondary btn-sm quick-msg">
                        Shop có hỗ trợ giao nhanh không?
                    </button>
                </div>

                <form id="chatForm" class="input-group">
                    <input type="text" id="messageInput" class="form-control"
                           placeholder="Nhập tin nhắn cần hỗ trợ..." autocomplete="off" required>
                    <button class="btn btn-primary px-4" type="submit" id="btnSend">
                        <i class="bi bi-send-fill me-1"></i>Gửi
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
        var loggedUsername = '<c:out value="${not empty sessionScope.currentUser ? sessionScope.currentUser.username : \'\'}"/>';
        var loggedFullname = '<c:out value="${not empty sessionScope.currentUser ? sessionScope.currentUser.fullname : \'\'}"/>';

        var roomIdInput = document.getElementById('roomIdDisplay');
        var nameInput = document.getElementById('customerNameInput');
        var chatMessages = document.getElementById('chatMessages');
        var chatForm = document.getElementById('chatForm');
        var messageInput = document.getElementById('messageInput');
        var statusBadge = document.getElementById('wsStatusBadge');

        var roomId;
        if (loggedUsername) {
            roomId = 'user_' + loggedUsername;
        } else {
            roomId = localStorage.getItem('uteshop_guest_room');
            if (!roomId) {
                roomId = 'guest_' + Math.random().toString(36).substring(2, 8);
                localStorage.setItem('uteshop_guest_room', roomId);
            }
            var savedName = localStorage.getItem('uteshop_guest_name');
            if (savedName && !nameInput.value) {
                nameInput.value = savedName;
            }
        }
        if (!nameInput.value.trim()) {
            nameInput.value = loggedFullname || ('Khách ' + roomId.slice(-4).toUpperCase());
        }
        roomIdInput.value = roomId;

        var stompClient = null;
        var hasJoined = false;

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

        function appendMessage(msg) {
            var wrapper = document.createElement('div');
            if (msg.type === 'JOIN' || msg.type === 'LEAVE') {
                wrapper.className = 'text-center text-muted small my-2';
                wrapper.innerHTML = '<span class="badge bg-light text-secondary border">' +
                    escapeHtml(msg.content) + ' (' + escapeHtml(msg.timestamp || '') + ')</span>';
            } else {
                var isCustomer = msg.senderRole === 'CUSTOMER';
                wrapper.className = 'd-flex flex-column mb-3 ' + (isCustomer ? 'align-items-end' : 'align-items-start');

                var meta = document.createElement('div');
                meta.className = 'small text-muted mb-1';
                meta.textContent = msg.sender + (isCustomer ? '' : ' (Hỗ trợ)') + ' • ' + (msg.timestamp || '');

                var bubble = document.createElement('div');
                bubble.className = 'px-3 py-2 rounded-3 shadow-sm ' +
                    (isCustomer ? 'bg-primary text-white' : 'bg-light text-dark border');
                bubble.style.maxWidth = '75%';
                bubble.style.whiteSpace = 'pre-wrap';
                bubble.textContent = msg.content;

                wrapper.appendChild(meta);
                wrapper.appendChild(bubble);
            }
            chatMessages.appendChild(wrapper);
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        function loadHistory() {
            fetch(contextPath + '/api/chat/history/' + encodeURIComponent(roomId))
                .then(function (res) { return res.json(); })
                .then(function (list) {
                    chatMessages.innerHTML = '';
                    if (!list || list.length === 0) {
                        chatMessages.innerHTML = '<div class="text-center text-muted small my-3">Hãy gửi tin nhắn đầu tiên để được nhân viên hỗ trợ!</div>';
                    } else {
                        list.forEach(appendMessage);
                    }
                })
                .catch(function () {
                    chatMessages.innerHTML = '<div class="text-center text-danger small my-3">Không thể tải lịch sử chat.</div>';
                });
        }

        function connect() {
            if (stompClient !== null) {
                try { stompClient.disconnect(); } catch (e) {}
            }
            var socket = new SockJS(contextPath + '/ws-chat');
            stompClient = Stomp.over(socket);
            stompClient.debug = null;

            stompClient.connect({}, function () {
                setStatus(true);
                loadHistory();

                stompClient.subscribe('/topic/room/' + roomId, function (frame) {
                    var msg = JSON.parse(frame.body);
                    if (chatMessages.querySelector('.text-center.text-muted.small.my-3')) {
                        chatMessages.innerHTML = '';
                    }
                    appendMessage(msg);
                });

                if (!hasJoined) {
                    hasJoined = true;
                    stompClient.send('/app/chat.join/' + roomId, {}, JSON.stringify({
                        sender: nameInput.value.trim() || 'Khách hàng',
                        senderRole: 'CUSTOMER',
                        type: 'JOIN'
                    }));
                }
            }, function () {
                setStatus(false);
            });
        }

        chatForm.addEventListener('submit', function (e) {
            e.preventDefault();
            var content = messageInput.value.trim();
            if (!content || !stompClient || !stompClient.connected) {
                return;
            }
            var senderName = nameInput.value.trim() || 'Khách hàng';
            if (!loggedUsername) {
                localStorage.setItem('uteshop_guest_name', senderName);
            }
            stompClient.send('/app/chat.send/' + roomId, {}, JSON.stringify({
                sender: senderName,
                senderRole: 'CUSTOMER',
                content: content,
                type: 'CHAT'
            }));
            messageInput.value = '';
            messageInput.focus();
        });

        document.querySelectorAll('.quick-msg').forEach(function (btn) {
            btn.addEventListener('click', function () {
                messageInput.value = btn.textContent.trim();
                messageInput.focus();
            });
        });

        document.getElementById('btnReconnect').addEventListener('click', function () {
            hasJoined = false;
            connect();
        });

        connect();
    })();
</script>
