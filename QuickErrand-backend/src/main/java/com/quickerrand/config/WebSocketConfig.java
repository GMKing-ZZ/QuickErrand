package com.quickerrand.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.socket.config.annotation.EnableWebSocket;
import org.springframework.web.socket.config.annotation.WebSocketConfigurer;
import org.springframework.web.socket.config.annotation.WebSocketHandlerRegistry;
import com.quickerrand.websocket.OrderPushHandler;
import com.quickerrand.websocket.ChatWebSocketHandler;
import com.quickerrand.websocket.MessagePushHandler;
import org.springframework.beans.factory.annotation.Autowired;

/**
 * WebSocket配置类
 *
 * 注意：需要在pom.xml中添加以下依赖：
 * <dependency>
 *     <groupId>org.springframework.boot</groupId>
 *     <artifactId>spring-boot-starter-websocket</artifactId>
 * </dependency>
 *
 * @author 周政
 * @date 2026-01-26
 */
@Configuration
@EnableWebSocket
public class WebSocketConfig implements WebSocketConfigurer {

    @Autowired
    private OrderPushHandler orderPushHandler;

    @Autowired
    private ChatWebSocketHandler chatWebSocketHandler;

    @Autowired
    private MessagePushHandler messagePushHandler;

    @Override
    public void registerWebSocketHandlers(WebSocketHandlerRegistry registry) {
        // 注册订单推送 WebSocket 处理器，允许跨域访问
        registry.addHandler(orderPushHandler, "/ws/order")
                .setAllowedOrigins("*");

        // 注册聊天 WebSocket 处理器，允许跨域访问
        registry.addHandler(chatWebSocketHandler, "/ws/chat")
                .setAllowedOrigins("*");

        // 注册消息推送 WebSocket 处理器，允许跨域访问
        registry.addHandler(messagePushHandler, "/ws/message")
                .setAllowedOrigins("*");
    }

}
