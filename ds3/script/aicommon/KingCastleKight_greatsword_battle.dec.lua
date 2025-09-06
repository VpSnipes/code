RegisterTableGoal(GOAL_KingCastleKight_greatsword_Battle, "GOAL_KingCastleKight_greatsword_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_KingCastleKight_greatsword_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetTimer(1, 10)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 60) and 2.6 - actor:GetMapHitRadius(TARGET_SELF) <= 2.2 then
        probabilities[5] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) and distance <= 2.2 - actor:GetMapHitRadius(TARGET_SELF) then
        probabilities[9] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) and distance <= 2.2 - actor:GetMapHitRadius(TARGET_SELF) then
        probabilities[10] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[20] = 100
    else
        if distance >= 6.5 then
            probabilities[1] = 10
            probabilities[2] = 10
            probabilities[3] = 40
            probabilities[4] = 40
            probabilities[6] = 0
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            if actor:GetNpcThinkParamID() == 128120 and not actor:HasSpecialEffectId(TARGET_SELF, 10803) then
                probabilities[11] = 50
            end
            if actor:GetNpcThinkParamID() == 128220 and not actor:HasSpecialEffectId(TARGET_SELF, 10807) then
                probabilities[12] = 50
            end
        elseif distance >= 2.5 then
            probabilities[1] = 20
            probabilities[2] = 10
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[6] = 20
            probabilities[7] = 10
            probabilities[8] = 0
            probabilities[22] = 40
            probabilities[23] = 0
            if actor:GetNpcThinkParamID() == 128120 and not actor:HasSpecialEffectId(TARGET_SELF, 10803) then
                probabilities[11] = 50
            end
            if actor:GetNpcThinkParamID() == 128220 and not actor:HasSpecialEffectId(TARGET_SELF, 10807) then
                probabilities[12] = 50
            end
        elseif distance >= 0.8 then
            probabilities[1] = 40
            probabilities[2] = 20
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[6] = 20
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[22] = 20
            probabilities[23] = 0
        else
            probabilities[1] = 0
            probabilities[2] = 20
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[6] = 30
            probabilities[7] = 0
            probabilities[8] = 20
            probabilities[22] = 0
            probabilities[23] = 30
        end
        if actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) then
            if distance >= 4 then
                probabilities[3] = probabilities[3] + 30
                probabilities[6] = 0
                probabilities[8] = 0
            else
                probabilities[1] = probabilities[1] + 30
                probabilities[6] = 0
                probabilities[8] = 0
            end
        end
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 6, probabilities[1], 1)
    probabilities[1] = SetCoolTime(actor, goals, 3010, 6, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3001, 6, probabilities[2], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3011, 6, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3003, 6, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3004, 6, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3005, 6, probabilities[5], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3012, 6, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3014, 12, probabilities[8], 0)
    probabilities[9] = SetCoolTime(actor, goals, 3016, 6, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3017, 6, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3021, 45, probabilities[11], 1)
    probabilities[12] = SetCoolTime(actor, goals, 3022, 45, probabilities[12], 1)
    if actor:IsFinishTimer(1) == false then
        probabilities[6] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act07)
    acts[8] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act08)
    acts[9] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act09)
    acts[10] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act10)
    acts[11] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act11)
    acts[12] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act12)
    acts[20] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act20)
    acts[21] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act21)
    acts[22] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act22)
    acts[23] = REGIST_FUNC(actor, goals, KingCastleKight_greatsword_Act23)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, KingCastleKight_ActAfter_AdjustSpace), f2_local0)
end

function KingCastleKight_greatsword_Act01(arg0, goals, _)
    local f3_local0 = 4.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 4.2 - arg0:GetMapHitRadius(TARGET_SELF) + 6
    local f3_local2 = 4.2 - arg0:GetMapHitRadius(TARGET_SELF) + 6
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 2
    local f3_local6 = 4
    Approach_Act_Flex(arg0, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local f3_local7 = 3000
    local f3_local8 = 3010
    local f3_local9 = ATT_SUCCESSDIST
    local f3_local10 = 0
    local f3_local11 = 0
    if arg0:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f3_local7, TARGET_ENE_0, f3_local9, f3_local10, f3_local11, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f3_local8, TARGET_ENE_0, f3_local9, f3_local10, f3_local11, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act02(actor, goals, _)
    local f4_local0 = 4.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 4.2 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f4_local2 = 4.2 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 2
    local f4_local6 = 4
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action0 = 3001
    local action1 = 3011
    local f4_local7 = 3002
    local success_distance = 4.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local8 = ATT_SUCCESSDIST
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 50 or targetDist <= 1.8 then
        if random <= 30 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f4_local8, 0, 0, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, 0, 0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, f4_local8, 0, 0)
        end
    elseif random <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action1, TARGET_ENE_0, f4_local8, 0, 0, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action1, TARGET_ENE_0, success_distance, 0, 0, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, f4_local8, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act03(arg0, goals, _)
    local f5_local0 = 8 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 8 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local2 = 8 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local3 = 100
    local f5_local4 = 0
    local f5_local5 = 2
    local f5_local6 = 4
    Approach_Act_Flex(arg0, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 3003
    local f5_local8 = ATT_SUCCESSDIST
    local f5_local9 = 0
    local f5_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local7, TARGET_ENE_0, f5_local8, f5_local9, f5_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act04(arg0, goals, _)
    local f6_local0 = 11.1 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 11.1 - arg0:GetMapHitRadius(TARGET_SELF) + 6
    local f6_local2 = 11.1 - arg0:GetMapHitRadius(TARGET_SELF) + 6
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 2
    local f6_local6 = 4
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3004
    local f6_local8 = ATT_SUCCESSDIST
    local f6_local9 = 0
    local f6_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local7, TARGET_ENE_0, f6_local8, f6_local9, f6_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act05(arg0, goals, _)
    local action = 3005
    local f7_local0 = 3000
    local success_distance = 4.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local1 = ATT_SUCCESSDIST
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f7_local1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local0, TARGET_ENE_0, f7_local1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act06(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local action = 3006
    local f8_local0 = 3008
    local f8_local1 = 3013
    local f8_local2 = ATT_SUCCESSDIST
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetTimer(1, 14)
    if actor:GetDist(TARGET_ENE_0) >= 3.2 then
        local f8_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 1, TARGET_SELF, true, 9920)
        f8_local3:SetLifeEndSuccess(true)
        f8_local3 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
        f8_local3:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local1, TARGET_ENE_0, f8_local2, 0, 0)
    elseif random <= 30 then
        local f8_local3 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
        f8_local3:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local0, TARGET_ENE_0, f8_local2, 0, 0)
    elseif random <= 70 then
        goals:ClearSubGoal()
        local f8_local3 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_ENE_0, 5, TARGET_ENE_0, true, 9920)
        f8_local3:SetLifeEndSuccess(true)
        f8_local3 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
        f8_local3:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local0, TARGET_ENE_0, f8_local2, 0, 0)
    else
        goals:ClearSubGoal()
        local f8_local3 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, 5, TARGET_ENE_0, true, 9920)
        f8_local3:SetLifeEndSuccess(true)
        f8_local3 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
        f8_local3:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local0, TARGET_ENE_0, f8_local2, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act07(actor, goals, _)
    local f9_local0 = 5.1 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 5.1 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f9_local2 = 5.1 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 2
    local f9_local6 = 4
    Approach_Act_Flex(actor, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local f9_local7 = 3012
    local f9_local8 = ATT_SUCCESSDIST
    local f9_local9 = 0
    local f9_local10 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f9_local7, TARGET_ENE_0, f9_local8, f9_local9, f9_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act08(_, goals, _)
    local f10_local0 = 3014
    local f10_local1 = ATT_SUCCESSDIST
    local f10_local2 = 0
    local f10_local3 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f10_local0, TARGET_ENE_0, f10_local1, f10_local2, f10_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act09(arg0, goals, _)
    local action = 3016
    local f11_local0 = 3013
    local f11_local1 = ATT_SUCCESSDIST
    local turn_time_before = 0
    local front_decision_angle = 0
    local success_distance = 4.2 - arg0:GetMapHitRadius(TARGET_SELF)
    if arg0:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f11_local1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f11_local0, TARGET_ENE_0, f11_local1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act10(arg0, goals, _)
    local action = 3017
    local f12_local0 = 3010
    local success_distance = 4.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f12_local1 = ATT_SUCCESSDIST
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f12_local1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f12_local0, TARGET_ENE_0, f12_local1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act11(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, ATT_SUCCESSDIST, 0, 0, 0, 0)
end

function KingCastleKight_greatsword_Act12(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, ATT_SUCCESSDIST, 0, 0, 0, 0)
end

function KingCastleKight_greatsword_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act21(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.01, TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act22(arg0, goals, _)
    if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        local f17_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 0, 60, true, true, 0)
        f17_local0:SetTargetRange(1, 2, 7)
    else
        local f17_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 1, 60, true, true, 0)
        f17_local0:SetTargetRange(1, 2, 7)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_greatsword_Act23(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.8, TARGET_ENE_0, 2.5, TARGET_ENE_0, true, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(5, 10)
    local f22_local0 = 3009
    if actor:IsLadderAct(TARGET_SELF) then
        return false
    elseif actor:IsInterupt(INTERUPT_FindAttack) and distance <= 4 and actor:HasSpecialEffectId(TARGET_SELF, 5025) then
        local action0 = 3006
        local action1 = 3008
        local success_distance = ATT_SUCCESSDIST
        actor:GetDist(TARGET_ENE_0)
        local turn_time_before = 0
        local front_decision_angle = 0
        if actor:GetRandam_Int(1, 100) <= 50 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action0, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        else
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action0, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        end
        return true
    elseif actor:HasSpecialEffectId(TARGET_SELF, 5030) == false then
        if actor:IsInterupt(INTERUPT_SuccessGuard) then
            local action0 = actor:GetSp(TARGET_SELF)
            if distance < 6 and random0 < 70 and action0 > 30 then
                goals:ClearSubGoal()
                KingCastleKight_greatsword_Act02(actor, goals, paramTbl)
                return true
            end
        elseif distance < 4 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) and Counter_Act(actor, goals, random1, f22_local0) then
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 4, 0)
            return true
        end
        if actor:IsInterupt(INTERUPT_TargetOutOfRange) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.3, TARGET_ENE_0, 999, TARGET_SELF, false, 0)
            return true
        end
    end
    return false
end
