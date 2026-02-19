-- Requiring Libraries

local anim8 = require "lib.anim8"
local SceneryInit = require "lib.scenery"

-- 

function returnAnimation(image, gX, gY)
    gX, gY = gX or 0, gY or 0
    local img = love.graphics.newImage(image)
    local g = anim8.newGrid(gX, gY, img:getWidth(), img:getHeight())
    return anim8.newAnimation(g('1-2', 1), 0.2), img
end
-- Requiring assets 

local heart_unmarinated = love.graphics.newImage("assets/heart-unmarinated.png")
local heart_marinated = love.graphics.newImage("assets/heart.png")

local conLeft, conLeftImg = returnAnimation("assets/conveyor-left.png", 64, 32)
local conRight, conRightImg = returnAnimation("assets/conveyor-right.png", 64, 32)
local conUp, conUpImg = returnAnimation("assets/conveyor-up.png", 32, 64)
local conDown, conDownImg = returnAnimation("assets/conveyor-down.png", 32, 64)


-- Settings scenery

local scenery = SceneryInit(
        { path = "scenes/marinator"; key = "marinator"; default = "true" }
)
scenery:hook(love)

