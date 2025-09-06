guardId = 0

function DS2PGTest14000_Battle_Activate(arg0, goals)
    if arg0:GetDist(TARGET_ENE_0) < 1 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttack, 10, NPC_ATK_NormalR, TARGET_ENE_0, 3, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, TARGET_SELF, false, -1)
    end
end

function DS2PGTest14000_Battle_Update(arg0, _)
    if arg0:GetDist(TARGET_ENE_0) > 20 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

function DS2PGTest14000_Battle_Terminate(_, _)
end

function DS2PGTest14000_Battle_Interupt(_, _)
end
