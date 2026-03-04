package com.quickerrand.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;

/**
 * 订单费用配置（从 application.yml 读取）
 *
 * 支持随时调整：基础费用、每公里费用、平台抽成比例等。
 */
@Data
@Component
@ConfigurationProperties(prefix = "quickerrand.fee")
public class OrderFeeProperties {

    /**
     * 基础费用（元）
     */
    private BigDecimal basePrice = new BigDecimal("5.00");

    /**
     * 每公里费用（元/公里）
     */
    private BigDecimal pricePerKm = new BigDecimal("2.00");

    /**
     * 平台抽成比例（0-1），如 0.10 表示 10%
     */
    private BigDecimal platformRate = new BigDecimal("0.10");

    /**
     * 金额保留小数位（默认 2 位）
     */
    private Integer scale = 2;
}

