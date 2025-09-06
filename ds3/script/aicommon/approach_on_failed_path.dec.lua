function ApproachOnFailedPath_Activate(_, goals)
    local f1_local0 = goals:GetParam(0)
    goals:SetTimer(0, f1_local0)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, goals:GetParam(1), goals:GetParam(2), goals:GetParam(3), goals:GetParam(4), goals:GetParam(5))
end

function ApproachOnFailedPath_Update(arg0, goals)
    local f2_local0 = GOAL_RESULT_Continue
    if true == goals:IsFinishTimer(0) then
        if true == arg0:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_L, 0.5, 0) then
            f2_local0 = GOAL_RESULT_Success
        else
            goals:SetTimer(0, goals:GetParam(0))
        end
    end
    if goals:GetSubGoalNum() <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, goals:GetParam(1), goals:GetParam(2), goals:GetParam(3), goals:GetParam(4), goals:GetParam(5))
    end
    return f2_local0
end

function ApproachOnFailedPath_Terminate(_, _)
end

function ApproachOnFailedPath_Interupt(arg0, _)
    if arg0:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    else
        return false
    end
end
