<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Details</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">
    <div class="max-w-4xl mx-auto px-6 py-12">
        <!-- Header -->
        <div class="bg-white rounded-2xl shadow-md p-8 mb-8">
            <h1 class="text-4xl font-extrabold text-gray-800 mb-3">
                Details about: ${product.name}
            </h1>
            <a href="/"
               class="inline-block text-blue-600 font-semibold hover:text-blue-800 hover:underline transition duration-300">
                ← Home
            </a>
        </div>
        <!-- Product Details -->
        <div class="bg-white rounded-2xl shadow-lg p-8 mb-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-6">
                Product Information
            </h2>
            <div class="space-y-5">
                <div class="bg-gray-50 rounded-xl p-5 border border-gray-200">
                    <p class="text-sm font-bold text-gray-500 uppercase mb-2">
                        Product Name
                    </p>
                    <p class="text-lg text-gray-800 font-semibold">
                        <c:out value="${product.name}"/>
                    </p>
                </div>

                <div class="bg-gray-50 rounded-xl p-5 border border-gray-200">
                    <p class="text-sm font-bold text-gray-500 uppercase mb-2">
                        Price
                    </p>
                    <p class="text-lg text-green-600 font-bold">
                        <c:out value="${product.price}"/>
                    </p>
                </div>

                <div class="bg-gray-50 rounded-xl p-5 border border-gray-200">
                    <p class="text-sm font-bold text-gray-500 uppercase mb-2">
                        Description
                    </p>
                    <p class="text-gray-700">
                        <c:out value="${product.description}"/>
                    </p>
                </div>
            </div>
        </div>

        <!-- Categories -->
        <div class="bg-white rounded-2xl shadow-lg p-8 mb-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-4">
                Product Categories
            </h2>
            <p class="text-gray-500 mb-5">
                You can find this product in the following categories:
            </p>
            <ul class="space-y-3">
                <c:forEach var="category" items="${product.category}">
                    <li class="bg-purple-50 border border-purple-100 rounded-xl px-5 py-3 text-purple-700 font-semibold">
                        <c:out value="${category.name}"/>
                    </li>
                </c:forEach>
            </ul>
        </div>
        <!-- Add Category Form -->
        <div class="bg-white rounded-2xl shadow-lg p-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-3">
                Add Category
            </h2>
            <p class="text-gray-500 mb-6">
                Connect this product to another category.
            </p>
            <form:form action="/product/add/${product.id}" method="post" modelAttribute="product">
                <div class="mb-6">
                    <label class="block text-gray-700 font-semibold mb-2">
                        Select Category
                    </label>
                    <select name="categoryId"
                        class="w-full px-4 py-3 border border-gray-300 rounded-xl bg-white focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition duration-200">
                        <option value="Select Category">Select Category</option>
                        <c:forEach var="category" items="${categories}">
                            <option value="${category.id}">
                                <c:out value="${category.name}"/>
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