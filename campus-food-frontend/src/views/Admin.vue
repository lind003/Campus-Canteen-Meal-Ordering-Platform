<template>
  <div class="container-fluid p-4">
    <h4>用户管理</h4>

    <!-- 用户列表 -->
    <table class="table table-bordered align-middle">
      <thead class="table-light">
        <tr>
          <th>ID</th><th>姓名</th><th>手机</th><th>学院</th><th>年级</th>
          <th>角色</th><th>状态</th><th>操作</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="u in users" :key="u.user_id">
          <td>{{ u.user_id }}</td>
          <td>{{ u.name }}</td>
          <td>{{ u.phone }}</td>
          <td>{{ u.college }}</td>
          <td>{{ u.grade }}</td>
          <td>{{ roleMap[u.role] }}</td>
          <td>{{ u.status }}</td>
          <td>
            <button class="btn btn-sm btn-outline-primary" @click="showOrders(u)">
              订单详情
            </button>
          </td>
        </tr>
      </tbody>
    </table>

    <!-- 订单抽屉 -->
    <el-drawer v-model="drawer" title="用户订单" direction="rtl" size="50%">
      <el-table :data="orders" stripe>
        <el-table-column prop="order_id" label="订单号" width="80" />
        <el-table-column prop="status" label="状态" width="100">
          <template #default="{row}">
            <el-tag :type="statusType(row.status)">{{ row.status }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="total_amount" label="金额" width="100" />
        <el-table-column prop="delivery_address" label="配送地址" />
        <el-table-column prop="order_time" label="下单时间" width="150">
          <template #default="{row}">
            {{ new Date(row.order_time).toLocaleString() }}
          </template>
        </el-table-column>
      </el-table>
    </el-drawer>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import api from '@/utils/api'
import { ElMessage } from 'element-plus'

const auth = useAuthStore()
const users = ref([])
const orders = ref([])
const drawer = ref(false)

const roleMap = { student: '学生', teacher: '教师', runner: '跑腿员', admin: '管理员' }
const statusType = s =>
  ({ pending: 'warning', accepted: '', completed: 'success', cancelled: 'danger' }[s] ?? 'info')

onMounted(async () => {
  if (auth.user?.role !== 'admin') return
  try {
    const { data: { data } } = await api.get('/auth/users')
    users.value = data
  } catch (e) {
    ElMessage.error('获取用户列表失败')
  }
})

async function showOrders(u) {
  try {
    const { data: { data } } = await api.get(`/orders/user/${u.user_id}`)
    orders.value = data
    drawer.value = true
  } catch (e) {
    ElMessage.error('获取订单失败')
  }
}
</script>

<style scoped>
.table { font-size: 14px; }
</style>