package com.quickerrand.config;

import com.baomidou.mybatisplus.core.handlers.MetaObjectHandler;
import org.apache.ibatis.reflection.MetaObject;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

/**
 * MyBatis Plus字段自动填充配置
 *
 * @author 周政
 * @date 2026-01-26
 */
@Component
public class MyBatisPlusMetaObjectHandler implements MetaObjectHandler {

    @Override
    public void insertFill(MetaObject metaObject) {
        this.strictInsertFill(metaObject, "createTime", LocalDateTime.class, LocalDateTime.now());
        this.strictInsertFill(metaObject, "updateTime", LocalDateTime.class, LocalDateTime.now());
        
        // 填充逻辑删除字段
        // User 表的 deleted 字段映射到 is_deleted，由 @TableField 注解处理
        // 其他表的 deleted 字段正常填充
        try {
            this.strictInsertFill(metaObject, "deleted", Integer.class, 0);
        } catch (Exception e) {
            // 如果字段不存在或已由子类处理，忽略错误
        }
    }

    @Override
    public void updateFill(MetaObject metaObject) {
        this.strictUpdateFill(metaObject, "updateTime", LocalDateTime.class, LocalDateTime.now());
    }

}
