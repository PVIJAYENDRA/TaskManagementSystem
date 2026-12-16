<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Update Task | Task Management System</title>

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

							<i class="bi bi-pencil-square"></i> Update Task

						</h3>

						<p class="text-secondary mb-4">Modify your existing task
							details.</p>

						<!-- Error Message -->
						<c:if test="${not empty errorMessage}">

							<div class="alert alert-danger">

								<c:out value="${errorMessage}" />

							</div>

						</c:if>

						<form action="${pageContext.request.contextPath}/tasks/edit"
							method="post">

							<!-- CSRF Token -->
							<input type="hidden" name="csrfToken"
								value="<c:out value='${sessionScope.taskToken}'/>">

							<!-- Hidden Task ID -->
							<input type="hidden" name="taskId" value="${task.taskId}">

							<!-- Task ID -->
							<div class="mb-3">

								<label class="form-label fw-semibold"> Task ID </label> <input
									type="text" class="form-control" value="${task.taskId}"
									readonly>

							</div>

							<!-- Task Title -->
							<div class="mb-3">

								<label for="title" class="form-label fw-semibold"> Task
									Title </label> <input type="text" id="title" name="title"
									class="form-control" value="<c:out value='${task.title}'/>"
									maxlength="150" required>

							</div>

							<!-- Description -->
							<div class="mb-3">

								<label for="description" class="form-label fw-semibold">

									Description </label>

								<textarea id="description" name="description"
									class="form-control" rows="4" maxlength="500" required><c:out
										value="${task.description}" /></textarea>

							</div>

							<!-- Priority -->
							<div class="mb-3">

								<label for="priority" class="form-label fw-semibold">

									Priority </label> <select id="priority" name="priority"
									class="form-select" required>

									<option value="LOW" ${task.priority eq 'LOW' ? 'selected' : ''}>
										Low</option>

									<option value="MEDIUM"
										${task.priority eq 'MEDIUM' ? 'selected' : ''}>
										Medium</option>

									<option value="HIGH"
										${task.priority eq 'HIGH' ? 'selected' : ''}>High</option>

								</select>

							</div>

							<!-- Status -->
							<div class="mb-3">

								<label for="status" class="form-label fw-semibold">

									Status </label> <select id="status" name="status" class="form-select"
									required>

									<option value="PENDING"
										${task.status eq 'PENDING' ? 'selected' : ''}>
										Pending</option>

									<option value="IN_PROGRESS"
										${task.status eq 'IN_PROGRESS' ? 'selected' : ''}>In
										Progress</option>

									<option value="COMPLETED"
										${task.status eq 'COMPLETED' ? 'selected' : ''}>
										Completed</option>

								</select>

							</div>

							<!-- Due Date -->
							<div class="mb-4">

								<label for="dueDate" class="form-label fw-semibold"> Due
									Date </label> <input type="date" id="dueDate" name="dueDate"
									class="form-control" value="<c:out value='${task.dueDate}'/>">

								<div class="form-text">Optional</div>

							</div>

							<!-- Buttons -->
							<div class="d-flex gap-2">

								<button type="submit" class="btn btn-primary">

									<i class="bi bi-check-circle"></i> Update Task

								</button>

								<a href="${pageContext.request.contextPath}/tasks"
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