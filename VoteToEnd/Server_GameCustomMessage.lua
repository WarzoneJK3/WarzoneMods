---@type ModServerHook
---@diagnostic disable-next-line: assign-type-mismatch
Mod = Mod;

---@type WL
WL = WL;

---Server_GameCustomMessage
---@param game GameServerHook
---@param playerID PlayerID
---@param payload table
---@param setReturn fun(ret: table)
function Server_GameCustomMessage(game, playerID, payload, setReturn)
    -- load data
    local playerGameData = Mod.PlayerGameData;
    local data = playerGameData[playerID];
    if (data == nil) then data = {}; end
    if (payload.msg == nil) then payload.msg = ""; end

    -- check msg
    if payload.msg == "WarningSeen" then
        data.showWarning = false;
    end

    -- save data
    playerGameData[playerID] = data;
    Mod.PlayerGameData = playerGameData;
end