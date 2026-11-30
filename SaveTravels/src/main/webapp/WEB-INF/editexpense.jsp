
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Expense</title>
<script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>

<body class="min-h-screen bg-slate-950 text-slate-100">

    <div class="min-h-screen bg-gradient-to-br from-slate-950 via-indigo-950 to-slate-900 px-5 py-12 sm:px-8">

        <div class="mx-auto max-w-3xl">

            <!-- Header -->
            <div class="mb-8 flex items-center justify-between">
                <div>
                    <p class="text-sm font-semibold uppercase tracking-[0.3em] text-cyan-400">
                        SaveTravels
                    </p>
                    <div class="mt-2 h-1 w-12 rounded-full bg-cyan-400"></div>
                </div>

                <div class="rounded-full border border-indigo-400/30 bg-indigo-400/10 px-4 py-2 text-xs font-medium tracking-wider text-indigo-200">
                    EXPENSE MANAGEMENT
                </div>
            </div>

            <!-- Main Card -->
            <div class="overflow-hidden rounded-3xl border border-white/10 bg-slate-900/80 shadow-2xl shadow-black/30">

                <!-- Card Heading -->
                <div class="border-b border-white/10 bg-gradient-to-r from-indigo-600/30 via-blue-500/10 to-cyan-500/20 px-8 py-9 sm:px-10">

                    <div class="mb-4 inline-flex rounded-xl bg-cyan-400/10 p-3 text-cyan-300">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.7">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.77a4.5 4.5 0 01-1.897 1.13l-3.1.886.886-3.1a4.5 4.5 0 011.13-1.897L16.862 4.487z" />
                            <path stroke-linecap="round" stroke-linejoin="round" d="M19.5 7.125L16.875 4.5M19.5 13.5v6A1.5 1.5 0 0118 21H5.25A2.25 2.25 0 013 18.75V6a1.5 1.5 0 011.5-1.5h9" />
                        </svg>
                    </div>

                    <h1 class="text-3xl font-bold tracking-tight text-white sm:text-4xl">
                        Edit Expense
                    </h1>

                    <p class="mt-3 text-sm text-slate-400">
                        Update the information for this expense.
                    </p>
                </div>

                <!-- Form -->
                <div class="px-8 py-9 sm:px-10">

                    <form:form action="/edit/${expense.id}" method="post" modelAttribute="expense" cssClass="space-y-6">

                        <input type="hidden" name="_method" value="put"/>

                        <div class="space-y-2">
                            <form:label path="expenseName" cssClass="block text-sm font-semibold text-indigo-200">
                                Expense:
                            </form:label>

                            <form:input path="expenseName" cssClass="w-full rounded-xl border border-indigo-400/20 bg-slate-950/70 px-4 py-3 text-white outline-none transition placeholder:text-slate-600 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/20"/>

                            <form:errors path="expenseName" cssClass="block text-sm font-medium text-rose-400"/>
                        </div>

                        <div class="space-y-2">
                            <form:label path="vendorName" cssClass="block text-sm font-semibold text-cyan-200">
                                Vendor:
                            </form:label>

                            <form:input path="vendorName" cssClass="w-full rounded-xl border border-indigo-400/20 bg-slate-950/70 px-4 py-3 text-white outline-none transition placeholder:text-slate-600 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/20"/>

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

                            <form:input path="description" cssClass="w-full rounded-xl border border-indigo-400/20 bg-slate-950/70 px-4 py-3 text-white outline-none transition focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/20"/>

                            <form:errors path="description" cssClass="block text-sm font-medium text-rose-400"/>
                        </div>

                        <div class="border-t border-white/10 pt-6">
                            <input type="submit" value="Submit" class="w-full cursor-pointer rounded-xl bg-cyan-500 px-6 py-3.5 text-sm font-bold text-slate-950 shadow-lg shadow-cyan-500/20 transition hover:bg-cyan-400 hover:shadow-cyan-400/30 sm:w-auto sm:min-w-40"/>
                        </div>

                    </form:form>

                </div>

                <!-- Footer Actions -->
                <div class="border-t border-white/10 bg-slate-950/40 px-8 py-6 sm:px-10">
                    <a class="inline-flex items-center gap-2 text-sm font-medium text-slate-400 transition hover:text-cyan-300" href="/">
                        <span>←</span>
                        Go Back
                    </a>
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
