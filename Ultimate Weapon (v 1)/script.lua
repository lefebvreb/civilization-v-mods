-- A funtion to restore GDRs nukes every turn
function restore_gdrs_nukes(iPlayer)
    -- Get the player whose turn's beginning
    local pPlayer = Players[iPlayer]

    -- Loop over all their units
    for pUnit in pPlayer:Units() do
        -- Is it a GDR ?
        if pUnit:GetUnitType() == GameInfoTypes.UNIT_MECH then
            -- It's not full
            if not pUnit:IsFull() then
                local pPlot = pUnit:GetPlot()
                local iX = pPlot:GetX()
                local iY = pPlot:GetY()
                local iMissiles

                if pPlot:IsCity() then
                    -- It's in a city
                    iMissiles = 3
                    for pMissile in pPlayer:Units() do
                        if pMissile:GetUnitType() == GameInfoTypes.UNIT_GDR_MISSILE and pMissile:GetX() == iX and pMissile:GetY() == iY then
                            iMissiles = iMissiles - 1
                        end
                    end
                else
                    -- It's not in a city
                    iMissiles = 3 - pUnit:GetCargo()
                end
                
                for i = 1, iMissiles do
                    pPlayer:InitUnit(GameInfoTypes.UNIT_GDR_MISSILE, iX, iY)
                end
            end
        end
    end

    -- Why not return false
    return false
end

GameEvents.PlayerDoTurn.Add(restore_gdrs_nukes)



-- A function to check that a GDR is not leaving any missiles behind it
function move_along_gdr(iPlayer, iUnitID, iX, iY)
    local pPlayer = Players[iPlayer]
    local pUnit = pPlayer:GetUnitByID(iUnitID)

    -- Done by firaxis everywhere, there must be a reason
    if pUnit == nil or pUnit:IsDelayedDeath() then
		return false
    end
    
    --if garrisonedUnit and not UnitMoving(garrisonedUnit:GetOwner(), garrisonedUnit:GetID())

    -- The unit that just moved is a GDR and
    -- it's not full, meaning it just launched nukes or left them in the city he might have left
    if pUnit:GetUnitType() == GameInfoTypes.UNIT_MECH and not pUnit:IsFull() then
        -- Iterate over every units
        for pMissile in pPlayer:Units() do
            -- The unit is a missile
            if pMissile:GetUnitType() == GameInfoTypes.UNIT_GDR_MISSILE then
                -- Get the plot the missile is located on
                local pPlot = pMissile:GetPlot()
                -- It's a city with no garrison
                if pPlot:IsCity() and pPlot:GetPlotCity():GetGarrisonedUnit() == nil then
                    pMissile:SetXY(iX, iY)
                    pMissile:SetMoves(2)
                end
            end
        end
    end

    return false
end

GameEvents.UnitSetXY.Add(move_along_gdr)