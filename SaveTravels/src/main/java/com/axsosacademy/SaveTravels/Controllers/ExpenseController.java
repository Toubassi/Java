package com.axsosacademy.SaveTravels.Controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.axsosacademy.SaveTravels.Models.Expense;
import com.axsosacademy.SaveTravels.Services.ExpenseService;

import jakarta.validation.Valid;

@Controller
public class ExpenseController {
	
	private final ExpenseService expenseService;
	
	public ExpenseController(ExpenseService expenseService) {
		this.expenseService = expenseService;
	}
	
	@GetMapping("/")
	public String expenses(Model model, 
			@ModelAttribute("expense") Expense expense) {
		model.addAttribute("expenses", expenseService.allExpenses());
		return "expenses.jsp";
	}
	
	@PostMapping("/addexpense")
	public String addExpense(Model model,
			@Valid @ModelAttribute("expense") Expense expense,
			BindingResult result) {
		if(result.hasErrors()) {
			model.addAttribute("expenses", expenseService.allExpenses());
			return "expenses.jsp";
		} else {			
		expenseService.createExpense(expense);
		return "redirect:/";
		}
	}
	
	@GetMapping("/edit/{id}")
	public String editExpense(
			Model model,
			@PathVariable("id") Long id) {
		Expense expense = expenseService.findExpense(id);
		model.addAttribute("expense", expense);
		return "editexpense.jsp";
	}
	
	@PutMapping("/edit/{id}")
	public String updateExpense(
			@PathVariable("id") Long id,
			@Valid @ModelAttribute("expense") Expense expense,
			BindingResult result
			) {
		if (result.hasErrors()) {
			return "editexpense.jsp";
		} else {
			expenseService.updateExpense(id, expense);
			return "redirect:/";
		}	
	}
	
	@DeleteMapping("/delete/{id}")
	public String deleteExpense(@PathVariable("id") Long id) {
		expenseService.deleteExpense(id);
		return "redirect:/";
	}
	
	@GetMapping("/details/{id}")
	public String expenseDetails(Model model, @PathVariable("id") Long id) {
		Expense expense = expenseService.findExpense(id);
		model.addAttribute("expense", expenseService.findExpense(id));
		model.addAttribute("expense", expense);
		return "expensedetails.jsp";
	}
	
}
