package com.mathplatform.dao;

import com.mathplatform.model.Video;
import java.util.List;

public interface VideoDAO {
    boolean saveVideo(Video video);
    List<Video> getAllVideos();
    List<Video> getVideosByClassAndType(String classLevel, String videoType);
    boolean deleteVideo(int id);
    Video getVideoById(int id);

}

