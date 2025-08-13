package com.mathplatform.service;

import com.mathplatform.dao.VideoDAO;
import com.mathplatform.model.Video;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class VideoServiceImpl implements VideoService {

    @Autowired
    private VideoDAO videoDAO;

    public VideoServiceImpl(VideoDAO videoDAO) {
        this.videoDAO = videoDAO;
    }

    @Override
    public boolean uploadVideo(Video video) {
        return videoDAO.saveVideo(video);
    }

    @Override
    public List<Video> getAllVideos() {
        return videoDAO.getAllVideos();
    }

    @Override
    public List<Video> getVideosByClassAndType(String classLevel, String videoType) {
        return videoDAO.getVideosByClassAndType(classLevel, videoType);
    }

    @Override
    public boolean deleteVideo(int id) {
        return videoDAO.deleteVideo(id);
    }
    @Override
    public Video getVideoById(int id) {
        return videoDAO.getVideoById(id);
    }

}
