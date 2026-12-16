<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login | Task Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">
</head>

<body class="bg-body-tertiary d-flex flex-column min-vh-100">

    <header class="bg-white border-bottom flex-shrink-0">
        <nav class="navbar py-3">
            <div class="container-fluid px-3 px-md-4 px-xl-5 d-flex flex-wrap align-items-center gap-2">
                <a href="${pageContext.request.contextPath}/"
                   class="navbar-brand d-flex align-items-center gap-2 fw-bold text-wrap m-0">
                    <span class="bg-primary text-white rounded-3 p-2 lh-1">
                        <i class="bi bi-check2-square fs-4" aria-hidden="true"></i>
                    </span>
                    <span>Task Management System</span>
                </a>
                <a href="${pageContext.request.contextPath}/"
                   class="btn btn-outline-secondary btn-sm ms-auto">
                    <i class="bi bi-arrow-left me-1" aria-hidden="true"></i> Home
                </a>
            </div>
        </nav>
    </header>

    <main class="container-fluid px-0 flex-grow-1 d-flex flex-column">
        <div class="row g-0 flex-grow-1">

            <%-- Desktop introduction panel --%>
            <section class="col-lg-6 d-none d-lg-flex align-items-center justify-content-center
                            bg-primary text-white p-4 p-xl-5">
                <div class="col-12 col-xl-10 col-xxl-9">
                    <div class="mb-4">
                        <span class="d-inline-flex align-items-center justify-content-center
                                     border border-white rounded-4 p-3 lh-1">
                            <i class="bi bi-calendar2-check display-6" aria-hidden="true"></i>
                        </span>
                    </div>

                    <h2 class="display-5 fw-bold mb-3">
                        Stay organized.<br>
                        Achieve more.
                    </h2>
                    <p class="mb-4">
                        Manage your tasks, priorities and deadlines in one personal workspace.
                    </p>
                    <hr class="opacity-50 my-4">

                    <ul class="list-unstyled d-grid gap-3 mb-0">
                        <li class="d-flex align-items-center gap-3">
                            <i class="bi bi-check-circle fs-5" aria-hidden="true"></i>
                            Organize daily tasks
                        </li>
                        <li class="d-flex align-items-center gap-3">
                            <i class="bi bi-check-circle fs-5" aria-hidden="true"></i>
                            Track your progress
                        </li>
                        <li class="d-flex align-items-center gap-3">
                            <i class="bi bi-check-circle fs-5" aria-hidden="true"></i>
                            Manage deadlines
                        </li>
                    </ul>
                </div>
            </section>

            <%-- Login form --%>
            <section class="col-12 col-lg-6 d-flex justify-content-center align-items-center
                            bg-white px-3 py-4 p-sm-4 p-xl-5">
                <div class="col-12 col-sm-10 col-md-8 col-lg-11 col-xl-9 col-xxl-8">

                    <c:if test="${not empty sessionScope.userId}">
                        <h1 class="h2 fw-bold mb-3">Welcome back!</h1>
                        <div class="alert alert-success" role="status">
                            Login successful! Welcome,
                            <c:out value="${sessionScope.fullName}" />.
                        </div>
                        <a href="${pageContext.request.contextPath}/dashboard"
                           class="btn btn-primary">
                            Go to Dashboard
                            <i class="bi bi-arrow-right ms-2" aria-hidden="true"></i>
                        </a>
                    </c:if>

                    <c:if test="${empty sessionScope.userId}">
                        <div class="mb-4">
                            <span class="d-inline-flex align-items-center justify-content-center
                                         bg-primary-subtle text-primary rounded-3 p-3 mb-3 lh-1">
                                <i class="bi bi-door-open fs-4" aria-hidden="true"></i>
                            </span>
                            <h1 class="h2 fw-bold mb-2">Welcome back!</h1>
                            <p class="text-secondary mb-0">Sign in to your workspace.</p>
                        </div>

                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger text-break" role="alert">
                                <c:out value="${errorMessage}" />
                            </div>
                        </c:if>

                        <c:if test="${param.logout eq 'success'}">
                            <div class="alert alert-success" role="status">
                                You have logged out successfully!
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/login" method="post">
                            <input type="hidden" name="csrfToken"
                                   value="<c:out value='${sessionScope.loginToken}'/>">

                            <div class="mb-3">
                                <label for="email" class="form-label fw-semibold">Email address</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-body-tertiary text-secondary">
                                        <i class="bi bi-envelope" aria-hidden="true"></i>
                                    </span>
                                    <input type="email" id="email" name="email"
                                           class="form-control py-2" placeholder="Enter your email"
                                           value="<c:out value='${email}'/>" maxlength="150"
                                           autocomplete="username" required>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label for="password" class="form-label fw-semibold">Password</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-body-tertiary text-secondary">
                                        <i class="bi bi-lock" aria-hidden="true"></i>
                                    </span>
                                    <input type="password" id="password" name="password"
                                           class="form-control py-2" placeholder="Enter your password"
                                           autocomplete="current-password" required>
                                    <button type="button" class="btn btn-outline-secondary"
                                            data-password-toggle aria-controls="password"
                                            aria-pressed="false">Show</button>
                                </div>
                            </div>

                            <div class="d-grid">
                                <button type="submit" class="btn btn-primary btn-lg fw-semibold">
                                    Sign In
                                    <i class="bi bi-arrow-right ms-2" aria-hidden="true"></i>
                                </button>
                            </div>
                        </form>

                        <p class="text-center text-secondary mt-4 mb-0">
                            Don't have an account?
                            <a href="${pageContext.request.contextPath}/register"
                               class="fw-semibold text-decoration-none">Create account</a>
                        </p>
                    </c:if>

                </div>
            </section>

        </div>
    </main>

    <%@ include file="/WEB-INF/views/common/footer.jspf" %>

    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
</body>
</html>
