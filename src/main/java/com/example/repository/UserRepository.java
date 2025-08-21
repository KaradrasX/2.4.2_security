package com.example.repository;

import com.example.model.User;
import java.util.List;

public interface UserRepository {
    void save(User user);
    void update(User user);
    void delete(Long id);
    User findById(Long id);
    List<User> findAll();
    User findByUsername(String username);
}

