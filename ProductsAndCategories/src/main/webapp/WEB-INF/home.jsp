<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<%@ page isErrorPage="true" %>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Home Page</title>

<script src="https://cdn.tailwindcss.com"></script>

</head>

<body class="bg-gray-100 min-h-screen">

    <div class="max-w-6xl mx-auto px-6 py-12">

        <!-- Header -->
        <div class="bg-white rounded-2xl shadow-md p-8 mb-8">

            <h1 class="text-4xl font-extrabold text-gray-800 mb-3">
                Home Page
            </h1>

            <p class="text-gray-500 text-lg">
                Manage your products and categories in one place.
            </p>

        </div>


        <!-- Action Buttons -->
        <div class="flex flex-wrap gap-4 mb-8">

            <a href="/addproduct"
               class="bg-blue-600 hover:bg-blue-700 text-white font-semibold px-6 py-3 rounded-xl shadow-md transition duration-300">
                + New Product
            </a>

            <a href="/addcategory"
               class="bg-purple-600 hover:bg-purple-700 text-white font-semibold px-6 py-3 rounded-xl shadow-md transition duration-300">
                + New Category
            </a>

        </div>


        <!-- Table Container -->
        <div class="bg-white rounded-2xl shadow-lg overflow-hidden">

            <div class="p-6 border-b border-gray-200">

                <h2 class="text-2xl font-bold text-gray-800">
                    Products & Categories
                </h2>

                <p class="text-gray-500 mt-1">
                    Browse your existing products and categories.
                </p>

            </div>


    

<div class="bg-white rounded-2xl shadow-lg overflow-hidden">

    <table class="w-full table-fixed text-left">

        <thead class="bg-gray-800 text-white">

            <tr>
                <th class="w-1/2 px-6 py-5 text-lg font-bold border-r border-gray-600">
                    Products
                </th>

                <th class="w-1/2 px-6 py-5 text-lg font-bold">
                    Categories
                </th>
            </tr>

        </thead>

        <tbody>

            <tr>

                <!-- Products Column -->
                <td class="w-1/2 px-6 py-4 align-top border-r border-gray-200">

                    <c:forEach var="product" items="${products}">

                        <div class="py-3 border-b border-gray-100 hover:bg-blue-50 px-3 rounded-lg">

                            <a href="/product/show/${product.id}"
                               class="text-blue-600 font-semibold hover:underline">

                                <c:out value="${product.name}"/>

                            </a>

                        </div>

                    </c:forEach>

                </td>


                <!-- Categories Column -->
                <td class="w-1/2 px-6 py-4 align-top">

                    <c:forEach var="category" items="${categories}">

                        <div class="py-3 border-b border-gray-100 hover:bg-purple-50 px-3 rounded-lg">

                            <a href="/category/show/${category.id}"
                               class="text-purple-600 font-semibold hover:underline">

                                <c:out value="${category.name}"/>

                            </a>

                        </div>

                    </c:forEach>

                </td>

            </tr>

        </tbody>

    </table>

</div>



        </div>


        <!-- Footer -->
        <div class="text-center mt-8 text-gray-400 text-sm">

            Product Management Dashboard

        </div>

    </div>

</body>

</html>