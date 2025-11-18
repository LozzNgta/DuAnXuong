<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Hệ thống</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">
    <div class="d-flex">
        <aside class="d-flex flex-column p-3 bg-dark text-white" style="width: 250px; min-height: 100vh;">
            <h5 class="text-center mb-4">Dashboard</h5>
            <ul class="list-unstyled">
                <li><a href="${pageContext.request.contextPath}/admin"
                    class="text-white text-decoration-none d-block mb-2"><i class="bi bi-house"></i> Trang chủ</a></li>

                <li><a href="${pageContext.request.contextPath}/admin/posts"
                    class="text-white text-decoration-none d-block mb-2"><i class="bi bi-file-earmark-text"></i> Quản lý bài viết</a></li>

                <li><a href="${pageContext.request.contextPath}/admin/category"
                    class="text-white text-decoration-none d-block mb-2"><i class="bi bi-tags"></i> Quản lý danh mục</a></li>

                <li><a href="${pageContext.request.contextPath}/admin/users-list"
                    class="text-white text-decoration-none d-block mb-2"><i class="bi bi-people"></i> Quản lý người dùng</a></li>

                <li><a href="${pageContext.request.contextPath}/admin/profile"
                    class="text-white text-decoration-none d-block"><i class="bi bi-person-circle"></i> Hồ sơ cá nhân</a></li>
            </ul>
        </aside>
        <div class="flex-grow-1">
            <header class="navbar navbar-light bg-dark px-3 m-2 rounded">
                <div class="container-fluid">
                    <a href="${pageContext.request.contextPath}/admin" class="btn btn-sm btn-outline-light me-3">
                        <i class="bi bi-house"></i>
                    </a>

                    <span class="navbar-text text-light">
                        Xin chào, <strong>Admin</strong>
                    </span>

                    <div class="d-flex ms-auto">
                        <form class="d-flex me-2" role="search">
                            <div class="input-group input-group-sm" style="width: 275px;">
                                <input type="text" class="form-control" placeholder="Tìm bài viết...">
                                <button class="btn btn-outline-secondary" type="button">
                                    <i class="bi bi-search"></i>
                                </button>
                            </div>
                        </form>

                        <a href="${pageContext.request.contextPath}/logout" class="btn text-light btn-sm bg-primary">
                            Đăng xuất
                        </a>
                    </div>
                </div>
            </header>
            <main class="container my-5">
		<div class="user-profile-container">
			<h3 class="mb-4 text-primary text-center">
				<i class="bi bi-person-circle me-2"></i> Hồ sơ Cá nhân
			</h3>

			<div class="row justify-content-center">
				<div class="col-lg-8">
					<form id="profile-form-all" method="POST"
						action="${pageContext.request.contextPath}/admin/profile">

						<div class="card shadow-sm p-3">
							<div class="card-body">

								<!-- Thông tin cá nhân -->
								<div class="section-info">
									<h6 class="text-success p-2 mb-3 rounded border-bottom border-success">
										<i class="bi bi-info-circle me-1"></i> Cập nhật Thông tin Cơ bản
									</h6>

									<div class="row g-3">
										<div class="col-md-6">
											<label for="name" class="form-label">Họ tên</label>
											<input type="text"
												class="form-control ${not empty bean.errors['name'] ? 'is-invalid' : ''}"
												id="name" name="name"
												value="${bean.name != null ? bean.name : user.name}">
											<small class="text-danger">${bean.errors['name']}</small>
										</div>

										<div class="col-md-6">
											<label for="email" class="form-label">Email</label>
											<input type="email"
												class="form-control ${not empty bean.errors['email'] ? 'is-invalid' : ''}"
												id="email" name="email"
												value="${bean.email != null ? bean.email : user.email}">
											<small class="text-danger">${bean.errors['email']}</small>
										</div>

										<div class="col-md-6">
											<label for="phone" class="form-label">Số điện thoại</label>
											<input type="tel"
												class="form-control ${not empty bean.errors['phone'] ? 'is-invalid' : ''}"
												id="phone" name="phone"
												value="${bean.phone != null ? bean.phone : user.phone}">
											<small class="text-danger">${bean.errors['phone']}</small>
										</div>

										<div class="col-md-6">
											<label for="birthday" class="form-label">Ngày sinh</label>
											<input type="date"
												class="form-control ${not empty bean.errors['birthday'] ? 'is-invalid' : ''}"
												id="birthday" name="birthday"
												value="${bean.birthday != null ? bean.birthday : user.birthDay}">
											<small class="text-danger">${bean.errors['birthday']}</small>
										</div>

										<div class="col-md-12">
											<label class="form-label d-block">Giới tính</label>
											<c:set var="currentGender"
												value="${bean.gender != null ? bean.gender : user.gender}" />
											<div class="form-check form-check-inline">
												<input class="form-check-input" type="radio" name="gender"
													id="gender-male" value="0"
													${currentGender == 0 ? 'checked' : ''}>
												<label class="form-check-label" for="gender-male">Nam</label>
											</div>
											<div class="form-check form-check-inline">
												<input class="form-check-input" type="radio" name="gender"
													id="gender-female" value="1"
													${currentGender == 1 ? 'checked' : ''}>
												<label class="form-check-label" for="gender-female">Nữ</label>
											</div>
											<small class="text-danger d-block">${bean.errors['gender']}</small>
										</div>
									</div>
								</div>

								<!-- Đổi mật khẩu -->
								<div class="section-password">
									<h6 class="text-warning p-2 mb-3 rounded border-bottom border-warning">
										<i class="bi bi-key me-1"></i> Đổi Mật khẩu (Không bắt buộc)
									</h6>

									<div class="row g-3">
										<div class="col-12">
											<label for="oldPass" class="form-label">Mật khẩu hiện tại</label>
											<input type="password"
												class="form-control ${not empty bean.errors['oldPass'] ? 'is-invalid' : ''}"
												id="oldPass" name="oldPass" value="${bean.oldPass}">
											<small class="text-danger">${bean.errors['oldPass']}</small>
										</div>

										<div class="col-md-6">
											<label for="newPass" class="form-label">Mật khẩu mới</label>
											<input type="password"
												class="form-control ${not empty bean.errors['newPass'] ? 'is-invalid' : ''}"
												id="newPass" name="newPass" value="${bean.newPass}">
											<small class="text-danger">${bean.errors['newPass']}</small>
										</div>

										<div class="col-md-6">
											<label for="confirmPass" class="form-label">Xác nhận mật khẩu mới</label>
											<input type="password"
												class="form-control ${not empty bean.errors['confirmPass'] ? 'is-invalid' : ''}"
												id="confirmPass" name="confirmPass" value="${bean.confirmPass}">
											<small class="text-danger">${bean.errors['confirmPass']}</small>
										</div>
									</div>
								</div>

								<hr />
								<div class="d-flex justify-content-center pt-3">
									<button type="submit" class="btn btn-primary">
										Lưu tất cả thay đổi
									</button>
								</div>
							</div>
						</div>
					</form>
				</div>
			</div>
		</div>
	</main>
        </div>
    </div> 
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>