package com.requirement.platform.model;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 项目实体
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("prj_project")
public class Project extends BaseEntity {

    /**
     * 项目名称
     */
    private String projectName;

    /**
     * 项目编码
     */
    private String projectCode;

    /**
     * 项目描述
     */
    private String description;

    /**
     * 项目负责人ID
     */
    private Long leaderId;

    /**
     * 项目状态 (0-草稿, 1-进行中, 2-已完成, 3-已归档)
     */
    private Integer status;

    /**
     * 开始日期
     */
    private String startDate;

    /**
     * 结束日期
     */
    private String endDate;

    /**
     * 优先级 (1-低, 2-中, 3-高, 4-紧急)
     */
    private Integer priority;

    /**
     * 封面图URL
     */
    private String coverUrl;
}