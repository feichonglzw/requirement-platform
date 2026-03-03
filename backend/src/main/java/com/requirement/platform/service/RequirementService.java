package com.requirement.platform.service;

import com.requirement.platform.model.Requirement;
import com.requirement.platform.repository.RequirementRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

/**
 * 需求服务
 */
@Service
@RequiredArgsConstructor
public class RequirementService {

    private final RequirementRepository requirementRepository;

    /**
     * 根据ID查询需求
     */
    public Requirement getById(Long id) {
        return requirementRepository.selectById(id);
    }

    /**
     * 创建需求
     */
    public Requirement create(Requirement requirement) {
        requirementRepository.insert(requirement);
        return requirement;
    }

    /**
     * 更新需求
     */
    public Requirement update(Requirement requirement) {
        requirementRepository.updateById(requirement);
        return requirement;
    }

    /**
     * 删除需求
     */
    public void delete(Long id) {
        requirementRepository.deleteById(id);
    }
}