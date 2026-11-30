import { createRouter, createWebHistory } from 'vue-router'
import Home from '../views/Home.vue'
import Admin from '@/views/Admin.vue'
import UserCenter from '@/views/UserCenter.vue'


const routes = [
  { path: '/', component: Home },
  { path: '/user', component: UserCenter, meta: { requiresAuth: true } },
  { path: '/admin', component: Admin, meta: { requiresAuth: true, requiresAdmin: true } }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach(async (to, from, next) => {
  console.log('路由守卫检查:', to.path, '需要认证:', to.meta.requiresAuth, '需要管理员:', to.meta.requiresAdmin)

  const token = localStorage.getItem('token')
  const rawUser = localStorage.getItem('user')
  const user = rawUser ? JSON.parse(rawUser) : null

  //1. 登录拦截 
  if (to.meta.requiresAuth && !token) {
    console.warn('缺少 token，跳回首页')
    return next('/')
  }

  //2. 管理员角色拦截 
  if (to.meta.requiresAdmin && user?.role !== 'admin') {
    console.warn('非管理员，跳回首页')
    ElMessage.error('需要管理员权限')
    return next('/')
  }

  next()
})
router.beforeEach((to, from, next) => {
  console.log(' 路由跳转:', from.path, '→', to.path)
  next()
})
export default router