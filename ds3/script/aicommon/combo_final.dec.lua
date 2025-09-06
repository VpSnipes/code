REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 4, "???U???p?x", 0)
ENABLE_COMBO_ATK_CANCEL(GOAL_COMMON_ComboFinal)

function ComboFinal_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), 180, 0, 90, false, true, false, false, goals:GetParam(3), goals:GetParam(4))
end

function ComboFinal_Update(_, _)
    return GOAL_RESULT_Continue
end

function ComboFinal_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboFinal, true)

function ComboFinal_Interupt(_, _)
    return false
end
