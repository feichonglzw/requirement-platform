package com.requirement.platform.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.requirement.platform.model.Requirement;
import org.apache.ibatis.annotations.Mapper;

/**
 * 需求Repository
 */
@Mapper
public interface RequirementRepository extends BaseMapper<Requirement> {
}