package model;

import java.io.Serializable;

public class Feedback implements Serializable {
    private int id;
    private String name;
    private String feedback;
    private boolean showOnFeedbackPage;

    // Constructor
    public Feedback(int id, String name, String feedback, boolean showOnFeedbackPage) {
        this.id = id;
        this.name = name;
        this.feedback = feedback;
        this.showOnFeedbackPage = showOnFeedbackPage;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getFeedback() { return feedback; }
    public void setFeedback(String feedback) { this.feedback = feedback; }
    public boolean isShowOnFeedbackPage() { return showOnFeedbackPage; }
    public void setShowOnFeedbackPage(boolean showOnFeedbackPage) { this.showOnFeedbackPage = showOnFeedbackPage; }
}