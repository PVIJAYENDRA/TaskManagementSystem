<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Create Task | Task Management System</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
	rel="stylesheet">

</head>

<body class="bg-light">

	<%@ include file="/WEB-INF/views/common/navbar.jspf"%>

	<!-- Main Container -->
	<main class="container py-4">

		<div class="row justify-content-center">

			<div class="col-12 col-md-9 col-lg-7">

				<div class="card shadow-sm border-0">

					<div class="card-body p-4">

						<h3 class="fw-bold text-primary">

							<i class="bi bi-plus-circle"></i> Create Task

						</h3>

						<p class="text-secondary mb-4">Enter your new task details.</p>

						<!-- Error Message -->
						<c:if test="${not empty errorMessage}">

							<div class="alert alert-danger">

								<c:out value="${errorMessage}" />

							</div>

						</c:if>

						<form action="${pageContext.request.contextPath}/tasks/create"
							method="post">

							<!-- CSRF Token -->
							<input type="hidden" name="csrfToken"
								value="<c:out value='${sessionScope.taskToken}'/>">

							<!-- Task Title -->
							<div class="mb-3">

								<label for="title" class="form-label fw-semibold"> Task
									Title </label> <input type="text" id="title" name="title"
									class="form-control" placeholder="Enter task title"
									value="<c:out value='${title}'/>" maxlength="150" required>

							</div>

							<!-- Task Description -->
							<div class="mb-3">

								<label for="description" class="form-label fw-semibold">

									Description </label>

								<textarea id="description" name="description"
									class="form-control" rows="4" maxlength="500"
									placeholder="Enter task description" required><c:out
										value="${description}" /></textarea>

							</div>

							<!-- Priority -->
							<div class="mb-3">

								<label for="priority" class="form-label fw-semibold">

									Priority </label> <select id="priority" name="priority"
									class="form-select" required>

									<option value="LOW" ${priority eq 'LOW' ? 'selected' : ''}>
										Low</option>

									<option value="MEDIUM"
										${empty priority or priority eq 'MEDIUM' ? 'selected' : ''}>
										Medium</option>

									<option value="HIGH" ${priority eq 'HIGH' ? 'selected' : ''}>
										High</option>

								</select>

							</div>

							<!-- Due Date -->
							<div class="mb-3">

								<label for="dueDate" class="form-label fw-semibold"> Due
									Date </label> <input type="date" id="dueDate" name="dueDate"
									class="form-control" value="<c:out value='${dueDate}'/>">

								<div class="form-text">Optional</div>

							</div>

							<!-- Default Status -->
							<div class="mb-4">

								<label class="form-label fw-semibold"> Status </label>

								<div>

									<span class="badge text-bg-warning"> Pending </span>

								</div>

							</div>

							<!-- Buttons -->
							<div class="d-flex gap-2">

								<button type="submit" class="btn btn-primary">

									<i class="bi bi-check-circle"></i> Save Task

								</button>

								<a href="${pageContext.request.contextPath}/dashboard"
									class="btn btn-outline-secondary"> Cancel </a>

							</div>

						</form>

					</div>

				</div>

			</div>

		</div>

	</main>

</body>
</html>