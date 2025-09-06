RegisterTableGoal(GOAL_DragonAngel_209000_HU_Battle, "DragonAngelHUBattle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_DragonAngel_209000_HU_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 10)
    actor:SetStringIndexedNumber("Dist_BackStep", 8)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:SetNumber(0, 0)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    local distance = actor:GetDist(TARGET_ENE_0)
    if InsideRange(actor, goals, 180, 75, -99, 5) then
        probabilities[5] = 20
        probabilities[6] = 70
        probabilities[20] = 10
    elseif InsideRange(actor, goals, 180, 270, -99, 10) then
        probabilities[5] = 90
        probabilities[20] = 10
    elseif InsideDir(actor, goals, 180, 270) then
        probabilities[20] = 100
    elseif distance >= 17 then
        probabilities[4] = 50
        probabilities[10] = 50
    elseif distance >= 15 then
        probabilities[2] = 15
        probabilities[4] = 30
        probabilities[8] = 25
        probabilities[10] = 25
    elseif distance >= 10 then
        probabilities[1] = 15
        probabilities[2] = 20
        probabilities[3] = 20
        probabilities[7] = 15
        probabilities[8] = 15
        probabilities[9] = 15
    elseif distance >= 5 then
        probabilities[1] = 30
        probabilities[7] = 30
        probabilities[9] = 20
        probabilities[11] = 20
    else
        probabilities[4] = 20
        probabilities[7] = 35
        probabilities[11] = 45
    end
    probabilities[4] = SetCoolTime(actor, goals, 3005, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3007, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3008, 30, probabilities[6], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3010, 10, probabilities[8], 0)
    probabilities[8] = SetCoolTime(actor, goals, 3011, 10, probabilities[8], 0)
    probabilities[8] = SetCoolTime(actor, goals, 3012, 10, probabilities[8], 0)
    probabilities[9] = SetCoolTime(actor, goals, 3010, 10, probabilities[9], 0)
    probabilities[9] = SetCoolTime(actor, goals, 3011, 10, probabilities[9], 0)
    probabilities[9] = SetCoolTime(actor, goals, 3012, 10, probabilities[9], 0)
    probabilities[10] = SetCoolTime(actor, goals, 3010, 10, probabilities[10], 0)
    probabilities[10] = SetCoolTime(actor, goals, 3011, 10, probabilities[10], 0)
    probabilities[10] = SetCoolTime(actor, goals, 3012, 10, probabilities[10], 0)
    acts[1] = REGIST_FUNC(actor, goals, DragonAngelHU_Act01)
    acts[2] = REGIST_FUNC(actor, goals, DragonAngelHU_Act02)
    acts[3] = REGIST_FUNC(actor, goals, DragonAngelHU_Act03)
    acts[4] = REGIST_FUNC(actor, goals, DragonAngelHU_Act04)
    acts[5] = REGIST_FUNC(actor, goals, DragonAngelHU_Act05)
    acts[6] = REGIST_FUNC(actor, goals, DragonAngelHU_Act06)
    acts[7] = REGIST_FUNC(actor, goals, DragonAngelHU_Act07)
    acts[8] = REGIST_FUNC(actor, goals, DragonAngelHU_Act08)
    acts[9] = REGIST_FUNC(actor, goals, DragonAngelHU_Act09)
    acts[10] = REGIST_FUNC(actor, goals, DragonAngelHU_Act10)
    acts[11] = REGIST_FUNC(actor, goals, DragonAngelHU_Act11)
    acts[20] = REGIST_FUNC(actor, goals, DragonAngelHU_Act20)
    acts[21] = REGIST_FUNC(actor, goals, DragonAngelHU_Act21)
    acts[23] = REGIST_FUNC(actor, goals, DragonAngelHU_Act23)
    acts[24] = REGIST_FUNC(actor, goals, DragonAngelHU_Act24)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, DragonAngelHU_ActAfter_AdjustSpace), f2_local0)
end

function DragonAngelHU_Act01(actor, goals, _)
    local action = 3000
    local f3_local0 = 3001
    local f3_local1 = 3004
    local success_distance0 = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance1 = 11 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance2 = 11.6 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    if random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
    elseif random <= 80 then
        actor:SetNumber(0, 1)
        local f3_local2 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        f3_local2:TimingSetNumber(0, 0, AI_TIMING_SET__UPDATE_SUCCESS)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local0, TARGET_ENE_0, success_distance0)
    else
        actor:SetNumber(0, 1)
        local f3_local2 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle)
        f3_local2:TimingSetNumber(0, 0, AI_TIMING_SET__UPDATE_SUCCESS)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local1, TARGET_ENE_0, success_distance0)
    end
    actor:GetNumber(0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act02(actor, goals, _)
    local action = 3002
    local success_distance = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act03(actor, goals, _)
    local action = 3003
    local f5_local0 = 3001
    local f5_local1 = 3004
    local f5_local2 = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 11 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 11.6 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    if random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f5_local2, turn_time_before, front_decision_angle)
    elseif random <= 80 then
        actor:SetNumber(0, 1)
        local f5_local3 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        f5_local3:TimingSetNumber(0, 0, AI_TIMING_SET__UPDATE_SUCCESS)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local0, TARGET_ENE_0, f5_local2)
    else
        actor:SetNumber(0, 1)
        local f5_local3 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        f5_local3:TimingSetNumber(0, 0, AI_TIMING_SET__UPDATE_SUCCESS)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local1, TARGET_ENE_0, f5_local2)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act04(arg0, goals, _)
    local f6_local0 = 23.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = -999
    local f6_local2 = -998
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 5
    local f6_local6 = 5
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action = 3005
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 1.5
    local front_decision_angle = 45
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act05(arg0, goals, _)
    local action = 3007
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act06(arg0, goals, _)
    local action = 3008
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act07(arg0, goals, _)
    local action = 3009
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act08(arg0, goals, _)
    local action = 3010
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act09(arg0, goals, _)
    local action = 3011
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act10(actor, goals, _)
    local action = 3012
    local success_distance = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act11(actor, goals, _)
    local action = 3004
    local f13_local0 = 3001
    local f13_local1 = 3004
    local success_distance0 = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance1 = 11 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance2 = 11.6 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
    elseif random <= 70 then
        actor:SetNumber(0, 1)
        local f13_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        f13_local2:TimingSetNumber(0, 0, AI_TIMING_SET__UPDATE_SUCCESS)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local0, TARGET_ENE_0, success_distance0)
    else
        actor:SetNumber(0, 1)
        local f13_local2 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle)
        f13_local2:TimingSetNumber(0, 0, AI_TIMING_SET__UPDATE_SUCCESS)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local1, TARGET_ENE_0, success_distance0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 45)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act21(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, arg0:GetRandam_Float(3, 4), TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, arg0:GetRadam_Int(6002, 6003), TARGET_ENE_0, 0, AI_DIR_TYPE_B, arg0:GetStringIndexedNumber("Dist_SideStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act23(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, arg0:GetStringIndexedNumber("Dist_BackStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_Act24(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, arg0:GetStringIndexedNumber("Dist_BackStep"))
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, arg0:GetStringIndexedNumber("Dist_BackStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngelHU_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, arg1, arg2)
    if arg1:IsInterupt(INTERUPT_ActivateSpecialEffect) and arg1:GetSpecialEffectActivateInterruptType(0) == 5025 and arg1:GetNumber(0) == 0 then
        arg1:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
        return DragonAngelHU_ExAttack(arg1, arg2)
    else
        return false
    end
end

function DragonAngelHU_ExAttack(actor, goals)
    if InsideRange(actor, goals, 180, 270, -99, 10) then
        if actor:GetRandam_Int(1, 100) <= 100 then
            goals:ClearSubGoal()
            local random = actor:GetRandam_Int(1, 100)
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            elseif random <= 0 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            end
            return true
        else
            return false
        end
    elseif InsideRange(actor, goals, 0, 90, -99, 10) then
        if actor:GetRandam_Int(1, 100) <= 80 then
            goals:ClearSubGoal()
            local random = actor:GetRandam_Int(1, 100)
            if random <= 20 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            elseif random <= 65 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            end
            return true
        else
            return false
        end
    elseif InsideRange(actor, goals, 0, 180, 10, 18) then
        if actor:GetRandam_Int(1, 100) <= 80 then
            goals:ClearSubGoal()
            local random = actor:GetRandam_Int(1, 100)
            if random <= 0 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            elseif random <= 0 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            end
            return true
        else
            return false
        end
    else
        return false
    end
end
