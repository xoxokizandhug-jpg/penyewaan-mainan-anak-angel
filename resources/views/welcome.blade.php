<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ config('app.name', 'Sewa Toys') }}</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #435ebe;
        }

        body {
            background-color: #f2f7ff;
            font-family: 'Poppins', sans-serif;
            color: #2b3445;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .navbar-custom {
            background-color: #ffffff;
            box-shadow: 0 2px 15px rgba(0,0,0,0.05);
            padding: 1rem 0;
        }

        .navbar-brand {
            color: #435ebe !important;
            font-weight: 700;
            font-size: 1.5rem;
        }

        .nav-link {
            color: #607080 !important;
            font-weight: 500;
            margin-left: 1rem;
        }
        
        .nav-link:hover {
            color: var(--primary-color) !important;
        }

        .hero {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 50px 20px;
            background: linear-gradient(135deg, #f2f7ff 0%, #ffffff 100%);
        }

        .hero h1 {
            color: #2b3445;
            font-weight: 800;
            font-size: 4rem;
            margin-bottom: 1.5rem;
            letter-spacing: -1px;
        }

        .hero p {
            color: #607080;
            font-size: 1.25rem;
            max-width: 600px;
            margin: 0 auto 2.5rem;
        }

        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            padding: 15px 40px;
            font-size: 1.1rem;
            border-radius: 50px;
            font-weight: 600;
            box-shadow: 0 10px 20px rgba(67, 94, 190, 0.2);
            transition: all 0.3s;
        }

        .btn-primary:hover {
            background-color: #354a96;
            border-color: #354a96;
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(67, 94, 190, 0.3);
        }

        footer {
            background-color: #fff;
            color: #607080;
            padding: 30px 0;
            text-align: center;
            border-top: 1px solid #eef2f7;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
        <div class="container">
            <a class="navbar-brand" href="#">Sewa Toys</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav">
                    @if (Route::has('login'))
                        @auth
                            <li class="nav-item">
                                <a href="{{ url('/dashboard') }}" class="nav-link">Dashboard</a>
                            </li>
                        @else
                            <li class="nav-item">
                                <a href="{{ route('login') }}" class="nav-link">Log in</a>
                            </li>
                            @if (Route::has('register'))
                                <li class="nav-item">
                                    <a href="{{ route('register') }}" class="nav-link">Register</a>
                                </li>
                            @endif
                        @endauth
                    @endif
                </ul>
            </div>
        </div>
    </nav>

    <div class="hero">
        <div>
            <h1>Welcome to Sewa Toys</h1>
            <p class="lead mb-4">Sewa mainan anak dengan mudah dan murah.</p>
            @auth
                <a href="{{ url('/dashboard') }}" class="btn btn-primary">Go to Dashboard</a>
            @else
                <a href="{{ route('login') }}" class="btn btn-primary">Login Now</a>
            @endauth
        </div>
    </div>

    <footer>
        <div class="container">
            &copy; {{ date('Y') }} Sewa Toys. All rights reserved.
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
