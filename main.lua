-- Requiring Libraries

local anim8 = require "lib.anim8"
local SceneryInit = require "lib.scenery"

-- 

-- Requiring assets 

local heart_unmarinated = love.graphics.newImage("assets/heart-unmarinated.png")
local heart_marinated = love.graphics.newImage("assets/heart.png")

-- Settings scenery

local scenery = SceneryInit(
        { path = "path.to.scene1"; key = ""; default = "true" }
)
scenery:hook(love)