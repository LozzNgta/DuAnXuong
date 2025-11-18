<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý Giao dịch</title>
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
									<span><i class="bi bi-cash-stack"></i> Danh sách Giao
										dịch</span>
									<div class="d-flex gap-2">
										<input type="date" class="form-control form-control-sm" style="width: 150px;">
										<button class="btn btn-secondary btn-sm">
											<i class="bi bi-funnel"></i> Lọc
										</button>
									</div>
								</div>
								<div class="card-body">
									<table class="table table-striped table-hover align-middle">
										<thead class="table-dark">
											<tr>
												<th>#</th>
												<th>Mã Giao dịch</th>
												<th>Người dùng</th>
												<th>Số tiền</th>
												<th>Phương thức</th>
												<th>Thời gian</th>
												<th>Trạng thái</th>
												<th>Hành động</th>
											</tr>
										</thead>
										<tbody>
											<%-- Giả lập dữ liệu mẫu (thay bằng JSTL c:forEach) --%>
											<%--
											<c:forEach var="txn" items="${transactions}" varStatus="loop">
												<tr>
													<td>${loop.index + 1}</td>
													<td>${txn.transactionCode}</td>
													<td>${txn.user.name}</td>
													<td>${txn.amount} VNĐ</td>
													<td>${txn.paymentMethod}</td>
													<td>${txn.createDate}</td>
													<td>
														<c:choose>
															<c:when test="${txn.status == 1}">
																<span class="badge bg-success badge-fixed-width">Thành công</span>
															</c:when>
															<c:when test="${txn.status == 0}">
																<span class="badge bg-warning text-dark badge-fixed-width">Đang chờ</span>
															</c:when>
															<c:otherwise>
																<span class="badge bg-danger badge-fixed-width">Thất bại</span>
															</c:otherwise>
														</c:choose>
													</td>
													<td>
														<button class="btn btn-sm btn-info text-white" title="Xem chi tiết">
															<i class="bi bi-eye"></i>
														</button>
													</td>
												</tr>
											</c:forEach>
											--%>
											
											<tr>
												<td>1</td>
												<td>VNP123456</td>
												<td>Nguyễn Văn A</td>
												<td>150,000 VNĐ</td>
												<td>VNPAY</td>
												<td>10/11/2025 14:30</td>
												<td><span class="badge bg-success badge-fixed-width">Thành
														công</span></td>
												<td>
													<button class="btn btn-sm btn-info text-white"
														title="Xem chi tiết">
														<i class="bi bi-eye"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>2</td>
												<td>QRVIET789</td>
												<td>Trần Thị B</td>
												<td>50,000 VNĐ</td>
												<td>VietQR</td>
												<td>09/11/2025 09:15</td>
												<td><span class="badge bg-danger badge-fixed-width">Thất
														bại</span></td>
												<td>
													<button class="btn btn-sm btn-info text-white"
														title="Xem chi tiết">
														<i class="bi bi-eye"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>3</td>
												<td>VNP987654</td>
												<td>Lê Văn C</td>
												<td>500,000 VNĐ</td>
												<td>VNPAY</td>
												<td>08/11/2025 20:00</td>
												<td><span
													class="badge bg-warning text-dark badge-fixed-width">Đang
														chờ</span></td>
												<td>
													<button class="btn btn-sm btn-info text-white"
														title="Xem chi tiết">
														<i class="bi bi-eye"></i>
													</button>
												</td>
											</tr>

											<c:if test="${empty transactions}">
												<tr>
													<td colspan="8" class="text-center text-muted">Không
														có giao dịch nào được tìm thấy.</td>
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