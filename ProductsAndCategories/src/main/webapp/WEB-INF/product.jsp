<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">
    <div class="max-w-3xl mx-auto px-6 py-12">
        <!-- Header -->
        <div class="bg-white rounded-2xl shadow-md p-8 mb-8">
            <h1 class="text-4xl font-extrabold text-gray-800 mb-3">
                New Product
            </h1>
            <p class="text-gray-500 text-lg">
                Add a new product to your collection.
            </p>
        </div>
        <!-- Form Container -->
        <div class="bg-white rounded-2xl shadow-lg p-8">
            <a href="/"
               class="inline-block text-blue-600 font-semibold hover:text-blue-800 hover:underline mb-8 transition duration-300">
                ← Go home
            </a>
            <form:form action="/addproduct" method="post" modelAttribute="product">
                <div class="mb-6">
                    <form:label path="name"
                        class="block text-gray-700 font-semibold mb-2">
                        Name:
                    </form:label>
                    <form:errors path="name"
                        class="block text-red-500 text-sm mb-2"/>
                    <form:input path="name" type="text"
                        class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition duration-200"/>
                </div>
                <div class="mb-6">
                    <form:label path="description"
                        class="block text-gray-700 font-semibold mb-2">
                        Description:
                    </form:label>
                    <form:errors path="description"
                        class="block text-red-500 text-sm mb-2"/>
                    <form:input path="description" type="text"
                        class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition duration-200"/>
                </div>
                <div class="mb-8">
                    <form:label path="price"
                        class="block text-gray-700 font-semibold mb-2">
                        price:
                    </form:label>
                    <form:errors path="price"
                        class="block text-red-500 text-sm mb-2"/>
                    <form:input path="price" type="number" min="0.01" step="0.01"
                        class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition duration-200"/>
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
