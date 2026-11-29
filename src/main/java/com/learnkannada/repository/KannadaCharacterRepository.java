package com.learnkannada.repository;

import com.learnkannada.entity.KannadaCharacter;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface KannadaCharacterRepository extends JpaRepository<KannadaCharacter, Long> {

    long countByGroupId(Long groupId);

    @Query("select c from KannadaCharacter c join fetch c.group g where g.id = :groupId order by c.displayOrder")
    List<KannadaCharacter> findByGroupId(@Param("groupId") Long groupId);

    @Query("select c from KannadaCharacter c join fetch c.group g where g.slug in :slugs order by g.displayOrder, c.displayOrder")
    List<KannadaCharacter> findByGroupSlugs(@Param("slugs") Collection<String> slugs);

    @Query("select c from KannadaCharacter c join fetch c.group where c.id = :id")
    Optional<KannadaCharacter> findWithGroupById(@Param("id") Long id);
}
