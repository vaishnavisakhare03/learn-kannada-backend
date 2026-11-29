package com.learnkannada.repository;

import com.learnkannada.entity.ExampleWord;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ExampleWordRepository extends JpaRepository<ExampleWord, Long> {
    List<ExampleWord> findByCharacterIdOrderById(Long characterId);
}
