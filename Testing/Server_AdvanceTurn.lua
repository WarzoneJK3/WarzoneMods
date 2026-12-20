---@type ModServerHook
---@diagnostic disable-next-line: assign-type-mismatch
Mod = Mod;

---@type WL
WL = WL;

---Server_AdvanceTurn_Start hook
---@param game GameServerHook
---@param addNewOrder fun(order: GameOrder) # Adds a game order, will be processed before any of the rest of the orders
function Server_AdvanceTurn_Start(game, addNewOrder)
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

---Server_AdvanceTurn_Order
---@param game GameServerHook
---@param order GameOrder
---@param orderResult GameOrderResult
---@param skipThisOrder fun(modOrderControl: EnumModOrderControl) # Allows you to skip the current order
---@param addNewOrder fun(order: GameOrder) # Adds a game order, will be processed before any of the rest of the orders
function Server_AdvanceTurn_Order(game, order, orderResult, skipThisOrder, addNewOrder)

end

---Server_AdvanceTurn_End hook
---@param game GameServerHook
---@param addNewOrder fun(order: GameOrder) # Adds a game order, will be processed before any of the rest of the orders
function Server_AdvanceTurn_End(game, addNewOrder)

end

function PrintProxyInfo(obj)
    if obj == nil then
        print("nil")
        return
    end
    if obj.proxyType == nil then obj.proxyType = "nil" end
    if obj.readOnly == nil then obj.readOnly = "nil" end
    if obj.readableKeys == nil then obj.readableKeys = {} end
    if obj.writableKeys == nil then obj.writableKeys = {} end
    print('type=' .. obj.proxyType .. ' readOnly=' .. tostring(obj.readonly) .. ' readableKeys=' .. table.concat(obj.readableKeys, ',') .. ' writableKeys=' .. table.concat(obj.writableKeys, ','));
end
