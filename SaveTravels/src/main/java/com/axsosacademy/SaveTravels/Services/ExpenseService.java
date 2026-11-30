package com.axsosacademy.SaveTravels.Services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsosacademy.SaveTravels.Models.Expense;
import com.axsosacademy.SaveTravels.Repositories.ExpenseRepo;

@Service
public class ExpenseService {
	private final ExpenseRepo expenseRepo;
	
	public ExpenseService(ExpenseRepo expenseRepo) {
		this.expenseRepo = expenseRepo;
	}
	
	public List<Expense> allExpenses(){
		return (List<Expense>) expenseRepo.findAll();
		}
	
	public Expense createExpense(Expense expense) {
		return expenseRepo.save(expense);
	}
	
	public Expense findExpense(Long id) {
		Optional<Expense> optionalExpense = expenseRepo.findById(id);
		if (optionalExpense.isPresent()) {
			return optionalExpense.get();
		} else {
			return null;
		}
	}
	
	public void deleteExpense(Long id) {
		Optional<Expense> optionalExpense = expenseRepo.findById(id);
			expenseRepo.deleteById(id);
	}
	
	public Expense updateExpense(
			Long id, 
			Expense expense) {
		return expenseRepo.save(expense);
	}
}
