function BackToHomeOnFailedPath_Activate(_, goals)
    local f1_local0 = goals:GetParam(0)
    goals:SetTimer(0, f1_local0)
    goals:AddSubGoal(GOAL_COMMON_BackToHome, 100, goals:GetParam(1))
end

function BackToHomeOnFailedPath_Update(arg0, arg1)
    local f2_local0 = GOAL_RESULT_Continue
    if true == arg1:IsFinishTimer(0) then
        local f2_local1 = false
        if true == arg0:IsLookToTarget(TARGET_ENE_0, 40) then
            f2_local1 = arg0:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_L, 0.5, 0)
        end
        if true == f2_local1 then
            f2_local0 = GOAL_RESULT_Success
        else
            arg1:SetTimer(0, arg1:GetParam(0))
        end
    end
    if arg1:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return f2_local0
    end
end

function BackToHomeOnFailedPath_Terminate(_, _)
end

function BackToHomeOnFailedPath_Interupt(arg0, _)
    if arg0:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    else
        return false
    end
end
