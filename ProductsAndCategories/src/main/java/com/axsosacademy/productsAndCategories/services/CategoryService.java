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
public class CategoryService {
	private final CategoriesRepository categoriesRepo;
	private final ProductRepository productRepo;
	
	public CategoryService(CategoriesRepository categoriesRepo, ProductRepository productRepo) {
		this.categoriesRepo = categoriesRepo;
		this.productRepo = productRepo;
	}
	
	public Category createCategory(Category category) {
		return categoriesRepo.save(category);
	}
	
	public List<Category> allCategories(){
		return (List<Category>) categoriesRepo.findAll();
	}
	
	public Category findCategory(Long id) {
		Optional<Category> optionalCategory = categoriesRepo.findById(id);
		if(optionalCategory.isPresent()) {
			return optionalCategory.get();
		} else {
			return null;
		}
	}
	
	public Category addCategory2Product(Long categoryId, Long productID) {
		Category category = categoriesRepo.findById(categoryId).orElse(null);
		Product product = productRepo.findById(productID).orElse(null);
		if (product == null || category == null) {
			return null;
		} else {
			category.getProducts().add(product);
			return category;
		}
	}
	
	public List<Product> productssNotConnected(Category category){
		List<Product> allProducts = (List<Product>) productRepo.findAll();
		List<Product> availableProducts = new ArrayList<>();
		
		for (Product product : allProducts) {
			boolean alreadyConnected = false;
			
			for(Product connectedProduct : category.getProducts()) {
				if(product.getId().equals(connectedProduct.getId())) {
					alreadyConnected = true;
					break;
				}
			}
		if (!alreadyConnected) {
			availableProducts.add(product);
			}
		}
		return availableProducts;
	}
}
