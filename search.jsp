<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
    <title>Tìm kiếm sự kiện</title>
    <style>
        .out-of-stock { color: red; font-weight: bold; }
        .low-stock { color: orange; }
        .in-stock { color: green; }
        .badge-free { background-color: #28a745; color: white; padding: 2px 5px; border-radius: 3px; }
        .disabled-link { pointer-events: none; color: gray; text-decoration: none; }
    </style>
</head>
<body>

    <h2>Kết quả tìm kiếm cho: <c:out value="${keyword}" /></h2>
    <p>Tìm thấy <strong>${totalFound}</strong> sự kiện.</p>

    <c:choose>
        <c:when test="${empty events}">
            <p>Không tìm thấy sự kiện nào phù hợp.</p>
        </c:when>
        <c:otherwise>
            <table border="1" cellpadding="10" style="border-collapse: collapse; width: 100%;">
                <thead>
                    <tr style="background-color: #f2f2f2;">
                        <th>STT</th>
                        <th>Tên sự kiện</th>
                        <th>Ngày tổ chức</th>
                        <th>Giá vé</th>
                        <th>Vé còn lại</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="event" items="${events}" varStatus="status">
                        <tr>
                            <td>${status.count}</td>
                            
                            <td><c:out value="${event.name}" /></td>
                            
                            <td>${event.eventDate}</td>
                            
                            <td>
                                <c:choose>
                                    <c:when test="${event.price == 0}">
                                        <span class="badge-free">MIỄN PHÍ</span>
                                    </c:when>
                                    <c:otherwise>
                                        <fmt:formatNumber value="${event.price}" pattern="#,### VNĐ" />
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${event.remainingTickets == 0}">
                                        <span class="out-of-stock">HẾT VÉ</span>
                                    </c:when>
                                    <c:when test="${event.remainingTickets < 10}">
                                        <span class="low-stock">Sắp hết (còn ${event.remainingTickets} vé)</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="in-stock">${event.remainingTickets}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <c:url var="bookUrl" value="/events/${event.id}/book" />
                                <a href="${bookUrl}" class="${event.remainingTickets == 0 ? 'disabled-link' : ''}">
                                    Đặt vé
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

    <hr>
    <div style="font-size: 0.9em; color: #666;">
        <c:if test="${not empty events}">
            <p>Sự kiện nổi bật nhất: <strong>${fn:toUpperCase(events[0].name)}</strong></p>
        </c:if>
        <p>Độ dài từ khóa tìm kiếm: ${fn:length(keyword)} ký tự.</p>
    </div>

</body>
</html>