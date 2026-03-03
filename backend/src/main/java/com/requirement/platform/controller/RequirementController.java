package com.requirement.platform.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.requirement.platform.common.PageResult;
import com.requirement.platform.common.Result;
import com.requirement.platform.model.Requirement;
import com.requirement.platform.repository.RequirementRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 需求管理接口
 */
@RestController
@RequestMapping("/api/requirements")
@RequiredArgsConstructor
public class RequirementController {

    private final RequirementRepository requirementRepository;

    /**
     * 分页查询需求列表
     */
    @GetMapping
    public Result<PageResult<Requirement>> list(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) Long projectId,
            @RequestParam(required = false) String title,
            @RequestParam(required = false) Integer status,
            @RequestParam(required = false) Integer priority) {
        
        Page<Requirement> page = new Page<>(pageNum, pageSize);
        LambdaQueryWrapper<Requirement> wrapper = new LambdaQueryWrapper<>();
        
        if (projectId != null) {
            wrapper.eq(Requirement::getProjectId, projectId);
        }
        if (title != null && !title.isEmpty()) {
            wrapper.like(Requirement::getTitle, title);
        }
        if (status != null) {
            wrapper.eq(Requirement::getStatus, status);
        }
        if (priority != null) {
            wrapper.eq(Requirement::getPriority, priority);
        }
        
        wrapper.orderByDesc(Requirement::getCreatedAt);
        
        Page<Requirement> result = requirementRepository.selectPage(page, wrapper);
        
        return Result.success(new PageResult<>(
                result.getRecords(),
                result.getTotal(),
                (int) result.getCurrent(),
                (int) result.getSize()
        ));
    }

    /**
     * 根据ID查询需求
     */
    @GetMapping("/{id}")
    public Result<Requirement> getById(@PathVariable Long id) {
        Requirement requirement = requirementRepository.selectById(id);
        if (requirement == null) {
            return Result.notFound("需求不存在");
        }
        return Result.success(requirement);
    }

    /**
     * 创建需求
     */
    @PostMapping
    public Result<Requirement> create(@RequestBody Requirement requirement) {
        requirementRepository.insert(requirement);
        return Result.success(requirement);
    }

    /**
     * 更新需求
     */
    @PutMapping("/{id}")
    public Result<Requirement> update(@PathVariable Long id, @RequestBody Requirement requirement) {
        requirement.setId(id);
        requirementRepository.updateById(requirement);
        return Result.success(requirement);
    }

    /**
     * 删除需求
     */
    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        requirementRepository.deleteById(id);
        return Result.success();
    }
}