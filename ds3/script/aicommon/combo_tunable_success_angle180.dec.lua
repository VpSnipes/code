REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 3, "?U???O??????y?b?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 4, "???????p?x?y?x?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 6, "???U???p?x", 0)

function ComboTunableSuccessAngle180_Activate(_, goals)
    local f1_local0 = goals:GetLife()
    local f1_local1 = goals:GetParam(0)
    local f1_local2 = goals:GetParam(1)
    local f1_local3 = goals:GetParam(2)
    local f1_local4 = 180
    local f1_local5 = goals:GetParam(3)
    local f1_local6 = goals:GetParam(4)
    if f1_local5 < 0 then
        f1_local5 = 1.5
    end
    if f1_local6 < 0 then
        f1_local6 = 20
    end
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, f1_local0, f1_local1, f1_local2, f1_local3, f1_local4, f1_local5, f1_local6, true, true, false, false, goals:GetParam(5), goals:GetParam(6))
end

function ComboTunableSuccessAngle180_Update(_, _)
    return GOAL_RESULT_Continue
end

function ComboTunableSuccessAngle180_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboTunable_SuccessAngle180, true)

function ComboTunableSuccessAngle180_Interupt(_, _)
    return false
end
