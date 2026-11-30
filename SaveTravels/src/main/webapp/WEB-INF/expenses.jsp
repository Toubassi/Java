
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Save Expenses</title>
<script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>

<body class="min-h-screen bg-slate-950 text-slate-100">

    <div class="min-h-screen bg-gradient-to-br from-slate-950 via-indigo-950 to-slate-900 px-5 py-12 sm:px-8">

        <div class="mx-auto max-w-7xl">

            <!-- Header -->
            <div class="mb-10 flex flex-col gap-5 sm:flex-row sm:items-center sm:justify-between">

                <div>
                    <p class="text-sm font-semibold uppercase tracking-[0.3em] text-cyan-400">
                        SaveTravels
                    </p>

                    <h1 class="mt-3 text-4xl font-bold tracking-tight text-white sm:text-5xl">
                        Save Travels
                    </h1>

                    <p class="mt-3 text-sm text-slate-400">
                        Manage and keep track of your expenses.
                    </p>

                    <div class="mt-4 h-1 w-16 rounded-full bg-cyan-400"></div>
                </div>

                <div class="rounded-2xl border border-indigo-400/30 bg-indigo-400/10 px-5 py-4">
                    <p class="text-xs font-semibold uppercase tracking-[0.2em] text-indigo-300">
                        Expense Manager
                    </p>
                    <p class="mt-1 text-lg font-bold text-white">
                        Financial Overview
                    </p>
                </div>

            </div>

            <!-- Expenses Table Card -->
            <div class="mb-10 overflow-hidden rounded-3xl border border-white/10 bg-slate-900/80 shadow-2xl shadow-black/30">

                <div class="flex flex-col gap-3 border-b border-white/10 bg-gradient-to-r from-indigo-600/30 via-blue-500/10 to-cyan-500/20 px-7 py-7 sm:flex-row sm:items-center sm:justify-between sm:px-9">

                    <div>
                        <h2 class="text-2xl font-bold text-white">
                            Your Expenses
                        </h2>
                        <p class="mt-1 text-sm text-slate-400">
                            All your recorded expenses in one place.
                        </p>
                    </div>

                    <div class="inline-flex w-fit items-center rounded-full border border-cyan-400/20 bg-cyan-400/10 px-4 py-2 text-xs font-semibold tracking-wider text-cyan-300">
                        EXPENSE RECORDS
                    </div>

                </div>

                <div class="overflow-x-auto">

                    <table class="w-full min-w-[650px] text-left">

                        <thead class="border-b border-white/10 bg-slate-950/50">
                            <tr>
                                <th class="px-7 py-5 text-xs font-bold uppercase tracking-[0.2em] text-indigo-300">Expense</th>
                                <th class="px-7 py-5 text-xs font-bold uppercase tracking-[0.2em] text-cyan-300">Vendor</th>
                                <th class="px-7 py-5 text-xs font-bold uppercase tracking-[0.2em] text-amber-300">Amount</th>
                                <th class="px-7 py-5 text-xs font-bold uppercase tracking-[0.2em] text-slate-400">Actions</th>
                            </tr>
                        </thead>

                        <tbody class="divide-y divide-white/5">

                            <c:forEach var="expense" items="${expenses}">

                            <tr class="transition hover:bg-indigo-400/5">

                                <td class="px-7 py-5">
                                    <span class="font-semibold text-white">
                                        <c:out value="${expense.expenseName}"/>
                                    </span>
                                </td>

                                <td class="px-7 py-5 text-slate-300">
                                    <c:out value="${expense.vendorName}"/>
                                </td>

                                <td class="px-7 py-5">
                                    <span class="font-bold text-amber-300">
                                        $<c:out value="${expense.amount}"/>
                                    </span>
                                </td>

                                <td class="px-7 py-5">

                                    <div class="flex items-center gap-2">

                                        <a class="rounded-lg border border-indigo-400/30 bg-indigo-400/10 px-3 py-2 text-xs font-semibold text-indigo-300 transition hover:bg-indigo-400 hover:text-white" href="/details/${expense.id}">
                                            Details
                                        </a>

                                        <a class="rounded-lg border border-cyan-400/30 bg-cyan-400/10 px-3 py-2 text-xs font-semibold text-cyan-300 transition hover:bg-cyan-400 hover:text-slate-950" href="/edit/${expense.id}">
                                            Edit
                                        </a>

                                        <form action="/delete/${expense.id}" method="post">
                                            <input type="hidden" name="_method" value="delete">
                                            <button class="rounded-lg border border-rose-400/30 bg-rose-500/10 px-3 py-2 text-xs font-semibold text-rose-300 transition hover:bg-rose-500 hover:text-white" type="submit">
                                                Delete
                                            </button>
                                        </form>

                                    </div>

                                </td>

                            </tr>

                            </c:forEach>

                        </tbody>

                    </table>

                </div>

            </div>

            <!-- Add Expense Card -->
            <div class="overflow-hidden rounded-3xl border border-white/10 bg-slate-900/80 shadow-2xl shadow-black/30">

                <div class="border-b border-white/10 bg-gradient-to-r from-indigo-600/30 via-blue-500/10 to-cyan-500/20 px-8 py-8 sm:px-10">

                    <div class="mb-4 inline-flex rounded-xl bg-cyan-400/10 p-3 text-cyan-300">

                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.7">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
                        </svg>

                    </div>

                    <h2 class="text-2xl font-bold text-white">
                        Add Expense
                    </h2>

                    <p class="mt-2 text-sm text-slate-400">
                        Enter the details below to record a new expense.
                    </p>

                </div>

                <div class="px-8 py-9 sm:px-10">

                    <form:form action="/addexpense" method="post" modelAttribute="expense" cssClass="grid grid-cols-1 gap-6 md:grid-cols-2">

                        <div class="space-y-2">
                            <form:label path="expenseName" cssClass="block text-sm font-semibold text-indigo-200">
                                Expense:
                            </form:label>

                            <form:input path="expenseName" cssClass="w-full rounded-xl border border-indigo-400/20 bg-slate-950/70 px-4 py-3 text-white outline-none transition focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/20"/>

                            <form:errors path="expenseName" cssClass="block text-sm font-medium text-rose-400"/>
                        </div>

                        <div class="space-y-2">
                            <form:label path="vendorName" cssClass="block text-sm font-semibold text-cyan-200">
                                Vendor:
                            </form:label>

                            <form:input path="vendorName" cssClass="w-full rounded-xl border border-indigo-400/20 bg-slate-950/70 px-4 py-3 text-white outline-none transition focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/20"/>

                            <form:errors path="vendorName" cssClass="block text-sm font-medium text-rose-400"/>
                        </div>

                        <div class="space-y-2">
                            <form:label path="amount" cssClass="block text-sm font-semibold text-amber-300">
                                Amount:
                            </form:label>

                            <form:input type="number" path="amount" min="0.01" step="0.01" cssClass="w-full rounded-xl border border-amber-400/20 bg-slate-950/70 px-4 py-3 text-white outline-none transition focus:border-amber-400 focus:ring-2 focus:ring-amber-400/20"/>

                            <form:errors path="amount" cssClass="block text-sm font-medium text-rose-400"/>
                        </div>

                        <div class="space-y-2">
                            <form:label path="description" cssClass="block text-sm font-semibold text-indigo-200">
                                Description:
                            </form:label>

                            <form:textarea path="description" cssClass="min-h-12 w-full rounded-xl border border-indigo-400/20 bg-slate-950/70 px-4 py-3 text-white outline-none transition focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/20"/>

                            <form:errors path="description" cssClass="block text-sm font-medium text-rose-400"/>
                        </div>

                        <div class="pt-2 md:col-span-2">
                            <input type="submit" value="Submit" class="w-full cursor-pointer rounded-xl bg-cyan-500 px-6 py-3.5 text-sm font-bold text-slate-950 shadow-lg shadow-cyan-500/20 transition hover:bg-cyan-400 hover:shadow-cyan-400/30 sm:w-auto sm:min-w-40">
                        </div>

                    </form:form>

                </div>

            </div>

            <!-- Footer -->
            <p class="mt-8 text-center text-xs tracking-wider text-slate-500">
                SAVETRAVELS · EXPENSE MANAGEMENT
            </p>

        </div>

    </div>

</body>

</html>
