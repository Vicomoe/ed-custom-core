-- =============================================================================
-- ed_core — Servidor (Zero Trust)
-- =============================================================================

---@type table<number, table>
local players = {}

--- Obtiene el identificador license de un jugador
---@param src number
---@return string|nil
local function getPlayerLicense(src)
    for _, id in ipairs(GetPlayerIdentifiers(src)) do
        if id:sub(1, 8) == 'license:' then
            return id
        end
    end
    return nil
end

--- Carga o crea el registro del jugador en ed_players
---@param src number
local function loadPlayer(src)
    if players[src] then return end

    local license = getPlayerLicense(src)
    if not license then
        DropPlayer(src, 'No se pudo obtener tu identificador de licencia.')
        return
    end

    local name = GetPlayerName(src) or 'Unknown'
    local row = MySQL.single.await('SELECT * FROM ed_players WHERE license = ?', { license })

    if not row then
        local insertId = MySQL.insert.await(
            'INSERT INTO ed_players (license, name, cash, bank, job, job_grade) VALUES (?, ?, ?, ?, ?, ?)',
            {
                license,
                name,
                Config.StarterMoney.cash,
                Config.StarterMoney.bank,
                Config.DefaultJob.name,
                Config.DefaultJob.grade,
            }
        )

        row = {
            id = insertId,
            license = license,
            name = name,
            cash = Config.StarterMoney.cash,
            bank = Config.StarterMoney.bank,
            job = Config.DefaultJob.name,
            job_grade = Config.DefaultJob.grade,
        }
    end

    players[src] = row
    TriggerClientEvent('ed_core:client:playerLoaded', src, row)
end

RegisterNetEvent('ed_core:server:playerReady', function()
    local src = source
    loadPlayer(src)
end)

AddEventHandler('playerDropped', function()
    local src = source
    if not players[src] then return end
    players[src] = nil
end)

exports('GetPlayer', function(src)
    return players[src]
end)
