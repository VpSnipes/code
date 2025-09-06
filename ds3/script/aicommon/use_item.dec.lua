REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_UseItem, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_UseItem, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_UseItem, 0, "?A?C?e???C???f?b?N?X", 0)

function UseItem_Activate(arg0, goals)
    local f1_local0 = goals:GetParam(0)
    arg0:ChangeEquipItem(f1_local0)
    goals:AddSubGoal(GOAL_COMMON_Attack, 5, NPC_ATK_Item, TARGET_NONE, DIST_None)
end

function UseItem_Update(_, _)
    return GOAL_RESULT_Continue
end

function UseItem_Terminate(_, _)
end

function UseItem_Interupt(_, _)
    return false
end
