local activeRolls = {}

RegisterCommand('roll', function()
    TriggerServerEvent('dice_roll:roll')
end, false)

RegisterNetEvent('dice_roll:showRoll', function(pedNetId, playerName, result)
    activeRolls[pedNetId] = {
        text = '* ' .. playerName .. ' rolled ' .. result .. ' (1-6) *',
        timer = GetGameTimer()
    }
end)

local function DrawText3D(x, y, z, text, alpha)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    if not onScreen then return end

    local px, py, pz = table.unpack(GetGameplayCamCoords())
    local dist = #(vector3(px, py, pz) - vector3(x, y, z))
    local scale = (1 / dist) * 2.5
    local fov = (1 / GetGameplayCamFov()) * 100
    scale = scale * fov

    SetTextScale(scale, scale)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 220, 50, alpha)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextEdge(2, 0, 0, 0, 255)
    SetTextOutline()
    SetTextEntry('STRING')
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(_x, _y)
end

CreateThread(function()
    while true do
        Wait(0)
        local now = GetGameTimer()

        for pedNetId, data in pairs(activeRolls) do
            local elapsed = now - data.timer

            if elapsed > 5000 then
                activeRolls[pedNetId] = nil
            else
                local ped = NetToPed(pedNetId)
                if DoesEntityExist(ped) then
                    local coords = GetEntityCoords(ped)
                    -- Placér teksten midt på kroppen (brystet)
                    local x, y, z = coords.x, coords.y, coords.z + 0.65

                    local alpha = elapsed > 4000 and math.floor(255 * (1 - (elapsed - 4000) / 1000)) or 255
                    DrawText3D(x, y, z, data.text, alpha)
                end
            end
        end
    end
end)
