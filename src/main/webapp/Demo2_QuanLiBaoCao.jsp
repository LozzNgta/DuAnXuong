<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý Báo cáo Vi phạm</title>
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

/* Tùy chỉnh cho tên bài viết */
.post-title-link {
	text-decoration: none;
	color: #212529;
	font-weight: 500;
}

.post-title-link:hover {
	text-decoration: underline;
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
									<span><i class="bi bi-exclamation-triangle-fill"></i>
										Danh sách Báo cáo Vi phạm</span>
									<div class="d-flex gap-2">
										<select class="form-select form-select-sm" style="width: 180px;">
											<option value="">Tất cả trạng thái</option>
											<option value="pending">Chờ xử lý</option>
											<option value="processed">Đã xử lý</option>
											<option value="dismissed">Đã bỏ qua</option>
										</select>
									</div>
								</div>
								<div class="card-body">
									<table class="table table-striped table-hover align-middle">
										<thead class="table-dark">
											<tr>
												<th>#</th>
												<th>Bài viết Bị báo cáo</th>
												<th>Người báo cáo</th>
												<th>Lý do</th>
												<th>Thời gian</th>
												<th>Trạng thái</th>
												<th class="text-center">Hành động</th>
											</tr>
										</thead>
										<tbody>
											<%-- Dữ liệu lặp bằng JSTL (Đã sửa nút) --%>
											<%--
											<c:forEach var="report" items="${reports}" varStatus="loop">
												<tr>
													<td>${loop.index + 1}</td>
													<td>
														<a href="#" class="post-title-link">${report.post.title}</a>
														<div class="small text-muted">Tác giả: ${report.post.author.name}</div>
													</td>
													<td>${report.reporter.name}</td>
													<td>${report.reason}</td>
													<td>${report.createDate}</td>
													<td>
														<c:choose>
															<c:when test="${report.status == 'PENDING'}">
																<span class="badge bg-warning text-dark badge-fixed-width">Chờ xử lý</span>
															</c:when>
															<c:when test="${report.status == 'PROCESSED'}">
																<span class="badge bg-success badge-fixed-width">Đã xử lý</span>
															</c:when>
															<c:otherwise>
																<span class="badge bg-secondary badge-fixed-width">Đã bỏ qua</span>
															</c:otherwise>
														</c:choose>
													</td>
													<td class="text-center">
														<c:if test="${report.status == 'PENDING'}">
															<button class="btn btn-sm btn-danger" title="Xử lý vi phạm"
																data-bs-toggle="modal" data-bs-target="#processModal${report.id}">
																<i class="bi bi-gavel"></i>
															</button>
															<button class="btn btn-sm btn-secondary" title="Bỏ qua báo cáo">
																<i class="bi bi-x-circle"></i>
															</button>
														</c:if>
														<c:if test="${report.status != 'PENDING'}">
															<button class="btn btn-sm btn-info text-white" title="Xem chi tiết">
																<i class="bi bi-eye"></i>
															</button>
														</c:if>
													</td>
												</tr>
											</c:forEach>
											--%>
											
											<tr>
												<td>1</td>
												<td>
													<a href="#" class="post-title-link">Bán nhà mặt tiền Quận 1 giá rẻ</a>
													<div class="small text-muted">Tác giả: Trần Văn D</div>
												</td>
												<td>Nguyễn Văn A</td>
												<td>Spam, đăng tin lặp lại nhiều lần.</td>
												<td>12/11/2025 08:15</td>
												<td><span
													class="badge bg-warning text-dark badge-fixed-width">Chờ
														xử lý</span></td>
												<td class="text-center">
													<button class="btn btn-sm btn-danger" title="Xử lý vi phạm"
														data-bs-toggle="modal" data-bs-target="#processModal">
														<i class="bi bi-gavel"></i>
													</button>
													<button class="btn btn-sm btn-secondary" title="Bỏ qua báo cáo">
														<i class="bi bi-x-circle"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>2</td>
												<td>
													<a href="#" class="post-title-link">Cho thuê căn hộ chung cư mini</a>
													<div class="small text-muted">Tác giả: Lê Thị E</div>
												</td>
												<td>Trần Thị B</td>
												<td>Thông tin sai sự thật, lừa đảo.</td>
												<td>11/11/2025 14:30</td>
												<td><span
													class="badge bg-warning text-dark badge-fixed-width">Chờ
														xử lý</span></td>
												<td class="text-center">
													<button class="btn btn-sm btn-danger" title="Xử lý vi phạm"
														data-bs-toggle="modal" data-bs-target="#processModal">
														<i class="bi bi-gavel"></i>
													</button>
													<button class="btn btn-sm btn-secondary" title="Bỏ qua báo cáo">
														<i class="bi bi-x-circle"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>3</td>
												<td>
													<a href="#" class="post-title-link">Tìm người ở ghép gấp!!!</a>
													<div class="small text-muted">Tác giả: Phạm Văn F</div>
												</td>
												<td>Nguyễn Văn A</td>
												<td>Nội dung không phù hợp, ngôn từ thô tục.</td>
												<td>10/11/2025 10:00</td>
												<td><span class="badge bg-success badge-fixed-width">Đã
														xử lý</span></td>
												<td class="text-center">
													<button class="btn btn-sm btn-info text-white" title="Xem chi tiết">
														<i class="bi bi-eye"></i>
													</button>
												</td>
											</tr>

											<c:if test="${empty reports}">
												<tr>
													<td colspan="7" class="text-center text-muted">Không
														có báo cáo vi phạm nào.</td>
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
			<div class="modal fade" id="processModal" tabindex="-1" aria-labelledby="processModalLabel" aria-hidden="true">
			  <div class="modal-dialog modal-lg">
				<div class="modal-content">
				  <div class="modal-header bg-danger text-white">
					<h5 class="modal-title" id="processModalLabel"><i class="bi bi-gavel"></i> Xử lý Báo cáo Vi phạm</h5>
					<button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
				  </div>
				  <div class="modal-body">
					<div class="mb-3">
						<strong>Bài viết:</strong> Bán nhà mặt tiền Quận 1 giá rẻ<br>
						<strong>Người báo cáo:</strong> Nguyễn Văn A<br>
						<strong>Lý do:</strong> Spam, đăng tin lặp lại nhiều lần.
					</div>
					<hr>
					<h6 class="fw-bold">Chọn hành động xử lý:</h6>
					<form action="${pageContext.request.contextPath}/admin/reports" method="post">
						<input type="hidden" name="reportId" value="1"> <%-- Truyền ID của report --%>
						<input type="hidden" name="postId" value="101"> <%-- Truyền ID của bài post --%>
						<input type="hidden" name="userId" value="202"> <%-- Truyền ID của tác giả bài post --%>

						<div class="form-check mb-2">
						  <input class="form-check-input" type="radio" name="action" id="actionRemove" value="remove_post" checked>
						  <label class="form-check-label" for="actionRemove">
							<strong>Gỡ bài viết:</strong> Xóa bài viết vi phạm khỏi hệ thống.
						  </label>
						</div>
						<div class="form-check mb-2">
						  <input class="form-check-input" type="radio" name="action" id="actionWarn" value="warn_user">
						  <label class="form-check-label" for="actionWarn">
							<strong>Cảnh cáo tác giả:</strong> Gửi cảnh cáo đến tài khoản đăng tin.
						  </label>
						</div>
						<div class="form-check mb-2">
						  <input class="form-check-input" type="radio" name="action" id="actionBan" value="ban_user">
						  <label class="form-check-label" for="actionBan">
							<strong>Khóa tài khoản tác giả:</strong> Khóa tài khoản (3 ngày, 7 ngày, vĩnh viễn...).
						  </label>
						</div>
						<div class="mb-3 mt-3">
						  <label for="adminNote" class="form-label">Ghi chú xử lý (nội bộ):</label>
						  <textarea class="form-control" id="adminNote" name="note" rows="2" placeholder="Ví dụ: Tài khoản spam nhiều lần, thực hiện khóa 7 ngày..."></textarea>
						</div>
					
				  </div>
				  <div class="modal-footer">
					<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
					<button type="submit" class="btn btn-danger"><i class="bi bi-check-circle"></i> Xác nhận xử lý</button>
				  </div>
				  </form>
				</div>
			  </div>
			</div>
			
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>