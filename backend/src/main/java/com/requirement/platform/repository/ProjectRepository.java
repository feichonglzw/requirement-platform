package com.requirement.platform.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.requirement.platform.model.Project;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目Repository
 */
@Mapper
public interface ProjectRepository extends BaseMapper<Project> {
}