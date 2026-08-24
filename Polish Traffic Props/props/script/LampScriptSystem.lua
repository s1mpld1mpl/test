
local flashDuration = 0.1
local interval = 1.5

function init()
    button = FindShape("button")
    light = FindShape("light")
    enabled = false
end

function tick()
    if InputPressed("interact") and GetPlayerInteractShape() == button then
        enabled = not enabled
    end

    SetTag(button, "interact", enabled and "Mode : ON" or "Mode : OFF")

    if enabled then
        if GetTime() % interval < flashDuration then
            SetShapeEmissiveScale(light, 1)
        else
            SetShapeEmissiveScale(light, 0)
        end
    else
        SetShapeEmissiveScale(light, 0)
    end
end
