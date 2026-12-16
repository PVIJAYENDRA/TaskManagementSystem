<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>My Tasks | Task Management System</title>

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

	<%-- Common Navbar --%>

	<%@ include file="/WEB-INF/views/common/navbar.jspf"%>

	<main class="container py-4">

		<%-- Page Heading --%>

		<div
			class="d-flex flex-wrap gap-3
                    justify-content-between
                    align-items-center mb-4">

			<div>

				<h2 class="fw-bold mb-1">

					<i class="bi bi-list-task"></i> My Tasks

				</h2>

				<p class="text-secondary mb-0">View and manage your tasks.</p>

			</div>

			<div class="d-flex gap-2">

				<a href="${pageContext.request.contextPath}/dashboard"
					class="btn btn-outline-secondary"> <i class="bi bi-arrow-left"></i>
					Dashboard

				</a> <a href="${pageContext.request.contextPath}/tasks/create"
					class="btn btn-primary"> <i class="bi bi-plus-circle"></i>
					Create Task

				</a>

			</div>

		</div>

		<%-- Success Message --%>

		<c:if test="${not empty successMessage}">

			<div class="alert alert-success alert-dismissible fade show"
				role="alert">

				<i class="bi bi-check-circle-fill me-2"></i>

				<c:out value="${successMessage}" />

				<button type="button" class="btn-close" data-bs-dismiss="alert"
					aria-label="Close"></button>

			</div>

		</c:if>

		<%-- Task Filter Form --%>

		<div class="card border-0 shadow-sm mb-4">

			<div class="card-body">

				<form action="${pageContext.request.contextPath}/tasks" method="get">

					<div class="row g-3 align-items-end">

						<%-- Priority Filter --%>

						<div class="col-12 col-md-4">

							<label for="priority" class="form-label fw-semibold">

								Priority </label> <select name="priority" id="priority"
								class="form-select">

								<option value="">All Priorities</option>

								<option value="LOW" ${priorityFilter eq 'LOW' ? 'selected' : ''}>
									Low</option>

								<option value="MEDIUM"
									${priorityFilter eq 'MEDIUM' ? 'selected' : ''}>
									Medium</option>

								<option value="HIGH"
									${priorityFilter eq 'HIGH' ? 'selected' : ''}>High</option>

							</select>

						</div>

						<%-- Status Filter --%>

						<div class="col-12 col-md-4">

							<label for="status" class="form-label fw-semibold">

								Status </label> <select name="status" id="status" class="form-select">

								<option value="">All Statuses</option>

								<option value="PENDING"
									${statusFilter eq 'PENDING' ? 'selected' : ''}>
									Pending</option>

								<option value="IN_PROGRESS"
									${statusFilter eq 'IN_PROGRESS' ? 'selected' : ''}>In
									Progress</option>

								<option value="COMPLETED"
									${statusFilter eq 'COMPLETED' ? 'selected' : ''}>
									Completed</option>

							</select>

						</div>

						<%-- Filter Buttons --%>

						<div class="col-12 col-md-4">

							<div class="d-flex gap-2">

								<button type="submit" class="btn btn-primary">

									<i class="bi bi-funnel"></i> Filter

								</button>

								<a href="${pageContext.request.contextPath}/tasks"
									class="btn btn-outline-secondary"> Clear </a>

							</div>

						</div>

					</div>

				</form>

			</div>

		</div>

		<%-- Task Table Card --%>

		<div class="card shadow-sm border-0">

			<div class="card-body">

				<%-- No Tasks Available --%>

				<c:if test="${empty tasks}">

					<div class="text-center py-5">

						<i
							class="bi bi-clipboard-x
                                  display-4 text-secondary">
						</i>

						<%-- No Matching Filter Results --%>

						<c:if
							test="${not empty priorityFilter
                                      or not empty statusFilter}">

							<h4 class="mt-3">No matching tasks found</h4>

							<p class="text-secondary">Try selecting different filters.</p>

							<a href="${pageContext.request.contextPath}/tasks"
								class="btn btn-outline-primary"> Clear Filters </a>

						</c:if>

						<%-- No Tasks Created --%>

						<c:if
							test="${empty priorityFilter
                                      and empty statusFilter}">

							<h4 class="mt-3">No tasks found</h4>

							<p class="text-secondary">Create your first task to get
								started.</p>

							<a href="${pageContext.request.contextPath}/tasks/create"
								class="btn btn-primary"> Create Task </a>

						</c:if>

					</div>

				</c:if>

				<%-- Display Available Tasks --%>

				<c:if test="${not empty tasks}">

					<div class="table-responsive">

						<table
							class="table table-hover table-bordered
                                      align-middle mb-0">

							<thead class="table-dark">

								<tr>
									<th>Task ID</th>
									<th>Title</th>
									<th>Description</th>
									<th>Priority</th>
									<th>Status</th>
									<th>Due Date</th>
									<th>Actions</th>
								</tr>

							</thead>

							<tbody>

								<c:forEach var="task" items="${tasks}">

									<tr>

										<td>${task.taskId}</td>

										<td class="fw-semibold text-break"><c:out
												value="${task.title}" /></td>

										<td class="text-break"><c:out value="${task.description}" />

										</td>

										<%-- Priority --%>

										<td><c:if test="${task.priority eq 'HIGH'}">

												<span class="badge text-bg-danger"> High </span>

											</c:if> <c:if test="${task.priority eq 'MEDIUM'}">

												<span class="badge text-bg-warning"> Medium </span>

											</c:if> <c:if test="${task.priority eq 'LOW'}">

												<span class="badge text-bg-success"> Low </span>

											</c:if></td>

										<%-- Status --%>

										<td><c:if test="${task.status eq 'PENDING'}">

												<span class="badge text-bg-warning"> Pending </span>

											</c:if> <c:if test="${task.status eq 'IN_PROGRESS'}">

												<span class="badge text-bg-info"> In Progress </span>

											</c:if> <c:if test="${task.status eq 'COMPLETED'}">

												<span class="badge text-bg-success"> Completed </span>

											</c:if></td>

										<%-- Due Date --%>

										<td><c:out value="${task.dueDate}"
												default="Not specified" /></td>

										<%-- Actions --%>

										<td>

											<div class="d-flex gap-2">

												<a
													href="${pageContext.request.contextPath}/tasks/edit?taskId=${task.taskId}"
													class="btn btn-outline-primary btn-sm"> <i
													class="bi bi-pencil-square"></i> Edit

												</a>

												<button type="button" class="btn btn-outline-danger btn-sm"
													data-bs-toggle="modal"
													data-bs-target="#deleteModal${task.taskId}">

													<i class="bi bi-trash"></i> Delete

												</button>

											</div>

										</td>

									</tr>

								</c:forEach>

							</tbody>

						</table>

					</div>

				</c:if>

			</div>

		</div>

		<%-- Delete Confirmation Modals --%>

		<c:forEach var="task" items="${tasks}">

			<div class="modal fade" id="deleteModal${task.taskId}" tabindex="-1"
				aria-labelledby="deleteLabel${task.taskId}" aria-hidden="true">

				<div class="modal-dialog modal-dialog-centered">

					<div class="modal-content border-0 shadow">

						<%-- Modal Header --%>

						<div class="modal-header">

							<h5 class="modal-title text-danger"
								id="deleteLabel${task.taskId}">

								<i class="bi bi-exclamation-triangle"></i> Confirm Deletion

							</h5>

							<button type="button" class="btn-close" data-bs-dismiss="modal"
								aria-label="Close"></button>

						</div>

						<%-- Modal Body --%>

						<div class="modal-body">

							<p>Are you sure you want to delete this task?</p>

							<div class="alert alert-light border">

								<strong>Task ID:</strong> ${task.taskId}

								<hr>

								<strong>Task Title:</strong>

								<c:out value="${task.title}" />

							</div>

							<p class="text-danger mb-0">This action cannot be undone.</p>

						</div>

						<%-- Modal Footer --%>

						<div class="modal-footer">

							<button type="button" class="btn btn-secondary"
								data-bs-dismiss="modal">Cancel</button>

							<form action="${pageContext.request.contextPath}/tasks/delete"
								method="post">

								<input type="hidden" name="csrfToken"
									value="<c:out value='${sessionScope.taskToken}'/>"> <input
									type="hidden" name="taskId" value="${task.taskId}">

								<button type="submit" class="btn btn-danger">

									<i class="bi bi-trash"></i> Delete Task

								</button>

							</form>

						</div>

					</div>

				</div>

			</div>

		</c:forEach>

	</main>

	<%-- Common Footer --%>

	<%@ include file="/WEB-INF/views/common/footer.jspf"%>

	<!-- Bootstrap JavaScript -->

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
		
	</script>

</body>
</html>