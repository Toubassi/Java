package com.axsosacademy.productsAndCategories.repositories;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.axsosacademy.productsAndCategories.models.Category;

@Repository
public interface CategoriesRepository extends CrudRepository<Category, Long> {
	
}
