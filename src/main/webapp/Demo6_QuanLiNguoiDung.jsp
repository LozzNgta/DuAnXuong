<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý Người dùng</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">

<style>
/* CSS TÙY CHỈNH: Đảm bảo các badge Vai trò và Trạng thái có chiều rộng bằng nhau */
.badge-fixed-width {
	display: inline-block;
	min-width: 80px; /* Chiều rộng cố định */
	text-align: center;
	padding: 0.4em 0.6em;
}

/* Thêm style cho nút Hành động nhỏ hơn */
.btn-toggle-status {
	padding: 0.3rem 0.6rem;
	font-size: 0.85rem;
	line-height: 1;
}
</style>
</head>

<body class="bg-light">
	<div class="d-flex">
		<aside class="d-flex flex-column p-3 bg-dark text-white"
			style="width: 250px; min-height: 100vh;">
			<h5 class="text-center mb-4">Dashboard</h5>
			<ul class="list-unstyled">
				<li><a href="${pageContext.request.contextPath}/admin"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-house"></i> Trang chủ</a></li>

				<li><a href="${pageContext.request.contextPath}/admin/posts"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-file-earmark-text"></i> Quản lý bài viết</a></li>

				<li><a href="${pageContext.request.contextPath}/admin/category"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-tags"></i> Quản lý danh mục</a></li>

				<li><a
					href="${pageContext.request.contextPath}/admin/users-list"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-people"></i> Quản lý người dùng</a></li>

				<li><a href="${pageContext.request.contextPath}/admin/profile"
					class="text-white text-decoration-none d-block"><i
						class="bi bi-person-circle"></i> Hồ sơ cá nhân</a></li>
			</ul>
		</aside>
		<div class="flex-grow-1">
			<header class="navbar navbar-light bg-dark px-3 m-2 rounded">
				<div class="container-fluid">
					<a href="${pageContext.request.contextPath}/admin"
						class="btn btn-sm btn-outline-light me-3"> <i
						class="bi bi-house"></i>
					</a> <span class="navbar-text text-light"> Xin chào, <strong>Admin</strong>
					</span>

					<div class="d-flex ms-auto">
						<form class="d-flex me-2" role="search">
							<div class="input-group input-group-sm" style="width: 275px;">
								<input type="text" class="form-control"
									placeholder="Tìm bài viết...">
								<button class="btn btn-outline-secondary" type="button">
									<i class="bi bi-search"></i>
								</button>
							</div>
						</form>

						<a href="${pageContext.request.contextPath}/logout"
							class="btn text-light btn-sm bg-primary"> Đăng xuất </a>
					</div>
				</div>
			</header>
			<main class="p-4">
				<div class="container-fluid">
					<div class="row">
						<div class="col-md-12">
							<div class="card shadow-sm">
								<div
									class="card-header bg-dark text-white fw-bold d-flex justify-content-between align-items-center">
									<span><i class="bi bi-people-fill"></i> Danh sách người
										dùng</span>
									<button class="btn btn-success btn-sm" data-bs-toggle="modal"
										data-bs-target="#userModal">
										<i class="bi bi-person-plus"></i> Thêm người dùng
									</button>
								</div>
								<div class="card-body">
									<table class="table table-striped table-hover">
										<thead class="table-dark">
											<tr>
												<th>#</th>
												<th>Tên</th>
												<th>Liên hệ</th>
												<th>Ngày sinh</th>
												<th>Giới tính</th>
												<th>Vai trò</th>
												<th>Trạng thái</th>
												<th>Hành động</th>
											</tr>
										</thead>
										<tbody>
											<c:forEach var="user" items="${users}" varStatus="loop">
												<tr>
													<td>${loop.index + 1}</td>
													<td>${user.name}</td>
													<td>
														<div>Email: ${user.email}</div>
														<div>Phone: ${user.phone}</div>
													</td>
													<td>${user.birthDay}</td>
													<td><c:choose>
															<c:when test="${user.gender == 0}">Nam</c:when>
															<c:when test="${user.gender == 1}">Nữ</c:when>
															<c:otherwise>Khác</c:otherwise>
														</c:choose></td>
													<td><c:choose>
															<c:when test="${user.role == 2}">
																<span class="badge bg-success badge-fixed-width">Admin</span>
															</c:when>
															<c:when test="${user.role == 1}">
																<span class="badge bg-info text-dark badge-fixed-width">Editor</span>
															</c:when>
															<c:otherwise>
																<span class="badge bg-secondary badge-fixed-width">User</span>
															</c:otherwise>
														</c:choose></td>
													<td><c:choose>
															<c:when test="${user.status}">
																<span class="badge bg-success badge-fixed-width">Hoạt
																	động</span>
															</c:when>
															<c:otherwise>
																<span class="badge bg-danger badge-fixed-width">Đã
																	khóa</span>
															</c:otherwise>
														</c:choose></td>
													<td class="text-center"><c:set var="isAdmin"
															value="${user.role == 2}" />

														<button type="button"
															class="btn btn-sm btn-toggle-status 
                ${isAdmin ? 'btn-secondary' : (user.status ? 'btn-danger' : 'btn-success')}"
															title="${isAdmin ? 'Không thể khóa tài khoản Admin' : (user.status ? 'Khóa người dùng' : 'Mở khóa người dùng')}"
															<c:if test="${!isAdmin}">
            onclick="window.location.href='${pageContext.request.contextPath}/admin/users-list?action=toggle&id=${user.id}'"
        </c:if>
															<c:if test="${isAdmin}">
            disabled
        </c:if>>
															<c:choose>
																<c:when test="${user.status}">
																	<i class="bi bi-ban"></i>
																</c:when>
																<c:otherwise>
																	<i class="bi bi-check-circle"></i>
																</c:otherwise>
															</c:choose>
														</button></td>
												</tr>
											</c:forEach>
											<c:if test="${empty users}">
												<tr>
													<td colspan="8" class="text-center text-muted">Không
														có người dùng nào được tìm thấy.</td>
												</tr>
											</c:if>
										</tbody>
									</table>
								</div>
							</div>
						</div>
					</div>
				</div>
			</main>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>