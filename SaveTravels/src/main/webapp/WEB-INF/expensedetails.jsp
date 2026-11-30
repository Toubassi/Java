<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Expense Details</title>
<script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>

<body class="min-h-screen bg-slate-950 text-slate-100">

    <div class="min-h-screen bg-gradient-to-br from-slate-950 via-indigo-950 to-slate-900 px-5 py-12 sm:px-8">

        <div class="mx-auto max-w-3xl">

            <!-- Top decoration -->
            <div class="mb-8 flex items-center justify-between">
                <div>
                    <p class="text-sm font-semibold uppercase tracking-[0.3em] text-cyan-400">
                        SaveTravels
                    </p>
                    <div class="mt-2 h-1 w-12 rounded-full bg-cyan-400"></div>
                </div>

                <div class="rounded-full border border-indigo-400/30 bg-indigo-400/10 px-4 py-2 text-xs font-medium tracking-wider text-indigo-200">
                    EXPENSE DETAILS
                </div>
            </div>

            <!-- Main card -->
            <div class="overflow-hidden rounded-3xl border border-white/10 bg-slate-900/80 shadow-2xl shadow-black/30">

                <!-- Card heading -->
                <div class="border-b border-white/10 bg-gradient-to-r from-indigo-600/30 via-blue-500/10 to-cyan-500/20 px-8 py-9 sm:px-10">

                    <div class="mb-4 inline-flex rounded-xl bg-cyan-400/10 p-3 text-cyan-300">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.7">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8V6m0 2v8m0 0v2m0-2c-1.657 0-3-.895-3-2m6 0c0 1.105-1.343 2-3 2m9-4a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>

                    <h1 class="text-3xl font-bold tracking-tight text-white sm:text-4xl">
                        Details about the item: ${expense.expenseName}
                    </h1>

                    <p class="mt-3 text-sm text-slate-400">
                        Review your expense information below.
                    </p>
                </div>

                <!-- Expense information -->
                <div class="space-y-5 px-8 py-9 sm:px-10">

                    <div class="rounded-2xl border border-indigo-400/20 bg-indigo-400/5 p-6 transition hover:border-indigo-400/40">
                        <p class="mb-2 text-xs font-semibold uppercase tracking-[0.2em] text-indigo-300">
                            Expense
                        </p>
                        <p class="text-xl font-semibold text-white">
                            <c:out value="${expense.expenseName}"></c:out>
                        </p>
                    </div>

                    <div class="rounded-2xl border border-cyan-400/20 bg-cyan-400/5 p-6 transition hover:border-cyan-400/40">
                        <p class="mb-2 text-xs font-semibold uppercase tracking-[0.2em] text-cyan-300">
                            Vendor
                        </p>
                        <p class="text-xl font-semibold text-white">
                            <c:out value="${expense.vendorName}"></c:out>
                        </p>
                    </div>

                    <div class="rounded-2xl border border-amber-400/20 bg-amber-400/5 p-6 transition hover:border-amber-400/40">
                        <p class="mb-2 text-xs font-semibold uppercase tracking-[0.2em] text-amber-300">
                            Amount
                        </p>
                        <p class="text-3xl font-bold tracking-tight text-amber-300">
                            $<c:out value="${expense.amount}"></c:out>
                        </p>
                    </div>

                </div>

                <!-- Actions -->
                <div class="border-t border-white/10 bg-slate-950/40 px-8 py-7 sm:px-10">

                    <div class="flex flex-col gap-3 sm:flex-row">

                        <p class="flex-1">
                            <a class="flex w-full items-center justify-center rounded-xl bg-cyan-500 px-6 py-3.5 text-sm font-bold text-slate-950 shadow-lg shadow-cyan-500/20 transition hover:bg-cyan-400 hover:shadow-cyan-400/30" href="/edit/${expense.id}">edit</a>
                        </p>

                        <p class="flex-1">
                            <form action="/delete/${expense.id}" method="post">
                                <input type="hidden" name="_method" value="delete">
                                <button class="w-full rounded-xl border border-rose-400/30 bg-rose-500/10 px-6 py-3.5 text-sm font-bold text-rose-300 transition hover:border-rose-400 hover:bg-rose-500 hover:text-white" type="submit">Delete</button>
                            </form>
                        </p>

                    </div>

                    <div class="mt-6 text-center">
                        <a class="inline-flex items-center gap-2 text-sm font-medium text-slate-400 transition hover:text-cyan-300" href="/">
                            <span>←</span>
                            Go Back
                        </a>
                    </div>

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
