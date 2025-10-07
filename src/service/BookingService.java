package service;

import model.Booking;

import java.io.*;
import java.util.ArrayList;
import java.util.LinkedList; // Added for Queue
import java.util.List;
import java.util.Queue; // Added for Queue
import java.util.stream.Collectors;

public class BookingService {
    private static final String FILE_PATH = "C:/Users/kavin/Desktop/moviTicket/MovieTicketBooking/data/bookings.txt";
    private static int nextId = 1;
    // Added: Queue to hold bookings temporarily before saving
    private Queue<Booking> bookingQueue = new LinkedList<>();

    public BookingService() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            try {
                saveBookings(new ArrayList<>());
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else {
            try {
                List<Booking> bookings = getAllBookings();
                nextId = bookings.stream()
                        .mapToInt(Booking::getId)
                        .max()
                        .orElse(0) + 1;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void addBooking(Booking booking) throws IOException {
        booking.setId(nextId++);
        // Added: Enqueue booking instead of directly adding to list
        bookingQueue.add(booking);
        // Added: Process the queue to save bookings
        processQueue();
    }

    // Added: Method to process the booking queue and save to file
    private void processQueue() throws IOException {
        List<Booking> bookings = getAllBookings();
        while (!bookingQueue.isEmpty()) {
            bookings.add(bookingQueue.poll());
        }
        saveBookings(bookings);
    }

    public List<Booking> getAllBookings() throws IOException {
        List<Booking> bookings = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (file.exists() && file.length() > 0) {
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(file))) {
                Object obj = ois.readObject();
                if (obj instanceof List) {
                    bookings = (List<Booking>) obj;
                }
            } catch (EOFException | ClassNotFoundException e) {
                // File is empty or corrupted, return empty list
            }
        }
        // Added: Sort bookings by bookingTime before returning
        return insertionSortBookings(bookings, "bookingTime");
    }

    // Added: Insertion sort method to sort bookings by a specified field
    private List<Booking> insertionSortBookings(List<Booking> bookings, String sortBy) {
        List<Booking> sortedBookings = new ArrayList<>(bookings);
        for (int i = 1; i < sortedBookings.size(); i++) {
            Booking key = sortedBookings.get(i);
            int j = i - 1;
            while (j >= 0) {
                Booking current = sortedBookings.get(j);
                boolean shouldSwap;
                if ("bookingTime".equals(sortBy)) {
                    shouldSwap = current.getBookingTime().isAfter(key.getBookingTime());
                } else if ("id".equals(sortBy)) {
                    shouldSwap = current.getId() > key.getId();
                } else {
                    // Default to bookingTime if sortBy is invalid
                    shouldSwap = current.getBookingTime().isAfter(key.getBookingTime());
                }
                if (shouldSwap) {
                    sortedBookings.set(j + 1, current);
                    j--;
                } else {
                    break;
                }
            }
            sortedBookings.set(j + 1, key);
        }
        return sortedBookings;
    }

    public Booking getBookingById(int id) throws IOException {
        return getAllBookings().stream()
                .filter(b -> b.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void updateBooking(Booking updatedBooking) throws IOException {
        List<Booking> bookings = getAllBookings();
        bookings = bookings.stream()
                .map(b -> b.getId() == updatedBooking.getId() ? updatedBooking : b)
                .collect(Collectors.toList());
        saveBookings(bookings);
    }

    public void deleteBooking(int id) throws IOException {
        List<Booking> bookings = getAllBookings();
        bookings = bookings.stream()
                .filter(b -> b.getId() != id)
                .collect(Collectors.toList());
        saveBookings(bookings);
    }

    public List<String> getBookedSeats(int movieId, String showtime) throws IOException {
        List<String> bookedSeats = new ArrayList<>();
        for (Booking booking : getAllBookings()) {
            if (booking.getMovieId() == movieId && booking.getShowtime().equals(showtime)) {
                bookedSeats.addAll(booking.getSelectedSeats());
            }
        }
        return bookedSeats;
    }

    private void saveBookings(List<Booking> bookings) throws IOException {
        try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(FILE_PATH))) {
            oos.writeObject(bookings);
            oos.flush();
        }
    }
}