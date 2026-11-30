package com.axsosacademy.SaveTravels.Models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

@Entity
@Table(name="save_travels")
public class Expense {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;
	
	@NotBlank
	@Size(max=200)
	private String expenseName;
	
	@NotBlank
	@Size(max=200)	
	private String vendorName;
	
	@NotNull
	@DecimalMin(value="0.01")
	private Double amount;
	
	@NotBlank
	@Size(min=5, max=200)
	@Column(columnDefinition="TEXT")
	private String description;
	
	public Expense() {
		
	}
	
	public Expense(
			String expenseName, 
			String vendorName, 
			double amount
			) {
		this.expenseName = expenseName;
		this.vendorName = vendorName;
		this.amount = amount;
	}
	
	// getters and setters
	

	public String getExpenseName() {
		return expenseName;
	}

	public void setExpenseName(String expenseName) {
		this.expenseName = expenseName;
	}

	public String getVendorName() {
		return vendorName;
	}

	public void setVendorName(String vendorName) {
		this.vendorName = vendorName;
	}

	public Double getAmount() {
		return amount;
	}

	public void setAmount(Double amount) {
		this.amount = amount;
	}


	public Long getId() {
		return id;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public void setId(Long id) {
		this.id = id;
	}
	

}
