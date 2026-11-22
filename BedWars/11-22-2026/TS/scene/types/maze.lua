-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ILLUMINATOR = "illuminator"
t1.illuminator = "ILLUMINATOR"
self.MAZE_RUNNER_1 = "maze_runner_1"
t1.maze_runner_1 = "MAZE_RUNNER_1"
self.MAZE_RUNNER_2 = "maze_runner_2"
t1.maze_runner_2 = "MAZE_RUNNER_2"
self.MAZE_RUNNER_3 = "maze_runner_3"
t1.maze_runner_3 = "MAZE_RUNNER_3"

return {
    MazeRoleName = self
}
