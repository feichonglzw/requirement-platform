package com.requirement.platform.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.requirement.platform.model.Role;
import org.apache.ibatis.annotations.Mapper;

/**
 * 角色Repository
 */
@Mapper
public interface RoleRepository extends BaseMapper<Role> {
}