# Requirement Platform Backend

需求管理平台后端服务

## 技术栈

- **Spring Boot**: 3.2.2
- **JDK**: 17
- **数据库**: PostgreSQL
- **搜索引擎**: Elasticsearch
- **ORM**: MyBatis-Plus + Spring Data JPA
- **构建工具**: Maven

## 项目结构

```
backend/
├── src/main/java/com/requirement/platform/
│   ├── RequirementPlatformApplication.java  # 启动类
│   ├── controller/                          # 控制器层 (REST API)
│   │   ├── ProjectController.java
│   │   └── RequirementController.java
│   ├── service/                             # 业务逻辑层
│   │   ├── ProjectService.java
│   │   └── RequirementService.java
│   ├── repository/                          # 数据访问层
│   │   ├── ProjectRepository.java
│   │   ├── RequirementRepository.java
│   │   ├── RequirementSearchRepository.java  # Elasticsearch
│   │   ├── UserRepository.java
│   │   ├── RoleRepository.java
│   │   └── UserRoleRepository.java
│   ├── model/                               # 实体类
│   │   ├── BaseEntity.java                  # 基础实体
│   │   ├── User.java
│   │   ├── Role.java
│   │   ├── UserRole.java
│   │   ├── Project.java
│   │   ├── Requirement.java
│   │   └── RequirementDocument.java         # ES文档实体
│   ├── config/                              # 配置类
│   │   ├── MyBatisPlusConfig.java
│   │   ├── WebConfig.java
│   │   └── ElasticsearchConfig.java
│   └── common/                              # 公共组件
│       ├── Result.java                      # 统一响应
│       ├── PageRequest.java                 # 分页请求
│       └── PageResult.java                  # 分页响应
├── src/main/resources/
│   ├── application.yml                      # 主配置文件
│   └── application-dev.yml                  # 开发环境配置
└── pom.xml                                  # Maven配置
```

## 数据库表

### sys_user (用户表)
| 字段 | 类型 | 说明 |
|------|------|------|
| id | BIGINT | 主键 |
| username | VARCHAR(50) | 用户名 |
| password | VARCHAR(255) | 密码 |
| real_name | VARCHAR(100) | 真实姓名 |
| email | VARCHAR(100) | 邮箱 |
| phone | VARCHAR(20) | 手机号 |
| avatar | VARCHAR(255) | 头像URL |
| status | INTEGER | 状态 (0-禁用, 1-启用) |
| department_id | BIGINT | 部门ID |

### sys_role (角色表)
| 字段 | 类型 | 说明 |
|------|------|------|
| id | BIGINT | 主键 |
| role_name | VARCHAR(50) | 角色名称 |
| role_code | VARCHAR(50) | 角色编码 |
| description | VARCHAR(255) | 描述 |
| status | INTEGER | 状态 |
| sort_order | INTEGER | 排序 |

### sys_user_role (用户角色关联表)
| 字段 | 类型 | 说明 |
|------|------|------|
| user_id | BIGINT | 用户ID |
| role_id | BIGINT | 角色ID |

### prj_project (项目表)
| 字段 | 类型 | 说明 |
|------|------|------|
| id | BIGINT | 主键 |
| project_name | VARCHAR(100) | 项目名称 |
| project_code | VARCHAR(50) | 项目编码 |
| description | TEXT | 项目描述 |
| leader_id | BIGINT | 项目负责人ID |
| status | INTEGER | 状态 |
| start_date | DATE | 开始日期 |
| end_date | DATE | 结束日期 |
| priority | INTEGER | 优先级 |
| cover_url | VARCHAR(255) | 封面图 |

### req_requirement (需求表)
| 字段 | 类型 | 说明 |
|------|------|------|
| id | BIGINT | 主键 |
| title | VARCHAR(200) | 需求标题 |
| description | TEXT | 需求描述 |
| requirement_code | VARCHAR(50) | 需求编码 |
| project_id | BIGINT | 关联项目ID |
| proposer_id | BIGINT | 提出人ID |
| handler_id | BIGINT | 处理人ID |
| status | INTEGER | 状态 |
| priority | INTEGER | 优先级 |
| type | INTEGER | 类型 |
| estimated_hours | INTEGER | 预计工时 |
| actual_hours | INTEGER | 实际工时 |
| tags | JSON | 标签 |
| attachments | JSON | 附件 |

## API 规范

### 统一响应格式
```json
{
  "code": 200,
  "message": "success",
  "data": {}
}
```

### 分页响应格式
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "records": [],
    "total": 100,
    "pageNum": 1,
    "pageSize": 10,
    "pages": 10
  }
}
```

### 状态码
- 200: 成功
- 400: 参数错误
- 401: 未授权
- 403: 禁止访问
- 404: 资源不存在
- 500: 服务器内部错误

## 快速开始

### 1. 环境要求
- JDK 17+
- Maven 3.6+
- PostgreSQL 14+
- Elasticsearch 8.x

### 2. 配置数据库
修改 `application-dev.yml` 中的数据库连接配置

### 3. 启动项目
```bash
cd backend
mvn spring-boot:run
```

### 4. 访问接口
- 基础路径: `http://localhost:8080/api`
- 项目接口: `/api/projects`
- 需求接口: `/api/requirements`

## 开发规范

1. 所有API遵循RESTful规范
2. 使用MyBatis-Plus进行数据库操作
3. 实体类继承BaseEntity实现通用字段
4. Controller层只做参数校验和响应封装
5. 业务逻辑在Service层处理

## 后续规划

- [ ] 用户认证与授权 (Spring Security + JWT)
- [ ] 需求全文搜索 (Elasticsearch)
- [ ] 需求变更历史记录
- [ ] 文件上传与附件管理
- [ ] 消息通知系统
- [ ] 工作流引擎集成