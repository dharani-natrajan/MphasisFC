<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty param.id ? 'Add New Item' : 'Edit Item'} - Cafeteria Admin</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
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
        
        /* Form Container */
        .form-container {
            width: 100%;
            max-width: 650px;
            position: relative;
            z-index: 10;
            animation: slideUp 0.6s ease-out;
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
        
        /* Back Button */
        .back-link {
            display: inline-flex;
            align-items: center;
            color: white;
            text-decoration: none;
            font-weight: 500;
            padding: 0.75rem 1.5rem;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
            margin-bottom: 1.5rem;
        }
        
        .back-link:hover {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            transform: translateX(-5px);
            border-color: var(--primary-purple);
        }
        
        .back-link i {
            margin-right: 0.5rem;
        }
        
        /* Form Card */
        .form-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 28px;
            padding: 3rem;
            box-shadow: var(--shadow-soft);
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
        }
        
        .form-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: var(--gradient-purple-pink);
        }
        
        /* Form Header */
        .form-header {
            text-align: center;
            margin-bottom: 2.5rem;
            position: relative;
        }
        
        .form-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 1.5rem;
            border-radius: 20px;
            background: var(--gradient-purple-pink);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: white;
            box-shadow: 0 8px 24px rgba(124, 92, 219, 0.4);
        }
        
        .form-header h2 {
            font-size: 2rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.5rem;
        }
        
        .form-header p {
            color: #6c757d;
            font-size: 1rem;
        }
        
        /* Form Groups */
        .form-group {
            margin-bottom: 1.75rem;
            position: relative;
        }
        
        .form-label {
            display: block;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.75rem;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .form-label i {
            color: var(--primary-purple);
            font-size: 1rem;
        }
        
        .required-star {
            color: var(--primary-pink);
            margin-left: 0.25rem;
        }
        
        /* Input Fields */
        .form-control,
        .form-select,
        .form-textarea {
            width: 100%;
            padding: 1rem 1.25rem;
            border: 2px solid rgba(124, 92, 219, 0.2);
            border-radius: 16px;
            font-size: 1rem;
            font-family: 'Poppins', sans-serif;
            color: #2d3748;
            background: rgba(255, 255, 255, 0.8);
            transition: all 0.3s ease;
        }
        
        .form-control:focus,
        .form-select:focus,
        .form-textarea:focus {
            outline: none;
            border-color: var(--primary-purple);
            background: white;
            box-shadow: 0 0 0 4px rgba(124, 92, 219, 0.1);
            transform: translateY(-2px);
        }
        
        .form-control::placeholder {
            color: #a0aec0;
        }
        
        .form-textarea {
            resize: vertical;
            min-height: 120px;
            line-height: 1.6;
        }
        
        /* Select Dropdown */
        .form-select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cpath fill='%237C5CDB' d='M8 11L3 6h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 1.25rem center;
            padding-right: 3rem;
        }
        
        .form-select option {
            padding: 0.75rem;
        }
        
        /* Type Select with Icons */
        .type-option-wrapper {
            position: relative;
        }
        
        .type-icon {
            position: absolute;
            left: 1.25rem;
            top: 50%;
            transform: translateY(-50%);
            font-size: 1.2rem;
            pointer-events: none;
            z-index: 1;
        }
        
        .type-option-wrapper .form-select {
            padding-left: 3rem;
        }
        
        /* Hidden Input */
        input[type="hidden"] {
            display: none;
        }
        
        /* Form Actions */
        .form-actions {
            display: flex;
            gap: 1rem;
            margin-top: 2.5rem;
        }
        
        .btn-submit {
            flex: 1;
            padding: 1rem 2rem;
            background: var(--gradient-purple-pink);
            color: white;
            border: none;
            border-radius: 16px;
            font-weight: 600;
            font-size: 1.05rem;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 24px rgba(124, 92, 219, 0.4);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }
        
        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 32px rgba(124, 92, 219, 0.6);
        }
        
        .btn-submit:active {
            transform: translateY(-1px);
        }
        
        .btn-cancel {
            padding: 1rem 2rem;
            background: rgba(108, 117, 125, 0.1);
            color: #6c757d;
            border: 2px solid rgba(108, 117, 125, 0.3);
            border-radius: 16px;
            font-weight: 600;
            font-size: 1.05rem;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
        }
        
        .btn-cancel:hover {
            background: rgba(108, 117, 125, 0.2);
            color: #495057;
            border-color: #6c757d;
            transform: translateY(-2px);
        }
        
        /* Input Icons */
        .input-with-icon {
            position: relative;
        }
        
        .input-icon {
            position: absolute;
            left: 1.25rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--primary-purple);
            font-size: 1.1rem;
            pointer-events: none;
        }
        
        .input-with-icon .form-control {
            padding-left: 3rem;
        }
        
        /* Price Input Prefix */
        .price-input-wrapper {
            position: relative;
        }
        
        .currency-prefix {
            position: absolute;
            left: 1.25rem;
            top: 50%;
            transform: translateY(-50%);
            font-weight: 600;
            color: var(--primary-purple);
            pointer-events: none;
            font-size: 1.1rem;
        }
        
        .price-input-wrapper .form-control {
            padding-left: 2.5rem;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }
            
            .form-card {
                padding: 2rem 1.5rem;
            }
            
            .form-header h2 {
                font-size: 1.5rem;
            }
            
            .form-actions {
                flex-direction: column;
            }
            
            .btn-cancel {
                order: 2;
            }
        }
        
        /* Loading Animation */
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
        .btn-submit.loading {
            pointer-events: none;
            opacity: 0.7;
        }
        
        .btn-submit.loading::after {
            content: '';
            width: 16px;
            height: 16px;
            border: 2px solid white;
            border-top-color: transparent;
            border-radius: 50%;
            animation: spin 0.6s linear infinite;
            margin-left: 0.5rem;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <a href="${pageContext.request.contextPath}/admin/menu" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to Menu
        </a>
        
        <div class="form-card">
            <div class="form-header">
                <div class="form-icon">
                    <c:choose>
                        <c:when test="${empty param.id}">
                            <i class="fas fa-plus-circle"></i>
                        </c:when>
                        <c:otherwise>
                            <i class="fas fa-edit"></i>
                        </c:otherwise>
                    </c:choose>
                </div>
                <h2>
                    <c:choose>
                        <c:when test="${empty param.id}">
                            Add New Menu Item
                        </c:when>
                        <c:otherwise>
                            Edit Menu Item
                        </c:otherwise>
                    </c:choose>
                </h2>
                <p>
                    <c:choose>
                        <c:when test="${empty param.id}">
                            Create a delicious new item for your cafeteria menu
                        </c:when>
                        <c:otherwise>
                            Update the details of your menu item
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>
            
            <form action="${pageContext.request.contextPath}/admin/saveMenu" method="post" id="menuForm">
                <input type="hidden" name="id" value="${param.id}">
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-utensils"></i>
                        Item Name
                        <span class="required-star">*</span>
                    </label>
                    <div class="input-with-icon">
                        <span class="input-icon"><i class="fas fa-signature"></i></span>
                        <input 
                            type="text" 
                            name="name" 
                            class="form-control" 
                            value="${param.name}"
                            placeholder="e.g., Chicken Biryani, Paneer Butter Masala"
                            required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-align-left"></i>
                        Description
                        <span class="required-star">*</span>
                    </label>
                    <textarea 
                        name="description" 
                        class="form-textarea" 
                        placeholder="Describe your dish, its ingredients, and what makes it special..."
                        required>${param.desc}</textarea>
                </div>
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-rupee-sign"></i>
                        Price
                        <span class="required-star">*</span>
                    </label>
                    <div class="price-input-wrapper">
                        <span class="currency-prefix">₹</span>
                        <input 
                            type="number" 
                            step="0.01" 
                            name="price" 
                            class="form-control" 
                            value="${param.price}"
                            placeholder="0.00"
                            min="0"
                            required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-tag"></i>
                        Food Type
                        <span class="required-star">*</span>
                    </label>
                    <div class="type-option-wrapper">
                        <select name="type" class="form-select" required>
                            <option value="" disabled ${empty param.type ? 'selected' : ''}>Select food type</option>
                            <option value="VEG" ${param.type == 'VEG' ? 'selected' : ''}>🌱 Vegetarian</option>
                            <option value="NON_VEG" ${param.type == 'NON_VEG' ? 'selected' : ''}>🍗 Non-Vegetarian</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn-submit">
                        <i class="fas fa-check-circle"></i>
                        <c:choose>
                            <c:when test="${empty param.id}">
                                Add Item
                            </c:when>
                            <c:otherwise>
                                Update Item
                            </c:otherwise>
                        </c:choose>
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/menu" class="btn-cancel">
                        <i class="fas fa-times-circle"></i>
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        document.getElementById('menuForm').addEventListener('submit', function(e) {
            const submitBtn = this.querySelector('.btn-submit');
            submitBtn.classList.add('loading');
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
        });
        
        // Auto-format price input
        const priceInput = document.querySelector('input[name="price"]');
        if (priceInput) {
            priceInput.addEventListener('blur', function() {
                if (this.value && !isNaN(this.value)) {
                    this.value = parseFloat(this.value).toFixed(2);
                }
            });
        }
        
        // Character counter for description - REWRITTEN TO BE SAFE FROM JSP COMPILER
        const descTextarea = document.querySelector('textarea[name="description"]');
        if (descTextarea) {
            descTextarea.addEventListener('input', function() {
                const maxLength = 500;
                const remaining = maxLength - this.value.length;
                
                let counter = this.parentElement.querySelector('.char-counter');
                if (!counter) {
                    counter = document.createElement('small');
                    counter.className = 'char-counter';
                    counter.style.cssText = 'display: block; text-align: right; color: #6c757d; margin-top: 0.5rem;';
                    this.parentElement.appendChild(counter);
                }
                
                if (remaining < 0) {
                    counter.style.color = '#ef4444';
                    var over = Math.abs(remaining);
                    counter.innerHTML = '<i class="fas fa-exclamation-triangle"></i> ' + over + ' characters over limit';
                } else {
                    counter.style.color = '#6c757d';
                    counter.textContent = remaining + ' characters remaining';
                }
            });
        }
    </script>
</body>
</html>