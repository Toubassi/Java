package com.axsosacademy.productsAndCategories.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.services.CategoryService;
import com.axsosacademy.productsAndCategories.services.ProductService;

import jakarta.validation.Valid;

@Controller
public class CategoryController {
	private final CategoryService categoryService;
	private final ProductService productService;
	
	public CategoryController(CategoryService categoryService, ProductService productService) {
		this.categoryService = categoryService;
		this.productService = productService;
	}
	
	@GetMapping("/category")
	public String home2(Model model, @ModelAttribute("category") Category category) {
		model.addAttribute("categories", categoryService.allCategories());
		return "home.jsp";
	}
	
	@GetMapping("/addcategory")
	public String addCategory(Model model, @ModelAttribute("category") Category category) {
		return "category.jsp";
	}
	
	@PostMapping("/addcategory")
	public String createCategory(
			@Valid @ModelAttribute("category") Category category,
			BindingResult result, 
			Model model) {
		if(result.hasErrors()) {
			return "category.jsp";
		} else {
			model.addAttribute("categories", categoryService.createCategory(category));
			return "redirect:/";
		}
	}
	
	@GetMapping("category/show/{id}")
	public String showCategory(Model model, @PathVariable("id") Long id) {
		
			Category category = categoryService.findCategory(id);
			model.addAttribute("category", category);
			model.addAttribute("products", categoryService.productssNotConnected(category));
		return "categorydetails.jsp";
	}
	
	@PostMapping("/category/add/{categoryId}")
	public String addProduct(Model model, 
			@PathVariable("categoryId") Long categoryId, 
			@RequestParam("productId") Long productId) {
		Category category = categoryService.addCategory2Product(categoryId, productId);
		model.addAttribute("category", category);
		model.addAttribute("product", categoryService.productssNotConnected(category));
		return "categorydetails.jsp";
	}
}
