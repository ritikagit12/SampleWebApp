<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>IREPS Login</title>
<style>
    * {
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
    }

    body {
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        color: #2c3e50;
    }

     .ireps-header {
              display: flex;
              align-items: center;
              justify-content: space-between;
              background-color: #0b253f;
              padding: 40px 20px;
              color: white;
            }

            .left-section {
              display: flex;
              align-items: center;
              gap: 10px;
              height:50px;
            }

           .center-section {
              text-align: center;
              flex: 1;
              transform: translateX(-70px); /* slight left shift */
           }

           .main-title {
              font-size: 30px;
              font-weight: 500;
           }

            .sub-title {
              color: #ffd700;
              font-size: 28px;
              font-weight: bold;
            }

         .right-section {
           display: flex;
           align-items: center;
           font-size: 16px;
           color: white;
           margin-right: 20px; /* Right margin */
         }

         .right-section label {
           color: white;
           font-weight: 500;
           margin-right: 8px; /* spacing between label and dropdown */
         }

         .language-dropdown {
           background-color: #0b253f;
           color: white;
           border: 1px solid #ccc;
           padding: 6px 12px;
           border-radius: 4px;
           font-size: 16px;
           appearance: none;
           cursor: pointer;
         }


    .content {
        display: flex;
        justify-content: center;
        align-items: center;
        flex: 1;
        padding: 40px 20px;
        min-height: calc(100vh - 200px);
    }

    .card {
        background: white;
        width: 100%;
        max-width: 60%;
        border-radius: 8px;
        box-shadow: 0 4px 25px rgba(0, 0, 0, 0.08);
        padding: 40px;
        border: 1px solid #e5e7eb;
        position: relative;
    }

    .card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: linear-gradient(90deg, #1e40af, #3b82f6);
        border-radius: 8px 8px 0 0;
    }

    .card p {
        color: #dc2626;
        font-size: 14px;
        text-align: center;
        margin-bottom: 25px;
        line-height: 1.6;
        background: #fef2f2;
        padding: 15px;
        border-radius: 6px;
        border-left: 4px solid #dc2626;
    }

    .card a {
        color: #1e40af;
        text-decoration: none;
        font-weight: 500;
        transition: color 0.2s ease;
    }

    .card a:hover {
        color: #3b82f6;
        text-decoration: underline;
    }

    .form-group {
        margin-bottom: 25px;
    }

    label {
        font-weight: 600;
        display: block;
        margin-bottom: 8px;
        color: #374151;
        font-size: 14px;
    }

    .phone-group {
        display: flex;
        border-radius: 6px;
        overflow: hidden;
        border: 1px solid #d1d5db;
        background: white;
        transition: all 0.2s ease;
    }

    .phone-group:focus-within {
        border-color: #1e40af;
        box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);
    }

    .phone-group span {
        background: #f8fafc;
        color: #374151;
        padding: 12px 16px;
        font-weight: 600;
        display: flex;
        align-items: center;
        border-right: 1px solid #d1d5db;
        min-width: 65px;
        justify-content: center;
    }

    .phone-group input {
        flex: 1;
        padding: 12px 16px;
        border: none;
        background: white;
        font-size: 16px;
        outline: none;
        color: #374151;
    }

    .captcha-row {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 20px;
        flex-wrap: wrap;
    }

    .captcha-row img {
        height: 40px;
        border-radius: 4px;
        border: 1px solid #d1d5db;
    }

    .captcha-row button {
        padding: 8px 12px;
        border: 1px solid #6b7280;
        background: white;
        color: #374151;
        border-radius: 4px;
        cursor: pointer;
        font-weight: 500;
        transition: all 0.2s ease;
        font-size: 13px;
    }

    .captcha-row button:hover {
        background: #f9fafb;
        border-color: #1e40af;
        color: #1e40af;
    }

    .captcha-row input {
        flex: 1;
        min-width: 120px;
        padding: 10px 14px;
        border: 1px solid #d1d5db;
        border-radius: 4px;
        font-size: 16px;
        outline: none;
        transition: all 0.2s ease;
        background: white;
    }

    .captcha-row input:focus {
        border-color: #1e40af;
        box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);
    }

    .captcha-row .get-otp-btn {
        padding: 10px 18px;
        background: #1e40af;
        color: white;
        border: 1px solid #1e40af;
        border-radius: 4px;
        cursor: pointer;
        font-weight: 500;
        font-size: 14px;
        transition: all 0.2s ease;
    }

    .captcha-row .get-otp-btn:hover {
        background: #1d4ed8;
        border-color: #1d4ed8;
    }

    .form-group input[type="text"] {
        width: 100%;
        padding: 12px 16px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 16px;
        outline: none;
        transition: all 0.2s ease;
        background: white;
        color: #374151;
    }

    .form-group input[type="text"]:focus {
        border-color: #1e40af;
        box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);
    }

    .button-group {
        display: grid;
        grid-template-columns: 1fr 1fr 1fr;
        gap: 12px;
        margin-top: 30px;
    }

    .btn {
        padding: 12px 20px;
        border-radius: 6px;
        cursor: pointer;
        font-size: 14px;
        font-weight: 500;
        transition: all 0.2s ease;
        border: 1px solid transparent;
        text-align: center;
    }

    .btn:hover {
        transform: translateY(-1px);
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    }

    .btn-primary {
        background: #059669;
        color: white;
        border-color: #059669;
    }

    .btn-primary:hover {
        background: #047857;
        border-color: #047857;
    }

    .btn-warning {
        background: #d97706;
        color: white;
        border-color: #d97706;
    }

    .btn-warning:hover {
        background: #b45309;
        border-color: #b45309;
    }

    .btn-danger {
        background: #dc2626;
        color: white;
        border-color: #dc2626;
    }

    .btn-danger:hover {
        background: #b91c1c;
        border-color: #b91c1c;
    }

    .security-note {
        background: #f0f9ff;
        border: 1px solid #c7d2fe;
        border-radius: 6px;
        padding: 15px;
        margin-top: 25px;
        text-align: center;
        color: #1e40af;
        font-size: 13px;
        font-weight: 500;
    }

    .error {
        color: #dc2626;
        font-size: 13px;
        display: none;
        margin-top: 8px;
        text-align: center;
        background: #fef2f2;
        padding: 8px 12px;
        border-radius: 4px;
        border: 1px solid #fecaca;
    }



      .footer {
             background-color: #05173c; /* Dark navy blue */
             color: white;
             text-align: center;
             padding: 20px 10px;
             font-family: "Segoe UI", sans-serif;
             font-size: 15px;
             display: flex;
             justify-content: center;
             align-items: center;
             flex-wrap: wrap;
             gap: 15px;
           }

           .footer img {
             height: 50px;
             vertical-align: middle;
           }

           .footer-text {
             margin-left: 10px;
           }



    /* Responsive Design */
    @media (max-width: 768px) {
        .content {
            padding: 30px 15px;
        }

        .card {
            padding: 30px 25px;
            margin: 10px;
        }

        .button-group {
            grid-template-columns: 1fr;
            gap: 10px;
        }

        .captcha-row {
            flex-direction: column;
            align-items: stretch;
        }

        .captcha-row input,
        .captcha-row .get-otp-btn {
            width: 100%;
            margin-top: 8px;
        }
    }

    @media (max-width: 480px) {
        .card {
            padding: 25px 20px;
            border-radius: 6px;
        }

        .phone-group span {
            padding: 10px 14px;
            min-width: 55px;
        }

        .phone-group input {
            padding: 10px 14px;
        }

        .btn {
            padding: 10px 16px;
            font-size: 13px;
        }

        .content {
            padding: 20px 10px;
        }
    }

    /* Subtle focus effects */
    .form-group input:focus,
    .phone-group:focus-within,
    .captcha-row input:focus {
        outline: none;
    }

    /* Professional loading state (optional) */
    .btn:disabled {
        opacity: 0.6;
        cursor: not-allowed;
        transform: none;
    }

    /* Clean select styling */
    select {
        appearance: none;
        background-image: url("data:image/svg+xml;charset=US-ASCII,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 4 5'><path fill='%23666' d='M2 0L0 2h4zm0 5L0 3h4z'/></svg>");
        background-repeat: no-repeat;
        background-position: right 12px center;
        background-size: 12px;
        padding-right: 40px;
    }
      #toast {
        visibility: hidden;
        min-width: 250px;
        background-color: #2d2d2d;
        color: #fff;
        text-align: center;
        border-radius: 8px;
        padding: 16px;
        position: fixed;
        z-index: 1;
        left: 50%;
        bottom: 30px;
        transform: translateX(-50%);
        font-size: 16px;
        box-shadow: 0 0 10px #000000aa;
      }

      #toast.show {
        visibility: visible;
        animation: fadein 0.5s, fadeout 0.5s 1.5s;
      }

      @keyframes fadein {
        from { bottom: 0; opacity: 0; }
        to { bottom: 30px; opacity: 1; }
      }

      @keyframes fadeout {
        from { bottom: 30px; opacity: 1; }
        to { bottom: 0; opacity: 0; }
      }
</style>
</head>
<body>

<header class="ireps-header">
    <div class="left-section">
        <img src="assets/logo.png" alt="Emblem" class="emblem">
    </div>

    <div class="center-section">
        <div class="main-title">Government eMarketplace</div>
        <div class="sub-title">Indian Railways E-Procurement System</div>
    </div>

    <div class="right-section">
        <label for="language">Select Your Language</label>
        <select id="language" class="language-dropdown">
            <option value="en">English</option>
            <option value="hi">Hindi</option>
        </select>
    </div>

</header>

<div class="content">
    <div class="card">
        <p>Foreign users can install the IREPS mobile app (available on <a href="#">Android</a> and <a href="#">iOS</a>).</p>
        <p>Android: <a href="#">Google Play</a> | iOS: <a href="#">App Store</a></p>

        <form action="VerifyOtpServlet" method="post">
            <div class="form-group">
                <label>Mobile Number*</label>
                <div class="phone-group">
                    <span>+91</span>
                    <input type="text" name="phone" id="phone" placeholder="Enter mobile number" pattern="[0-9]{10}" required>
                </div>
            </div>

            <div class="form-group">
                <label>Captcha & Get OTP:</label>
                <div class="captcha-row">
                    <img src="captcha" id="captchaImage" alt="captcha">
                    <button type="button" onclick="refreshCaptcha()">↻</button>
                    <input type="text" name="captcha" id="captchaInput" placeholder="Enter captcha" required>
                    <button type="button" class="get-otp-btn" id="getOtpBtn">Get OTP</button>
                </div>
                <div class="error" id="captchaError">Invalid captcha</div>
            </div>

            <div class="form-group">
                <label>Enter OTP*</label>
                <input type="text" name="otp" id="otp" placeholder="Enter OTP" required disabled>
            </div>

            <div class="button-group">
               <button type="button" class="btn btn-primary" onclick="window.location.href='welcome.jsp'">Proceed</button>

                <button type="reset" class="btn btn-warning">Reset</button>
                <button type="button" class="btn btn-danger" onclick="window.location.href='index.jsp'">Home</button>
            </div>
        </form>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error" style="display:block;"><%= request.getAttribute("error") %></div>
        <% } %>

        <footer>For security reasons we have captured your system IP.</footer>
    </div>
</div>
<div id="toast">Login Successful!</div>
<footer class="footer">
    <img src="assets/stqc.png" alt="STQC Certification Logo">
    <img src="assets/cris.png" alt="CRIS Logo">
    <div class="footer-text">
        Centre For Railway Information Systems, Designed, Developed and Hosted by CRIS &nbsp;
        <strong>Version 7.1.0</strong>
    </div>
</footer>

</body>
</html>
