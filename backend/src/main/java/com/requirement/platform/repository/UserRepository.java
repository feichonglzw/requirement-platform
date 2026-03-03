package com.requirement.platform.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.requirement.platform.model.User;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户Repository
 */
@Mapper
public interface UserRepository extends BaseMapper<User> {
}