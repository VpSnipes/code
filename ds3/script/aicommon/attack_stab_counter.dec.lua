REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StabCounterAttack, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StabCounterAttack, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StabCounterAttack, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StabCounterAttack, 3, "?U???O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StabCounterAttack, 4, "???????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StabCounterAttack, 5, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StabCounterAttack, 6, "???U???p?x", 0)

function StabCounterAttack_Activate(arg0, goals)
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
    local f1_local7 = false
    local f1_local8 = true
    local f1_local9 = false
    local f1_local10 = false
    local f1_local11 = goals:GetParam(5)
    local f1_local12 = goals:GetParam(6)
    goals:AddSubGoal(GOAL_COMMON_CommonAttack, f1_local0, f1_local1, f1_local2, f1_local3, f1_local4, f1_local5, f1_local6, f1_local7, f1_local8, f1_local9, f1_local10, f1_local11, f1_local12)
    arg0:SetEnableStabCounterCancel_forGoal()
end

function StabCounterAttack_Update(_, _)
    return GOAL_RESULT_Continue
end

function StabCounterAttack_Terminate(arg0, _)
    arg0:ClearEnableStabCounterCancel_forGoal()
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_StabCounterAttack, true)

function StabCounterAttack_Interupt(_, _)
    return false
end
