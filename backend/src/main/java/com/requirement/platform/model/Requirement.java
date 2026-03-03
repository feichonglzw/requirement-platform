package com.requirement.platform.model;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 需求实体
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("req_requirement")
public class Requirement extends BaseEntity {

    /**
     * 需求标题
     */
    private String title;

    /**
     * 需求描述
     */
    private String description;

    /**
     * 需求编码
     */
    private String requirementCode;

    /**
     * 关联项目ID
     */
    private Long projectId;

    /**
     * 需求提出人ID
     */
    private Long proposerId;

    /**
     * 需求负责人ID
     */
    private Long handlerId;

    /**
     * 需求状态 (0-待评审, 1-已评审, 2-进行中, 3-已完成, 4-已拒绝, 5-已关闭)
     */
    private Integer status;

    /**
     * 优先级 (1-低, 2-中, 3-高, 4-紧急)
     */
    private Integer priority;

    /**
     * 需求类型 (0-功能需求, 1-性能需求, 2-接口需求, 3-其他)
     */
    private Integer type;

    /**
     * 预计工时
     */
    private Integer estimatedHours;

    /**
     * 实际工时
     */
    private Integer actualHours;

    /**
     * 标签 (JSON格式存储)
     */
    private String tags;

    /**
     * 附件URLs (JSON格式存储)
     */
    private String attachments;
}