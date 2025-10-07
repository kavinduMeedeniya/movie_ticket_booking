function toggleSeat(seat) {
    if (!seat.classList.contains('booked')) {
        seat.classList.toggle('selected');
    }
}

function submitBooking() {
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
    document.getElementById('bookingForm').submit();
}