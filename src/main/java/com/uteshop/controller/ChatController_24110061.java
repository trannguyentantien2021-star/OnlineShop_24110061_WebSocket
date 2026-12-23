package com.uteshop.controller;

import com.uteshop.model.ChatMessage_24110061;
import com.uteshop.model.ChatRoomSummary_24110061;
import com.uteshop.service.ChatService_24110061;
import org.springframework.messaging.handler.annotation.DestinationVariable;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

/**
 * Handles both WebSocket STOMP messaging and HTTP views/APIs for customer support chat.
 */
@Controller
public class ChatController_24110061 {

    private final ChatService_24110061 chatService;
    private final SimpMessagingTemplate messagingTemplate;

    public ChatController_24110061(ChatService_24110061 chatService,
                                   SimpMessagingTemplate messagingTemplate) {
        this.chatService = chatService;
        this.messagingTemplate = messagingTemplate;
    }

    @GetMapping("/chat")
    public String customerChatPage() {
        return "chat/support";
    }

    @GetMapping("/admin/chat")
    public String adminChatPage() {
        return "admin/chat";
    }

    @GetMapping("/api/chat/rooms")
    @ResponseBody
    public List<ChatRoomSummary_24110061> listRooms() {
        return chatService.getAllRooms();
    }

    @GetMapping("/api/chat/history/{roomId}")
    @ResponseBody
    public List<ChatMessage_24110061> getRoomHistory(@PathVariable String roomId,
                                                     @RequestParam(defaultValue = "false") boolean markRead) {
        if (markRead) {
            chatService.markRoomRead(roomId);
            messagingTemplate.convertAndSend("/topic/support/rooms", chatService.getAllRooms());
        }
        return chatService.getHistory(roomId);
    }

    @MessageMapping("/chat.send/{roomId}")
    public void sendMessage(@DestinationVariable String roomId,
                            @Payload ChatMessage_24110061 message) {
        if (message.getContent() == null || message.getContent().isBlank()) {
            return;
        }
        message.setType(ChatMessage_24110061.MessageType.CHAT);
        ChatMessage_24110061 saved = chatService.recordMessage(roomId, message);
        messagingTemplate.convertAndSend("/topic/room/" + roomId, saved);
        messagingTemplate.convertAndSend("/topic/support/rooms", chatService.getAllRooms());
    }

    @MessageMapping("/chat.join/{roomId}")
    public void joinRoom(@DestinationVariable String roomId,
                         @Payload ChatMessage_24110061 message) {
        message.setType(ChatMessage_24110061.MessageType.JOIN);
        if (message.getContent() == null || message.getContent().isBlank()) {
            message.setContent(message.getSender() + " đã kết nối hỗ trợ trực tuyến.");
        }
        ChatMessage_24110061 saved = chatService.recordMessage(roomId, message);
        messagingTemplate.convertAndSend("/topic/room/" + roomId, saved);
        messagingTemplate.convertAndSend("/topic/support/rooms", chatService.getAllRooms());
    }
}
