package service;

import model.News;

import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class NewsService {
    private static final String FILE_PATH = "C:/Users/kavin/Desktop/moviTicket/MovieTicketBooking/data/news.txt";
    private static int nextId = 1;

    public NewsService() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            try {
                saveNews(new ArrayList<>());
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else {
            try {
                List<News> newsList = getAllNews();
                nextId = newsList.stream()
                        .mapToInt(News::getId)
                        .max()
                        .orElse(0) + 1;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void addNews(News news) throws IOException {
        news.setId(nextId++);
        List<News> newsList = getAllNews();
        newsList.add(news);
        saveNews(newsList);
    }

    public List<News> getAllNews() throws IOException {
        List<News> newsList = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (file.exists() && file.length() > 0) {
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(file))) {
                Object obj = ois.readObject();
                if (obj instanceof List) {
                    newsList = (List<News>) obj;
                }
            } catch (EOFException | ClassNotFoundException e) {
                // File is empty or corrupted, return empty list
            }
        }
        return newsList;
    }

    public News getNewsById(int id) throws IOException {
        return getAllNews().stream()
                .filter(n -> n.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void updateNews(News updatedNews) throws IOException {
        List<News> newsList = getAllNews();
        newsList = newsList.stream()
                .map(n -> n.getId() == updatedNews.getId() ? updatedNews : n)
                .collect(Collectors.toList());
        saveNews(newsList);
    }

    public void deleteNews(int id) throws IOException {
        List<News> newsList = getAllNews();
        newsList = newsList.stream()
                .filter(n -> n.getId() != id)
                .collect(Collectors.toList());
        saveNews(newsList);
    }

    private void saveNews(List<News> newsList) throws IOException {
        try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(FILE_PATH))) {
            oos.writeObject(newsList);
            oos.flush();
        }
    }
}