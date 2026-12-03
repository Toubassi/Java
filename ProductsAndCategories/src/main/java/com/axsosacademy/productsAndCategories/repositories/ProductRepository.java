package com.axsosacademy.productsAndCategories.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.axsosacademy.productsAndCategories.models.Product;

public interface ProductRepository extends CrudRepository<Product, Long>{
	
}
