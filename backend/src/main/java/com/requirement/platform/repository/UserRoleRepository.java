package com.requirement.platform.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.requirement.platform.model.UserRole;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户角色关联Repository
 */
@Mapper
public interface UserRoleRepository extends BaseMapper<UserRole> {
}