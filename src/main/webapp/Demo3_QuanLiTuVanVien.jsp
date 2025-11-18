<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý Tư vấn viên</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">

<style>
/* Style chung cho các badge để nhất quán */
.badge-fixed-width {
	display: inline-block;
	min-width: 90px; /* Đặt chiều rộng tối thiểu */
	text-align: center;
	padding: 0.4em 0.6em;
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

				<li><a href="${pageContext.request.contextPath}/admin/transactions"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-cash-stack"></i> Quản lý Giao dịch</a></li>

				<li><a href="${pageContext.request.contextPath}/admin/reports"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-exclamation-triangle-fill"></i> Báo cáo vi phạm</a></li>

				<li><a href="${pageContext.request.contextPath}/admin/consultants"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-person-badge"></i> Quản lý Tư vấn viên</a></li>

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
									<span><i class="bi bi-person-badge"></i>
										Danh sách Tư vấn viên</span>
									<button class="btn btn-success btn-sm" data-bs-toggle="modal"
										data-bs-target="#consultantModal">
										<i class="bi bi-person-plus"></i> Thêm Tư vấn viên
									</button>
								</div>
								<div class="card-body">
									<table class="table table-striped table-hover align-middle">
										<thead class="table-dark">
											<tr>
												<th>#</th>
												<th>Tên Tư vấn viên</th>
												<th>Liên hệ</th>
												<th>Khu vực phụ trách</th>
												<th>Tin đang chờ</th>
												<th>Trạng thái</th>
												<th class="text-center">Hành động</th>
											</tr>
										</thead>
										<tbody>
											<%-- Giả lập dữ liệu mẫu (thay bằng JSTL c:forEach) --%>
											<%--
											<c:forEach var="con" items="${consultants}" varStatus="loop">
												<tr>
													<td>${loop.index + 1}</td>
													<td>${con.name}</td>
													<td>
														<div>Email: ${con.email}</div>
														<div>Phone: ${con.phone}</div>
													</td>
													<td>${con.area}</td>
													<td>${con.pendingPosts} tin</td>
													<td>
														<c:choose>
															<c:when test="${con.status == 'ACTIVE'}">
																<span class="badge bg-success badge-fixed-width">Đang hoạt động</span>
															</c:when>
															<c:otherwise>
																<span class="badge bg-secondary badge-fixed-width">Tạm nghỉ</span>
															</c:otherwise>
														</c:choose>
													</td>
													<td class="text-center d-flex justify-content-center gap-2">
														<button class="btn btn-sm btn-primary" title="Phân công tin">
															<i class="bi bi-folder-symlink"></i>
														</button>
														<button class="btn btn-sm btn-info text-white" title="Sửa thông tin">
															<i class="bi bi-pencil"></i>
														</button>
														<button class_post
															class="btn btn-sm ${con.status == 'ACTIVE' ? 'btn-danger' : 'btn-success'}" 
															title="${con.status == 'ACTIVE' ? 'Tạm ngưng' : 'Kích hoạt'}">
															<i class="bi ${con.status == 'ACTIVE' ? 'bi-ban' : 'bi-check-circle'}"></i>
														</button>
													</td>
												</tr>
											</c:forEach>
											--%>
											
											<tr>
												<td>1</td>
												<td>Hoàng Thị Thảo</td>
												<td>
													<div>Email: thao.ht@example.com</div>
													<div>Phone: 0912345678</div>
												</td>
												<td>Quận 1, Quận 3</td>
												<td>5 tin</td>
												<td><span class="badge bg-success badge-fixed-width">Đang
														hoạt động</span></td>
												<td class="text-center d-flex justify-content-center gap-2">
													<button class="btn btn-sm btn-primary" title="Phân công tin"
														data-bs-toggle="modal" data-bs-target="#assignModal">
														<i class="bi bi-folder-symlink"></i>
													</button>
													<button class="btn btn-sm btn-info text-white" title="Sửa thông tin"
														data-bs-toggle="modal" data-bs-target="#consultantModal">
														<i class="bi bi-pencil"></i>
													</button>
													<button class="btn btn-sm btn-danger" title="Tạm ngưng">
														<i class="bi bi-ban"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>2</td>
												<td>Lê Minh Hùng</td>
												<td>
													<div>Email: hung.lm@example.com</div>
													<div>Phone: 0987654321</div>
												</td>
												<td>Quận Bình Thạnh</td>
												<td>2 tin</td>
												<td><span class="badge bg-success badge-fixed-width">Đang
														hoạt động</span></td>
												<td class="text-center d-flex justify-content-center gap-2">
													<button class="btn btn-sm btn-primary" title="Phân công tin"
														data-bs-toggle="modal" data-bs-target="#assignModal">
														<i class="bi bi-folder-symlink"></i>
													</button>
													<button class="btn btn-sm btn-info text-white" title="Sửa thông tin"
														data-bs-toggle="modal" data-bs-target="#consultantModal">
														<i class="bi bi-pencil"></i>
													</button>
													<button class="btn btn-sm btn-danger" title="Tạm ngưng">
														<i class="bi bi-ban"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>3</td>
												<td>Nguyễn Văn An</td>
												<td>
													<div>Email: an.nv@example.com</div>
													<div>Phone: 0905123123</div>
												</td>
												<td>Quận 10</td>
												<td>0 tin</td>
												<td><span class="badge bg-secondary badge-fixed-width">Tạm
														nghỉ</span></td>
												<td class="text-center d-flex justify-content-center gap-2">
													<button class="btn btn-sm btn-primary" title="Phân công tin"
														disabled>
														<i class="bi bi-folder-symlink"></i>
													</button>
													<button class="btn btn-sm btn-info text-white" title="Sửa thông tin"
														data-bs-toggle="modal" data-bs-target="#consultantModal">
														<i class="bi bi-pencil"></i>
													</button>
													<button class="btn btn-sm btn-success" title="Kích hoạt">
														<i class="bi bi-check-circle"></i>
													</button>
												</td>
											</tr>

											<c:if test="${empty consultants}">
												<tr>
													<td colspan="7" class="text-center text-muted">Không
														có tư vấn viên nào.</td>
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
			<div class="modal fade" id="consultantModal" tabindex="-1" aria-labelledby="consultantModalLabel" aria-hidden="true">
			  <div class="modal-dialog">
				<div class="modal-content">
				  <div class="modal-header bg-success text-white">
					<h5 class="modal-title" id="consultantModalLabel"><i class="bi bi-person-plus"></i> Thêm/Sửa Tư vấn viên</h5>
					<button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
				  </div>
				  <div class="modal-body">
					<form action="${pageContext.request.contextPath}/admin/consultants" method="post">
						<input type="hidden" name="id" value="0"> <div class="mb-3">
						  <label for="consultantName" class="form-label">Họ tên:</label>
						  <input type="text" class="form-control" id="consultantName" name="name" required>
						</div>
						<div class="mb-3">
						  <label for="consultantEmail" class="form-label">Email:</label>
						  <input type="email" class="form-control" id="consultantEmail" name="email" required>
						</div>
						<div class="mb-3">
						  <label for="consultantPhone" class="form-label">Số điện thoại:</label>
						  <input type="tel" class="form-control" id="consultantPhone" name="phone">
						</div>
						<div class="mb-3">
						  <label for="consultantArea" class="form-label">Khu vực phụ trách (VD: Quận 1, Gò Vấp):</label>
						  <input type="text" class="form-control" id="consultantArea" name="area">
						</div>
						<div class="text-end">
							<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
							<button type="submit" class="btn btn-success"><i class="bi bi-check-circle"></i> Lưu lại</button>
						</div>
					</form>
				  </div>
				</div>
			  </div>
			</div>
			
			<div class="modal fade" id="assignModal" tabindex="-1" aria-labelledby="assignModalLabel" aria-hidden="true">
			  <div class="modal-dialog modal-lg">
				<div class="modal-content">
				  <div class="modal-header bg-primary text-white">
					<h5 class="modal-title" id="assignModalLabel"><i class="bi bi-folder-symlink"></i> Phân công tin cho [Tên TVV]</h5>
					<button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
				  </div>
				  <div class="modal-body">
					<h6><i class="bi bi-card-list"></i> Các tin đang chờ phân công:</h6>
					<table class="table table-sm table-hover">
						<thead>
							<tr>
								<th>#</th>
								<th>Bài viết</th>
								<th>Khu vực</th>
								<th class_post="text-center">Hành động</th>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>1</td>
								<td>Cần bán gấp nhà mặt tiền Q.1...</td>
								<td>Quận 1</td>
								<td class="text-center">
									<button class="btn btn-sm btn-outline-primary">Giao tin</button>
								</td>
							</tr>
							<tr>
								<td>2</td>
								<td>Cho thuê chung cư Q.Bình Thạnh...</td>
								<td>Quận Bình Thạnh</td>
								<td class="text-center">
									<button class="btn btn-sm btn-outline-primary">Giao tin</button>
								</td>
							</tr>
						</tbody>
					</table>
					<hr>
					<h6><i class="bi bi-archive-fill"></i> Các tin đã giao cho tư vấn viên này:</h6>
					<p class="text-muted">(...Danh sách tin đã giao...)</p>
				  </div>
				  <div class="modal-footer">
					<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
				  </div>
				</div>
			  </div>
			</div>
			
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>