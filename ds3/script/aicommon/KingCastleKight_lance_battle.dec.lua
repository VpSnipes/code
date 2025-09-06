RegisterTableGoal(GOAL_KingCastleKight_lance_Battle, "GOAL_KingCastleKight_lance_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_KingCastleKight_lance_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetTimer(2, 10)
    arg1:SetTimer(4, 20)
    arg1:SetTimer(5, 10)
    arg1:SetNumber(0, 0)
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
    local random = actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) and actor:HasSpecialEffectId(TARGET_SELF, 16002) and not actor:HasSpecialEffectId(TARGET_SELF, 16003) then
        probabilities[13] = 100
    elseif random < 80 and InsideRange(actor, goals, -90, 120, -1, 1.8) then
        probabilities[9] = 99
        probabilities[20] = 1
    elseif random < 80 and InsideRange(actor, goals, 90, 45, -1, 2.5) then
        probabilities[10] = 99
        probabilities[20] = 1
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[20] = 100
    else
        if distance >= 6 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 30
            probabilities[4] = 10
            probabilities[5] = 0
            probabilities[6] = 60
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            if actor:GetNpcThinkParamID() == 128110 and not actor:HasSpecialEffectId(TARGET_SELF, 10802) then
                probabilities[11] = 50
            end
            if actor:GetNpcThinkParamID() == 128210 and not actor:HasSpecialEffectId(TARGET_SELF, 10806) then
                probabilities[12] = 50
            end
            if actor:HasSpecialEffectId(TARGET_SELF, 16000) and not actor:HasSpecialEffectId(TARGET_SELF, 16001) then
                probabilities[5] = 0
                probabilities[13] = 50
            end
        elseif distance >= 4 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 15
            probabilities[4] = 15
            probabilities[5] = 10
            probabilities[6] = 30
            probabilities[7] = 5
            probabilities[8] = 0
            probabilities[21] = 25
            probabilities[22] = 0
            if actor:GetNpcThinkParamID() == 128110 and not actor:HasSpecialEffectId(TARGET_SELF, 10802) then
                probabilities[11] = 50
            end
            if actor:GetNpcThinkParamID() == 128210 and not actor:HasSpecialEffectId(TARGET_SELF, 10806) then
                probabilities[12] = 50
            end
            if actor:HasSpecialEffectId(TARGET_SELF, 16000) and not actor:HasSpecialEffectId(TARGET_SELF, 16001) then
                probabilities[5] = 0
                probabilities[13] = 50
            end
        elseif distance >= 2.5 then
            probabilities[1] = 25
            probabilities[2] = 0
            probabilities[3] = 20
            probabilities[4] = 10
            probabilities[5] = 10
            probabilities[6] = 0
            probabilities[7] = 5
            probabilities[8] = 0
            probabilities[21] = 30
            probabilities[22] = 0
            if actor:HasSpecialEffectId(TARGET_SELF, 16000) and not actor:HasSpecialEffectId(TARGET_SELF, 16001) then
                probabilities[5] = 0
                probabilities[13] = 0
            end
        elseif distance >= 1 then
            probabilities[1] = 30
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 20
            probabilities[5] = 10
            probabilities[6] = 0
            probabilities[7] = 10
            probabilities[8] = 0
            probabilities[21] = 30
            probabilities[22] = 0
            if actor:HasSpecialEffectId(TARGET_SELF, 16000) and not actor:HasSpecialEffectId(TARGET_SELF, 16001) then
                probabilities[5] = 0
                probabilities[13] = 0
            end
        else
            probabilities[1] = 10
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[6] = 0
            probabilities[7] = 20
            probabilities[8] = 40
            probabilities[21] = 0
            probabilities[22] = 30
            if actor:HasSpecialEffectId(TARGET_SELF, 16000) and not actor:HasSpecialEffectId(TARGET_SELF, 16001) then
                probabilities[5] = 0
                probabilities[13] = 0
            end
        end
        if actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) then
            probabilities[1] = probabilities[1] * 1
            probabilities[2] = probabilities[2] * 1
            probabilities[3] = probabilities[3] * 1
            probabilities[4] = probabilities[4] * 1
            probabilities[5] = probabilities[5] * 1
            probabilities[6] = probabilities[6] * 1
            probabilities[7] = probabilities[7] * 1
            probabilities[8] = probabilities[8] * 1
            probabilities[21] = probabilities[21] * 10
            probabilities[22] = probabilities[22] * 10
        elseif actor:IsTargetGuard(TARGET_ENE_0) == true then
            probabilities[1] = probabilities[1] * 10
            probabilities[2] = probabilities[2] * 1
            probabilities[3] = probabilities[3] * 20
            probabilities[4] = probabilities[4] * 20
            probabilities[5] = probabilities[5] * 10
            probabilities[6] = probabilities[6] * 10
            probabilities[7] = probabilities[7] * 1
            probabilities[8] = probabilities[8] * 20
            probabilities[21] = probabilities[21] * 10
            probabilities[22] = probabilities[22] * 10
        elseif actor:IsFinishTimer(4) == true then
            probabilities[1] = probabilities[1] * 1
            probabilities[2] = probabilities[2] * 1
            probabilities[3] = probabilities[3] * 1
            probabilities[4] = probabilities[4] * 1
            probabilities[5] = probabilities[5] * 1
            probabilities[6] = probabilities[6] * 1
            probabilities[7] = probabilities[7] * 1
            probabilities[8] = probabilities[8] * 1
            probabilities[21] = probabilities[21] * 10
            probabilities[22] = probabilities[22] * 10
        elseif actor:GetNumber(0) == 1 then
            actor:SetNumber(0, 0)
            probabilities[1] = probabilities[1] * 1
            probabilities[2] = probabilities[2] * 1
            probabilities[3] = probabilities[3] * 1
            probabilities[4] = probabilities[4] * 1
            probabilities[5] = probabilities[5] * 2
            probabilities[6] = probabilities[6] * 1
            probabilities[7] = probabilities[7] * 1
            probabilities[8] = probabilities[8] * 1
            probabilities[21] = probabilities[21] * 1
            probabilities[22] = probabilities[22] * 1
        end
    end
    probabilities[1] = SetCoolTime(actor, goals, 3100, 0, probabilities[1], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3005, 5, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3008, 5, probabilities[4], 1)
    if actor:IsFinishTimer(2) == false then
        probabilities[5] = 0
    end
    probabilities[6] = SetCoolTime(actor, goals, 3003, 0, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3017, 5, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3007, 5, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3012, 5, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3011, 5, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3021, 45, probabilities[11], 1)
    probabilities[12] = SetCoolTime(actor, goals, 3022, 45, probabilities[12], 1)
    probabilities[13] = SetCoolTime(actor, goals, 3024, 45, probabilities[13], 1)
    acts[1] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act01)
    acts[2] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act02)
    acts[3] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act03)
    acts[4] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act04)
    acts[5] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act05)
    acts[6] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act06)
    acts[7] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act07)
    acts[8] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act08)
    acts[9] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act09)
    acts[10] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act10)
    acts[11] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act11)
    acts[12] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act12)
    acts[13] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act13)
    acts[20] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act20)
    acts[21] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act21)
    acts[22] = REGIST_FUNC(actor, goals, KingCastleKight_lance_Act22)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, KingCastleKight_lance_ActAfter_AdjustSpace), f2_local0)
end

function KingCastleKight_lance_Act01(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = 3.9 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 15
    local f3_local2 = 100
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        f3_local1 = 9999
        if distance >= 8 then
            f3_local2 = 100
        end
    end
    if f3_local0 <= distance then
        Approach_Act(actor, goals, f3_local0, f3_local1, f3_local2, 3)
    elseif distance < 2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.5, TARGET_ENE_0, 2.5, TARGET_ENE_0, true, 9910)
    end
    local action = 3100
    local f3_local3 = 3101
    local f3_local4 = 3018
    local success_distance = 3.9 - actor:GetMapHitRadius(TARGET_SELF) + 4
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random < 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local3, TARGET_ENE_0, SuccessDist, 0)
    elseif random < 80 and distance < 1.2 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local4, TARGET_ENE_0, SuccessDist, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, SuccessDist, turn_time_before, front_decision_angle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act02(actor, goals, _)
    actor:SetNumber(0, 1)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = 12.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 15
    local f4_local2 = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        f4_local1 = 9999
        if distance >= 8 then
            f4_local2 = 100
        end
    end
    if f4_local0 <= distance then
        Approach_Act(actor, goals, f4_local0, f4_local1, f4_local2, 3)
    end
    local f4_local3 = 3006
    local f4_local4 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local5 = 0
    local f4_local6 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f4_local3, TARGET_ENE_0, f4_local4, f4_local5, f4_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act03(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = 5.4 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 15
    local f5_local2 = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        f5_local1 = 9999
        if distance >= 8 then
            f5_local2 = 100
        end
    end
    if f5_local0 <= distance then
        Approach_Act(actor, goals, f5_local0, f5_local1, f5_local2, 3)
    end
    local f5_local3 = 3005
    local f5_local4 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local5 = 0
    local f5_local6 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local3, TARGET_ENE_0, f5_local4, f5_local5, f5_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act04(actor, goals, _)
    actor:SetNumber(0, 1)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f6_local0 = 3.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 15
    local f6_local2 = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        f6_local1 = 9999
        if distance >= 8 then
            f6_local2 = 100
        end
    end
    if f6_local0 <= distance then
        Approach_Act(actor, goals, f6_local0, f6_local1, f6_local2, 3)
    end
    local f6_local3 = 3008
    local f6_local4 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local5 = 0
    local f6_local6 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local3, TARGET_ENE_0, f6_local4, f6_local5, f6_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act05(actor, goals, _)
    actor:SetTimer(2, 8)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if distance <= 7 then
        if distance <= 1.5 then
            local front_decision_angle = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, 9920)
            front_decision_angle = front_decision_angle:SetLifeEndSuccess(true)
            front_decision_angle:SetTargetRange(1, -999, 5)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3016, TARGET_ENE_0, 5, 0, 0)
        elseif distance <= 5 then
            if random < 40 then
                local action = 3015
                local turn_time_before = 0
                local front_decision_angle = 0
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, 5, 0)
            else
                local front_decision_angle = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, 9920)
                front_decision_angle = front_decision_angle:SetLifeEndSuccess(true)
                front_decision_angle:SetTargetRange(1, -999, 5)
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3009, TARGET_ENE_0, 5, 0, 0)
            end
        elseif distance <= 8.2 then
            local front_decision_angle = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1.5, TARGET_ENE_0, 5, TARGET_SELF, true, 9920)
            front_decision_angle:SetLifeEndSuccess(true)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3009, TARGET_ENE_0, 5, 0, 0)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 3, TARGET_SELF, false, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act06(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f8_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 15
    local f8_local2 = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        f8_local1 = 9999
        if distance >= 8 then
            f8_local2 = 100
        end
    end
    if f8_local0 <= distance then
        Approach_Act(actor, goals, f8_local0, f8_local1, f8_local2, 3)
    end
    local action = 3003
    local f8_local3 = 3004
    local f8_local4 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if distance > 2.5 and random < 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, DistToAtt2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f8_local3, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f8_local4, turn_time_before, front_decision_angle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act07(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f9_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 15
    local f9_local2 = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        f9_local1 = 9999
        if distance >= 8 then
            f9_local2 = 100
        end
    end
    if f9_local0 <= distance then
        Approach_Act(actor, goals, f9_local0, f9_local1, f9_local2, 3)
    end
    local f9_local3 = 3017
    local f9_local4 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local5 = 0
    local f9_local6 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f9_local3, TARGET_ENE_0, f9_local4, f9_local5, f9_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act08(actor, goals, _)
    actor:SetNumber(0, 1)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f10_local0 = 1.6 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 15
    local f10_local2 = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        f10_local1 = 9999
        if distance >= 8 then
            f10_local2 = 100
        end
    end
    if f10_local0 <= distance then
        Approach_Act(actor, goals, f10_local0, f10_local1, f10_local2, 3)
    end
    local f10_local3 = 3007
    local f10_local4 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local5 = 0
    local f10_local6 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f10_local3, TARGET_ENE_0, f10_local4, f10_local5, f10_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act09(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_lance_Act10(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_lance_Act11(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_lance_Act12(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_lance_Act13(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_lance_Act20(arg0, goals, _)
    if arg0:GetDist(TARGET_ENE_0) > 5 then
        goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90, 0, GOAL_RESULT_Success, true)
    else
        goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90, 9910, GOAL_RESULT_Success, true)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act21(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:SetTimer(4, 10)
    if actor:GetDist(TARGET_ENE_0) > 5 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9910)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_lance_Act22(arg0, goals, _)
    arg0:SetTimer(4, 10)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.2, TARGET_ENE_0, 3.5, TARGET_ENE_0, true, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_lance_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (_, arg1, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        if arg1:IsHitAttack() == true then
            arg1:SetNumber(0, 1)
            return true
        else
            return GOAL_RESULT_Success
        end
    else
        return GOAL_RESULT_Continue
    end
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(5, 10)
    local f22_local0 = 3013
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) then
        if distance <= 3.8 then
            goals:ClearSubGoal()
            local action = 3016
            local success_distance = 5
            local turn_time_before = 0
            local front_decision_angle = 0
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 0.2, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
            return true
        else
            goals:ClearSubGoal()
            local action = 3009
            local success_distance = 5
            local turn_time_before = 0
            local front_decision_angle = 0
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 0.2, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
            return true
        end
    elseif distance < 3 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
        if Counter_Act(actor, goals, random1, f22_local0) then
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 2 - actor:GetMapHitRadius(TARGET_SELF), 0)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_Shoot) then
        if random0 < 60 and not actor:HasSpecialEffectId(TARGET_SELF, 16000) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 6, TARGET_ENE_0, 2, TARGET_SELF, false, 9910)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_SuccessGuard) then
        if distance < 6 and random0 < 40 and not actor:HasSpecialEffectId(TARGET_SELF, 16000) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 3, TARGET_SELF, false, 9910)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_UseItem) and distance > 4 and random0 < 40 and not actor:HasSpecialEffectId(TARGET_SELF, 16000) then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 3, TARGET_SELF, false, 9910)
        return true
    end
    if actor:IsInterupt(INTERUPT_TargetIsGuard) and (actor:GetAttackPassedTime(3009) < 2 or actor:GetAttackPassedTime(3016) < 2) then
        actor:SetTimer(4, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_GuardBreak) then
        actor:SetNumber(0, 1)
        actor:SetTimer(4, 10)
        return true
    else
        return false
    end
end
