<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý bài viết</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
<style>
.status-badge {
	min-width: 80px;
	display: inline-block;
	text-align: center;
}
</style>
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
								<div
					class="d-flex justify-content-end align-items-center mb-3 gap-2 flex-wrap">
					<form class="d-flex align-items-center gap-2">
						<div class="input-group input-group-sm" style="width: 400px;">
							<input type="text" class="form-control"
								placeholder="Tìm bài viết...">
							<button class="btn btn-outline-secondary" type="button">
								<i class="bi bi-search"></i>
							</button>
						</div>
					</form>
				</div>

				<div class="card mb-4">
					<div
						class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
						<span>Danh sách bài viết</span>
						<div>
							<button class="btn btn-sm btn-secondary">
								<i class="bi bi-arrow-clockwise"></i> Làm mới
							</button>
						</div>
					</div>

					<div class="card-body p-0">
						<table class="table table-striped align-middle text-center mb-0">
							<thead class="table-dark">
								<tr>
									<th>#</th>
									<th>Ảnh</th>
									<th>Bài viết</th>
									<th>Tác giả</th>
									<th>Lượt xem</th>
									<th>Lượt thích</th>
									<th>Trạng thái</th>
									<th>Hành động</th>
								</tr>
							</thead>

							<tbody>
								<c:if test="${empty news}">
									<tr>
										<td colspan="8" class="text-muted text-center">Không tìm
											thấy bài viết nào phù hợp</td>
									</tr>
								</c:if>

								<c:forEach items="${news}" var="item" varStatus="loop">
									<tr>
										<th>${loop.index + 1}</th>
										<td><c:if test="${not empty item.image}">
												<img
													src="${pageContext.request.contextPath}/assets/images/${item.image}"
													alt="${item.title}"
													style="width: 75px; height: 50px; object-fit: cover;">
											</c:if> <c:if test="${empty item.image}">
												<i class="bi bi-image-fill text-muted"
													style="font-size: 1.5rem;"></i>
											</c:if></td>

										<td class="text-start">
											<div class="text-secondary small mb-1">
												<i class="bi bi-calendar3"></i> ${item.createDate}
											</div> <a href="#"
											class="text-decoration-none text-dark fw-semibold d-block">
												<c:set var="maxLen" value="35" /> <c:choose>
													<c:when test="${fn:length(item.title) > maxLen}">
                                                        ${fn:substring(item.title, 0, maxLen)}...
                                                    </c:when>
													<c:otherwise>${item.title}</c:otherwise>
												</c:choose>
										</a>
											<div class="text-secondary small">${item.category.name}</div>
										</td>

										<td>${item.users.name}</td>
										<td>${item.viewCount}</td>
										<td>${item.favCount}</td>

										<td><c:choose>
												<c:when test="${item.active}">
													<span class="badge bg-success status-badge">Đã đăng</span>
												</c:when>
												<c:otherwise>
													<span class="badge bg-warning text-dark status-badge">Xét duyệt</span>
												</c:otherwise>
											</c:choose></td>

										<td>
											<div class="d-flex justify-content-center gap-2">
												<!-- Nút xem chi tiết -->
												<button type="button" class="btn btn-sm btn-info text-white"
													data-bs-toggle="modal"
													data-bs-target="#detailModal${item.id}">
													<i class="bi bi-eye"></i>
												</button>

												<!-- Nút đổi trạng thái: check/ban -->
												<form
													action="${pageContext.request.contextPath}/admin/posts"
													method="post" class="m-0">
													<input type="hidden" name="id" value="${item.id}">
													<c:choose>
														<c:when test="${item.active}">
															<button type="submit"
																class="btn btn-sm bg-danger text-white"
																title="Ẩn bài viết">
																<i class="bi bi-ban"></i>
															</button>
														</c:when>
														<c:otherwise>
															<button type="submit"
																class="btn btn-sm bg-success text-white"
																title="Duyệt bài">
																<i class="bi bi-check-square"></i>
															</button>
														</c:otherwise>
													</c:choose>
												</form>
											</div> <!-- Modal chi tiết -->
											<div class="modal fade" id="detailModal${item.id}"
												tabindex="-1" aria-hidden="true">
												<div class="modal-dialog modal-lg modal-dialog-centered">
													<div class="modal-content border-0 shadow">
														<div class="modal-header bg-primary text-white">
															<h5 class="modal-title">
																<i class="bi bi-file-earmark-text me-2"></i>Chi tiết bài
																viết
															</h5>
															<button type="button" class="btn-close btn-close-white"
																data-bs-dismiss="modal"></button>
														</div>

														<div class="modal-body bg-light">
															<h4 class="fw-bold text-dark mb-2">${item.title}</h4>

															<div
																class="d-flex justify-content-between align-items-center flex-wrap small mb-2 text-secondary">
																<div>
																	<i class="bi bi-person me-1"></i>${item.users.name} <span
																		class="mx-2"> - </span> <i
																		class="bi bi-calendar3 me-1"></i>${item.createDate}
																</div>
																<div>
																	<i class="bi bi-eye me-1"></i>${item.viewCount} <span
																		class="mx-2"></span> <i
																		class="bi bi-heart text-danger me-1"></i>${item.favCount}
																</div>
															</div>

															<div class="mb-3 text-start small text-secondary">
																<i class="bi bi-folder2 me-1"></i> Danh mục: <span
																	class="fw-semibold text-dark">${item.category.name}</span>
															</div>

															<div class="text-center mb-3">
																<c:choose>
																	<c:when test="${not empty item.image}">
																		<img
																			src="${pageContext.request.contextPath}/assets/images/${item.image}"
																			alt="${item.title}"
																			class="img-fluid rounded shadow-sm border"
																			style="max-height: 320px; object-fit: cover;">
																	</c:when>
																	<c:otherwise>
																		<div
																			class="text-muted fst-italic p-5 border rounded bg-white shadow-sm">
																			Không có ảnh</div>
																	</c:otherwise>
																</c:choose>
															</div>

															<div>
																<h6 class="fw-bold mb-2">
																	<i class="bi bi-journal-text me-2"></i>Nội dung
																</h6>
																<div class="border bg-white rounded p-3 shadow-sm"
																	style="max-height: 300px; overflow-y: auto;">
																	<c:out value="${item.content}" escapeXml="false" />
																</div>
															</div>
														</div>

														<div class="modal-footer bg-white">
															<div
																class="d-flex justify-content-between align-items-center w-100">
																<div>
																	<c:choose>
																		<c:when test="${item.active}">
																			<span class="badge bg-success"><i
																				class="bi bi-check-circle"></i> Đã đăng</span>
																		</c:when>
																		<c:otherwise>
																			<span class="badge bg-warning text-dark"><i
																				class="bi bi-clock"></i> Chờ duyệt</span>
																		</c:otherwise>
																	</c:choose>
																</div>
																<button type="button" class="btn btn-secondary"
																	data-bs-dismiss="modal">
																	<i class="bi bi-x-circle"></i> Đóng
																</button>
															</div>
														</div>
													</div>
												</div>
											</div>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>
				</div>
            </main>
        </div>
    </div> 
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
