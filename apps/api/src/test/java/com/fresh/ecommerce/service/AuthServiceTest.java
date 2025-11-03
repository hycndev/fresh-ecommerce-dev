package com.fresh.ecommerce.service;

import com.fresh.ecommerce.dto.AuthRequest;
import com.fresh.ecommerce.dto.AuthResponse;
import com.fresh.ecommerce.dto.RegisterRequest;
import com.fresh.ecommerce.entity.User;
import com.fresh.ecommerce.repository.UserRepository;
import com.fresh.ecommerce.security.JwtUtil;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@DisplayName("AuthService 테스트")
class AuthServiceTest {

    @Mock
    private UserRepository userRepository;

    @Mock
    private PasswordEncoder passwordEncoder;

    @Mock
    private JwtUtil jwtUtil;

    @Mock
    private AuthenticationManager authenticationManager;

    @InjectMocks
    private AuthService authService;

    private RegisterRequest validRegisterRequest;
    private AuthRequest validAuthRequest;
    private User mockUser;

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

        mockUser = User.builder()
                .id(1L)
                .name("테스트유저")
                .email("test@example.com")
                .password("encodedPassword")
                .phone("010-1234-5678")
                .role(User.UserRole.CUSTOMER)
                .status(User.UserStatus.ACTIVE)
                .build();
    }

    @Test
    @DisplayName("회원가입 - 정상 요청 시 토큰과 사용자 정보 반환")
    void should_return_auth_response_when_register_with_valid_request() {
        // Given
        when(userRepository.existsByEmail(anyString())).thenReturn(false);
        when(passwordEncoder.encode(anyString())).thenReturn("encodedPassword");
        when(userRepository.save(any(User.class))).thenReturn(mockUser);
        when(jwtUtil.generateToken(anyString())).thenReturn("access.token");
        when(jwtUtil.generateRefreshToken(anyString())).thenReturn("refresh.token");

        // When
        AuthResponse response = authService.register(validRegisterRequest);

        // Then
        assertThat(response).isNotNull();
        assertThat(response.getAccessToken()).isEqualTo("access.token");
        assertThat(response.getRefreshToken()).isEqualTo("refresh.token");
        assertThat(response.getUser()).isNotNull();
        assertThat(response.getUser().getEmail()).isEqualTo("test@example.com");
        assertThat(response.getUser().getName()).isEqualTo("테스트유저");

        verify(userRepository).existsByEmail("test@example.com");
        verify(passwordEncoder).encode("Password123!");
        verify(userRepository).save(any(User.class));
        verify(jwtUtil).generateToken("test@example.com");
        verify(jwtUtil).generateRefreshToken("test@example.com");
    }

    @Test
    @DisplayName("회원가입 - 이미 존재하는 이메일로 요청 시 예외 발생")
    void should_throw_exception_when_register_with_existing_email() {
        // Given
        when(userRepository.existsByEmail(anyString())).thenReturn(true);

        // When & Then
        assertThatThrownBy(() -> authService.register(validRegisterRequest))
                .isInstanceOf(RuntimeException.class)
                .hasMessageContaining("Email already exists");

        verify(userRepository).existsByEmail("test@example.com");
        verify(userRepository, never()).save(any(User.class));
    }

    @Test
    @DisplayName("회원가입 - 사용자 저장 후 CUSTOMER 역할 부여")
    void should_assign_customer_role_when_register() {
        // Given
        when(userRepository.existsByEmail(anyString())).thenReturn(false);
        when(passwordEncoder.encode(anyString())).thenReturn("encodedPassword");
        when(userRepository.save(any(User.class))).thenReturn(mockUser);
        when(jwtUtil.generateToken(anyString())).thenReturn("access.token");
        when(jwtUtil.generateRefreshToken(anyString())).thenReturn("refresh.token");

        // When
        AuthResponse response = authService.register(validRegisterRequest);

        // Then
        assertThat(response.getUser().getRole()).isEqualTo("CUSTOMER");
        verify(userRepository).save(argThat(user ->
            user.getRole() == User.UserRole.CUSTOMER &&
            user.getStatus() == User.UserStatus.ACTIVE
        ));
    }

    @Test
    @DisplayName("로그인 - 정상 요청 시 토큰과 사용자 정보 반환")
    void should_return_auth_response_when_login_with_valid_credentials() {
        // Given
        when(authenticationManager.authenticate(any(UsernamePasswordAuthenticationToken.class)))
                .thenReturn(null);
        when(userRepository.findByEmail(anyString())).thenReturn(Optional.of(mockUser));
        when(jwtUtil.generateToken(anyString())).thenReturn("access.token");
        when(jwtUtil.generateRefreshToken(anyString())).thenReturn("refresh.token");

        // When
        AuthResponse response = authService.login(validAuthRequest);

        // Then
        assertThat(response).isNotNull();
        assertThat(response.getAccessToken()).isEqualTo("access.token");
        assertThat(response.getRefreshToken()).isEqualTo("refresh.token");
        assertThat(response.getUser()).isNotNull();
        assertThat(response.getUser().getEmail()).isEqualTo("test@example.com");

        verify(authenticationManager).authenticate(any(UsernamePasswordAuthenticationToken.class));
        verify(userRepository).findByEmail("test@example.com");
        verify(jwtUtil).generateToken("test@example.com");
        verify(jwtUtil).generateRefreshToken("test@example.com");
    }

    @Test
    @DisplayName("로그인 - 잘못된 비밀번호로 요청 시 예외 발생")
    void should_throw_exception_when_login_with_wrong_password() {
        // Given
        when(authenticationManager.authenticate(any(UsernamePasswordAuthenticationToken.class)))
                .thenThrow(new BadCredentialsException("Bad credentials"));

        // When & Then
        assertThatThrownBy(() -> authService.login(validAuthRequest))
                .isInstanceOf(BadCredentialsException.class)
                .hasMessageContaining("Bad credentials");

        verify(authenticationManager).authenticate(any(UsernamePasswordAuthenticationToken.class));
        verify(userRepository, never()).findByEmail(anyString());
    }

    @Test
    @DisplayName("로그인 - 존재하지 않는 사용자로 요청 시 예외 발생")
    void should_throw_exception_when_login_with_nonexistent_user() {
        // Given
        when(authenticationManager.authenticate(any(UsernamePasswordAuthenticationToken.class)))
                .thenReturn(null);
        when(userRepository.findByEmail(anyString())).thenReturn(Optional.empty());

        // When & Then
        assertThatThrownBy(() -> authService.login(validAuthRequest))
                .isInstanceOf(RuntimeException.class)
                .hasMessageContaining("User not found");

        verify(authenticationManager).authenticate(any(UsernamePasswordAuthenticationToken.class));
        verify(userRepository).findByEmail("test@example.com");
    }

    @Test
    @DisplayName("토큰 갱신 - 유효한 refresh token으로 새 access token 발급")
    void should_return_new_access_token_when_refresh_with_valid_token() {
        // Given
        String refreshToken = "valid.refresh.token";
        when(jwtUtil.extractUsername(refreshToken)).thenReturn("test@example.com");
        when(userRepository.findByEmail(anyString())).thenReturn(Optional.of(mockUser));
        when(jwtUtil.generateToken(anyString())).thenReturn("new.access.token");

        // When
        AuthResponse response = authService.refreshToken(refreshToken);

        // Then
        assertThat(response).isNotNull();
        assertThat(response.getAccessToken()).isEqualTo("new.access.token");
        assertThat(response.getRefreshToken()).isEqualTo(refreshToken);
        assertThat(response.getUser()).isNotNull();
        assertThat(response.getUser().getEmail()).isEqualTo("test@example.com");

        verify(jwtUtil).extractUsername(refreshToken);
        verify(userRepository).findByEmail("test@example.com");
        verify(jwtUtil).generateToken("test@example.com");
    }

    @Test
    @DisplayName("토큰 갱신 - 존재하지 않는 사용자의 refresh token으로 예외 발생")
    void should_throw_exception_when_refresh_with_nonexistent_user() {
        // Given
        String refreshToken = "valid.refresh.token";
        when(jwtUtil.extractUsername(refreshToken)).thenReturn("nonexistent@example.com");
        when(userRepository.findByEmail(anyString())).thenReturn(Optional.empty());

        // When & Then
        assertThatThrownBy(() -> authService.refreshToken(refreshToken))
                .isInstanceOf(RuntimeException.class)
                .hasMessageContaining("User not found");

        verify(jwtUtil).extractUsername(refreshToken);
        verify(userRepository).findByEmail("nonexistent@example.com");
    }

    @Test
    @DisplayName("토큰 갱신 - refresh token이 null일 때 예외 발생")
    void should_throw_exception_when_refresh_token_is_null() {
        // Given
        when(jwtUtil.extractUsername(null))
                .thenThrow(new IllegalArgumentException("Token cannot be null"));

        // When & Then
        assertThatThrownBy(() -> authService.refreshToken(null))
                .isInstanceOf(IllegalArgumentException.class);

        verify(jwtUtil).extractUsername(null);
    }

    @Test
    @DisplayName("회원가입 - 비밀번호 암호화 확인")
    void should_encode_password_when_register() {
        // Given
        when(userRepository.existsByEmail(anyString())).thenReturn(false);
        when(passwordEncoder.encode(anyString())).thenReturn("encodedPassword123");
        when(userRepository.save(any(User.class))).thenReturn(mockUser);
        when(jwtUtil.generateToken(anyString())).thenReturn("access.token");
        when(jwtUtil.generateRefreshToken(anyString())).thenReturn("refresh.token");

        // When
        authService.register(validRegisterRequest);

        // Then
        verify(passwordEncoder).encode("Password123!");
        verify(userRepository).save(argThat(user ->
            user.getPassword().equals("encodedPassword123")
        ));
    }

    @Test
    @DisplayName("로그인 - 인증 성공 후 토큰 생성 확인")
    void should_generate_tokens_after_successful_authentication() {
        // Given
        when(authenticationManager.authenticate(any(UsernamePasswordAuthenticationToken.class)))
                .thenReturn(null);
        when(userRepository.findByEmail(anyString())).thenReturn(Optional.of(mockUser));
        when(jwtUtil.generateToken("test@example.com")).thenReturn("generated.access.token");
        when(jwtUtil.generateRefreshToken("test@example.com")).thenReturn("generated.refresh.token");

        // When
        AuthResponse response = authService.login(validAuthRequest);

        // Then
        assertThat(response.getAccessToken()).isEqualTo("generated.access.token");
        assertThat(response.getRefreshToken()).isEqualTo("generated.refresh.token");
        verify(jwtUtil).generateToken("test@example.com");
        verify(jwtUtil).generateRefreshToken("test@example.com");
    }

    @Test
    @DisplayName("회원가입 - 사용자 정보 매핑 확인")
    void should_map_user_info_correctly_when_register() {
        // Given
        when(userRepository.existsByEmail(anyString())).thenReturn(false);
        when(passwordEncoder.encode(anyString())).thenReturn("encodedPassword");
        when(userRepository.save(any(User.class))).thenReturn(mockUser);
        when(jwtUtil.generateToken(anyString())).thenReturn("access.token");
        when(jwtUtil.generateRefreshToken(anyString())).thenReturn("refresh.token");

        // When
        AuthResponse response = authService.register(validRegisterRequest);

        // Then
        AuthResponse.UserResponse userResponse = response.getUser();
        assertThat(userResponse.getId()).isEqualTo(1L);
        assertThat(userResponse.getEmail()).isEqualTo("test@example.com");
        assertThat(userResponse.getName()).isEqualTo("테스트유저");
        assertThat(userResponse.getPhone()).isEqualTo("010-1234-5678");
        assertThat(userResponse.getRole()).isEqualTo("CUSTOMER");
    }
}
