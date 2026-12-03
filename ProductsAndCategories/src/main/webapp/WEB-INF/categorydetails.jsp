<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Category Details</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">
    <div class="max-w-4xl mx-auto px-6 py-12">
        <!-- Header -->
        <div class="bg-white rounded-2xl shadow-md p-8 mb-8">
            <h1 class="text-4xl font-extrabold text-gray-800 mb-3">
                Details about: ${category.name}
            </h1>
            <a href="/"
               class="inline-block text-blue-600 font-semibold hover:text-blue-800 hover:underline transition duration-300">
                ← Home
            </a>
        </div>
        <!-- Category Information -->
        <div class="bg-white rounded-2xl shadow-lg p-8 mb-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-6">
                Category Information
            </h2>
            <div class="bg-gray-50 rounded-xl p-5 border border-gray-200">
                <p class="text-sm font-bold text-gray-500 uppercase mb-2">
                    Category Name
                </p>
                <p class="text-lg text-gray-800 font-semibold">
                    <c:out value="${category.name}"/>
                </p>
            </div>
        </div>
        <!-- Products List -->
        <div class="bg-white rounded-2xl shadow-lg p-8 mb-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-4">
                Products in this Category
            </h2>
            <p class="text-gray-500 mb-5">
                You can find in this category in the following products:
            </p>
            <ul class="space-y-3">
                <c:forEach var="product" items="${category.products}">
                    <li class="bg-blue-50 border border-blue-100 rounded-xl px-5 py-4 flex justify-between items-center">
                        <span class="text-blue-700 font-semibold">
                            <c:out value="${product.name}"/>
                        </span>
                        <span class="text-green-600 font-bold">
                            <c:out value="${product.price}"/>
                        </span>
                    </li>
                </c:forEach>
            </ul>
        </div>
        <!-- Add Product Form -->
        <div class="bg-white rounded-2xl shadow-lg p-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-3">
                Add Product
            </h2>
            <p class="text-gray-500 mb-6">
                Add a product to this category.
            </p>
            <form:form action="/category/add/${category.id}" method="post" modelAttribute="category">
                <div class="mb-6">
                    <label class="block text-gray-700 font-semibold mb-2">
                        Select Product
                    </label>
                    <select name="productId"
                        class="w-full px-4 py-3 border border-gray-300 rounded-xl bg-white focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition duration-200">
                        <option value="Select Product">Select Product</option>
                        <c:forEach var="product" items="${products}">
                            <option value="${product.id}">
                                <c:out value="${product.name}"/>
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="flex justify-end">
                    <input type="submit" value="Submit"
                        class="bg-blue-600 hover:bg-blue-700 text-white font-bold px-8 py-3 rounded-xl shadow-md cursor-pointer transition duration-300"/>
                </div>
            </form:form>
        </div>
    </div>
</body>
</html>