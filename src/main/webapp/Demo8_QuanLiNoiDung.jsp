<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý Nội dung</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
<style>
.banner-preview {
	width: 150px;
	height: 60px;
	object-fit: cover;
	border: 1px solid #ddd;
	border-radius: 0.25rem;
}

.badge-fixed-width {
	display: inline-block;
	min-width: 90px;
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
				
				<li><a href="${pageContext.request.contextPath}/admin/content"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-layout-text-sidebar-reverse"></i> Quản lý Nội dung</a></li>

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

					<div class="card shadow-sm">
						<div class="card-header bg-dark text-white">
							<h5 class="mb-0">
								<i class="bi bi-layout-text-sidebar-reverse"></i> Quản lý Nội
								dung Hệ thống
							</h5>
						</div>
						<div class="card-body">
							<ul class="nav nav-tabs" id="contentTabs" role="tablist">
								<li class="nav-item" role="presentation">
									<button class="nav-link active" id="news-tab"
										data-bs-toggle="tab" data-bs-target="#news" type="button"
										role="tab" aria-controls="news" aria-selected="true">
										<i class="bi bi-newspaper"></i> Quản lý Tin tức (Blog)
									</button>
								</li>
								<li class="nav-item" role="presentation">
									<button class="nav-link" id="pages-tab" data-bs-toggle="tab"
										data-bs-target="#pages" type="button" role="tab"
										aria-controls="pages" aria-selected="false">
										<i class="bi bi-file-earmark-text"></i> Quản lý Trang tĩnh
									</button>
								</li>
								<li class="nav-item" role="presentation">
									<button class="nav-link" id="banners-tab"
										data-bs-toggle="tab" data-bs-target="#banners" type="button"
										role="tab" aria-controls="banners" aria-selected="false">
										<i class="bi bi-images"></i> Quản lý Banner
									</button>
								</li>
							</ul>

							<div class="tab-content" id="contentTabsContent">
								
								<div class="tab-pane fade show active" id="news"
									role="tabpanel" aria-labelledby="news-tab">
									<div class="d-flex justify-content-end my-3">
										<a href="#" class="btn btn-success btn-sm"> <i
											class="bi bi-plus-circle"></i> Viết tin tức mới
										</a>
									</div>
									<table class="table table-hover align-middle">
										<thead class="table-dark">
											<tr>
												<th>#</th>
												<th>Tiêu đề</th>
												<th>Tác giả</th>
												<th>Ngày đăng</th>
												<th>Trạng thái</th>
												<th class="text-center">Hành động</th>
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td>Thị trường BĐS cuối năm: Những điểm sáng...</td>
												<td>Admin</td>
												<td>10/11/2025</td>
												<td><span class="badge bg-success badge-fixed-width">Đã
														đăng</span></td>
												<td class="text-center d-flex justify-content-center gap-2">
													<button class="btn btn-sm btn-info text-white" title="Sửa">
														<i class="bi bi-pencil"></i>
													</button>
													<button class="btn btn-sm btn-danger" title="Xóa">
														<i class="bi bi-trash"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>2</td>
												<td>5 lưu ý khi ký hợp đồng đặt cọc nhà đất...</td>
												<td>Admin</td>
												<td>08/11/2025</td>
												<td><span class="badge bg-secondary badge-fixed-width">Bản
														nháp</span></td>
												<td class="text-center d-flex justify-content-center gap-2">
													<button class="btn btn-sm btn-info text-white" title="Sửa">
														<i class="bi bi-pencil"></i>
													</button>
													<button class="btn btn-sm btn-danger" title="Xóa">
														<i class="bi bi-trash"></i>
													</button>
												</td>
											</tr>
										</tbody>
									</table>
								</div>

								<div class="tab-pane fade" id="pages" role="tabpanel"
									aria-labelledby="pages-tab">
									<div class="my-3">
										<p class="text-muted">Các trang này chứa nội dung cố định
											như "Giới thiệu", "Chính sách", "Liên hệ"...</p>
									</div>
									<table class="table table-hover align-middle">
										<thead class="table-dark">
											<tr>
												<th>#</th>
												<th>Tên trang</th>
												<th>Đường dẫn (Slug)</th>
												<th>Cập nhật cuối</th>
												<th class="text-center">Hành động</th>
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td>Về chúng tôi</td>
												<td>/about-us</td>
												<td>01/10/2025</td>
												<td class="text-center">
													<button class="btn btn-sm btn-info text-white" title="Sửa nội dung">
														<i class="bi bi-pencil-square"></i> Sửa nội dung
													</button>
												</td>
											</tr>
											<tr>
												<td>2</td>
												<td>Chính sách bảo mật</td>
												<td>/privacy-policy</td>
												<td>05/09/2025</td>
												<td class="text-center">
													<button class="btn btn-sm btn-info text-white" title="Sửa nội dung">
														<i class="bi bi-pencil-square"></i> Sửa nội dung
													</button>
												</td>
											</tr>
											<tr>
												<td>3</td>
												<td>Quy định đăng tin</td>
												<td>/posting-rules</td>
												<td>15/10/2025</td>
												<td class="text-center">
													<button class="btn btn-sm btn-info text-white" title="Sửa nội dung">
														<i class="bi bi-pencil-square"></i> Sửa nội dung
													</button>
												</td>
											</tr>
										</tbody>
									</table>
								</div>

								<div class="tab-pane fade" id="banners" role="tabpanel"
									aria-labelledby="banners-tab">
									<div class="d-flex justify-content-end my-3">
										<a href="#" class="btn btn-success btn-sm"> <i
											class="bi bi-plus-circle"></i> Thêm Banner mới
										</a>
									</div>
									<table class="table table-hover align-middle">
										<thead class="table-dark">
											<tr>
												<th>#</th>
												<th>Hình ảnh</th>
												<th>Vị trí</th>
												<th>Đường dẫn (Link)</th>
												<th>Trạng thái</th>
												<th class="text-center">Hành động</th>
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td><img src="https://via.placeholder.com/150x60.png?text=Banner+1"
													alt="Banner" class="banner-preview"></td>
												<td>Trang chủ (Đầu trang)</td>
												<td>/link-khuyen-mai-1</td>
												<td><span class="badge bg-success badge-fixed-width">Đang
														hiển thị</span></td>
												<td class="text-center d-flex justify-content-center gap-2">
													<button class="btn btn-sm btn-info text-white" title="Sửa">
														<i class="bi bi-pencil"></i>
													</button>
													<button class="btn btn-sm btn-danger" title="Xóa">
														<i class="bi bi-trash"></i>
													</button>
												</td>
											</tr>
											<tr>
												<td>2</td>
												<td><img src="https://via.placeholder.com/150x60.png?text=Banner+2"
													alt="Banner" class="banner-preview"></td>
												<td>Trang chi tiết (Sidebar)</td>
												<td>/link-khuyen-mai-2</td>
												<td><span class="badge bg-secondary badge-fixed-width">Đang
														ẩn</span></td>
												<td class="text-center d-flex justify-content-center gap-2">
													<button class="btn btn-sm btn-info text-white" title="Sửa">
														<i class="bi bi-pencil"></i>
													</button>
													<button class="btn btn-sm btn-danger" title="Xóa">
														<i class="bi bi-trash"></i>
													</button>
												</td>
											</tr>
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