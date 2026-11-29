package com.learnkannada.repository;

import com.learnkannada.entity.ScriptGroup;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ScriptGroupRepository extends JpaRepository<ScriptGroup, Long> {
    List<ScriptGroup> findAllByOrderByDisplayOrderAsc();
    Optional<ScriptGroup> findBySlug(String slug);
}
