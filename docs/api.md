# API接口设计

## 统一响应格式
```json
{
  "code": 200,
  "message": "success",
  "data": {},
  "timestamp": 1699999999999
}
```

## 认证接口

### POST /api/auth/login
登录
- 请求体: `{ "username": "xxx", "password": "xxx" }`
- 响应: `{ "token": "xxx", "user": {} }`

### POST /api/auth/logout
登出

### GET /api/auth/current
获取当前用户信息

---

## 用户管理

### GET /api/users
用户列表（分页）
- 参数: page, size, keyword

### GET /api/users/{id}
用户详情

### POST /api/users
创建用户

### PUT /api/users/{id}
更新用户

### DELETE /api/users/{id}
删除用户

### PUT /api/users/{id}/password
修改密码

---

## 项目管理

### GET /api/projects
项目列表
- 参数: page, size, keyword, status

### GET /api/projects/{id}
项目详情

### POST /api/projects
创建项目

### PUT /api/projects/{id}
更新项目

### DELETE /api/projects/{id}
删除项目

### GET /api/projects/{id}/members
项目成员列表

### POST /api/projects/{id}/members
添加成员

### DELETE /api/projects/{id}/members/{userId}
移除成员

### PUT /api/projects/{id}/members/{userId}
更新成员角色

---

## 需求管理

### GET /api/requirements
需求列表
- 参数: projectId, statusId, priority, type, ownerId, assigneeId, page, size, keyword

### GET /api/requirements/{id}
需求详情

### POST /api/requirements
创建需求

### PUT /api/requirements/{id}
更新需求

### DELETE /api/requirements/{id}
删除需求

### PUT /api/requirements/{id}/status
变更状态
- 请求体: `{ "statusId": 1, "comment": "xxx" }`

### GET /api/requirements/{id}/versions
需求版本历史

### GET /api/requirements/{id}/relations
需求关联列表

### POST /api/requirements/{id}/relations
添加关联

### DELETE /api/requirements/{id}/relations/{relationId}
删除关联

### GET /api/requirements/{id}/comments
评论列表

### POST /api/requirements/{id}/comments
添加评论

### DELETE /api/comments/{id}
删除评论

### GET /api/requirements/{id}/attachments
附件列表

### POST /api/requirements/{id}/attachments
上传附件

### DELETE /api/attachments/{id}
删除附件

---

## 迭代管理

### GET /api/iterations
迭代列表
- 参数: projectId, status

### GET /api/iterations/{id}
迭代详情

### POST /api/iterations
创建迭代

### PUT /api/iterations/{id}
更新迭代

### DELETE /api/iterations/{id}
删除迭代

### PUT /api/iterations/{id}/requirements
排入需求
- 请求体: `{ "requirementIds": [1, 2] }`

---

## 工作流

### GET /api/projects/{id}/workflow/statuses
项目状态列表

### POST /api/projects/{id}/workflow/statuses
创建状态

### PUT /api/workflow/statuses/{id}
更新状态

### DELETE /api/workflow/statuses/{id}
删除状态

### GET /api/projects/{id}/workflow/transitions
流转规则列表

### POST /api/projects/{id}/workflow/transitions
创建流转规则

---

## 搜索

### GET /api/search
全局搜索
- 参数: keyword, projectId, type, page, size

### GET /api/search/suggest
搜索建议
- 参数: keyword

---

## 统计分析

### GET /api/statistics/project/{id}
项目统计
- 参数: startDate, endDate

### GET /api/statistics/burndown
燃尽图数据
- 参数: iterationId

---

## 系统管理

### GET /api/roles
角色列表

### POST /api/roles
创建角色

### PUT /api/roles/{id}
更新角色

### DELETE /api/roles/{id}
删除角色

### GET /api/roles/{id}/permissions
角色权限

### PUT /api/roles/{id}/permissions
分配权限

### GET /api/logs
操作日志
- 参数: userId, module, startTime, endTime, page, size

---

## 字典

### GET /api/dicts/{type}
字典列表