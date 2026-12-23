package com.uteshop.model;

/**
 * Represents a real-time support chat message exchanged over STOMP/WebSocket.
 */
public class ChatMessage_24110061 {

    public enum MessageType {
        CHAT,
        JOIN,
        LEAVE
    }

    private String roomId;
    private String sender;
    private String senderRole; // CUSTOMER or SUPPORT
    private String content;
    private MessageType type;
    private String timestamp;

    public ChatMessage_24110061() {
    }

    public String getRoomId() {
        return roomId;
    }

    public void setRoomId(String roomId) {
        this.roomId = roomId;
    }

    public String getSender() {
        return sender;
    }

    public void setSender(String sender) {
        this.sender = sender;
    }

    public String getSenderRole() {
        return senderRole;
    }

    public void setSenderRole(String senderRole) {
        this.senderRole = senderRole;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public MessageType getType() {
        return type;
    }

    public void setType(MessageType type) {
        this.type = type;
    }

    public String getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(String timestamp) {
        this.timestamp = timestamp;
    }
}
