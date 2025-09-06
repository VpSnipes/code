RegisterTableGoal(GOAL_COMMON_AfterAttackAct, "AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    if distance >= actor:GetStringIndexedNumber("DistMin_AAA") and actor:GetStringIndexedNumber("DistMax_AAA") >= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, actor:GetStringIndexedNumber("BaseDir_AAA"), actor:GetStringIndexedNumber("Angle_AAA")) == false then
        else
            local action = -1
            if actor:GetRandam_Int(1, 100) <= actor:GetStringIndexedNumber("Odds_Guard_AAA") then
                action = 9910
            end
            local random0 = actor:GetRandam_Int(0, 1)
            local f1_local0 = actor:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 4)
            local f1_local1 = actor:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 4)
            if f1_local1 < f1_local0 then
                random0 = 1
            elseif f1_local0 < f1_local1 then
                random0 = 0
            end
            local max = actor:GetStringIndexedNumber("Odds_NoAct_AAA") + actor:GetStringIndexedNumber("Odds_BackAndSide_AAA") + actor:GetStringIndexedNumber("Odds_Back_AAA") + actor:GetStringIndexedNumber("Odds_Backstep_AAA") + actor:GetStringIndexedNumber("Odds_Sidestep_AAA") + actor:GetStringIndexedNumber("Odds_BitWait_AAA") + actor:GetStringIndexedNumber("Odds_BsAndSide_AAA") + actor:GetStringIndexedNumber("Odds_BsAndSs_AAA")
            local f1_local2 = 0 + actor:GetStringIndexedNumber("Odds_NoAct_AAA")
            local f1_local3 = f1_local2 + actor:GetStringIndexedNumber("Odds_BackAndSide_AAA")
            local f1_local4 = f1_local3 + actor:GetStringIndexedNumber("Odds_Back_AAA")
            local f1_local5 = f1_local4 + actor:GetStringIndexedNumber("Odds_Backstep_AAA")
            local f1_local6 = f1_local5 + actor:GetStringIndexedNumber("Odds_Sidestep_AAA")
            local f1_local7 = f1_local6 + actor:GetStringIndexedNumber("Odds_BitWait_AAA")
            local f1_local8 = f1_local7 + actor:GetStringIndexedNumber("Odds_BsAndSide_AAA")
            local f1_local9 = f1_local8 + actor:GetStringIndexedNumber("Odds_BsAndSs_AAA")
            local random1 = actor:GetRandam_Int(1, max)
            if random1 > 0 and random1 <= f1_local2 then
            elseif f1_local2 < random1 and random1 <= f1_local3 then
                local f1_local10 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetStringIndexedNumber("BackAndSide_BackLife_AAA"), TARGET_ENE_0, actor:GetStringIndexedNumber("BackAndSide_BackDist_AAA"), TARGET_ENE_0, true, action)
                f1_local10 = f1_local10:SetTargetRange(30, actor:GetStringIndexedNumber("DistMin_Inter_AAA"), actor:GetStringIndexedNumber("DistMax_Inter_AAA"))
                f1_local10:SetTargetAngle(30, actor:GetStringIndexedNumber("BaseAng_Inter_AAA"), actor:GetStringIndexedNumber("Ang_Inter_AAA"))
                f1_local10 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetStringIndexedNumber("BackAndSide_SideLife_AAA"), TARGET_ENE_0, random0, actor:GetStringIndexedNumber("BackAndSide_SideDir_AAA"), true, true, action)
                f1_local10 = f1_local10:SetTargetRange(30, actor:GetStringIndexedNumber("DistMin_Inter_AAA"), actor:GetStringIndexedNumber("DistMax_Inter_AAA"))
                f1_local10:SetTargetAngle(30, actor:GetStringIndexedNumber("BaseAng_Inter_AAA"), actor:GetStringIndexedNumber("Ang_Inter_AAA"))
            elseif f1_local3 < random1 and random1 <= f1_local4 then
                goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetStringIndexedNumber("BackLife_AAA"), TARGET_ENE_0, actor:GetStringIndexedNumber("BackDist_AAA"), TARGET_ENE_0, true, action)
            elseif f1_local4 < random1 and random1 <= f1_local5 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, actor:GetStringIndexedNumber("Dist_BackStep"))
            elseif f1_local5 < random1 and random1 <= f1_local6 then
                goals:AddSubGoal(GOAL_EnemyStepLR, 5, TARGET_ENE_0, actor:GetStringIndexedNumber("Dist_SideStep"))
            elseif f1_local6 < random1 and random1 <= f1_local7 then
                goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
            elseif f1_local7 < random1 and random1 <= f1_local8 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, actor:GetStringIndexedNumber("Dist_BackStep"))
                local f1_local10 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetStringIndexedNumber("BsAndSide_SideLife_AAA"), TARGET_ENE_0, random0, actor:GetStringIndexedNumber("BsAndSide_SideDir_AAA"), true, true, action)
                f1_local10 = f1_local10:SetTargetRange(30, actor:GetStringIndexedNumber("DistMin_Inter_AAA"), actor:GetStringIndexedNumber("DistMax_Inter_AAA"))
                f1_local10:SetTargetAngle(30, actor:GetStringIndexedNumber("BaseAng_Inter_AAA"), actor:GetStringIndexedNumber("Ang_Inter_AAA"))
            elseif f1_local8 < random1 and random1 <= f1_local9 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, actor:GetStringIndexedNumber("Dist_BackStep"))
                goals:AddSubGoal(GOAL_EnemyStepLR, 5, TARGET_ENE_0, actor:GetStringIndexedNumber("Dist_SideStep"))
            else
            end
        end
    end
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    elseif arg2:GetLife() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

Goal.Interrupt_TargetOutOfRange = function (_, _, goals, arg3)
    if arg3 == 30 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

Goal.Interrupt_TargetOutOfAngle = function (_, _, goals, arg3)
    if arg3 == 30 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end
