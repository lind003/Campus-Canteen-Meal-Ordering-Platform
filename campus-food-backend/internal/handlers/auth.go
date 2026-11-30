package handlers

import (
	"bytes"
	"campus-food-backend/internal/models"
	"campus-food-backend/internal/services"
	"campus-food-backend/internal/utils"
	"io"
	"log"

	"github.com/gin-gonic/gin"
)

type AuthHandler struct {
	authService *services.AuthService
}

func NewAuthHandler(authService *services.AuthService) *AuthHandler {
	return &AuthHandler{
		authService: authService,
	}
}

func (h *AuthHandler) Login(c *gin.Context) {
	body, _ := io.ReadAll(c.Request.Body)
	log.Printf("原始请求体: %s", string(body))
	c.Request.Body = io.NopCloser(bytes.NewBuffer(body))

	var req models.LoginRequest
	if err := c.ShouldBindJSON(&req); err != nil {
		log.Printf(" JSON 绑定失败: %v", err)
		utils.Error(c, "参数错误: "+err.Error())
		return
	}
	log.Printf("【Login】绑定成功，准备调用 service，phone=%s", req.Phone)
	user, token, err := h.authService.Login(req)
	if err != nil {
		log.Printf("【Login】service 返回错误: %v", err)
		utils.Error(c, err.Error())
		return
	}

	utils.Success(c, gin.H{
		"user":  user,
		"token": token,
	})
}

func (h *AuthHandler) Register(c *gin.Context) {
	var req models.RegisterRequest
	if err := c.ShouldBindJSON(&req); err != nil {
		utils.Error(c, "参数错误: "+err.Error())
		return
	}

	user, token, err := h.authService.Register(req)
	if err != nil {
		utils.Error(c, err.Error())
		return
	}

	utils.SuccessWithMessage(c, "注册成功", gin.H{
		"user":  user,
		"token": token,
	})
}

// 个人信息
func (h *AuthHandler) GetProfile(c *gin.Context) {
	userID := c.GetInt("user_id")
	u, err := h.authService.GetProfile(userID)
	if err != nil {
		utils.Error(c, err.Error())
		return
	}
	utils.Success(c, u)
}

func (h *AuthHandler) Logout(c *gin.Context) {
	authHeader := c.GetHeader("Authorization")
	if authHeader != "" {
		// 提取 token (Bearer <token>)
		if len(authHeader) > 7 && authHeader[:7] == "Bearer " {
			token := authHeader[7:]
			h.authService.Logout(token)
		}
	}

	utils.SuccessWithMessage(c, "退出登录成功", nil)
}

// 修改资料
func (h *AuthHandler) UpdateProfile(c *gin.Context) {
	userID := c.GetInt("user_id")
	var req models.UpdateProfileRequest
	if err := c.ShouldBindJSON(&req); err != nil {
		utils.Error(c, "参数错误: "+err.Error())
		return
	}
	if err := h.authService.UpdateProfile(userID, req); err != nil {
		utils.Error(c, err.Error())
		return
	}
	utils.SuccessWithMessage(c, "资料已更新", nil)
}

// 修改密码
func (h *AuthHandler) UpdatePassword(c *gin.Context) {
	userID := c.GetInt("user_id")
	var req models.UpdatePasswordRequest
	if err := c.ShouldBindJSON(&req); err != nil {
		utils.Error(c, "参数错误: "+err.Error())
		return
	}
	if err := h.authService.UpdatePassword(userID, req); err != nil {
		utils.Error(c, err.Error())
		return
	}
	utils.SuccessWithMessage(c, "密码已修改，请重新登录", nil)
}

// 获取全部用户
func (h *AuthHandler) GetAllUsers(c *gin.Context) {
	users, err := h.authService.GetAllUsers()
	if err != nil {
		utils.InternalError(c, "获取用户列表失败")
		return
	}
	utils.Success(c, users)
}
