-- https://lua.expert

return {
    LasersWinterMinigame = {
        LASER_TAG = "lasers-minigame-laser",
        RUNNING_ATTRIBUTE = "LasersRunning",
        LASER_HEIGHT = 1.4,
        LASER_THICKNESS = 0.6,
        TRAVEL_START = -86,
        TRAVEL_END = 64,
        getTravel = function(p1, p2, p3) -- getTravel | line: 27
            return -86 + (p3 - p1) * p2
        end
    }
}
