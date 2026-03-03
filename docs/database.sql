-- 需求管理平台数据库设计

-- 用户表
CREATE TABLE sys_user (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nickname VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    avatar VARCHAR(500),
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 角色表
CREATE TABLE sys_role (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 用户角色关联表
CREATE TABLE sys_user_role (
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    PRIMARY KEY (user_id, role_id)
);

-- 权限表
CREATE TABLE sys_permission (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    parent_id BIGINT DEFAULT 0,
    type VARCHAR(20), -- menu, button, api
    path VARCHAR(200),
    component VARCHAR(200),
    icon VARCHAR(50),
    sort_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 角色权限关联表
CREATE TABLE sys_role_permission (
    role_id BIGINT NOT NULL,
    permission_id BIGINT NOT NULL,
    PRIMARY KEY (role_id, permission_id)
);

-- 项目表
CREATE TABLE project (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id BIGINT REFERENCES sys_user(id),
    status VARCHAR(20) DEFAULT 'active',
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 项目成员表
CREATE TABLE project_member (
    project_id BIGINT NOT NULL REFERENCES project(id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES sys_user(id),
    role VARCHAR(50) DEFAULT 'member', -- owner, admin, member, viewer
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

-- 工作流状态表
CREATE TABLE workflow_status (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES project(id) ON DELETE CASCADE,
    code VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(20), -- todo, in_progress, done
    color VARCHAR(20),
    sort_order INT DEFAULT 0,
    is_default BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, code)
);

-- 工作流流转规则表
CREATE TABLE workflow_transition (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES project(id) ON DELETE CASCADE,
    from_status_id BIGINT REFERENCES workflow_status(id),
    to_status_id BIGINT REFERENCES workflow_status(id),
    action VARCHAR(50), -- 触发动作
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 需求表
CREATE TABLE requirement (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES project(id) ON DELETE CASCADE,
    requirement_no VARCHAR(50) NOT NULL UNIQUE,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    status_id BIGINT REFERENCES workflow_status(id),
    priority VARCHAR(20), -- low, medium, high, critical
    type VARCHAR(50), -- story, bug, task, epic
    source VARCHAR(50), -- 来源
    owner_id BIGINT REFERENCES sys_user(id),
    creator_id BIGINT REFERENCES sys_user(id),
    assignee_id BIGINT REFERENCES sys_user(id),
    iteration_id BIGINT, -- 迭代ID
    story_points INT,
    estimate_hours DECIMAL(10,2),
    start_date DATE,
    due_date DATE,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 需求版本历史表
CREATE TABLE requirement_version (
    id BIGSERIAL PRIMARY KEY,
    requirement_id BIGINT NOT NULL REFERENCES requirement(id) ON DELETE CASCADE,
    version INT NOT NULL,
    title VARCHAR(500),
    description TEXT,
    status_id BIGINT,
    modifier_id BIGINT REFERENCES sys_user(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 需求评论表
CREATE TABLE requirement_comment (
    id BIGSERIAL PRIMARY KEY,
    requirement_id BIGINT NOT NULL REFERENCES requirement(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    user_id BIGINT REFERENCES sys_user(id),
    parent_id BIGINT, -- 回复的评论ID
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 需求附件表
CREATE TABLE requirement_attachment (
    id BIGSERIAL PRIMARY KEY,
    requirement_id BIGINT NOT NULL REFERENCES requirement(id) ON DELETE CASCADE,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_size BIGINT,
    file_type VARCHAR(50),
    uploader_id BIGINT REFERENCES sys_user(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 需求关联表
CREATE TABLE requirement_relation (
    id BIGSERIAL PRIMARY KEY,
    requirement_id BIGINT NOT NULL REFERENCES requirement(id) ON DELETE CASCADE,
    related_id BIGINT NOT NULL REFERENCES requirement(id) ON DELETE CASCADE,
    relation_type VARCHAR(50), -- blocks, relates to, duplicate, parent, child
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 自定义字段配置表
CREATE TABLE custom_field (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES project(id) ON DELETE CASCADE,
    entity_type VARCHAR(50) NOT NULL, -- requirement, project
    field_code VARCHAR(50) NOT NULL,
    field_name VARCHAR(100) NOT NULL,
    field_type VARCHAR(20), -- text, number, date, select, multi_select, user, file
    field_options JSONB, -- 下拉选项等
    is_required BOOLEAN DEFAULT FALSE,
    is_system BOOLEAN DEFAULT FALSE,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, entity_type, field_code)
);

-- 自定义字段值表
CREATE TABLE custom_field_value (
    id BIGSERIAL PRIMARY KEY,
    entity_id BIGINT NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    field_id BIGINT NOT NULL REFERENCES custom_field(id),
    field_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 迭代/冲刺表
CREATE TABLE iteration (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES project(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'planning', -- planning, active, completed
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 操作日志表
CREATE TABLE sys_operate_log (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES sys_user(id),
    module VARCHAR(50),
    operation VARCHAR(100),
    method VARCHAR(200),
    params JSONB,
    result TEXT,
    ip VARCHAR(50),
    duration_ms INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 索引创建
CREATE INDEX idx_requirement_project ON requirement(project_id);
CREATE INDEX idx_requirement_status ON requirement(status_id);
CREATE INDEX idx_requirement_owner ON requirement(owner_id);
CREATE INDEX idx_requirement_assignee ON requirement(assignee_id);
CREATE INDEX idx_requirement_creator ON requirement(creator_id);
CREATE INDEX idx_requirement_iteration ON requirement(iteration_id);

CREATE INDEX idx_comment_requirement ON requirement_comment(requirement_id);
CREATE INDEX idx_attachment_requirement ON requirement_attachment(requirement_id);

CREATE INDEX idx_operate_log_user ON sys_operate_log(user_id);
CREATE INDEX idx_operate_log_module ON sys_operate_log(module);
CREATE INDEX idx_operate_log_created ON sys_operate_log(created_at);