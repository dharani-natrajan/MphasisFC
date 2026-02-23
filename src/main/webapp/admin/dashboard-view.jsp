<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Cafeteria Management</title>
    
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- FontAwesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            /* Colors extracted from Mphasis image */
            --primary-purple: #6B4CDB;
            --primary-pink: #E84393;
            --accent-cyan: #00CEC9;
            --gradient-start: #4834DF;
            --gradient-end: #E84393;
            --dark-bg: #1A1A2E;
            --light-bg: #F8F9FF;
            --card-bg: rgba(255, 255, 255, 0.95);
            --shadow-soft: 0 8px 32px rgba(107, 76, 219, 0.15);
            --shadow-hover: 0 12px 48px rgba(107, 76, 219, 0.25);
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
            background: radial-gradient(circle, rgba(232, 67, 147, 0.1) 0%, transparent 70%);
            animation: rotate 30s linear infinite;
            pointer-events: none;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        /* Sidebar Navigation */
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            width: 280px;
            background: rgba(26, 26, 46, 0.95);
            backdrop-filter: blur(10px);
            padding: 2rem 0 0; /* top padding only */
            box-shadow: 4px 0 24px rgba(0, 0, 0, 0.2);
            z-index: 1000;
            transition: all 0.3s ease;

            /* UPDATED: make sidebar a column flex container so logout can sit at the bottom cleanly */
            display: flex;                 /* UPDATED */
            flex-direction: column;        /* UPDATED */
            overflow-y: auto;              /* UPDATED: scroll if content grows */
        }
        
        .sidebar-brand {
            padding: 0 2rem;
            margin-bottom: 1.5rem;
        }
        
        .sidebar-brand h3 {
            color: white;
            font-weight: 700;
            font-size: 1.5rem;
            background: linear-gradient(135deg, var(--accent-cyan), var(--primary-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .sidebar-user {
            padding: 1.5rem 2rem;
            background: rgba(255, 255, 255, 0.05);
            border-left: 4px solid var(--primary-pink);
            margin: 0 1rem 1.5rem 1rem; /* tightened spacing */
            border-radius: 12px;
        }
        
        .sidebar-user .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary-purple), var(--primary-pink));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
        }
        
        .sidebar-user .user-name {
            color: white;
            font-weight: 500;
            font-size: 0.95rem;
            margin-bottom: 0.25rem;
        }
        
        .sidebar-user .user-role {
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.8rem;
        }
        
        .sidebar-menu {
            padding: 0 1rem 1rem;
            /* UPDATED: let menu take available height; logout stays at bottom */
            flex: 1 1 auto;               /* UPDATED */
        }
        
        .sidebar-menu a {
            display: block;
            padding: 1rem 1.5rem;
            color: rgba(255, 255, 255, 0.9); /* slightly brighter */
            text-decoration: none;
            border-radius: 12px;
            margin-bottom: 0.5rem;
            transition: all 0.3s ease;
        }
        
        .sidebar-menu a:hover {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            transform: translateX(5px);
        }
        
        .sidebar-menu a.active {
            background: linear-gradient(135deg, var(--primary-purple), var(--primary-pink));
            color: white;
        }
        
        /* UPDATED: Bottom-left anchored logout */
        .logout-btn {
            /* remove absolute positioning, push to the bottom naturally */
            position: static;              /* UPDATED */
            margin-top: auto;              /* UPDATED: pushes it to bottom of flex column */
            padding: 0 1rem 1.25rem;       /* UPDATED: inner horizontal padding + bottom breathing room */
        }
        
        .logout-btn a {
            display: block;
            width: 100%;                   /* UPDATED: full width within sidebar */
            padding: 0.875rem;
            background: rgba(232, 67, 147, 0.2);
            border: 2px solid var(--primary-pink);
            color: white;
            text-align: left;              /* UPDATED: aligns to left visually */
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;              /* slightly stronger */
            transition: all 0.3s ease;
        }
        
        .logout-btn a:hover {
            background: var(--primary-pink);
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(232, 67, 147, 0.4);
        }
        
        /* Main Content */
        .main-content {
            margin-left: 280px;
            padding: 2rem 3rem;
            min-height: 100vh;
        }
        
        /* Welcome Section */
        .welcome-section {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 2.5rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-soft);
            position: relative;
            overflow: hidden;
        }
        
        .welcome-section::before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(232, 67, 147, 0.1), transparent);
            border-radius: 50%;
        }
        
        .welcome-section h1 {
            font-size: 2.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, var(--primary-purple), var(--primary-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.5rem;
        }
        
        .welcome-section p {
            color: #6c757d;
            font-size: 1.1rem;
        }
        
        /* KPI Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }
        
        .stat-card {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 2rem;
            box-shadow: var(--shadow-soft);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            border: 2px solid transparent;
        }
        
        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 150px;
            height: 150px;
            opacity: 0.1;
            font-size: 8rem;
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .stat-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-hover);
        }
        
        .stat-card.revenue {
            background: linear-gradient(135deg, rgba(0, 206, 201, 0.1), rgba(0, 206, 201, 0.05));
            border-color: rgba(0, 206, 201, 0.3);
        }
        
        .stat-card.revenue::before {
            content: '\f155';
            color: var(--accent-cyan);
        }
        
        .stat-card.orders {
            background: linear-gradient(135deg, rgba(107, 76, 219, 0.1), rgba(107, 76, 219, 0.05));
            border-color: rgba(107, 76, 219, 0.3);
        }
        
        .stat-card.orders::before {
            content: '\f07a';
            color: var(--primary-purple);
        }
        
        .stat-card.pending {
            background: linear-gradient(135deg, rgba(232, 67, 147, 0.1), rgba(232, 67, 147, 0.05));
            border-color: rgba(232, 67, 147, 0.3);
        }
        
        .stat-card.pending::before {
            content: '\f017';
            color: var(--primary-pink);
        }
        
        /* Alert style for pending orders > 0 */
        .stat-card.pending-alert {
            background: linear-gradient(135deg, rgba(232, 67, 147, 0.2), rgba(232, 67, 147, 0.1));
            border-color: var(--primary-pink);
            animation: pulse 2s ease-in-out infinite;
        }
        
        @keyframes pulse {
            0%, 100% { box-shadow: var(--shadow-soft); }
            50% { box-shadow: 0 12px 48px rgba(232, 67, 147, 0.4); }
        }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin-bottom: 1rem;
        }
        
        .stat-card.revenue .stat-icon {
            background: linear-gradient(135deg, var(--accent-cyan), #00b894);
            color: white;
        }
        
        .stat-card.orders .stat-icon {
            background: linear-gradient(135deg, var(--primary-purple), #5f3dc4);
            color: white;
        }
        
        .stat-card.pending .stat-icon,
        .stat-card.pending-alert .stat-icon {
            background: linear-gradient(135deg, var(--primary-pink), #d63031);
            color: white;
        }

        /* UPDATED: brighter, role-based label colors (no more gray) */
        .stat-label {
            font-size: 0.9rem;
            font-weight: 700;               /* UPDATED: stronger for readability */
            text-transform: uppercase;
            letter-spacing: 0.6px;
            margin-bottom: 0.5rem;
        }
        .stat-card.revenue .stat-label {    /* UPDATED */
            color: var(--accent-cyan);
        }
        .stat-card.orders .stat-label {     /* UPDATED */
            color: var(--primary-purple);
        }
        .stat-card.pending .stat-label,
        .stat-card.pending-alert .stat-label { /* UPDATED */
            color: var(--primary-pink);
        }
        
        .stat-value {
            font-size: 2.5rem;
            font-weight: 700;
            color: #1f2937; /* darker for contrast on light cards */
            line-height: 1;
        }
        
        .stat-badge {
            display: inline-block;
            margin-top: 0.75rem;
            padding: 0.375rem 0.875rem;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .stat-card.pending-alert .stat-badge {
            background: rgba(232, 67, 147, 0.2);
            color: var(--primary-pink);
        }
        
        /* Quick Actions */
        .quick-actions {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 2.5rem;
            box-shadow: var(--shadow-soft);
        }
        
        .quick-actions h2 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 2rem;
        }
        
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
        }
        
        .action-card {
            background: white;
            border-radius: 16px;
            padding: 2rem;
            text-align: center;
            text-decoration: none;
            color: #2d3748;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }
        
        .action-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-purple), var(--primary-pink));
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }
        
        .action-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 32px rgba(107, 76, 219, 0.2);
            border-color: var(--primary-purple);
        }
        
        .action-card:hover::before {
            transform: scaleX(1);
        }
        
        .action-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 1.25rem;
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            background: linear-gradient(135deg, rgba(107, 76, 219, 0.1), rgba(232, 67, 147, 0.1));
            color: var(--primary-purple);
            transition: all 0.3s ease;
        }
        
        .action-card:hover .action-icon {
            transform: scale(1.1) rotate(5deg);
            background: linear-gradient(135deg, var(--primary-purple), var(--primary-pink));
            color: white;
        }
        
        .action-title {
            font-size: 1.25rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        
        .action-description {
            font-size: 0.9rem;
            color: #6c757d;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
            }
            
            .main-content {
                margin-left: 0;
                padding: 1.5rem;
            }
            
            .welcome-section h1 {
                font-size: 1.75rem;
            }
            
            .stat-value {
                font-size: 2rem;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    <div class="sidebar">
        <div class="sidebar-brand">
            <h3><i class="fas fa-utensils"></i> Cafeteria</h3>
        </div>
        
        <div class="sidebar-user">
            <div class="user-avatar">
                <c:set var="firstName" value="${currentUser.fullName.split(' ')[0]}" />
                ${firstName.substring(0, 1)}
            </div>
            <div class="user-name">${currentUser.fullName}</div>
            <div class="user-role">Administrator</div>
        </div>
        
        <div class="sidebar-menu">
            <a href="#" class="active"><i class="fas fa-home me-2"></i> Dashboard</a>
            <a href="menu"><i class="fas fa-clipboard-list me-2"></i> Manage Menu</a>
            <a href="orders"><i class="fas fa-shopping-cart me-2"></i> View Orders</a>
            <a href="schedule"><i class="fas fa-calendar-alt me-2"></i> Plan Schedule</a>
        </div>
        
        <div class="logout-btn">
            <a href="${pageContext.request.contextPath}/auth/logout">
                <i class="fas fa-sign-out-alt me-2"></i> Logout
            </a>
        </div>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <jsp:useBean id="now" class="java.util.Date" />
            <c:set var="hour" value="${now.hours}" />
            <c:choose>
                <c:when test="${hour >= 0 && hour < 12}">
                    <c:set var="greeting" value="Good Morning" />
                </c:when>
                <c:when test="${hour >= 12 && hour < 17}">
                    <c:set var="greeting" value="Good Afternoon" />
                </c:when>
                <c:otherwise>
                    <c:set var="greeting" value="Good Evening" />
                </c:otherwise>
            </c:choose>
            <h1><i class="fas fa-sun" style="color: #ffd700; margin-right: 0.5rem;"></i>${greeting}, ${currentUser.fullName.split(' ')[0]}!</h1>
            <p>Welcome back to your cafeteria dashboard. Here's today's overview.</p>
        </div>
        
        <!-- KPI Stats Cards -->
        <div class="stats-grid">
            <!-- Total Revenue Card -->
            <div class="stat-card revenue">
                <div class="stat-icon">
                    <i class="fas fa-rupee-sign"></i>
                </div>
                <div class="stat-label">Total Revenue</div>
                <div class="stat-value">₹${stats.totalRevenue}</div>
            </div>
            
            <!-- Total Orders Card -->
            <div class="stat-card orders">
                <div class="stat-icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <div class="stat-label">Total Orders</div>
                <div class="stat-value">${stats.totalOrders}</div>
            </div>
            
            <!-- Pending Orders Card with Alert Logic -->
            <div class="stat-card pending ${stats.pendingOrders > 0 ? 'pending-alert' : ''}">
                <div class="stat-icon">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="stat-label">Pending Orders</div>
                <div class="stat-value">${stats.pendingOrders}</div>
                <c:if test="${stats.pendingOrders > 0}">
                    <div class="stat-badge">
                        <i class="fas fa-exclamation-circle me-1"></i> Needs Attention
                    </div>
                </c:if>
            </div>
        </div>
        
        <!-- Quick Actions Section -->
        <div class="quick-actions">
            <h2><i class="fas fa-bolt me-2" style="color: var(--primary-pink);"></i>Quick Actions</h2>
            <div class="actions-grid">
                <a href="menu" class="action-card">
                    <div class="action-icon">
                        <i class="fas fa-clipboard-list"></i>
                    </div>
                    <div class="action-title">Manage Menu</div>
                    <div class="action-description">Add, edit, or remove menu items</div>
                </a>
                
                <a href="orders" class="action-card">
                    <div class="action-icon">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div class="action-title">View Orders</div>
                    <div class="action-description">Track and manage customer orders</div>
                </a>
                
                <a href="schedule" class="action-card">
                    <div class="action-icon">
                        <i class="fas fa-calendar-alt"></i>
                    </div>
                    <div class="action-title">Plan Schedule</div>
                    <div class="action-description">Organize daily cafeteria schedule</div>
                </a>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
