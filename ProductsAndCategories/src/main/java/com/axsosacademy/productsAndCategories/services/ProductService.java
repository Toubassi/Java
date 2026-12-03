package com.axsosacademy.productsAndCategories.services;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;
import com.axsosacademy.productsAndCategories.repositories.CategoriesRepository;
import com.axsosacademy.productsAndCategories.repositories.ProductRepository;

@Service
public class ProductService {
	private final ProductRepository productRepo;
	private final CategoriesRepository categoryRepo;
	
	public ProductService(ProductRepository productRepo, 
			CategoriesRepository categoryRepo) {
		this.productRepo = productRepo;
		this.categoryRepo = categoryRepo;
	}
	
	public Product createProduct(Product product) {
		return productRepo.save(product);
	}
	
	public List<Product> allProducts(){
		return (List<Product>) productRepo.findAll();
	}
	
	public Product findProduct(Long id) {
		Optional<Product> optionalProduct = productRepo.findById(id);
		if(optionalProduct.isPresent()) {
			return optionalProduct.get();
		} else {
			return null;
		}
	}
	
	public Product addProduct2Category(Long productId, Long categoryId) {
		Product product = productRepo.findById(productId).orElse(null);
		Category category = categoryRepo.findById(categoryId).orElse(null);
		if (product == null || category == null) {
			return null;
		} else {
			
		product.getCategory().add(category);
		productRepo.save(product);
		return product;
		}	
	}
	
	public List<Category> categoriesNotConnected(Product product){
		List<Category> allCategories = (List<Category>) categoryRepo.findAll();
		List<Category> availableCategories = new ArrayList<>();
		
		for (Category category : allCategories) {
			boolean alreadyConnected = false;
			
			for(Category connectedCategory : product.getCategory()) {
				if(category.getId().equals(connectedCategory.getId())) {
					alreadyConnected = true;
					break;
				}
			}
		if (!alreadyConnected) {
			availableCategories.add(category);
			}
		}
		return availableCategories;
	}
	
}
	
	


