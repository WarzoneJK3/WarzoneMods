---@type ModConfigHook
---@diagnostic disable-next-line: assign-type-mismatch
Mod = Mod;

---@type UI
---@diagnostic disable-next-line: assign-type-mismatch
UI = UI;

---@type WL
WL = WL;

---Client_SaveConfigureUI hook
---@param alert fun(message: string) # Alert the player that something is wrong, for example, when a setting is not configured correctly. When invoked, cancels the player from saving and returning
---@param addCard fun(name: string, description: string, filename: string, piecesForWholeCard: integer, piecesPerTurn: integer, initialPieces: integer, cardWeight: number, duration: integer | nil, expireBehaviour: ActiveCardExpireBehaviorOptions): CardID # Creates a custom card. Can be invoked multiple times to create multiple cards. Every invokation will return the CardID of the just created card, make sure to save this in the settings of your mod
function Client_SaveConfigureUI(alert, addCard)
    -- get value from slider elements
    local percents = percentInputField.GetValue()
    local turns = turnsInputField.GetValue()

    -- check if values are within bounds
    if (percents < 50 or percents > 100 or percents == nil) then
        alert("\"% of players\" must be set between 50 and 100");
    else 
        Mod.Settings.PercentPlayers = percents
    end

    if (turns < 1 or turns == nil) then
       alert("\"Number of turns\" must be set")
    else
        Mod.Settings.WarningTurns = turns
    end
end