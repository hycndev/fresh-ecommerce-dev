package com.fresh.ecommerce.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fresh.ecommerce.dto.AuthRequest;
import com.fresh.ecommerce.dto.AuthResponse;
import com.fresh.ecommerce.dto.RegisterRequest;
import com.fresh.ecommerce.service.AuthService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

import java.util.HashMap;
import java.util.Map;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
@DisplayName("AuthController 테스트")
class AuthControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @MockBean
    private AuthService authService;

    private RegisterRequest validRegisterRequest;
    private AuthRequest validAuthRequest;
    private AuthResponse mockAuthResponse;

    @BeforeEach
    void setUp() {
        validRegisterRequest = RegisterRequest.builder()
                .name("테스트유저")
                .email("test@example.com")
                .password("Password123!")
                .phone("010-1234-5678")
                .build();

        validAuthRequest = AuthRequest.builder()
                .email("test@example.com")
                .password("Password123!")
                .build();

        AuthResponse.UserResponse mockUser = AuthResponse.UserResponse.builder()
                .id(1L)
                .email("test@example.com")
                .name("테스트유저")
                .phone("010-1234-5678")
                .role("CUSTOMER")
                .build();

        mockAuthResponse = AuthResponse.builder()
                .accessToken("mock.access.token")
                .refreshToken("mock.refresh.token")
                .user(mockUser)
                .build();
    }

    @Test
    @DisplayName("회원가입 - 정상 요청 시 201 Created 반환")
    void should_return_201_when_register_with_valid_request() throws Exception {
        // Given
        when(authService.register(any(RegisterRequest.class))).thenReturn(mockAuthResponse);

        // When & Then
        mockMvc.perform(post("/auth/register")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(validRegisterRequest)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.accessToken").value("mock.access.token"))
                .andExpect(jsonPath("$.refreshToken").value("mock.refresh.token"))
                .andExpect(jsonPath("$.user.email").value("test@example.com"))
                .andExpect(jsonPath("$.user.name").value("테스트유저"));
    }

    @Test
    @DisplayName("회원가입 - 이미 존재하는 이메일로 요청 시 실패")
    void should_fail_when_register_with_existing_email() throws Exception {
        // Given
        when(authService.register(any(RegisterRequest.class)))
                .thenThrow(new RuntimeException("Email already exists"));

        // When & Then
        mockMvc.perform(post("/auth/register")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(validRegisterRequest)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value("Email already exists"));
    }

    @Test
    @DisplayName("회원가입 - 유효하지 않은 이메일 형식으로 요청 시 400 Bad Request")
    void should_return_400_when_register_with_invalid_email() throws Exception {
        // Given
        RegisterRequest invalidRequest = RegisterRequest.builder()
                .name("테스트유저")
                .email("invalid-email")
                .password("Password123!")
                .phone("010-1234-5678")
                .build();

        // When & Then
        mockMvc.perform(post("/auth/register")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(invalidRequest)))
                .andExpect(status().isBadRequest());
    }

    @Test
    @DisplayName("회원가입 - 필수 필드 누락 시 400 Bad Request")
    void should_return_400_when_register_with_missing_fields() throws Exception {
        // Given
        RegisterRequest invalidRequest = RegisterRequest.builder()
                .email("test@example.com")
                .password("Password123!")
                .build();

        // When & Then
        mockMvc.perform(post("/auth/register")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(invalidRequest)))
                .andExpect(status().isBadRequest());
    }

    @Test
    @DisplayName("로그인 - 정상 요청 시 200 OK와 토큰 반환")
    void should_return_200_when_login_with_valid_credentials() throws Exception {
        // Given
        when(authService.login(any(AuthRequest.class))).thenReturn(mockAuthResponse);

        // When & Then
        mockMvc.perform(post("/auth/login")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(validAuthRequest)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.accessToken").value("mock.access.token"))
                .andExpect(jsonPath("$.refreshToken").value("mock.refresh.token"))
                .andExpect(jsonPath("$.user.email").value("test@example.com"));
    }

    @Test
    @DisplayName("로그인 - 잘못된 비밀번호로 요청 시 실패")
    void should_fail_when_login_with_wrong_password() throws Exception {
        // Given
        when(authService.login(any(AuthRequest.class)))
                .thenThrow(new RuntimeException("Bad credentials"));

        // When & Then
        mockMvc.perform(post("/auth/login")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(validAuthRequest)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value("Bad credentials"));
    }

    @Test
    @DisplayName("로그인 - 존재하지 않는 사용자로 요청 시 실패")
    void should_fail_when_login_with_nonexistent_user() throws Exception {
        // Given
        when(authService.login(any(AuthRequest.class)))
                .thenThrow(new RuntimeException("User not found"));

        // When & Then
        mockMvc.perform(post("/auth/login")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(validAuthRequest)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value("User not found"));
    }

    @Test
    @DisplayName("로그인 - 유효하지 않은 입력 시 400 Bad Request")
    void should_return_400_when_login_with_invalid_input() throws Exception {
        // Given
        AuthRequest invalidRequest = AuthRequest.builder()
                .email("invalid-email")
                .password("")
                .build();

        // When & Then
        mockMvc.perform(post("/auth/login")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(invalidRequest)))
                .andExpect(status().isBadRequest());
    }

    @Test
    @DisplayName("토큰 갱신 - 유효한 refresh token으로 요청 시 200 OK")
    void should_return_200_when_refresh_with_valid_token() throws Exception {
        // Given
        Map<String, String> request = new HashMap<>();
        request.put("refreshToken", "valid.refresh.token");
        when(authService.refreshToken(anyString())).thenReturn(mockAuthResponse);

        // When & Then
        mockMvc.perform(post("/auth/refresh")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(request)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.accessToken").value("mock.access.token"))
                .andExpect(jsonPath("$.refreshToken").exists());
    }

    @Test
    @DisplayName("토큰 갱신 - 잘못된 refresh token으로 요청 시 실패")
    void should_fail_when_refresh_with_invalid_token() throws Exception {
        // Given
        Map<String, String> request = new HashMap<>();
        request.put("refreshToken", "invalid.token");
        when(authService.refreshToken(anyString()))
                .thenThrow(new RuntimeException("Invalid refresh token"));

        // When & Then
        mockMvc.perform(post("/auth/refresh")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(request)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value("Invalid refresh token"));
    }

    @Test
    @DisplayName("토큰 갱신 - refresh token 누락 시 실패")
    void should_fail_when_refresh_with_missing_token() throws Exception {
        // Given
        Map<String, String> request = new HashMap<>();

        // When & Then
        mockMvc.perform(post("/auth/refresh")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(request)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value("Refresh token is required"));
    }

    @Test
    @DisplayName("토큰 갱신 - 빈 refresh token으로 요청 시 실패")
    void should_fail_when_refresh_with_empty_token() throws Exception {
        // Given
        Map<String, String> request = new HashMap<>();
        request.put("refreshToken", "");

        // When & Then
        mockMvc.perform(post("/auth/refresh")
                        .with(csrf())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(request)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.error").value("Refresh token is required"));
    }

    @Test
    @DisplayName("로그아웃 - 요청 시 200 OK 반환")
    void should_return_200_when_logout() throws Exception {
        // When & Then
        mockMvc.perform(post("/auth/logout")
                        .with(csrf()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.message").value("Logged out successfully"));
    }

    @Test
    @DisplayName("테스트 엔드포인트 - 200 OK 반환")
    void should_return_200_when_test_endpoint_called() throws Exception {
        // When & Then
        mockMvc.perform(get("/auth/test"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.message").value("Auth API is working!"));
    }
}
