package com.axsosacademy.SaveTravels.Repositories;

import org.springframework.data.repository.CrudRepository;

import com.axsosacademy.SaveTravels.Models.Expense;

public interface ExpenseRepo extends CrudRepository<Expense, Long> {
	
}
