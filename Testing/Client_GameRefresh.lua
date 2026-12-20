---@type ModClientHook
---@diagnostic disable-next-line: assign-type-mismatch
Mod = Mod;

---@type BaseUI
UI = UI;

---@type WL
WL = WL;

---Client_GameRefresh
---@param game GameClientHook
function Client_GameRefresh(game)
    print("--------------------- Turn " .. tostring(game.Game.TurnNumber) .. " ---------------------")
    print("Number of turns (logical): " .. tostring(game.Game.NumberOfTurns) .. " (" .. tostring(game.Game.NumberOfLogicalTurns) .. ")")
    print("Current time: " .. (game.Game.ServerTime or "NIL"))
    print("Last turn time: " .. (game.Game.LastTurnTime or "NIL"))
    for pid, player in pairs(game.Game.PlayingPlayers) do
        print("----- Player " .. player.DisplayName(nil, false) .. " [" .. tostring(pid) .. "] -----")
        print("Last game speed: " .. tostring(player.LastGameSpeed))
        print("Speed record base: " .. player.SpeedRecordBase)
        print("Turn since:" .. player.TurnSince)
    end
end