<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Seat Selection | ${movie.title}</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #3a86ff;
      --primary-hover: #2667cc;
      --secondary: #8338ec;
      --danger: #ff006e;
      --success: #06d6a0;
      --light: #f8f9fa;
      --dark: #212529;
      --gray: #6c757d;
      --light-gray: #e9ecef;
      --border-radius: 8px;
      --box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
      --transition: all 0.3s ease;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: #f5f7fa;
      color: var(--dark);
      line-height: 1.6;
      padding: 0;
      margin: 0;
    }

    .container {
      max-width: 1000px;
      margin: 2rem auto;
      padding: 2rem;
      background: white;
      border-radius: var(--border-radius);
      box-shadow: var(--box-shadow);
    }

    header {
      text-align: center;
      margin-bottom: 2rem;
      padding-bottom: 1rem;
      border-bottom: 1px solid var(--light-gray);
    }

    h1 {
      font-size: 1.8rem;
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 0.5rem;
    }

    .movie-info {
      display: flex;
      justify-content: center;
      gap: 1.5rem;
      margin-bottom: 1rem;
      color: var(--gray);
      font-size: 0.95rem;
    }

    .screen {
      width: 80%;
      height: 20px;
      margin: 0 auto 2rem;
      background: linear-gradient(to right, #e0e0e0, #f5f5f5, #e0e0e0);
      border-radius: 50% 50% 0 0;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      position: relative;
    }

    .screen:after {
      content: "SCREEN";
      position: absolute;
      bottom: -25px;
      left: 50%;
      transform: translateX(-50%);
      font-size: 0.8rem;
      color: var(--gray);
    }

    .seat-map {
      display: flex;
      flex-direction: column;
      align-items: center;
      margin-bottom: 2rem;
    }

    .seat-row {
      display: flex;
      margin-bottom: 0.5rem;
    }

    .seat {
      width: 36px;
      height: 36px;
      margin: 0 4px;
      display: flex;
      align-items: center;
      justify-content: center;
      background-color: var(--light-gray);
      border-radius: 4px;
      font-size: 0.75rem;
      font-weight: 500;
      cursor: pointer;
      transition: var(--transition);
      user-select: none;
    }

    .seat:hover:not(.booked) {
      background-color: #d0ebff;
      transform: scale(1.05);
    }

    .seat.selected {
      background-color: var(--primary);
      color: white;
    }

    .seat.booked {
      background-color: var(--danger);
      color: white;
      cursor: not-allowed;
      opacity: 0.7;
    }

    .seat-legend {
      display: flex;
      justify-content: center;
      gap: 1.5rem;
      margin-bottom: 2rem;
    }

    .legend-item {
      display: flex;
      align-items: center;
      font-size: 0.85rem;
      color: var(--gray);
    }

    .legend-color {
      width: 16px;
      height: 16px;
      border-radius: 2px;
      margin-right: 0.5rem;
    }

    .actions {
      display: flex;
      justify-content: center;
      gap: 1rem;
      margin-top: 2rem;
    }

    .btn {
      padding: 0.75rem 1.5rem;
      font-size: 0.95rem;
      font-weight: 500;
      border: none;
      border-radius: var(--border-radius);
      cursor: pointer;
      transition: var(--transition);
    }

    .btn-primary {
      background-color: var(--primary);
      color: white;
    }

    .btn-primary:hover {
      background-color: var(--primary-hover);
      transform: translateY(-2px);
    }

    .btn-outline {
      background-color: transparent;
      color: var(--primary);
      border: 1px solid var(--primary);
    }

    .btn-outline:hover {
      background-color: rgba(58, 134, 255, 0.1);
    }

    .error-message {
      background-color: #fff5f5;
      color: var(--danger);
      padding: 1rem;
      border-radius: var(--border-radius);
      margin-bottom: 1.5rem;
      border-left: 4px solid var(--danger);
      display: flex;
      align-items: center;
    }

    .error-message i {
      margin-right: 0.5rem;
    }

    .selected-count {
      text-align: center;
      margin-bottom: 1rem;
      font-size: 0.9rem;
      color: var(--gray);
    }

    .selected-count strong {
      color: var(--primary);
      font-size: 1.1rem;
    }

    @media (max-width: 768px) {
      .container {
        margin: 1rem;
        padding: 1.5rem;
      }

      .seat {
        width: 30px;
        height: 30px;
        font-size: 0.7rem;
      }

      .screen {
        width: 90%;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <header>
    <h1>Select Your Seats</h1>
    <div class="movie-info">
      <span>${movie.title}</span>
      <span>•</span>
      <span>${showtime}</span>
    </div>
  </header>

  <c:if test="${not empty error}">
    <div class="error-message">
      <i>⚠️</i> ${error}
    </div>
  </c:if>

  <div class="screen"></div>

  <div class="seat-map">
    <c:forEach var="row" items="A,B,C,D,E">
      <div class="seat-row">
        <c:forEach var="col" begin="1" end="10">
          <c:set var="seat" value="${row}${col}"/>
          <div class="seat ${bookedSeats.contains(seat) ? 'booked' : ''}"
               data-seat="${seat}"
               onclick="toggleSeat(this)">${seat}</div>
        </c:forEach>
      </div>
    </c:forEach>
  </div>

  <div class="seat-legend">
    <div class="legend-item">
      <div class="legend-color" style="background-color: var(--light-gray);"></div>
      <span>Available</span>
    </div>
    <div class="legend-item">
      <div class="legend-color" style="background-color: var(--primary);"></div>
      <span>Selected</span>
    </div>
    <div class="legend-item">
      <div class="legend-color" style="background-color: var(--danger);"></div>
      <span>Booked</span>
    </div>
  </div>

  <div class="selected-count">
    <span>Selected: <strong id="selectedCount">0</strong> seats</span>
  </div>

  <form id="bookingForm" action="${pageContext.request.contextPath}/booking/book" method="post">
    <input type="hidden" name="movieId" value="${movie.id}">
    <input type="hidden" name="showtime" value="${showtime}">
    <div id="seatInputs"></div>

    <div class="actions">
      <a href="${pageContext.request.contextPath}/booking" class="btn btn-outline">Back to Movies</a>
      <button type="button" class="btn btn-primary" onclick="submitBooking()">Confirm Selection</button>
    </div>
  </form>
</div>

<script>
  function toggleSeat(element) {
    if (!element.classList.contains('booked')) {
      element.classList.toggle('selected');
      updateSeatInputs();
      updateSelectedCount();
    }
  }

  function updateSeatInputs() {
    const selectedSeats = document.querySelectorAll('.seat.selected');
    const seatInputs = document.getElementById('seatInputs');
    seatInputs.innerHTML = '';
    selectedSeats.forEach(seat => {
      const input = document.createElement('input');
      input.type = 'hidden';
      input.name = 'seats';
      input.value = seat.dataset.seat;
      seatInputs.appendChild(input);
    });
  }

  function updateSelectedCount() {
    const count = document.querySelectorAll('.seat.selected').length;
    document.getElementById('selectedCount').textContent = count;
  }

  function submitBooking() {
    const selectedSeats = document.querySelectorAll('.seat.selected');
    if (selectedSeats.length === 0) {
      alert('Please select at least one seat to continue.');
      return;
    }
    document.getElementById('bookingForm').submit();
  }
</script>
</body>
</html>