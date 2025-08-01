<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>IREPS Dashboard</title>
    <style>
        * {
          margin: 0;
          padding: 0;
          box-sizing: border-box;
          font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
          background: #f5f5f5;
          color: #333;
          min-height: 100vh;
          position: relative;
          margin-top: 0;
        }

        body::before {
          display: none;
        }

       .ireps-header {
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    background-color: #0b253f;
                    padding: 40px 20px;
                    color: white;
                     position: relative;
                  }
.home-icon {
  position: absolute;
  bottom: 5px;
  left: 15px;
  font-size: 22px;
  text-decoration: none;
  color: white;
  transition: color 0.3s ease;
}

.home-icon:hover {
  color: #ffd700; /* Gold on hover */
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


        nav {
          display: flex;
          flex-wrap: nowrap;
          justify-content: flex-start;
          background: #f8fafc;
          padding: 0;
          box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
          position: relative;
          z-index: 2;
          border-bottom: 1px solid #e2e8f0;
          overflow-x: auto;
        }

       nav a {
          background: #d1e7ff;
          color: #64748b;
          padding: 20px 30px;
          margin: 0;
          border-radius: 0;
          text-decoration: none;
          font-weight: 500;
          font-size: 13.8px;
          transition: all 0.2s ease;
          border-bottom: 3px solid transparent;
          position: relative;
          text-transform: uppercase;
          letter-spacing: 0.5px;
        }

        nav a::before {
          display: none;
        }

        nav a:hover {
          background: #f1f5f9;
          color: #1e40af;
          border-bottom: 3px solid #3b82f6;
          transform: none;
          box-shadow: none;
          filter: none;
        }

        nav a.active {
          background: #ffffff;
          color: #1e40af;
          border-bottom: 3px solid #1e40af;
          font-weight: 600;
          transform: none;
          box-shadow: none;
          filter: none;
        }

        .content {
          width: 100%;
          margin: 0;
          background: rgba(255, 255, 255, 0.95);
          backdrop-filter: blur(20px);
          color: #333;
          padding: 30px 40px;
          min-height: calc(100vh - 160px);
          text-align: center;
          display: block; /* CHANGED from flex to block */
          position: relative;
          z-index: 2;
          border-top: 1px solid rgba(255, 255, 255, 0.3);
        }


        .content::before {
          content: '';
          position: absolute;
          top: 0;
          left: 0;
          right: 0;
          bottom: 0;
          background: radial-gradient(circle at 30% 20%, rgba(102, 126, 234, 0.1), transparent 50%),
                      radial-gradient(circle at 70% 80%, rgba(118, 75, 162, 0.1), transparent 50%);
          z-index: -1;
        }

        .content h2 {
          font-size: 42px;
          margin-bottom: 24px;
          color: #1e293b;
          font-weight: 700;
          letter-spacing: -0.5px;
          animation: fadeInUp 1s ease-out;
          text-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
        }

        .content p {
          font-size: 18px;
          color: #64748b;
          font-weight: 500;
          max-width: 600px;
          line-height: 1.6;
          animation: fadeInUp 1s ease-out 0.2s both;
        }

        @keyframes fadeInUp {
          from {
            opacity: 0;
            transform: translateY(30px);
          }
          to {
            opacity: 1;
            transform: translateY(0);
          }
        }
/* Enhanced Table Styling with Blue Color Scheme */
table {
  width: 100%;
  border-collapse: collapse;
  font-size: 14px;
  background: linear-gradient(135deg, #ffffff 0%, #f8faff 100%);
  padding-top: 0px;
  margin: 0px;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 8px 32px rgba(25, 55, 109, 0.12), 0 2px 8px rgba(30, 64, 175, 0.08);
  border: 1px solid #e1e8f4;
  position: relative;
}

table::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #1e3c72 0%, #2a5298 50%, #1e3c72 100%);
}

thead {
  background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
  color: #ffffff;
  position: relative;
  overflow: hidden;
}

thead::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, transparent 0%, rgba(255,255,255,0.1) 100%);
  pointer-events: none;
}

th, td {
  padding: 16px 14px;
  border: 1px solid #e1e8f4;
  text-align: left;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

th {
  text-align: center;
  font-weight: 700;
  letter-spacing: 0.5px;
  text-transform: uppercase;
  font-size: 13px;
  color: #ffffff;
  text-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
  box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.1);
}

td {
  color: #1a2e5c;
  font-weight: 500;
  background: linear-gradient(135deg, #ffffff 0%, #fefeff 100%);
}

tr:nth-child(even) td {
  background: linear-gradient(135deg, #f8faff 0%, #ffffff 100%);
}

tr:hover td {
  background: linear-gradient(135deg, #e1e8f4 0%, #f8faff 100%);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
  border-color: #3b82f6;
}

.badge {
  background: linear-gradient(135deg, #2a5298 0%, #1e3c72 100%);
  color: #ffffff;
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 600;
  display: inline-block;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  box-shadow: 0 4px 12px rgba(42, 82, 152, 0.3);
  position: relative;
  overflow: hidden;
}

.badge::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s;
}

.badge:hover::before {
  left: 100%;
}

.actions button {
  background: linear-gradient(135deg, #2a5298 0%, #1e3c72 100%);
  color: #ffffff;
  border: 2px solid #2a5298;
  padding: 12px 18px;
  margin: 0 6px;
  border-radius: 10px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 600;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 4px 15px rgba(42, 82, 152, 0.3);
  text-transform: uppercase;
  letter-spacing: 0.5px;
  position: relative;
  overflow: hidden;
}

.actions button::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s;
}

.actions button:hover::before {
  left: 100%;
}

.actions button:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(30, 64, 175, 0.4);
  background: linear-gradient(135deg, #1d4ed8 0%, #1e3a8a 100%);
}

.actions button:active {
  transform: translateY(0);
}

.print-section button {
  background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
  color: #ffffff;
  padding: 0px 0px;
  font-size: 16px;
  font-weight: 700;
  border: 2px solid #1e40af;
  border-radius: 10px;
  box-shadow: 0 8px 20px rgba(30, 64, 175, 0.3);
  cursor: pointer;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  text-transform: uppercase;
  letter-spacing: 1px;
  position: relative;
  overflow: hidden;
  min-width: 140px;
}

.print-section button::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s;
}

.print-section button:hover::before {
  left: 100%;
}

.print-section button:hover {
  transform: translateY(-3px);
  box-shadow: 0 12px 30px rgba(30, 64, 175, 0.4);
  background: linear-gradient(135deg, #1d4ed8 0%, #1e3a8a 100%);
}

.tabs {
  display: flex;
  background: linear-gradient(135deg, #f8faff 0%, #e1e8f4 100%);
  border-bottom: 3px solid #3b82f6;
  border-radius: 12px 12px 0 0;
  overflow: hidden;
  box-shadow: 0 2px 8px rgba(25, 55, 109, 0.1);
}

.tabs button {
  padding: 14px 24px;
  border: none;
  background: transparent;
  cursor: pointer;
  font-weight: 600;
  color: #1a2e5c;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  text-transform: uppercase;
  letter-spacing: 0.5px;
  position: relative;
  border-bottom: 3px solid transparent;
}

.tabs button:hover {
  background: linear-gradient(135deg, #e1e8f4 0%, #d1d9e6 100%);
  color: #1e40af;
  transform: translateY(-2px);
}

.tabs .active {
  background: linear-gradient(135deg, #3b82f6 0%, #1e40af 100%);
  color: #ffffff;
  border-bottom-color: #ffffff;
  box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
  position: relative;
}

.tabs .active::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, transparent 0%, rgba(255,255,255,0.1) 100%);
  pointer-events: none;
}

.container {
  width: 100%;
  margin: 0;
  background: linear-gradient(135deg, #ffffff 0%, #f8faff 100%);
  padding: 16px;
  border: 1px solid #e1e8f4;
  border-radius: 12px;
  box-shadow: 0 4px 16px rgba(25, 55, 109, 0.08);
  position: relative;
  overflow: hidden;
}

.container::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(90deg, #1e40af 0%, #3b82f6 50%, #1e40af 100%);
}

/* Responsive improvements */
@media (max-width: 768px) {
  table {
    font-size: 12px;
  }

  th, td {
    padding: 12px 8px;
  }

  .actions button {
    padding: 8px 12px;
    font-size: 12px;
    margin: 0 3px;
  }

  .print-section button {
    padding: 10px 16px;
    font-size: 14px;
  }

  .tabs button {
    padding: 10px 16px;
    font-size: 12px;
  }

  .container {
    padding: 12px;
  }
}


.containers {
  max-width: 100%;
  background: linear-gradient(135deg, #ffffff 0%, #f8faff 100%);
  margin: 0;
  padding: 32px;
  border-radius: 16px;
  box-shadow: 0 8px 32px rgba(25, 55, 109, 0.12), 0 2px 8px rgba(30, 64, 175, 0.08);
  border: 1px solid #e1e8f4;
  position: relative;
  overflow: hidden;
}

.containers::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #1e40af 0%, #3b82f6 50%, #1e40af 100%);
}

.instructions {
  background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
  padding: 20px 24px;
  border-radius: 12px;
  margin-bottom: 28px;
  font-size: 0.98rem;
  color: #ffffff;
  font-weight: 500;
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.2);
  position: relative;
  overflow: hidden;
}

.instructions::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, transparent 0%, rgba(255,255,255,0.1) 100%);
  pointer-events: none;
}

.form-grids {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px 40px;
  margin-bottom: 24px;
  padding: 0 4px;
}

.form-groups {
  margin-bottom: 16px;
}

.form-groups label {
  font-weight: 700;
  margin-bottom: 10px;
  display: block;
  color: #1a2e5c;
  font-size: 0.92rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  position: relative;
}

.form-controls {
  width: 100%;
  padding: 14px 18px;
  border: 2px solid #e1e8f4;
  border-radius: 10px;
  font-size: 0.92rem;
  background: linear-gradient(135deg, #ffffff 0%, #fefeff 100%);
  color: #1a2e5c;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.04);
}

.form-controls:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.15), inset 0 1px 3px rgba(0, 0, 0, 0.04);
  background: #ffffff;
  transform: translateY(-1px);
}

.form-controls:hover {
  border-color: #6b7280;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08), inset 0 1px 3px rgba(0, 0, 0, 0.04);
}

.required::after {
  content: " *";
  color: #dc2626;
  font-weight: bold;
}

.note {
  font-size: 0.8rem;
  color: #6b7280;
  margin-top: 6px;
  padding-left: 4px;
}

.button-row {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  margin-bottom: 24px;
  padding: 0 4px;
}

.button-row .form-groups {
  flex: 1 1 220px;
}

.date-sections {
  border-top: 2px solid #e1e8f4;
  padding-top: 24px;
  margin-top: 24px;
  background: linear-gradient(135deg, #f8faff 0%, #ffffff 100%);
  padding: 28px;
  border-radius: 12px;
  border: 1px solid #e1e8f4;
  box-shadow: 0 4px 16px rgba(25, 55, 109, 0.08);
  position: relative;
}

.date-sections::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 60px;
  height: 3px;
  background: linear-gradient(90deg, #3b82f6 0%, #1e40af 100%);
  border-radius: 0 0 3px 3px;
}

.date-rows {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  align-items: center;
  margin: 16px 0;
}

.date-input-groups {
  display: flex;
  align-items: center;
  gap: 8px;
}

.date-input-groups input[type="date"] {
  padding: 10px 14px;
  border: 2px solid #d1d9e6;
  border-radius: 6px;
  font-size: 0.9rem;
  color: #19376d;
  background-color: #ffffff;
  transition: all 0.3s ease;
}

.date-input-groups input[type="date"]:focus {
  border-color: #1e40af;
  box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);
}

.radio-grids {
  display: flex;
  flex-wrap: wrap;
  gap: 24px;
  margin: 24px 0;
  padding: 20px;
  background: linear-gradient(135deg, #ffffff 0%, #f8faff 100%);
  border-radius: 12px;
  border: 2px solid #e1e8f4;
  box-shadow: 0 2px 8px rgba(25, 55, 109, 0.06);
}

.radio-grids label {
  display: flex;
  align-items: center;
  gap: 10px;
  cursor: pointer;
  padding: 12px 16px;
  border-radius: 8px;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  font-weight: 600;
  color: #1a2e5c;
  background: #ffffff;
  border: 2px solid transparent;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
}

.radio-grids label:hover {
  background: linear-gradient(135deg, #3b82f6 0%, #1e40af 100%);
  color: #ffffff;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.25);
  border-color: #3b82f6;
}

.radio-grids input[type="radio"] {
  width: 18px;
  height: 18px;
  accent-color: #3b82f6;
}

.date-warnings {
  color: #dc2626;
  font-size: 0.85rem;
  font-weight: 500;
  margin-top: 8px;
  padding: 8px 12px;
  background-color: #fef2f2;
  border-radius: 6px;
  border-left: 3px solid #dc2626;
}

.form-actionss {
  display: flex;
  justify-content: flex-end;
  gap: 16px;
  margin-top: 24px;
  padding-top: 20px;
  border-top: 1px solid #e8ecf4;
}

.btn {
  padding: 14px 28px;
  border: none;
  border-radius: 10px;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  font-size: 0.92rem;
  min-width: 120px;
  position: relative;
  overflow: hidden;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.btn::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s;
}

.btn:hover::before {
  left: 100%;
}

.btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.btn:active {
  transform: translateY(0);
}

.btn.primary {
background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
  color: white;
  border: 2px solid #2a5298;
}

.btn.primary:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #1e3a8a 100%);
  box-shadow: 0 8px 24px rgba(30, 64, 175, 0.4);
}

.btn.secondary {
  background: linear-gradient(135deg, #ffffff 0%, #f8faff 100%);
  color: #1a2e5c;
  border: 2px solid #e1e8f4;
}

.btn.secondary:hover {
  background: linear-gradient(135deg, #f8faff 0%, #e1e8f4 100%);
  border-color: #3b82f6;
  color: #1e40af;
  box-shadow: 0 8px 20px rgba(59, 130, 246, 0.2);
}

.btn.apply {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
  color: white;
  font-size: 0.88rem;
  border: 2px solid #10b981;
  padding: 12px 24px;
}

.btn.apply:hover {
  background: linear-gradient(135deg, #047857 0%, #065f46 100%);
  box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
}

/* Additional styling improvements */
select.form-controls {
  background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%231a2e5c' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6,9 12,15 18,9'%3e%3c/polyline%3e%3c/svg%3e");
  background-repeat: no-repeat;
  background-position: right 16px center;
  background-size: 18px;
  appearance: none;
  padding-right: 45px;
}

.date-input-groups input[type="date"] {
  padding: 12px 16px;
  border: 2px solid #e1e8f4;
  border-radius: 8px;
  font-size: 0.9rem;
  color: #1a2e5c;
  background: linear-gradient(135deg, #ffffff 0%, #fefeff 100%);
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  font-weight: 500;
  box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.04);
}

.date-input-groups input[type="date"]:focus {
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.15), inset 0 1px 3px rgba(0, 0, 0, 0.04);
  background: #ffffff;
  transform: translateY(-1px);
}

.date-input-groups span {
  font-weight: 600;
  color: #1a2e5c;
  font-size: 0.9rem;
}

/* Responsive improvements */
@media (max-width: 768px) {
  .containers {
    padding: 16px;
    margin: 8px;
  }

  .form-grids {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .button-row {
    flex-direction: column;
    gap: 16px;
  }

  .radio-grids {
    flex-direction: column;
    gap: 12px;
  }

  .form-actionss {
    flex-direction: column-reverse;
  }

  .btn {
    width: 100%;
  }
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
     <!-- Home icon in bottom-left -->
      <a href="clogin.jsp" class="home-icon" title="Go to Home">
        <img src="assets/home-icon.png" alt="Home" height="22">

      </a>
</header>

<nav>
    <a onclick="loadPage('active_tenders.jsp', this)">Active Tenders Closing Today</a>
    <a onclick="loadPage('all_active_tenders.jsp', this)">All Active Tenders</a>
    <a onclick="loadPage('recently_closed_tenders.jsp', this)">Recently Closed Tenders</a>
    <a onclick="loadPage('custom_search.jsp', this)">Custom Search</a>
    <a onclick="loadPage('live_tender_ai.jsp', this)">Live Tender (AI Based)</a>
    <a onclick="loadPage('live_era.jsp', this)">Live & Upcoming e-RA</a>
    <a onclick="loadPage('closed_era.jsp', this)">Closed e-RA</a>
</nav>

<div class="content" id="mainContent">
    <h2>Welcome to IREPS Dashboard</h2>

</div>


<footer class="footer">
    <img src="assets/stqc.png" alt="STQC Certification Logo">
    <img src="assets/cris.png" alt="CRIS Logo">
    <div class="footer-text">
        Centre For Railway Information Systems, Designed, Developed and Hosted by CRIS &nbsp;
        <strong>Version 7.1.0</strong>
    </div>
</footer>

<script>
    function loadPage(page, element) {
        fetch(page)
            .then(res => res.text())
            .then(data => {
                const parser = new DOMParser();
                const doc = parser.parseFromString(data, 'text/html');
                const content = doc.querySelector('body').innerHTML;
                document.getElementById('mainContent').innerHTML = content;
            })
            .catch(() => {
                document.getElementById('mainContent').innerHTML = "<p>Error loading page.</p>";
            });

        document.querySelectorAll('nav a').forEach(a => a.classList.remove('active'));
        element.classList.add('active');
    }
     function showFilters() {
        document.getElementById("hiddenSection").style.display = "block";
      }
</script>

</body>
</html>