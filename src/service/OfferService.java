package service;

import model.Offer;

import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class OfferService {
    private static final String FILE_PATH = "C:/Users/kavin/Desktop/moviTicket/MovieTicketBooking/data/offers.txt";
    private static int nextId = 1;

    public OfferService() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            try {
                saveOffers(new ArrayList<>());
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else {
            try {
                List<Offer> offerList = getAllOffers();
                nextId = offerList.stream()
                        .mapToInt(Offer::getId)
                        .max()
                        .orElse(0) + 1;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void addOffer(Offer offer) throws IOException {
        offer.setId(nextId++);
        List<Offer> offerList = getAllOffers();
        offerList.add(offer);
        saveOffers(offerList);
    }

    public List<Offer> getAllOffers() throws IOException {
        List<Offer> offerList = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (file.exists() && file.length() > 0) {
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(file))) {
                Object obj = ois.readObject();
                if (obj instanceof List) {
                    offerList = (List<Offer>) obj;
                }
            } catch (EOFException | ClassNotFoundException e) {
                // File is empty or corrupted, return empty list
            }
        }
        return offerList;
    }

    public Offer getOfferById(int id) throws IOException {
        return getAllOffers().stream()
                .filter(o -> o.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void updateOffer(Offer updatedOffer) throws IOException {
        List<Offer> offerList = getAllOffers();
        offerList = offerList.stream()
                .map(o -> o.getId() == updatedOffer.getId() ? updatedOffer : o)
                .collect(Collectors.toList());
        saveOffers(offerList);
    }

    public void deleteOffer(int id) throws IOException {
        List<Offer> offerList = getAllOffers();
        offerList = offerList.stream()
                .filter(o -> o.getId() != id)
                .collect(Collectors.toList());
        saveOffers(offerList);
    }

    private void saveOffers(List<Offer> offerList) throws IOException {
        try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(FILE_PATH))) {
            oos.writeObject(offerList);
            oos.flush();
        }
    }
}