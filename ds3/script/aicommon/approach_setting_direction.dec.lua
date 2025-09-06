REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 4, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 5, "???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 6, "?w???????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 7, "?????I?????A?????????????", 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ApproachSettingDirection, true)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_ApproachSettingDirection, true)

function ApproachSettingDirection_Activate(actor, goals)
    local f1_local0 = goals:GetLife()
    local f1_local1 = goals:GetParam(0)
    local f1_local2 = goals:GetParam(1)
    local f1_local3 = goals:GetParam(4)
    goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, -1, f1_local1, goals:GetParam(5), f1_local2, goals:GetParam(2), goals:GetParam(3), goals:GetParam(6))
    if f1_local3 > 0 and f1_local2 < actor:GetDist(f1_local1) then
        actor:DoEzAction(f1_local0, f1_local3)
    end
end

function ApproachSettingDirection_Update(_, arg1, _)
    local f2_local0 = arg1:GetParam(7)
    if arg1:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    elseif arg1:GetLife() <= 0 then
        if f2_local0 == nil then
            return GOAL_RESULT_Failed
        else
            return GOAL_RESULT_Success
        end
    else
        return GOAL_RESULT_Continue
    end
end

function ApproachSettingDirection_Terminate(_, _)
end

function ApproachSettingDirection_Interupt(_, _)
    return false
end
