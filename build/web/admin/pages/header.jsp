<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>CMS HBD</title>

    <!-- ? Bootstrap CSS -->
    <link href="../css/bootstrap.min.css" rel="stylesheet" />
    <!--datatable-->
    <link href="../css/dataTablesBootstrap5.min.css" rel="stylesheet" />

    <!-- ? Custom styles -->
    <link href="../css/styles.css" rel="stylesheet" />

    <!-- ? Google Fonts: Noto Sans Lao -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Lao+Looped:wght@100..900&family=Noto+Sans+Lao:wght@353&display=swap" rel="stylesheet">

    <!-- ? Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <!-- ? Ionicons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/ionicons/2.0.1/css/ionicons.min.css">

    <!-- ? Select2 CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/select2/4.1.0-beta.1/css/select2.min.css" rel="stylesheet" />

    <style>
        body {
            font-family: "Times New Roman", 'Noto Sans Lao', sans-serif;
            font-optical-sizing: auto;
            font-weight: 353;
            font-style: normal;
            font-variation-settings:"wdth" 100;
            margin: 0;
            padding: 0;
            height: 100%; 
            overflow: hidden;
            /*background: linear-gradient(to right, #e0f7fa, #ffffff);*/
        }

        .main {
            overflow-y: scroll;
            font-family: "Times New Roman", 'Noto Sans Lao';
        }

        .table-content {
            overflow-y: scroll;
            overflow-x: scroll;
            max-height: 70vh;
        }

        .card-footer {
            background: rgba(0, 0, 0, 0.1);
            font-size: 1rem;
            font-weight: 500;
        }

        /* Calendar UI */
        .calendar-container {
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }

        .calendar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #007bff;
            color: white;
            padding: 10px 20px;
            border-radius: 8px 8px 0 0;
        }

        .calendar-header h5 {
            margin: 0;
            font-size: 1.5rem;
        }

        .calendar-header a {
            text-decoration: none;
            color: #ffffff;
            font-size: 1rem;
            background: #0056b3;
            padding: 8px 16px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }

        .calendar-header a:hover {
            background: #003d82;
        }

        .calendar-days {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            text-align: center;
            font-weight: bold;
            color: #555;
            border-bottom: 1px solid #ddd;
            padding: 10px 0;
        }

        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            grid-gap: 5px;
            padding: 10px 0;
        }

        .calendar-day {
            background: #f9f9f9;
            border: 1px solid #eee;
            border-radius: 5px;
            padding: 10px;
            min-height: 80px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        .calendar-day.today {
            background: #007bff;
            color: #ffffff;
        }

        .calendar-day.birthday {
            background: #ffeb3b;
            border: 1px solid #f1c40f;
        }

        .calendar-day.empty-day {
            background: #f0f0f0; 
            color: #dcdcdc; 
            border: none;
        }

        .calendar-day span {
            font-size: 1rem;
            font-weight: bold;
        }

        .event-details {
            font-size: 0.8rem;
            color: #333;
            margin-top: 5px;
        }

        .event-details span {
            display: block;
            text-align: center;
            color: #000;
        }

        .dropdown-cell {
            padding: 8px;
        }

        .custom-select {
            width: 100%;
            padding: 3px;
            border: 1px solid #ccc;
            border-radius: 4px;
            background-color: #fff;
            appearance: none;
            background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="black" width="24px" height="24px"><path d="M7 10l5 5 5-5z"/></svg>');
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 12px;
        }

        .custom-select:focus {
            border-color: #66afe9;
            outline: none; 
        }

        .custom-select option {
            background-color: #fff;
            color: #333;
        }


        .export-btn {
            transition: all 0.25s ease-in-out;
        }

        .export-btn:hover {
            background-color: #e6f4ea;
            border-color: #198754;
            transform: scale(1.03);
        }

        .export-btn i {
            transition: transform 0.3s ease;
        }

        .export-btn:hover i {
            transform: rotate(-10deg);
        }
        .btn-light:hover {
            background-color: #e9f7ef;
            border-color: #198754;
            box-shadow: 0 4px 12px rgba(25, 135, 84, 0.2);
            transform: scale(1.02);
            transition: all 0.2s ease-in-out;
        }
        .modal-content {
            animation: fadeInUp 0.3s ease;
        }

        @keyframes fadeInUp {
            from {
                transform: translateY(20px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }
        
        
    </style>
</head>
<body>

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>

    <script src="../css/dataTables.min.js"></script>
    <script src="../css/dataTables.bootstrap5.min.js"></script>

    <script src="../css/bootstrap.bundle.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.1.0-beta.1/js/select2.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="../js/dataTable.js"></script>

</body>