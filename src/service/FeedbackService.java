package service;

import model.Feedback;

import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class FeedbackService {
    private static final String FILE_PATH = "C:/Users/kavin/Desktop/moviTicket/MovieTicketBooking/data/feedback.txt";
    private static int nextId = 1;

    public FeedbackService() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            try {
                saveFeedback(new ArrayList<>());
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else {
            try {
                List<Feedback> feedbackList = getAllFeedback();
                nextId = feedbackList.stream()
                        .mapToInt(Feedback::getId)
                        .max()
                        .orElse(0) + 1;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void addFeedback(Feedback feedback) throws IOException {
        feedback.setId(nextId++);
        List<Feedback> feedbackList = getAllFeedback();
        feedbackList.add(feedback);
        saveFeedback(feedbackList);
    }

    public List<Feedback> getAllFeedback() throws IOException {
        List<Feedback> feedbackList = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (file.exists() && file.length() > 0) {
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(file))) {
                Object obj = ois.readObject();
                if (obj instanceof List) {
                    feedbackList = (List<Feedback>) obj;
                }
            } catch (EOFException | ClassNotFoundException e) {
                // File is empty or corrupted, return empty list
            }
        }
        return feedbackList;
    }

    public List<Feedback> getFeedbackForDisplay() throws IOException {
        return getAllFeedback().stream()
                .filter(Feedback::isShowOnFeedbackPage)
                .collect(Collectors.toList());
    }

    public Feedback getFeedbackById(int id) throws IOException {
        return getAllFeedback().stream()
                .filter(f -> f.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void updateFeedback(Feedback updatedFeedback) throws IOException {
        List<Feedback> feedbackList = getAllFeedback();
        feedbackList = feedbackList.stream()
                .map(f -> f.getId() == updatedFeedback.getId() ? updatedFeedback : f)
                .collect(Collectors.toList());
        saveFeedback(feedbackList);
    }

    public void deleteFeedback(int id) throws IOException {
        List<Feedback> feedbackList = getAllFeedback();
        feedbackList = feedbackList.stream()
                .filter(f -> f.getId() != id)
                .collect(Collectors.toList());
        saveFeedback(feedbackList);
    }

    public void toggleFeedbackDisplay(int id, boolean show) throws IOException {
        List<Feedback> feedbackList = getAllFeedback();
        feedbackList = feedbackList.stream()
                .map(f -> {
                    if (f.getId() == id) {
                        f.setShowOnFeedbackPage(show);
                    }
                    return f;
                })
                .collect(Collectors.toList());
        saveFeedback(feedbackList);
    }

    private void saveFeedback(List<Feedback> feedbackList) throws IOException {
        try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(FILE_PATH))) {
            oos.writeObject(feedbackList);
            oos.flush();
        }
    }
}