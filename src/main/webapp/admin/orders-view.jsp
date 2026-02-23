<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Orders - Cafeteria Admin</title>
    
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- FontAwesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            /* Colors from reference image */
            --primary-purple: #7C5CDB;
            --primary-pink: #E84393;
            --accent-cyan: #4FD1C5;
            --dark-bg: #1E1E2E;
            --darker-bg: #16161F;
            --card-bg: rgba(255, 255, 255, 0.95);
            --text-light: #E0E0E0;
            --text-muted: #A0A0B0;
            --shadow-soft: 0 8px 32px rgba(0, 0, 0, 0.3);
            --shadow-hover: 0 16px 48px rgba(124, 92, 219, 0.4);
            --gradient-purple-pink: linear-gradient(135deg, #7C5CDB, #E84393);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
            padding: 2rem 0;
        }
        
        body::before {
            content: '';
            position: fixed;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(232, 67, 147, 0.15) 0%, transparent 70%);
            animation: rotate 30s linear infinite;
            pointer-events: none;
            z-index: 0;
        }
        
        body::after {
            content: '';
            position: fixed;
            bottom: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(79, 209, 197, 0.1) 0%, transparent 70%);
            animation: rotate 40s linear infinite reverse;
            pointer-events: none;
            z-index: 0;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        /* Main Container */
        .main-container {
            max-width: 1600px;
            margin: 0 auto;
            padding: 0 2rem;
            position: relative;
            z-index: 10;
        }
        
        /* Page Header */
        .page-header {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-soft);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border: 2px solid rgba(255, 255, 255, 0.3);
            animation: slideDown 0.6s ease-out;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .page-title {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        
        .page-title-icon {
            width: 60px;
            height: 60px;
            border-radius: 16px;
            background: var(--gradient-purple-pink);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            color: white;
            box-shadow: 0 8px 24px rgba(124, 92, 219, 0.4);
        }
        
        .page-title h2 {
            font-size: 2rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin: 0;
        }
        
        .page-title p {
            color: #6c757d;
            margin: 0;
            font-size: 0.95rem;
        }
        
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.875rem 1.75rem;
            background: rgba(108, 117, 125, 0.1);
            color: #6c757d;
            border: 2px solid rgba(108, 117, 125, 0.3);
            border-radius: 16px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            background: rgba(108, 117, 125, 0.2);
            color: #495057;
            border-color: #6c757d;
            transform: translateY(-2px);
        }
        
        /* Orders Card */
        .orders-card {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            box-shadow: var(--shadow-soft);
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
            animation: slideUp 0.6s ease-out 0.2s both;
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .orders-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: var(--gradient-purple-pink);
        }
        
        /* Table Container */
        .table-container {
            overflow-x: auto;
        }
        
        /* Orders Table */
        .orders-table {
            width: 100%;
            margin: 0;
        }
        
        .orders-table thead {
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.1), rgba(232, 67, 147, 0.1));
            position: sticky;
            top: 0;
            z-index: 10;
        }
        
        .orders-table thead th {
            padding: 1.5rem 1.25rem;
            font-weight: 600;
            color: #2d3748;
            font-size: 0.875rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border: none;
            white-space: nowrap;
        }
        
        .orders-table tbody tr {
            border-bottom: 1px solid rgba(124, 92, 219, 0.1);
            transition: all 0.3s ease;
        }
        
        .orders-table tbody tr:hover {
            background: rgba(124, 92, 219, 0.05);
            transform: scale(1.01);
        }
        
        .orders-table tbody tr:last-child {
            border-bottom: none;
        }
        
        .orders-table tbody td {
            padding: 1.25rem;
            color: #2d3748;
            border: none;
            vertical-align: middle;
        }
        
        /* Order ID */
        .order-id {
            font-weight: 700;
            color: var(--primary-purple);
            font-size: 0.95rem;
        }
        
        /* Employee Info */
        .employee-info {
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }
        
        .employee-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--gradient-purple-pink);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 0.9rem;
        }
        
        .employee-details {
            display: flex;
            flex-direction: column;
        }
        
        .employee-name {
            font-weight: 600;
            color: #2d3748;
            font-size: 0.95rem;
        }
        
        .employee-id {
            font-size: 0.8rem;
            color: #6c757d;
        }
        
        /* Date & Session */
        .order-date {
            color: #2d3748;
            font-weight: 500;
        }
        
        .session-badge {
            display: inline-block;
            padding: 0.4rem 0.9rem;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .session-breakfast {
            background: linear-gradient(135deg, rgba(255, 193, 7, 0.15), rgba(255, 193, 7, 0.1));
            color: #f59e0b;
            border: 1px solid rgba(255, 193, 7, 0.3);
        }
        
        .session-lunch {
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.15), rgba(16, 185, 129, 0.1));
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.3);
        }
        
        .session-evening {
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.15), rgba(124, 92, 219, 0.1));
            color: var(--primary-purple);
            border: 1px solid rgba(124, 92, 219, 0.3);
        }
        
        /* Amount */
        .order-amount {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--primary-purple);
        }
        
        /* Status Badges */
        .status-badge {
            display: inline-block;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .status-placed {
            background: linear-gradient(135deg, rgba(255, 193, 7, 0.2), rgba(255, 193, 7, 0.1));
            color: #f59e0b;
            border: 1px solid rgba(255, 193, 7, 0.4);
        }
        
        .status-accepted {
            background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(59, 130, 246, 0.1));
            color: #3b82f6;
            border: 1px solid rgba(59, 130, 246, 0.4);
        }
        
        .status-preparing {
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.2), rgba(124, 92, 219, 0.1));
            color: var(--primary-purple);
            border: 1px solid rgba(124, 92, 219, 0.4);
        }
        
        .status-ready {
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.2), rgba(16, 185, 129, 0.1));
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.4);
        }
        
        .status-delivered {
            background: linear-gradient(135deg, rgba(107, 114, 128, 0.2), rgba(107, 114, 128, 0.1));
            color: #6b7280;
            border: 1px solid rgba(107, 114, 128, 0.4);
        }
        
        .status-cancelled {
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.2), rgba(239, 68, 68, 0.1));
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.4);
        }
        
        /* Action Form */
        .action-form {
            display: flex;
            gap: 0.5rem;
            align-items: center;
        }
        
        .status-select {
            padding: 0.5rem 0.75rem;
            border: 2px solid rgba(124, 92, 219, 0.2);
            border-radius: 12px;
            font-size: 0.85rem;
            font-family: 'Poppins', sans-serif;
            color: #2d3748;
            background: rgba(255, 255, 255, 0.8);
            transition: all 0.3s ease;
            cursor: pointer;
            min-width: 130px;
        }
        
        .status-select:focus {
            outline: none;
            border-color: var(--primary-purple);
            background: white;
            box-shadow: 0 0 0 3px rgba(124, 92, 219, 0.1);
        }
        
        .update-btn {
            padding: 0.5rem 0.75rem;
            background: var(--gradient-purple-pink);
            color: white;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            min-width: 40px;
            height: 40px;
        }
        
        .update-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(124, 92, 219, 0.4);
        }
        
        .update-btn:active {
            transform: translateY(0);
        }
        
        /* Empty State */
        .empty-state {
            padding: 6rem 2rem;
            text-align: center;
        }
        
        .empty-icon {
            width: 120px;
            height: 120px;
            margin: 0 auto 2rem;
            border-radius: 50%;
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.1), rgba(232, 67, 147, 0.1));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
            color: var(--primary-purple);
            animation: pulse-icon 2s ease-in-out infinite;
        }
        
        @keyframes pulse-icon {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }
        
        .empty-state h3 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 0.75rem;
        }
        
        .empty-state p {
            font-size: 1rem;
            color: #6c757d;
            margin: 0;
        }
        
        /* Responsive Design */
        @media (max-width: 1200px) {
            .orders-table thead th,
            .orders-table tbody td {
                padding: 1rem 0.75rem;
                font-size: 0.85rem;
            }
        }
        
        @media (max-width: 768px) {
            .main-container {
                padding: 0 1rem;
            }
            
            .page-header {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }
            
            .page-title {
                flex-direction: column;
            }
            
            .page-title h2 {
                font-size: 1.5rem;
            }
            
            .orders-card {
                border-radius: 16px;
            }
            
            .orders-table {
                font-size: 0.8rem;
            }
            
            .orders-table thead th,
            .orders-table tbody td {
                padding: 0.75rem 0.5rem;
            }
            
            .employee-avatar {
                width: 32px;
                height: 32px;
                font-size: 0.75rem;
            }
            
            .status-select {
                min-width: 100px;
                font-size: 0.75rem;
            }
        }
        
        /* Loading Animation */
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
        .update-btn.loading {
            pointer-events: none;
            opacity: 0.7;
        }
        
        .update-btn.loading i {
            animation: spin 0.6s linear infinite;
        }
    </style>
</head>
<body>
    <div class="main-container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="page-title">
                <div class="page-title-icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <div>
                    <h2>Order Management</h2>
                    <p>View and manage all customer orders</p>
                </div>
            </div>
            <a href="${pageContext.request.contextPath}/admin/dashboard-view.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>
        
        <!-- Orders Card -->
        <div class="orders-card">
            <div class="table-container">
                <table class="orders-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Employee</th>
                            <th>Order Date</th>
                            <th>Session</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Update Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty orderList}">
                                <tr>
                                    <td colspan="7">
                                        <div class="empty-state">
                                            <div class="empty-icon">
                                                <i class="fas fa-inbox"></i>
                                            </div>
                                            <h3>No Orders Yet</h3>
                                            <p>Orders will appear here once customers start placing them</p>
                                        </div>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${orderList}" var="order">
                                    <tr>
                                        <!-- Order ID -->
                                        <td>
                                            <span class="order-id">#${order.id}</span>
                                        </td>
                                        
                                        <!-- Employee Info -->
                                        <td>
                                            <div class="employee-info">
                                                <div class="employee-avatar">
                                                    ${order.employeeName.substring(0, 1)}
                                                </div>
                                                <div class="employee-details">
                                                    <span class="employee-name">${order.employeeName}</span>
                                                    <span class="employee-id">ID: ${order.employeeId}</span>
                                                </div>
                                            </div>
                                        </td>
                                        
                                        <!-- Order Date -->
                                        <td>
                                            <span class="order-date">${order.orderDate}</span>
                                        </td>
                                        
                                        <!-- Session -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${order.sessionType == 'BREAKFAST'}">
                                                    <span class="session-badge session-breakfast">Breakfast</span>
                                                </c:when>
                                                <c:when test="${order.sessionType == 'LUNCH'}">
                                                    <span class="session-badge session-lunch">Lunch</span>
                                                </c:when>
                                                <c:when test="${order.sessionType == 'EVENING'}">
                                                    <span class="session-badge session-evening">Evening</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="session-badge">${order.sessionType}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        
                                        <!-- Total Amount -->
                                        <td>
                                            <span class="order-amount">₹${order.totalAmount}</span>
                                        </td>
                                        
                                        <!-- Current Status -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${order.status == 'PLACED'}">
                                                    <span class="status-badge status-placed">Placed</span>
                                                </c:when>
                                                <c:when test="${order.status == 'ACCEPTED'}">
                                                    <span class="status-badge status-accepted">Accepted</span>
                                                </c:when>
                                                <c:when test="${order.status == 'PREPARING'}">
                                                    <span class="status-badge status-preparing">Preparing</span>
                                                </c:when>
                                                <c:when test="${order.status == 'READY'}">
                                                    <span class="status-badge status-ready">Ready</span>
                                                </c:when>
                                                <c:when test="${order.status == 'DELIVERED'}">
                                                    <span class="status-badge status-delivered">Delivered</span>
                                                </c:when>
                                                <c:when test="${order.status == 'CANCELLED'}">
                                                    <span class="status-badge status-cancelled">Cancelled</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge">${order.status}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        
                                        <!-- Action: Update Status Form -->
                                        <td>
                                            <form action="${pageContext.request.contextPath}/admin/orders" method="post" class="action-form">
                                                <input type="hidden" name="orderId" value="${order.id}">
                                                <select name="status" class="status-select">
                                                    <option value="PLACED" ${order.status == 'PLACED' ? 'selected' : ''}>Placed</option>
                                                    <option value="ACCEPTED" ${order.status == 'ACCEPTED' ? 'selected' : ''}>Accepted</option>
                                                    <option value="PREPARING" ${order.status == 'PREPARING' ? 'selected' : ''}>Preparing</option>
                                                    <option value="READY" ${order.status == 'READY' ? 'selected' : ''}>Ready</option>
                                                    <option value="DELIVERED" ${order.status == 'DELIVERED' ? 'selected' : ''}>Delivered</option>
                                                    <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                                                </select>
                                                <button type="submit" class="update-btn">
                                                    <i class="fas fa-check"></i>
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Form Submit Animation (NO TEMPLATE LITERALS) -->
    <script>
        document.querySelectorAll('.action-form').forEach(function(form) {
            form.addEventListener('submit', function(e) {
                var btn = this.querySelector('.update-btn');
                btn.classList.add('loading');
            });
        });
    </script>
</body>
</html>