package com.fresh.ecommerce.service;

import com.fresh.ecommerce.dto.CartItemRequest;
import com.fresh.ecommerce.dto.CartItemResponse;
import com.fresh.ecommerce.dto.CartResponse;
import com.fresh.ecommerce.entity.Cart;
import com.fresh.ecommerce.entity.CartItem;
import com.fresh.ecommerce.entity.User;
import com.fresh.ecommerce.repository.CartItemRepository;
import com.fresh.ecommerce.repository.CartRepository;
import com.fresh.ecommerce.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CartService {

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final UserRepository userRepository;

    @Transactional
    public CartResponse getCart() {
        User user = getCurrentUser();
        Cart cart = cartRepository.findByUser(user)
                .orElseGet(() -> createCart(user));
        
        return mapToCartResponse(cart);
    }

    @Transactional
    public CartResponse addItem(CartItemRequest request) {
        User user = getCurrentUser();
        Cart cart = cartRepository.findByUser(user)
                .orElseGet(() -> createCart(user));

        CartItem existingItem = cartItemRepository
                .findByCartIdAndProductId(cart.getId(), request.getProductId())
                .orElse(null);

        if (existingItem != null) {
            // 기존 항목이 있으면 수량 증가
            existingItem.setQuantity(existingItem.getQuantity() + request.getQuantity());
            cartItemRepository.save(existingItem);
        } else {
            // 새 항목 추가
            CartItem newItem = CartItem.builder()
                    .cart(cart)
                    .productId(request.getProductId())
                    .quantity(request.getQuantity())
                    .build();
            cartItemRepository.save(newItem);
            cart.getItems().add(newItem);
        }

        cartRepository.save(cart);
        return mapToCartResponse(cart);
    }

    @Transactional
    public CartResponse updateItem(Long productId, Integer quantity) {
        User user = getCurrentUser();
        Cart cart = cartRepository.findByUser(user)
                .orElseThrow(() -> new RuntimeException("Cart not found"));

        if (quantity <= 0) {
            return removeItem(productId);
        }

        CartItem item = cartItemRepository
                .findByCartIdAndProductId(cart.getId(), productId)
                .orElseThrow(() -> new RuntimeException("Cart item not found"));

        item.setQuantity(quantity);
        cartItemRepository.save(item);

        return mapToCartResponse(cart);
    }

    @Transactional
    public CartResponse removeItem(Long productId) {
        User user = getCurrentUser();
        Cart cart = cartRepository.findByUser(user)
                .orElseThrow(() -> new RuntimeException("Cart not found"));

        CartItem item = cartItemRepository
                .findByCartIdAndProductId(cart.getId(), productId)
                .orElseThrow(() -> new RuntimeException("Cart item not found"));

        cartItemRepository.delete(item);
        cart.getItems().remove(item);

        return mapToCartResponse(cart);
    }

    @Transactional
    public void clearCart() {
        User user = getCurrentUser();
        cartRepository.findByUser(user)
                .ifPresent(cart -> {
                    cartItemRepository.deleteByCartId(cart.getId());
                    cart.getItems().clear();
                    cartRepository.save(cart);
                });
    }

    @Transactional
    public void clearCartByUser(User user) {
        cartRepository.findByUser(user)
                .ifPresent(cart -> {
                    cartItemRepository.deleteByCartId(cart.getId());
                    cart.getItems().clear();
                    cartRepository.save(cart);
                });
    }

    private Cart createCart(User user) {
        Cart cart = Cart.builder()
                .user(user)
                .build();
        return cartRepository.save(cart);
    }

    private CartResponse mapToCartResponse(Cart cart) {
        List<CartItemResponse> items = cart.getItems().stream()
                .map(item -> CartItemResponse.builder()
                        .id(item.getId())
                        .productId(item.getProductId())
                        .quantity(item.getQuantity())
                        .build())
                .collect(Collectors.toList());

        int totalQuantity = items.stream()
                .mapToInt(CartItemResponse::getQuantity)
                .sum();

        return CartResponse.builder()
                .id(cart.getId())
                .userId(cart.getUser().getId())
                .items(items)
                .totalQuantity(totalQuantity)
                .totalAmount(0L) // 실제로는 상품 정보를 조회해서 계산해야 함
                .build();
    }

    private User getCurrentUser() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || !authentication.isAuthenticated()) {
            throw new RuntimeException("User not authenticated");
        }

        String email = authentication.getName();
        return userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found"));
    }
}

