-- =============================================================================
-- ed_core — Cliente (0.00ms en reposo)
-- =============================================================================

local playerLoaded = false

--- Notificación usando ox_lib
---@param description string
---@param notifyType? 'inform' | 'success' | 'warning' | 'error'
local function notify(description, notifyType)
    lib.notify({
        title = 'ED Core',
        description = description,
        type = notifyType or 'inform',
    })
end

RegisterNetEvent('ed_core:client:playerLoaded', function(playerData)
    playerLoaded = true
    notify(('Bienvenido, %s'):format(playerData.name or 'ciudadano'), 'success')
end)

AddEventHandler('onClientResourceStart', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then return end

    CreateThread(function()
        while not NetworkIsPlayerActive(PlayerId()) do
            Wait(250)
        end

        if not playerLoaded then
            TriggerServerEvent('ed_core:server:playerReady')
        end
    end)
end)
