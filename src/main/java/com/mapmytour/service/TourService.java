package com.mapmytour.service;

import com.mapmytour.entity.Tour;
import com.mapmytour.repository.TourRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class TourService {
    
    @Autowired
    private TourRepository tourRepository;
    
    public Tour createTour(Tour tour) {
        return tourRepository.save(tour);
    }
    
    public List<Tour> getAllTours() {
        return tourRepository.findAll();
    }
    
    public Optional<Tour> getTourById(Long id) {
        return tourRepository.findById(id);
    }
    
    public boolean tourExists(Long id) {
        return tourRepository.existsById(id);
    }
}
