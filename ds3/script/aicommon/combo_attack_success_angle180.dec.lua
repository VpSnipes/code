REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack_SuccessAngle180, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack_SuccessAngle180, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack_SuccessAngle180, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack_SuccessAngle180, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack_SuccessAngle180, 4, "???U???p?x", 0)

function ComboAttack180_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), 180, 1.5, 20, true, true, false, false, goals:GetParam(3), goals:GetParam(4))
end

function ComboAttack180_Update(_, _)
    return GOAL_RESULT_Continue
end

function ComboAttack180_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboAttack_SuccessAngle180, true)

function ComboAttack180_Interupt(_, _)
    return false
end
