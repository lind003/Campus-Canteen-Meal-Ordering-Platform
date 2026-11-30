# 校园食堂代买餐平台

## 快速启动

```
1. 导入 campus_food.sql
2. 后端：cd campus-food-backend && go run main.go
3. 前端：cd campus-food-frontend && npm run dev
```

## 功能

1． 用户注册（管理员、普通用户）；用户基本信息的增删改查

（校园卡号、姓名、学院、年级、联系方式……）； 

2． 普通用户可在平台发布代买餐需求或服务（代买餐订单编

号、类别（早/中/晚餐）、餐厅描述、餐品描述、买/代主姓

名、买/代主校园卡号、买/代主联系方式、买/代主位置、买

/代小费……）； 

3． 普通用户可查询浏览代买餐需求或服务，下/接订单和修改订

单状态（选择某个食堂、某个商家的某些菜品， 设置购买

数量和总金额，设置小费， 设置外送地址， 设置联系方

式……）。 

4． 普通用户可对某个代买餐订单进行投诉（选择投诉类别，

填入投诉原因）； 

5． 管理员可处理投诉（输入处理意见）； 

6． 对于多违规和被投诉的用户，管理员可将其加入失信名单，

冻结其账号。

## 系统架构

本项目采用前后端分离架构，具体技术栈如下：

前端：Vue3+Pinia+Element Plus +Bootstrap

后端：Go（Gin框架）+MySQL

通信方式：REATful APT+JWT认证

```
campus-food-platform/
├── frontend/           # Vue3前端项目
│   ├── src/
│   │   ├── components/ # 组件（登录、订单、投诉等）
│   │   ├── stores/    # Pinia状态管理
│   │   ├── utils/     # API工具
│   │   └── views/     # 页面视图
├── backend/           # Go后端项目
│   ├── internal/
│   │   ├── handlers/  # 请求处理器
│   │   ├── models/    # 数据模型
│   │   ├── services/  # 业务逻辑
│   │   └── middleware # 中间件
└── README.md
```

