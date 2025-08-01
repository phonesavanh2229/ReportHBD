<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
        <style>
            body {
                /*            background: linear-gradient(135deg, rgba(255, 140, 0, 0.8), rgba(255, 69, 0, 0.8)), 
                                        url('https://source.unsplash.com/1600x900/?party,luxury') no-repeat center center fixed;*/
                background-size: cover;
                height: 100vh;
                font-family: 'Helvetica Neue', sans-serif;
                color: #fff;
            }
            .login-container {
                max-width: 450px;
                margin: auto;
                background-color: rgba(255, 255, 255, 0.9);
                padding: 40px 50px;
                border-radius: 20px;
                box-shadow: 0 20px 30px rgba(0, 0, 0, 0.2);
            }
            h2 {
                text-align: center;
                color: #ff5722;
                font-size: 2.8em;
                font-weight: bold;
                margin-bottom: 30px;
            }
            .login-container .form-control {
                border-radius: 50px;
                border: 2px solid #ddd;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                transition: border 0.3s;
            }
            .login-container .form-control:focus {
                border-color: #ff5722;
                box-shadow: 0 0 5px rgba(255, 87, 34, 0.7);
            }
            .login-container .btn-primary {
                background-color: #ff5722;
                border: none;
                border-radius: 50px;
                font-size: 1.2em;
                padding: 15px;
                transition: all 0.3s;
            }
            .login-container .btn-primary:hover {
                background-color: #e64a19;
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
            }
            .forgot-password {
                text-align: center;
                margin-top: 20px;
                font-size: 0.9em;
            }
            .forgot-password a {
                color: #ff5722;
                text-decoration: none;
            }
            .forgot-password a:hover {
                color: #e64a19;
            }
            .error-message {
                color: #d32f2f;
                text-align: center;
                font-weight: bold;
                margin-top: 15px;
            }
        </style>
    </head>
    <body>
        <div class="login-container mt-5">
            <h2><i class="fas fa-cake"></i> Happy Birthday <i class="fas fa-cake"></i></h2>
            <form action="login" method="post">
                <div class="mb-4">
                    <input type="text" class="form-control" id="username" name="username" required placeholder="Username">
                </div>
                <div class="mb-4">
                    <input type="password" class="form-control" id="password" name="password" required placeholder="Password">
                </div>
                <button type="submit" class="btn btn-primary w-100">Login</button>
            </form>
            <div class="forgot-password">
                <a href="#">Forgot Password?</a>
            </div>
            <p class="error-message">
                <%= request.getParameter("error") != null && !request.getParameter("error").isEmpty() ? request.getParameter("error") : ""%>

            </p>
        </div>

        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"></script>
    </body>
</html>
