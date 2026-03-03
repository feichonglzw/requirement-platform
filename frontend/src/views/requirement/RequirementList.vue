<template>
  <div class="requirement-list">
    <h2 class="page-title">需求管理</h2>
    
    <BaseTable
      :data="tableData"
      :columns="columns"
      :loading="loading"
      :total="total"
      :page="page"
      :size="pageSize"
      @page-change="handlePageChange"
    >
      <template #header>
        <div class="table-actions">
          <el-button type="primary" @click="handleAdd">新增需求</el-button>
          <el-button @click="handleRefresh">刷新</el-button>
        </div>
      </template>
      <template #priority="{ row }">
        <el-tag :type="getPriorityType(row.priority)">{{ row.priority }}</el-tag>
      </template>
      <template #status="{ row }">
        <el-tag :type="getStatusType(row.status)">{{ row.status }}</el-tag>
      </template>
      <template #action="{ row }">
        <el-button type="primary" link @click="handleEdit(row)">编辑</el-button>
        <el-button type="danger" link @click="handleDelete(row)">删除</el-button>
      </template>
    </BaseTable>

    <el-dialog
      v-model="dialogVisible"
      :title="dialogTitle"
      width="600px"
    >
      <el-form
        ref="formRef"
        :model="formData"
        :rules="formRules"
        label-width="80px"
      >
        <el-form-item label="需求标题" prop="title">
          <el-input v-model="formData.title" placeholder="请输入需求标题" />
        </el-form-item>
        <el-form-item label="所属项目" prop="projectId">
          <el-select v-model="formData.projectId" placeholder="请选择项目">
            <el-option label="电商平台" :value="1" />
            <el-option label="CRM系统" :value="2" />
            <el-option label="OA办公系统" :value="3" />
          </el-select>
        </el-form-item>
        <el-form-item label="优先级" prop="priority">
          <el-select v-model="formData.priority" placeholder="请选择优先级">
            <el-option label="高" value="高" />
            <el-option label="中" value="中" />
            <el-option label="低" value="低" />
          </el-select>
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-select v-model="formData.status" placeholder="请选择状态">
            <el-option label="待处理" value="待处理" />
            <el-option label="进行中" value="进行中" />
            <el-option label="已完成" value="已完成" />
          </el-select>
        </el-form-item>
        <el-form-item label="需求描述" prop="description">
          <el-input
            v-model="formData.description"
            type="textarea"
            :rows="4"
            placeholder="请输入需求描述"
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import BaseTable from '@/components/BaseTable.vue'

const loading = ref(false)
const tableData = ref([])
const total = ref(0)
const page = ref(1)
const pageSize = ref(10)

const dialogVisible = ref(false)
const dialogTitle = ref('新增需求')
const formRef = ref(null)

const formData = reactive({
  id: null,
  title: '',
  projectId: null,
  priority: '中',
  status: '待处理',
  description: ''
})

const formRules = {
  title: [{ required: true, message: '请输入需求标题', trigger: 'blur' }],
  projectId: [{ required: true, message: '请选择项目', trigger: 'change' }],
  priority: [{ required: true, message: '请选择优先级', trigger: 'change' }],
  status: [{ required: true, message: '请选择状态', trigger: 'change' }]
}

const columns = [
  { prop: 'id', label: 'ID', width: '80' },
  { prop: 'title', label: '需求标题', minWidth: '180' },
  { prop: 'projectName', label: '所属项目', minWidth: '120' },
  { prop: 'priority', label: '优先级', width: '100', slot: 'priority' },
  { prop: 'status', label: '状态', width: '100', slot: 'status' },
  { prop: 'createTime', label: '创建时间', width: '180' },
  { prop: 'action', label: '操作', width: '150', slot: 'action', fixed: 'right' }
]

const fetchData = () => {
  loading.value = true
  setTimeout(() => {
    tableData.value = [
      { id: 1, title: '用户登录功能优化', projectName: '电商平台', priority: '高', status: '进行中', createTime: '2024-01-15 10:00:00' },
      { id: 2, title: '报表导出功能', projectName: 'CRM系统', priority: '中', status: '已完成', createTime: '2024-01-14 14:30:00' },
      { id: 3, title: '权限管理模块', projectName: 'OA办公系统', priority: '高', status: '待处理', createTime: '2024-01-13 09:20:00' },
      { id: 4, title: '数据导入功能', projectName: '电商平台', priority: '中', status: '进行中', createTime: '2024-01-12 16:45:00' }
    ]
    total.value = 4
    loading.value = false
  }, 500)
}

const handlePageChange = ({ page: p, size }) => {
  page.value = p
  pageSize.value = size
  fetchData()
}

const getPriorityType = (priority) => {
  const map = { '高': 'danger', '中': 'warning', '低': 'info' }
  return map[priority] || 'info'
}

const getStatusType = (status) => {
  const map = { '进行中': 'success', '已完成': 'primary', '待处理': 'warning' }
  return map[status] || 'info'
}

const handleAdd = () => {
  dialogTitle.value = '新增需求'
  formData.id = null
  formData.title = ''
  formData.projectId = null
  formData.priority = '中'
  formData.status = '待处理'
  formData.description = ''
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑需求'
  Object.assign(formData, row)
  dialogVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确认删除该需求吗？', '提示', {
    type: 'warning'
  }).then(() => {
    ElMessage.success('删除成功')
    fetchData()
  }).catch(() => {})
}

const handleSubmit = async () => {
  if (!formRef.value) return
  await formRef.value.validate((valid) => {
    if (valid) {
      ElMessage.success(dialogTitle.value === '新增需求' ? '添加成功' : '更新成功')
      dialogVisible.value = false
      fetchData()
    }
  })
}

const handleRefresh = () => {
  fetchData()
}

onMounted(() => {
  fetchData()
})
</script>

<style scoped>
.requirement-list {
  padding: 0;
}

.page-title {
  margin-bottom: 20px;
  font-size: 20px;
  font-weight: 600;
  color: #303133;
}

.table-actions {
  display: flex;
  gap: 10px;
}
</style>