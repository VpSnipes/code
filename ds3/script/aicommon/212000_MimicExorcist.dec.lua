RegisterTableGoal(GOAL_MimicExorcist_212000_Battle, "GOAL_MimicExorcist_212000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_MimicExorcist_212000_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 3)
    actor:SetStringIndexedNumber("Dist_BackStep", 3)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 3152)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    actor:GetEventRequest()
    if actor:HasSpecialEffectId(TARGET_SELF, 5405) == true then
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3152)
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_NONE, 0, 0, 0)
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        if InsideRange(actor, goals, 180, 60, -5, 2) then
            probabilities[2] = 90
            probabilities[11] = 10
        else
            probabilities[11] = 10
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) then
        if distance <= 2 then
            probabilities[4] = 10
        else
            probabilities[11] = 10
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) then
        if distance <= 2 then
            probabilities[5] = 10
        else
            probabilities[11] = 10
        end
    elseif distance >= 5.5 then
        probabilities[1] = 10
    else
        probabilities[1] = 10
        probabilities[3] = 10
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 10, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3001, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3002, 10, probabilities[3], 1)
    acts[1] = REGIST_FUNC(actor, goals, MimicExorcist_212000_Act01)
    acts[2] = REGIST_FUNC(actor, goals, MimicExorcist_212000_Act02)
    acts[3] = REGIST_FUNC(actor, goals, MimicExorcist_212000_Act03)
    acts[4] = REGIST_FUNC(actor, goals, MimicExorcist_212000_Act04)
    acts[5] = REGIST_FUNC(actor, goals, MimicExorcist_212000_Act05)
    acts[10] = REGIST_FUNC(actor, goals, MimicExorcist_212000_Act10)
    acts[11] = REGIST_FUNC(actor, goals, MimicExorcist_212000_Act11)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, MimicExorcist_212000_ActAfter_AdjustSpace), f2_local0)
end

function MimicExorcist_212000_Act01(actor, goals, _)
    local f3_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local2 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 5
    local f3_local6 = 5
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local f3_local7 = 3000
    local f3_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local9 = 1.5
    local f3_local10 = 60
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f3_local7, TARGET_ENE_0, f3_local8, f3_local9, f3_local10)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MimicExorcist_212000_Act02(arg0, goals, _)
    local f4_local0 = 3001
    local f4_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local2 = 0
    local f4_local3 = 360
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f4_local0, TARGET_ENE_0, f4_local1, f4_local2, f4_local3)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MimicExorcist_212000_Act03(actor, goals, _)
    local f5_local0 = 6.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 6.5 - actor:GetMapHitRadius(TARGET_SELF) + 999
    local f5_local2 = 6.5 - actor:GetMapHitRadius(TARGET_SELF) + 999
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 5
    local f5_local6 = 5
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local action = 3002
    local success_distance = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 1.5
    local front_decision_angle = 60
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MimicExorcist_212000_Act04(actor, goals, _)
    local action = 3003
    local success_distance = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 360
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MimicExorcist_212000_Act05(actor, goals, _)
    local action = 3004
    local success_distance = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 360
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function MimicExorcist_212000_Act10(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.1, TARGET_ENE_0, 3, TARGET_ENE_0, false, -1, AI_DIR_TYPE_CENTER, 0, false)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function MimicExorcist_212000_Act11(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 0, 0, 0)
end

function MimicExorcist_212000_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, arg1, goals)
    if arg1:IsInterupt(INTERUPT_EventRequest) and arg1:GetEventRequest() == 10 and arg1:HasSpecialEffectId(TARGET_SELF, 11730) == true then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, 10, 0, 0)
        return true
    elseif arg1:IsInterupt(INTERUPT_Damaged) and arg1:HasSpecialEffectId(TARGET_SELF, 11700) == true then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, 3011, TARGET_ENE_0, 999, 0, 0)
        return true
    else
        return false
    end
end

RegisterTableGoal(GOAL_MimicExorcist_212000_AfterAttackAct, "MimicExorcist_212000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_MimicExorcist_212000_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetStringIndexedNumber("DistMin_AAA", 2)
    actor:SetStringIndexedNumber("DistMax_AAA", 7)
    actor:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    actor:SetStringIndexedNumber("Angle_AAA", 180)
    actor:SetStringIndexedNumber("DistMin_Inter_AAA", 3)
    actor:SetStringIndexedNumber("DistMax_Inter_AAA", 8)
    actor:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    actor:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    if distance >= 5 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
    elseif distance >= 2 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 20)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 0)
    else
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 0)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 3)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
