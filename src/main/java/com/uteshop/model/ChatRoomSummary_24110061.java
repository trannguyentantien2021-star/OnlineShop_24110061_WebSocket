package com.uteshop.model;

/**
 * Summary metadata for an active customer support chat room displayed in the admin console.
 */
public class ChatRoomSummary_24110061 {

    private String roomId;
    private String customerName;
    private String lastMessage;
    private String lastTime;
    private int unreadCount;
    private long updatedAtEpoch;

    public ChatRoomSummary_24110061() {
    }

    public ChatRoomSummary_24110061(String roomId, String customerName, String lastMessage,
                                  String lastTime, int unreadCount, long updatedAtEpoch) {
        this.roomId = roomId;
        this.customerName = customerName;
        this.lastMessage = lastMessage;
        this.lastTime = lastTime;
        this.unreadCount = unreadCount;
        this.updatedAtEpoch = updatedAtEpoch;
    }

    public String getRoomId() {
        return roomId;
    }

    public void setRoomId(String roomId) {
        this.roomId = roomId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getLastMessage() {
        return lastMessage;
    }

    public void setLastMessage(String lastMessage) {
        this.lastMessage = lastMessage;
    }

    public String getLastTime() {
        return lastTime;
    }

    public void setLastTime(String lastTime) {
        this.lastTime = lastTime;
    }

    public int getUnreadCount() {
        return unreadCount;
    }

    public void setUnreadCount(int unreadCount) {
        this.unreadCount = unreadCount;
    }

    public long getUpdatedAtEpoch() {
        return updatedAtEpoch;
    }

    public void setUpdatedAtEpoch(long updatedAtEpoch) {
        this.updatedAtEpoch = updatedAtEpoch;
    }
}
