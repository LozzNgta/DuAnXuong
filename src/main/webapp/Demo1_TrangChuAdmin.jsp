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
            <main class="p-4">
                <div class="container-fluid">
                    <h3 class="text-center text-primary mb-4">
                        Trang chủ hệ thống quản trị
                    </h3>

                    <div class="row text-center mb-4">
                        <div class="col-md-4 mb-3">
                            <div class="card shadow-sm border-success">
                                <div class="card-body">
                                    <h5 class="text-success">Bài viết</h5>
                                    <h3>0</h3>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-4 mb-3">
                            <div class="card shadow-sm border-primary">
                                <div class="card-body">
                                    <h5 class="text-primary">Lượt xem</h5>
                                    <h3>0</h3>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-4 mb-3">
                            <div class="card shadow-sm border-warning">
                                <div class="card-body">
                                    <h5 class="text-warning">Người dùng</h5>
                                    <h3>0</h3>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="text-center">
                        <h6 class="mb-3">Chức năng nhanh</h6>
                        <div class="d-flex justify-content-center gap-2">
                    </div>
                </div>
            </main>
        </div>
    </div> 
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
