function WaitOnFailedPath_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_Wait, 1, 0, 0, 0, 0)
end

function WaitOnFailedPath_Update(arg0, goals)
    local f2_local0 = GOAL_RESULT_Continue
    if goals:GetSubGoalNum() <= 0 then
        doesExist = arg0:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_L, 0.5, 0)
        if true == doesExist then
            f2_local0 = GOAL_RESULT_Success
        else
            checkInterval = goals:GetParam(0)
            goals:AddSubGoal(GOAL_COMMON_Wait, checkInterval, 0, 0, 0, 0)
            f2_local0 = GOAL_RESULT_Continue
        end
    end
    return f2_local0
end

function WaitOnFailedPath_Terminate(_, _)
end

function WaitOnFailedPath_Interupt(arg0, _)
    if arg0:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    else
    end
end
