<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Menu - Cafeteria Admin</title>
    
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
            --card-bg: rgba(45, 45, 65, 0.6);
            --card-hover: rgba(55, 55, 75, 0.7);
            --text-light: #E0E0E0;
            --text-muted: #A0A0B0;
            --shadow-soft: 0 8px 32px rgba(0, 0, 0, 0.3);
            --shadow-hover: 0 16px 48px rgba(124, 92, 219, 0.4);
            --gradient-purple-pink: linear-gradient(135deg, #7C5CDB, #E84393);
            --gradient-card: linear-gradient(135deg, rgba(124, 92, 219, 0.1), rgba(232, 67, 147, 0.1));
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
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        /* Header Section */
        .page-header {
            background: rgba(30, 30, 46, 0.85);
            backdrop-filter: blur(20px);
            padding: 1.5rem 0;
            margin-bottom: 2rem;
            box-shadow: 0 4px 24px rgba(0, 0, 0, 0.2);
            border-bottom: 2px solid rgba(124, 92, 219, 0.3);
            position: relative;
            z-index: 100;
        }
        
        .header-content {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .back-link {
            display: inline-flex;
            align-items: center;
            color: var(--text-light);
            text-decoration: none;
            font-weight: 500;
            padding: 0.75rem 1.5rem;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }
        
        .back-link:hover {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            transform: translateX(-5px);
            border-color: var(--primary-purple);
        }
        
        .back-link i {
            margin-right: 0.5rem;
        }
        
        .page-title {
            color: var(--text-light);
            font-size: 1.5rem;
            font-weight: 600;
        }
        
        .add-new-btn {
            display: inline-flex;
            align-items: center;
            padding: 0.875rem 2rem;
            background: var(--gradient-purple-pink);
            color: white;
            text-decoration: none;
            border-radius: 50px;
            font-weight: 600;
            box-shadow: 0 8px 24px rgba(124, 92, 219, 0.4);
            transition: all 0.3s ease;
            border: none;
        }
        
        .add-new-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 32px rgba(124, 92, 219, 0.6);
            color: white;
        }
        
        .add-new-btn i {
            margin-right: 0.5rem;
            font-size: 1rem;
        }
        
        /* Main Container */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem 3rem;
            position: relative;
            z-index: 10;
        }
        
        /* Section Title */
        .section-header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-soft);
        }
        
        .section-header h2 {
            font-size: 2rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.5rem;
        }
        
        .section-header p {
            color: #6c757d;
            margin: 0;
        }
        
        /* Menu Grid */
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        
        /* Menu Item Card */
        .menu-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 1.5rem;
            box-shadow: var(--shadow-soft);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }
        
        .menu-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--gradient-purple-pink);
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }
        
        .menu-card:hover {
            transform: translateY(-12px) scale(1.02);
            box-shadow: var(--shadow-hover);
            border-color: rgba(124, 92, 219, 0.3);
        }
        
        .menu-card:hover::before {
            transform: scaleX(1);
        }
        
        /* Food Icon */
        .food-icon {
            width: 100px;
            height: 100px;
            margin: 0 auto 1.25rem;
            border-radius: 20px;
            background: var(--gradient-card);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            position: relative;
            overflow: hidden;
        }
        
        .food-icon::before {
            content: '';
            position: absolute;
            inset: 0;
            background: var(--gradient-purple-pink);
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        
        .menu-card:hover .food-icon::before {
            opacity: 0.2;
        }
        
        .food-icon i {
            color: var(--primary-purple);
            transition: all 0.3s ease;
            position: relative;
            z-index: 1;
        }
        
        .menu-card:hover .food-icon i {
            transform: scale(1.1) rotate(-5deg);
            color: var(--primary-pink);
        }
        
        /* Type Badge */
        .type-badge {
            position: absolute;
            top: 1rem;
            right: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .type-badge.veg {
            background: rgba(16, 185, 129, 0.15);
            color: #10b981;
            border: 2px solid #10b981;
        }
        
        .type-badge.non-veg {
            background: rgba(239, 68, 68, 0.15);
            color: #ef4444;
            border: 2px solid #ef4444;
        }
        
        .type-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
        }
        
        .type-badge.veg .type-dot {
            background: #10b981;
        }
        
        .type-badge.non-veg .type-dot {
            background: #ef4444;
        }
        
        /* Card Content */
        .card-content {
            text-align: center;
        }
        
        .item-name {
            font-size: 1.35rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 0.5rem;
            line-height: 1.3;
        }
        
        .item-description {
            font-size: 0.9rem;
            color: #6c757d;
            margin-bottom: 1rem;
            line-height: 1.5;
            height: 2.7rem;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }
        
        .item-price {
            font-size: 1.75rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 1.25rem;
        }
        
        /* Action Buttons */
        .card-actions {
            display: flex;
            gap: 0.75rem;
        }
        
        .action-btn {
            flex: 1;
            padding: 0.75rem;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }
        
        .edit-btn {
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.15), rgba(124, 92, 219, 0.05));
            color: var(--primary-purple);
            border-color: rgba(124, 92, 219, 0.3);
        }
        
        .edit-btn:hover {
            background: var(--primary-purple);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(124, 92, 219, 0.4);
        }
        
        .delete-btn {
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.15), rgba(239, 68, 68, 0.05));
            color: #ef4444;
            border-color: rgba(239, 68, 68, 0.3);
        }
        
        .delete-btn:hover {
            background: #ef4444;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(239, 68, 68, 0.4);
        }
        
        /* Empty State */
        .empty-state {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 4rem 2rem;
            text-align: center;
            box-shadow: var(--shadow-soft);
        }
        
        .empty-icon {
            width: 150px;
            height: 150px;
            margin: 0 auto 2rem;
            border-radius: 50%;
            background: var(--gradient-card);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
            color: var(--primary-purple);
        }
        
        .empty-state h3 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 1rem;
        }
        
        .empty-state p {
            font-size: 1.1rem;
            color: #6c757d;
            margin-bottom: 2rem;
        }
        
        .empty-state .add-new-btn {
            display: inline-flex;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }
            
            .page-title {
                order: -1;
            }
            
            .menu-grid {
                grid-template-columns: 1fr;
            }
            
            .main-container {
                padding: 0 1rem 2rem;
            }
            
            .section-header h2 {
                font-size: 1.5rem;
            }
        }
        
        /* Loading Animation */
        @keyframes shimmer {
            0% { background-position: -1000px 0; }
            100% { background-position: 1000px 0; }
        }
        
        /* Pulse Animation for Empty State */
        @keyframes pulse-icon {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }
        
        .empty-icon {
            animation: pulse-icon 2s ease-in-out infinite;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="page-header">
        <div class="header-content">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="back-link">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
            <h1 class="page-title">Menu Management</h1>
            <a href="menu-form.jsp" class="add-new-btn">
                <i class="fas fa-plus-circle"></i> Add New Item
            </a>
        </div>
    </div>
    
    <!-- Main Content -->
    <div class="main-container">
        <!-- Section Header -->
        <div class="section-header">
            <h2><i class="fas fa-utensils me-2"></i>Current Menu Items</h2>
            <p>Manage your cafeteria menu items with ease</p>
        </div>
        
        <!-- Menu Items Grid -->
        <c:choose>
            <c:when test="${not empty menuList}">
                <div class="menu-grid">
                    <c:forEach items="${menuList}" var="item">
                        <div class="menu-card">
                            <!-- Type Badge -->
                            <c:choose>
                                <c:when test="${item.type == 'VEG'}">
                                    <div class="type-badge veg">
                                        <span class="type-dot"></span>
                                        <span>VEG</span>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="type-badge non-veg">
                                        <span class="type-dot"></span>
                                        <span>NON-VEG</span>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            
                            <!-- Food Icon -->
                            <div class="food-icon">
                                <c:choose>
                                    <c:when test="${item.type == 'VEG'}">
                                        <i class="fas fa-leaf"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-drumstick-bite"></i>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            
                            <!-- Card Content -->
                            <div class="card-content">
                                <h3 class="item-name">${item.name}</h3>
                                <p class="item-description">${item.description}</p>
                                <div class="item-price">₹${item.price}</div>
                                
                                <!-- Action Buttons -->
                                <div class="card-actions">
                                    <a href="menu-form.jsp?id=${item.id}&name=${item.name}&price=${item.price}&type=${item.type}" 
                                       class="action-btn edit-btn">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    <a href="deleteMenu?id=${item.id}" 
                                       class="action-btn delete-btn"
                                       onclick="return confirm('Are you sure you want to delete ${item.name}?')">
                                        <i class="fas fa-trash-alt"></i> Delete
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <!-- Empty State -->
                <div class="empty-state">
                    <div class="empty-icon">
                        <i class="fas fa-utensils"></i>
                    </div>
                    <h3>No Menu Items Yet</h3>
                    <p>Start building your cafeteria menu by adding your first delicious item!</p>
                    <a href="menu-form.jsp" class="add-new-btn">
                        <i class="fas fa-plus-circle"></i> Add Your First Item
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>