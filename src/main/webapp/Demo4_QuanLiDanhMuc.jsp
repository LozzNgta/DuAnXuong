<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý Danh mục</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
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
				<%-- HIỂN THỊ THÔNG BÁO LỖI (NẾU CÓ) --%>
				<c:if test="${not empty deleteError}">
					<div class="alert alert-danger alert-dismissible fade show"
						role="alert">
						${deleteError}
						<button type="button" class="btn-close" data-bs-dismiss="alert"
							aria-label="Close"></button>
					</div>
				</c:if>

				<div class="row">
					<div class="col-md-9">
						<%-- FORM THÊM/SỬA DANH MỤC --%>
						<div class="card mb-4">
							<div class="card-header bg-info text-white">${not empty editCategory ? 'Chỉnh sửa Danh mục' : 'Thêm Danh mục mới'}</div>
							<div class="card-body">
								<form method="post"
									action="${pageContext.request.contextPath}/admin/category">
									<c:if test="${not empty editCategory}">
										<input type="hidden" name="id" value="${editCategory.id}">
									</c:if> 
									<div class="mb-3">
										<label for="categoryName" class="form-label">Tên Danh
											mục</label> <input type="text" class="form-control" id="categoryName"
											name="name"
											value="${not empty editCategory ? editCategory.name : ''}"
											required>
									</div>
									<div class="d-flex justify-content-end">
										<c:if test="${not empty editCategory}">
											<button type="submit" class="btn btn-warning me-2">Cập
												nhật</button>
											<a href="${pageContext.request.contextPath}/admin/category"
												class="btn btn-secondary">Hủy</a>
										</c:if>
										<c:if test="${empty editCategory}">
											<button type="submit" class="btn btn-primary">Thêm
												mới</button>
										</c:if>
									</div>
								</form>
							</div>
						</div>

						<%-- DANH SÁCH DANH MỤC --%>
						<div class="card">
							<div class="card-header bg-secondary text-white">Danh sách
								Danh mục</div>
							<div class="card-body">
								<table class="table table-bordered table-striped">
									<thead>
										<tr>
											<th>ID</th>
											<th>Tên Danh mục</th>
											<th>Tổng Bài viết</th>
											<%-- THÊM CỘT NÀY --%>
											<th class="text-center">Hành động</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="cat" items="${listCategory}">
											<tr>
												<td>${cat.id}</td>
												<td>${cat.name}</td>
												<td>${cat.totalNews}</td>
												<%-- HIỂN THỊ DỮ LIỆU --%>
												<td class="text-center"><a href="?id=${cat.id}"
													class="btn btn-sm btn-info me-2 text-white"> <i
														class="bi bi-pencil"></i>
												</a> <%-- ĐIỀU KIỆN XÓA: VÔ HIỆU HÓA NÚT NẾU totalNews > 0 --%>
													<form method="post" class="d-inline"
														onsubmit="return confirm('Bạn có chắc chắn muốn xóa danh mục [${cat.name}] này?');">
														<input type="hidden" name="id" value="${cat.id}">
														<input type="hidden" name="action" value="delete">

														<button type="submit" class="btn btn-sm btn-danger"
															${cat.totalNews > 0 ? 'disabled' : ''}
															title="${cat.totalNews > 0 ? 'Không thể xóa vì còn ' : ''} ${cat.totalNews > 0 ? cat.totalNews : ''} ${cat.totalNews > 0 ? ' bài viết' : ''}">
															<i class="bi bi-trash"></i>
														</button>
													</form></td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</div>
					</div>

					<div class="col-md-3">
						<div class="card mb-3">
							<div class="card-header bg-info text-white">Thống kê</div>
							<div class="card-body">
								<p>
									<i class="bi bi-tags"></i> Tổng danh mục: <b>${listCategory.size()}</b>
								</p>
								<p>
									<i class="bi bi-clock-history"></i> Mới trong tháng: <b>0</b>
								</p>
							</div>
						</div>
						<div class="d-grid gap-2">
							<button class="btn btn-primary">Xuất danh sách</button>
							<button class="btn btn-secondary">In báo cáo</button>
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