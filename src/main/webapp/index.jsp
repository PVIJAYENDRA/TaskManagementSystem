<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<c:if test="${not empty sessionScope.userId}">
	<c:redirect url="/dashboard" />
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Task Management System</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
	rel="stylesheet">
</head>

<body class="bg-body-tertiary d-flex flex-column min-vh-100">

	<%-- Public navigation --%>
	<header class="bg-white border-bottom">
		<nav class="navbar py-3">
			<div class="container d-flex flex-wrap align-items-center gap-3">
				<a
					class="navbar-brand d-flex align-items-center gap-2 fw-bold text-wrap m-0"
					href="${pageContext.request.contextPath}/"> <span
					class="bg-primary text-white rounded-3 p-2 lh-1"> <i
						class="bi bi-check2-square fs-4" aria-hidden="true"></i>
				</span> <span>Task Management System</span>
				</a> <a href="${pageContext.request.contextPath}/login"
					class="btn btn-outline-primary ms-auto"> Login <i
					class="bi bi-arrow-right ms-1" aria-hidden="true"></i>
				</a>
			</div>
		</nav>
	</header>

	<main class="flex-grow-1 d-flex align-items-center">
		<div class="container py-5">
			<div class="row align-items-center g-5">

				<%-- Introduction and primary action --%>
				<section class="col-12 col-lg-6" aria-labelledby="hero-title">
					<h1 id="hero-title" class="display-4 fw-bold lh-sm mb-4">
						Plan your day.<br> <span class="text-primary">Get
							things done.</span>
					</h1>

					<p class="lead text-secondary mb-4">Keep your tasks, deadlines
						and priorities organized in one personal workspace.</p>

					<a href="${pageContext.request.contextPath}/register"
						class="btn btn-primary btn-lg px-4 py-3"> Create Account <i
						class="bi bi-arrow-right ms-2" aria-hidden="true"></i>
					</a>

					<%-- Key capabilities --%>
					<div class="d-flex flex-wrap gap-3 mt-4 small text-secondary">
						<span> <i class="bi bi-check-circle text-primary me-1"
							aria-hidden="true"></i> Task priorities
						</span> <span> <i class="bi bi-check-circle text-primary me-1"
							aria-hidden="true"></i> Progress tracking
						</span> <span> <i class="bi bi-check-circle text-primary me-1"
							aria-hidden="true"></i> Personal workspace
						</span>
					</div>
				</section>

				<%-- Static example of the authenticated dashboard --%>
				<section class="col-12 col-lg-6" aria-labelledby="preview-title">
					<div class="bg-primary-subtle rounded-4 p-3 p-sm-4 p-xl-5">
						<div class="card border-0 rounded-4 shadow overflow-hidden">

							<div class="card-header bg-white border-bottom p-3 p-sm-4">
								<div
									class="d-flex align-items-center justify-content-between gap-2 flex-wrap">
									<div>
										<p class="small text-secondary mb-1">Dashboard preview</p>
										<h2 id="preview-title" class="h4 fw-bold mb-0">My Tasks</h2>
									</div>
									<span
										class="bg-primary-subtle text-primary-emphasis rounded-circle p-2 lh-1"
										aria-hidden="true"> <i
										class="bi bi-calendar-check fs-4"></i>
									</span>
								</div>
							</div>

							<div class="card-body p-3 p-sm-4">

								<div class="row g-2 mb-4">
									<div class="col-4">
										<div class="bg-warning-subtle rounded-3 p-2 p-sm-3 h-100">
											<div class="small text-warning-emphasis">Pending</div>
											<div class="fs-3 fw-bold text-warning-emphasis">1</div>
										</div>
									</div>
									<div class="col-4">
										<div class="bg-info-subtle rounded-3 p-2 p-sm-3 h-100">
											<div class="small text-info-emphasis">In Progress</div>
											<div class="fs-3 fw-bold text-info-emphasis">1</div>
										</div>
									</div>
									<div class="col-4">
										<div class="bg-success-subtle rounded-3 p-2 p-sm-3 h-100">
											<div class="small text-success-emphasis">Completed</div>
											<div class="fs-3 fw-bold text-success-emphasis">1</div>
										</div>
									</div>
								</div>

								<div
									class="d-flex justify-content-between align-items-center gap-2 mb-2">
									<h3 class="h6 fw-semibold mb-0">Tasks</h3>
									<span class="small text-secondary">3 tasks</span>
								</div>

								<ul class="list-group list-group-flush">

									<li class="list-group-item px-0 py-3">
										<div class="d-flex align-items-center gap-3">
											<i class="bi bi-check-circle text-success fs-5"
												aria-hidden="true"></i>
											<div class="flex-grow-1">
												<div class="fw-semibold">Learn JDBC</div>
												<div class="small text-secondary">Completed</div>
											</div>
											<span class="badge text-bg-danger rounded-pill">High</span>
										</div>
									</li>

									<li class="list-group-item px-0 py-3">
										<div class="d-flex align-items-center gap-3">
											<i class="bi bi-clock-history text-info-emphasis fs-5"
												aria-hidden="true"></i>
											<div class="flex-grow-1">
												<div class="fw-semibold">Build login module</div>
												<div class="small text-secondary">In Progress</div>
											</div>
											<span class="badge text-bg-warning rounded-pill">Medium</span>
										</div>
									</li>

									<li class="list-group-item px-0 py-3">
										<div class="d-flex align-items-center gap-3">
											<i class="bi bi-circle text-secondary fs-5"
												aria-hidden="true"></i>
											<div class="flex-grow-1">
												<div class="fw-semibold">Write documentation</div>
												<div class="small text-secondary">Pending</div>
											</div>
											<span class="badge text-bg-success rounded-pill">Low</span>
										</div>
									</li>

								</ul>

							</div>
						</div>
					</div>
				</section>

			</div>
		</div>
	</main>

	<%@ include file="/WEB-INF/views/common/footer.jspf"%>

</body>
</html>
