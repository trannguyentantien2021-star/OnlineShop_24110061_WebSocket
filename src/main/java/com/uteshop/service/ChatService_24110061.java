package com.uteshop.service;

import com.uteshop.model.ChatMessage_24110061;
import com.uteshop.model.ChatRoomSummary_24110061;
import org.springframework.stereotype.Service;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Thread-safe in-memory store for customer support chat rooms and recent message history.
 */
@Service
public class ChatService_24110061 {

    private static final int MAX_MESSAGES_PER_ROOM = 200;
    private static final DateTimeFormatter TIME_FMT = DateTimeFormatter.ofPattern("HH:mm:ss");

    private final Map<String, List<ChatMessage_24110061>> roomMessages = new ConcurrentHashMap<>();
    private final Map<String, ChatRoomSummary_24110061> roomSummaries = new ConcurrentHashMap<>();

    public ChatMessage_24110061 recordMessage(String roomId, ChatMessage_24110061 message) {
        String now = LocalTime.now().format(TIME_FMT);
        message.setRoomId(roomId);
        message.setTimestamp(now);
        if (message.getSender() == null || message.getSender().isBlank()) {
            message.setSender("Khách hàng");
        }
        if (message.getSenderRole() == null || message.getSenderRole().isBlank()) {
            message.setSenderRole("CUSTOMER");
        }
        if (message.getType() == null) {
            message.setType(ChatMessage_24110061.MessageType.CHAT);
        }

        List<ChatMessage_24110061> history = roomMessages.computeIfAbsent(
                roomId, k -> Collections.synchronizedList(new ArrayList<>()));
        synchronized (history) {
            if (history.size() >= MAX_MESSAGES_PER_ROOM) {
                history.remove(0);
            }
            history.add(message);
        }

        roomSummaries.compute(roomId, (k, existing) -> {
            String customerName = existing != null ? existing.getCustomerName() : message.getSender();
            if ("CUSTOMER".equalsIgnoreCase(message.getSenderRole())) {
                customerName = message.getSender();
            }
            int unread = existing != null ? existing.getUnreadCount() : 0;
            if ("CUSTOMER".equalsIgnoreCase(message.getSenderRole())
                    && message.getType() == ChatMessage_24110061.MessageType.CHAT) {
                unread += 1;
            }
            String preview = message.getType() == ChatMessage_24110061.MessageType.JOIN
                    ? "Đã tham gia hỗ trợ"
                    : message.getContent();
            return new ChatRoomSummary_24110061(
                    roomId, customerName, preview, now, unread, System.currentTimeMillis());
        });

        return message;
    }

    public List<ChatMessage_24110061> getHistory(String roomId) {
        List<ChatMessage_24110061> history = roomMessages.get(roomId);
        if (history == null) {
            return List.of();
        }
        synchronized (history) {
            return new ArrayList<>(history);
        }
    }

    public void markRoomRead(String roomId) {
        ChatRoomSummary_24110061 summary = roomSummaries.get(roomId);
        if (summary != null) {
            summary.setUnreadCount(0);
        }
    }

    public List<ChatRoomSummary_24110061> getAllRooms() {
        List<ChatRoomSummary_24110061> rooms = new ArrayList<>(roomSummaries.values());
        rooms.sort(Comparator.comparingLong(ChatRoomSummary_24110061::getUpdatedAtEpoch).reversed());
        return rooms;
    }
}
