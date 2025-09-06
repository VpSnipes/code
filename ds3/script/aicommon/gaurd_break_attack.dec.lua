REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakAttack, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakAttack, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakAttack, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakAttack, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakAttack, 4, "???U???p?x", 0)

function GuardBreakAttack_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), 90, 1.5, 20, true, true, true, false, goals:GetParam(3), goals:GetParam(4))
end

function GuardBreakAttack_Update(_, _)
    return GOAL_RESULT_Continue
end

function GuardBreakAttack_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_GuardBreakAttack, true)

function GuardBreakAttack_Interupt(_, _)
    return false
end
