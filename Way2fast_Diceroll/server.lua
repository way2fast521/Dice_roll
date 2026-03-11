RegisterNetEvent('dice_roll:roll', function()
    local src = source
    local playerName = GetPlayerName(src)
    local result = math.random(1, 6)
    local srcCoords = GetEntityCoords(GetPlayerPed(src))
    local netId = GetPlayerPed(src) -- ped network id
    local pedNetId = NetworkGetNetworkIdFromEntity(GetPlayerPed(src))

    for _, playerId in ipairs(GetPlayers()) do
        local ped = GetPlayerPed(playerId)
        local coords = GetEntityCoords(ped)
        local dist = #(srcCoords - coords)

        if dist <= 15.0 then
            TriggerClientEvent('dice_roll:showRoll', playerId, pedNetId, playerName, result)
        end
    end
end)
