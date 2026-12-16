<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard | Task Management System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">
</head>

<body class="bg-light d-flex flex-column min-vh-100">

    <%@ include file="/WEB-INF/views/common/navbar.jspf" %>

    <!-- Main Container -->
    <main class="container-fluid px-3 px-md-4 px-xl-5 py-4 flex-grow-1">

        <!-- Welcome Section -->
        <div class="mb-4">
            <h2 class="fw-bold">
                Welcome, <c:out value="${sessionScope.fullName}" />!
            </h2>
            <p class="text-secondary">Manage your tasks and track your progress.</p>
        </div>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success" role="status">
                <i class="bi bi-check-circle" aria-hidden="true"></i>
                <c:out value="${successMessage}" />
            </div>
        </c:if>

        <!-- Dashboard Cards -->
        <div class="row g-3 g-xl-4">

            <!-- Total Tasks -->
            <div class="col-12 col-sm-6 col-lg-3">
                <div class="card text-bg-primary border-0 rounded-3 shadow-sm h-100">
                    <div class="card-body text-center d-flex flex-column
                                align-items-center justify-content-center
                                gap-2 py-4 py-lg-5">
                        <i class="bi bi-clipboard-data display-5 mb-1" aria-hidden="true"></i>
                        <div class="display-6 fw-bold lh-1">${taskCounts.total}</div>
                        <h2 class="h6 fw-semibold mb-0">Total Tasks</h2>
                    </div>
                </div>
            </div>

            <!-- Pending -->
            <div class="col-12 col-sm-6 col-lg-3">
                <div class="card text-bg-warning border-0 rounded-3 shadow-sm h-100">
                    <div class="card-body text-center d-flex flex-column
                                align-items-center justify-content-center
                                gap-2 py-4 py-lg-5">
                        <i class="bi bi-clock-history display-5 mb-1" aria-hidden="true"></i>
                        <div class="display-6 fw-bold lh-1">${taskCounts.pending}</div>
                        <h2 class="h6 fw-semibold mb-0">Pending</h2>
                    </div>
                </div>
            </div>

            <!-- In Progress -->
            <div class="col-12 col-sm-6 col-lg-3">
                <div class="card text-bg-info border-0 rounded-3 shadow-sm h-100">
                    <div class="card-body text-center d-flex flex-column
                                align-items-center justify-content-center
                                gap-2 py-4 py-lg-5">
                        <i class="bi bi-hourglass-split display-5 mb-1" aria-hidden="true"></i>
                        <div class="display-6 fw-bold lh-1">${taskCounts.inProgress}</div>
                        <h2 class="h6 fw-semibold mb-0">In Progress</h2>
                    </div>
                </div>
            </div>

            <!-- Completed -->
            <div class="col-12 col-sm-6 col-lg-3">
                <div class="card text-bg-success border-0 rounded-3 shadow-sm h-100">
                    <div class="card-body text-center d-flex flex-column
                                align-items-center justify-content-center
                                gap-2 py-4 py-lg-5">
                        <i class="bi bi-check-circle display-5 mb-1" aria-hidden="true"></i>
                        <div class="display-6 fw-bold lh-1">${taskCounts.completed}</div>
                        <h2 class="h6 fw-semibold mb-0">Completed</h2>
                    </div>
                </div>
            </div>

        </div>

        <!-- Task Management Section -->
        <div class="card shadow-sm border-0 mt-4">
            <div class="card-body p-4">
                <h4 class="fw-bold">Task Management</h4>
                <p class="text-secondary">Create, view, update and delete your tasks.</p>

                <div class="d-flex flex-wrap gap-2">
                    <a href="${pageContext.request.contextPath}/tasks/create"
                       class="btn btn-primary">
                        <i class="bi bi-plus-circle" aria-hidden="true"></i> Create Task
                    </a>
                    <a href="${pageContext.request.contextPath}/tasks"
                       class="btn btn-outline-primary">
                        <i class="bi bi-list-task" aria-hidden="true"></i> View Tasks
                    </a>
                </div>
            </div>
        </div>

    </main>

    <%@ include file="/WEB-INF/views/common/footer.jspf" %>

</body>
</html>
