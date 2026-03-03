package com.requirement.platform.service;

import com.requirement.platform.model.Project;
import com.requirement.platform.repository.ProjectRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

/**
 * 项目服务
 */
@Service
@RequiredArgsConstructor
public class ProjectService {

    private final ProjectRepository projectRepository;

    /**
     * 根据ID查询项目
     */
    public Project getById(Long id) {
        return projectRepository.selectById(id);
    }

    /**
     * 创建项目
     */
    public Project create(Project project) {
        projectRepository.insert(project);
        return project;
    }

    /**
     * 更新项目
     */
    public Project update(Project project) {
        projectRepository.updateById(project);
        return project;
    }

    /**
     * 删除项目
     */
    public void delete(Long id) {
        projectRepository.deleteById(id);
    }
}