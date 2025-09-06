REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack, 4, "???U???p?x", 0)

function Attack_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), 180, 1.5, 20, false, true, false, false, goals:GetParam(3), goals:GetParam(4))
end

function Attack_Update(_, _)
    return GOAL_RESULT_Continue
end

function Attack_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Attack, true)

function Attack_Interupt(_, _)
    return false
end
