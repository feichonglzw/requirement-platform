<template>
  <div class="project-list">
    <h2 class="page-title">项目管理</h2>
    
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
          <el-button type="primary" @click="handleAdd">新增项目</el-button>
          <el-button @click="handleRefresh">刷新</el-button>
        </div>
      </template>
      <template #action="{ row }">
        <el-button type="primary" link @click="handleEdit(row)">编辑</el-button>
        <el-button type="danger" link @click="handleDelete(row)">删除</el-button>
      </template>
    </BaseTable>

    <el-dialog
      v-model="dialogVisible"
      :title="dialogTitle"
      width="500px"
    >
      <el-form
        ref="formRef"
        :model="formData"
        :rules="formRules"
        label-width="80px"
      >
        <el-form-item label="项目名称" prop="name">
          <el-input v-model="formData.name" placeholder="请输入项目名称" />
        </el-form-item>
        <el-form-item label="项目描述" prop="description">
          <el-input
            v-model="formData.description"
            type="textarea"
            :rows="3"
            placeholder="请输入项目描述"
          />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-select v-model="formData.status" placeholder="请选择状态">
            <el-option label="进行中" value="进行中" />
            <el-option label="已完成" value="已完成" />
            <el-option label="已暂停" value="已暂停" />
          </el-select>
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
const dialogTitle = ref('新增项目')
const formRef = ref(null)

const formData = reactive({
  id: null,
  name: '',
  description: '',
  status: '进行中'
})

const formRules = {
  name: [{ required: true, message: '请输入项目名称', trigger: 'blur' }],
  status: [{ required: true, message: '请选择状态', trigger: 'change' }]
}

const columns = [
  { prop: 'id', label: 'ID', width: '80' },
  { prop: 'name', label: '项目名称', minWidth: '150' },
  { prop: 'description', label: '项目描述', minWidth: '200' },
  { prop: 'status', label: '状态', width: '100' },
  { prop: 'createTime', label: '创建时间', width: '180' },
  { prop: 'action', label: '操作', width: '150', slot: 'action', fixed: 'right' }
]

const fetchData = () => {
  loading.value = true
  // 模拟数据
  setTimeout(() => {
    tableData.value = [
      { id: 1, name: '电商平台', description: 'B2C电商平台开发', status: '进行中', createTime: '2024-01-15 10:00:00' },
      { id: 2, name: 'CRM系统', description: '客户关系管理系统', status: '进行中', createTime: '2024-01-10 14:30:00' },
      { id: 3, name: 'OA办公系统', description: '企业内部办公系统', status: '已完成', createTime: '2024-01-05 09:20:00' }
    ]
    total.value = 3
    loading.value = false
  }, 500)
}

const handlePageChange = ({ page: p, size }) => {
  page.value = p
  pageSize.value = size
  fetchData()
}

const handleAdd = () => {
  dialogTitle.value = '新增项目'
  formData.id = null
  formData.name = ''
  formData.description = ''
  formData.status = '进行中'
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑项目'
  Object.assign(formData, row)
  dialogVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确认删除该项目吗？', '提示', {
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
      ElMessage.success(dialogTitle.value === '新增项目' ? '添加成功' : '更新成功')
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
.project-list {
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