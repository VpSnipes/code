REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Pursuit, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Pursuit, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Pursuit, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Pursuit, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Pursuit, 4, "???U???p?x", 0)

function Pursuit_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), 180, 0, 90, false, true, false, false, goals:GetParam(3), goals:GetParam(4))
end

function Pursuit_Update(_, _)
    return GOAL_RESULT_Continue
end

function Pursuit_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Pursuit, true)

function Pursuit_Interupt(_, _)
    return false
end
