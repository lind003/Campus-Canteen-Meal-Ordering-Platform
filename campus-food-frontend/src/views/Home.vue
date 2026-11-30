<template>
  <div>
    <!-- 普通用户才看得到 -->
    <template v-if="auth.user?.role !== 'admin'">
      <!--<div class="header-actions">
      </div>-->

      <!-- 订单列表 -->
      <OrderList
        :filter="currentFilter"
        @create-order="showCreateOrder = true"
        @complain="handleComplaint"
      />

      <!-- 创建订单模态框 -->
      <CreateOrderModal
        v-model="showCreateOrder"
        @order-created="handleOrderCreated"
      />
      <ComplaintModal v-model="showComplaint" :order-id="selectedOrderId" />
    </template>

    <!-- 管理员 -->
    <template v-else>
      <div class="p-4 text-muted">
        管理员您好，请使用顶部导航“管理中心”查看所有用户。
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useAuthStore } from '../stores/auth'
import OrderList from '../components/OrderList.vue'
import CreateOrderModal from '../components/CreateOrder.vue'
import ComplaintModal from '../components/Complaint.vue'

const auth = useAuthStore()

/* 以下变量仅对普通用户生效 */
const showCreateOrder = ref(false)
const showComplaint = ref(false)
const selectedOrderId = ref(null)
const currentFilter = 'all'

const handleComplaint = (orderId) => {
  selectedOrderId.value = orderId
  showComplaint.value = true
}

const handleOrderCreated = () => {
  showCreateOrder.value = false
}
</script>

<style scoped>
.header-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 1.5rem;
  padding: 1rem;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}
.header-actions h4 {
  margin: 0;
  color: #333;
}
</style>