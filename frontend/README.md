# 需求管理平台 - 前端

基于 Vue 3 + Element Plus 的需求管理平台前端项目。

## 技术栈

- **Vue 3** - 渐进式JavaScript框架
- **Element Plus** - 基于 Vue 3 的组件库
- **Vue Router** - 路由管理
- **Pinia** - 状态管理
- **Axios** - HTTP客户端
- **Vite** - 构建工具
- **@vueuse/core** - Vue 组合式API工具库

## 项目结构

```
frontend/
├── public/                 # 静态资源
├── src/
│   ├── assets/             # 静态资源（样式、图片）
│   ├── components/         # 通用组件
│   │   ├── AppHeader.vue   # 头部导航
│   │   ├── AppSidebar.vue  # 侧边栏
│   │   └── BaseTable.vue   # 通用表格
│   ├── layouts/            # 布局组件
│   │   └── MainLayout.vue  # 主布局
│   ├── router/             # 路由配置
│   │   └── index.js
│   ├── stores/             # Pinia状态管理
│   ├── utils/              # 工具函数
│   ├── views/              # 页面组件
│   │   ├── dashboard/      # 首页/Dashboard
│   │   ├── login/          # 登录页
│   │   ├── project/        # 项目管理
│   │   └── requirement/    # 需求管理
│   ├── App.vue             # 根组件
│   └── main.js             # 入口文件
├── .env                    # 环境变量
├── index.html              # HTML模板
├── package.json            # 项目依赖
└── vite.config.js          # Vite配置
```

## 功能模块

1. **首页 (Dashboard)** - 统计概览、最近需求、项目列表
2. **项目管理** - 项目列表、新增/编辑/删除项目
3. **需求管理** - 需求列表、新增/编辑/删除需求
4. **登录** - 用户登录

## 开发

```bash
# 安装依赖
npm install

# 启动开发服务器
npm run dev

# 构建生产版本
npm run build

# 预览生产版本
npm run preview
```

## 配置

### 环境变量 (.env)

```env
VITE_APP_TITLE=需求管理平台
VITE_APP_API_BASE_URL=/api
VITE_APP_PORT=3000
```

### API代理

在 `vite.config.js` 中配置了代理，将 `/api` 请求转发到 `http://localhost:8080`。

## 主题定制

项目中使用了CSS变量来管理主题色，你可以在 `src/App.vue` 中修改：

```css
:root {
  --el-color-primary: #409eff;
  --el-color-success: #67c23a;
  --el-color-warning: #e6a23c;
  --el-color-danger: #f56c6c;
  --el-color-info: #909399;
  
  --sidebar-width: 220px;
  --header-height: 60px;
}
```

## 后续计划

- [ ] 完善项目管理功能（项目详情、成员管理）
- [ ] 完善需求管理功能（需求详情、状态流转）
- [ ] 添加用户管理模块
- [ ] 添加权限控制
- [ ] 集成API实现数据交互
- [ ] 添加单元测试