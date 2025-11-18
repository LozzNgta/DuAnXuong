<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý Cấu hình Hệ thống</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
<style>
.logo-preview {
	max-width: 150px;
	max-height: 50px;
	object-fit: contain;
	border: 1px solid #ddd;
	padding: 5px;
	border-radius: 0.25rem;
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

				<li><a href="${pageContext.request.contextPath}/admin/settings"
					class="text-white text-decoration-none d-block mb-2"><i
						class="bi bi-gear"></i> Cấu hình Hệ thống</a></li>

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
								<i class="bi bi-gear"></i> Quản lý Cấu hình Hệ thống
							</h5>
						</div>
						<div class="card-body">
							
							<form action="${pageContext.request.contextPath}/admin/settings" method="post" enctype="multipart/form-data">

								<ul class="nav nav-tabs" id="settingsTabs" role="tablist">
									<li class="nav-item" role="presentation">
										<button class="nav-link active" id="general-tab"
											data-bs-toggle="tab" data-bs-target="#general"
											type="button" role="tab" aria-controls="general"
											aria-selected="true">
											<i class="bi bi-house-door"></i> Cấu hình Chung & Giao diện
										</button>
									</li>
									<li class="nav-item" role="presentation">
										<button class="nav-link" id="seo-tab" data-bs-toggle="tab"
											data-bs-target="#seo" type="button" role="tab"
											aria-controls="seo" aria-selected="false">
											<i class="bi bi-globe"></i> SEO & Mạng xã hội
										</button>
									</li>
									<li class="nav-item" role="presentation">
										<button class="nav-link" id="business-tab"
											data-bs-toggle="tab" data-bs-target="#business"
											type="button" role="tab" aria-controls="business"
											aria-selected="false">
											<i class="bi bi-currency-dollar"></i> Cấu hình Nghiệp vụ
										</button>
									</li>
								</ul>
	
								<div class="tab-content border border-top-0 p-4 rounded-bottom">
									
									<div class="tab-pane fade show active" id="general"
										role="tabpanel" aria-labelledby="general-tab">
										<h6 class="fw-bold text-primary">Thông tin cơ bản</h6>
										<div class="row mb-3">
											<div class="col-md-6">
												<label for="siteName" class="form-label">Tên Website</label>
												<input type="text" class="form-control" id="siteName" name="siteName" value="Dự Án Bất Động Sản Pro">
											</div>
											<div class="col-md-6">
												<label for="siteSlogan" class="form-label">Slogan</label>
												<input type="text" class="form-control" id="siteSlogan" name="siteSlogan" value="Nơi kết nối cơ hội đầu tư">
											</div>
										</div>
										
										<div class="row mb-4">
											<div class="col-md-6">
												<label for="siteEmail" class="form-label">Email Liên hệ/Hỗ trợ</label>
												<input type="email" class="form-control" id="siteEmail" name="siteEmail" value="support@dabs-pro.vn">
											</div>
											<div class="col-md-6">
												<label for="siteHotline" class="form-label">Hotline</label>
												<input type="tel" class="form-control" id="siteHotline" name="siteHotline" value="0800 123 456">
											</div>
										</div>

										<h6 class="fw-bold text-primary">Logo & Biểu tượng</h6>
										<div class="row mb-3 align-items-center">
											<div class="col-md-6">
												<label for="logoFile" class="form-label">Logo Website</label>
												<input type="file" class="form-control" id="logoFile" name="logoFile">
											</div>
											<div class="col-md-6">
												<label class="form-label">Xem trước:</label><br>
												<img src="https://via.placeholder.com/150x50.png?text=Logo" alt="Logo Preview" class="logo-preview">
											</div>
										</div>
									</div>
	
									<div class="tab-pane fade" id="seo" role="tabpanel"
										aria-labelledby="seo-tab">
										<h6 class="fw-bold text-success">Cấu hình SEO</h6>
										<div class="mb-3">
											<label for="metaDesc" class="form-label">Meta Description (Mặc định)</label>
											<textarea class="form-control" id="metaDesc" name="metaDesc" rows="3">Tìm kiếm, mua bán, cho thuê các dự án và tin đăng bất động sản uy tín hàng đầu Việt Nam.</textarea>
										</div>
										<div class="mb-4">
											<label for="metaKeywords" class="form-label">Meta Keywords (Phân tách bằng dấu phẩy)</label>
											<input type="text" class="form-control" id="metaKeywords" name="metaKeywords" value="bất động sản, nhà đất, dự án, thuê nhà, mua bán">
										</div>

										<h6 class="fw-bold text-success">Mạng xã hội</h6>
										<div class="mb-3">
											<label for="socialFb" class="form-label"><i class="bi bi-facebook"></i> Link Facebook</label>
											<input type="url" class="form-control" id="socialFb" name="socialFb" value="https://facebook.com/dabs-pro">
										</div>
										<div class="mb-3">
											<label for="socialZalo" class="form-label"><i class="bi bi-telephone-fill"></i> Link Zalo/Hotline Zalo</label>
											<input type="text" class="form-control" id="socialZalo" name="socialZalo" value="0800123456">
										</div>
									</div>
	
									<div class="tab-pane fade" id="business" role="tabpanel"
										aria-labelledby="business-tab">
										<h6 class="fw-bold text-danger">Quy định về Tin đăng</h6>
										<div class="row mb-3">
											<div class="col-md-6">
												<label for="maxPostsPerUser" class="form-label">Số lượng tin đăng tối đa/Tài khoản thường</label>
												<input type="number" class="form-control" id="maxPostsPerUser" name="maxPostsPerUser" value="5" min="1">
											</div>
											<div class="col-md-6">
												<label for="defaultPostExpiryDays" class="form-label">Số ngày hết hạn mặc định của tin đăng</label>
												<input type="number" class="form-control" id="defaultPostExpiryDays" name="defaultPostExpiryDays" value="30" min="7">
											</div>
										</div>

										<h6 class="fw-bold text-danger mt-4">Quy định Giao dịch/Dịch vụ</h6>
										<div class="row mb-3">
											<div class="col-md-6">
												<label for="vipPostMultiplier" class="form-label">Hệ số nhân phí tin VIP (X lần tin thường)</label>
												<input type="number" class="form-control" id="vipPostMultiplier" name="vipPostMultiplier" value="2.5" step="0.1" min="1">
												<div class="form-text">Ví dụ: Tin thường 10k/ngày, hệ số 2.5 -> Tin VIP 25k/ngày.</div>
											</div>
											<div class="col-md-6">
												<label for="transactionFee" class="form-label">Phí dịch vụ/Hoa hồng mặc định (%)</label>
												<input type="number" class="form-control" id="transactionFee" name="transactionFee" value="1.0" step="0.1" min="0">
												<div class="form-text">Áp dụng cho các giao dịch được thực hiện qua hệ thống (nếu có).</div>
											</div>
										</div>
									</div>
								</div>
								
								<div class="mt-4 text-center">
									<button type="submit" class="btn btn-primary btn-lg">
										<i class="bi bi-save"></i> Lưu Cấu hình Hệ thống
									</button>
								</div>
							</form>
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