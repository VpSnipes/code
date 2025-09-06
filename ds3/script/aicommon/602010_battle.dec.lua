RegisterTableGoal(GOAL_BossDaughterHU_602010_Battle, "GOAL_BossDaughterHU_602010_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BossDaughterHU_602010_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetNumber(5, 0)
    arg1:SetTimer(1, 30)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 13210)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local distance1 = actor:GetDist(TARGET_FRI_0)
    local f2_local1 = actor:GetHpRate(TARGET_FRI_0)
    local f2_local2 = actor:IsSearchTarget(TARGET_FRI_0)
    actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    actor:GetEventRequest(0)
    actor:HasSpecialEffectId(TARGET_SELF, 13210)
    actor:GetTimer(1)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 13210)
    if actor:GetNumber(5) == 0 then
        probabilities[70] = 100
    elseif distance1 < 4 and distance0 >= 8 and f2_local2 == true and actor:IsFinishTimer(5) == true then
        actor:SetTimer(5, 5)
        if SpaceCheck(actor, goals, 90, 5) == true and SpaceCheck(actor, goals, -90, 5) == true then
            probabilities[83] = 40
            probabilities[84] = 40
            probabilities[90] = 20
            probabilities[81] = 1
        elseif SpaceCheck(actor, goals, 90, 5) == true then
            probabilities[83] = 80
            probabilities[90] = 20
            probabilities[81] = 1
        elseif SpaceCheck(actor, goals, -90, 5) == true then
            probabilities[84] = 80
            probabilities[90] = 20
            probabilities[81] = 1
        else
            probabilities[79] = 80
            probabilities[90] = 20
            probabilities[81] = 1
        end
    elseif distance0 >= 25 then
        probabilities[79] = 20
    elseif InsideRange(actor, goals, 180, 180, -999, 20) then
        probabilities[83] = 20
        probabilities[84] = 20
        probabilities[80] = 60
        if SpaceCheck(actor, goals, 90, 5) == false then
            probabilities[83] = 0
        end
        if SpaceCheck(actor, goals, -90, 5) == false then
            probabilities[84] = 0
        end
    elseif distance0 >= 7 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 30
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 40
        probabilities[81] = 10
    elseif distance0 >= 4 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 30
        probabilities[8] = 0
        probabilities[82] = 10
        probabilities[86] = 20
        probabilities[87] = 20
    else
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 30
        probabilities[4] = 20
        probabilities[5] = 0
        probabilities[6] = 10
        probabilities[7] = 0
        probabilities[8] = 20
        probabilities[86] = 10
        probabilities[87] = 10
    end
    if f2_local1 >= 0.7 then
        probabilities[4] = 0
    end
    if f2_local2 == false then
        probabilities[4] = 0
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3005, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3032, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3020, 65, probabilities[4], 0)
    probabilities[5] = SetCoolTime(actor, goals, 3021, 65, probabilities[5], 0)
    probabilities[6] = SetCoolTime(actor, goals, 3008, 8, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3033, 5, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3202, 30, probabilities[8], 0)
    probabilities[82] = SetCoolTime(actor, goals, 6002, 8, probabilities[83], 1)
    probabilities[82] = SetCoolTime(actor, goals, 6003, 8, probabilities[83], 1)
    probabilities[83] = SetCoolTime(actor, goals, 3023, 5, probabilities[83], 1)
    probabilities[83] = SetCoolTime(actor, goals, 3024, 5, probabilities[83], 1)
    probabilities[84] = SetCoolTime(actor, goals, 3023, 5, probabilities[84], 1)
    probabilities[84] = SetCoolTime(actor, goals, 3024, 5, probabilities[84], 1)
    probabilities[86] = SetCoolTime(actor, goals, 6001, 5, probabilities[86], 1)
    acts[1] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act01)
    acts[2] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act02)
    acts[3] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act03)
    acts[4] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act04)
    acts[5] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act05)
    acts[6] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act06)
    acts[7] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act07)
    acts[8] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act08)
    acts[70] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act70)
    acts[79] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act79)
    acts[80] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act80)
    acts[81] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act81)
    acts[82] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act82)
    acts[83] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act83)
    acts[84] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act84)
    acts[85] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act85)
    acts[86] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act86)
    acts[87] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act87)
    acts[88] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act88)
    acts[89] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act89)
    acts[90] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act90)
    acts[91] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act91)
    acts[92] = REGIST_FUNC(actor, goals, BossDaughterHU_602010_Act92)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, BossDaughterHU_602010_ActAfter_AdjustSpace), f2_local0)
end

function BossDaughterHU_602010_Act01(actor, goals, _)
    local f3_local0 = 7
    local f3_local1 = f3_local0
    local f3_local2 = f3_local0
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 4
    local f3_local6 = 4
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(0, 1)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 12, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, 10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act02(actor, goals, _)
    local f4_local0 = 7
    local f4_local1 = f4_local0
    local f4_local2 = f4_local0
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 4
    local f4_local6 = 4
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 10, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, 8, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act03(actor, goals, _)
    local f5_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 0
    local f5_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3032, TARGET_ENE_0, f5_local0, f5_local1, f5_local2, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local f6_local0 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3020, TARGET_ENE_0, 999, 0, 0)
    f6_local0:SetLifeEndSuccess(true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act05(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act06(arg0, goals, _)
    local f8_local0 = 7
    local f8_local1 = f8_local0
    local f8_local2 = f8_local0
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 4
    local f8_local6 = 4
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, 30, TurnTime, FrontAngle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3009, TARGET_ENE_0, 10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act07(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3034, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3033, TARGET_ENE_0, 10, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act08(_, goals, _)
    local f10_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, 1, TARGET_ENE_0, 0, TARGET_SELF, false, 9920)
    f10_local0:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3202, TARGET_ENE_0, 10, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act70(arg0, goals, _)
    if arg0:GetDist(TARGET_ENE_0) <= 5 then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    else
        arg0:SetNumber(5, 1)
        local f11_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3.5, TARGET_ENE_0, 5, TARGET_SELF, false, 0)
        f11_local0:SetLifeEndSuccess(true)
        GetWellSpace_Odds = 0
    end
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act79(actor, goals, _)
    local f12_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f12_local1 = 0
    local f12_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, f12_local0, f12_local1, f12_local2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act80(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, arg0:GetRandam_Int(20, 30))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act81(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Float(1.6, 2.5)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(50, 65), true, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act82(arg0, goals, _)
    local f15_local0 = 6002
    if arg0:GetRandam_Int(1, 2) == 1 then
        f15_local0 = 6003
    end
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f15_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act83(actor, goals, _)
    local f16_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f16_local1 = 0
    local f16_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_FRI_0, f16_local0, f16_local1, f16_local2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act84(actor, goals, _)
    local f17_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f17_local1 = 0
    local f17_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_FRI_0, f17_local0, f17_local1, f17_local2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act85(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act86(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act87(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1, TARGET_ENE_0, arg0:GetDist(TARGET_ENE_0) + 5, TARGET_ENE_0, true, -1)
end

function BossDaughterHU_602010_Act88(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, arg0:GetStringIndexedNumber("Dist_SideStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act89(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, arg0:GetStringIndexedNumber("Dist_SideStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act90(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_FRI_0, 0, AI_DIR_TYPE_F, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act91(arg0, goals, _)
    arg0:SetTimer(3, 40)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3021, TARGET_FRI_0, 999, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_Act92(_, goals, _)
    goals:ClearSubGoal()
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 1, 3036, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughterHU_602010_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_BossDaughterHU_602010_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Shoot) and not actor:HasSpecialEffectId(TARGET_SELF, 13210) then
        if actor:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 20, 999) then
            local distance1 = actor:GetDist(TARGET_ENE_0)
            if random0 <= 60 and distance1 >= 16 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 1, 3036, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 0)
            elseif distance1 >= 10 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
            elseif distance1 <= 5 then
                goals:ClearSubGoal()
                BossDaughterHU_602010_Act82(actor, goals, paramTbl)
            end
            return true
        elseif distance0 >= 9 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
        elseif distance0 <= 5 then
            if random0 <= 50 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3202, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
            else
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3200, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
            end
        end
    end
    if actor:GetSpecialEffectActivateInterruptType(0) == 13210 then
        if distance0 >= 8 then
            if random0 >= 50 and SpaceCheck(actor, goals, 90, 5) == true then
                goals:ClearSubGoal()
                local distance1 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3023, TARGET_ENE_0, 999, 0, 0)
                distance1:SetLifeEndSuccess(true)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 10, 0, 0)
            elseif SpaceCheck(actor, goals, -90, 5) == true then
                goals:ClearSubGoal()
                local distance1 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0, 0)
                distance1:SetLifeEndSuccess(true)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 10, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 10, 0, 0)
            end
        elseif random0 <= 50 and SpaceCheck(actor, goals, 180, 6) == true then
            goals:ClearSubGoal()
            local distance1 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3026, TARGET_ENE_0, 999, 0, 0)
            distance1:SetLifeEndSuccess(true)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 10, 0, 0)
        elseif random1 <= 33 then
            goals:ClearSubGoal()
            local distance1 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3023, TARGET_ENE_0, 999, 0, 0)
            distance1:SetLifeEndSuccess(true)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 10, 0, 0)
        elseif random1 <= 66 then
            goals:ClearSubGoal()
            local distance1 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0, 0)
            distance1:SetLifeEndSuccess(true)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 10, 0, 0)
        else
            goals:ClearSubGoal()
            local distance1 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3036, TARGET_ENE_0, 999, 0, 0)
            distance1:SetLifeEndSuccess(true)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 10, 0, 0)
        end
        return false
    else
    end
end

RegisterTableGoal(GOAL_BossDaughterHU_602010_AfterAttackAct, "GOAL_BossDaughterHU_602010_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BossDaughterHU_602010_AfterAttackAct, true)

Goal.Activate = function (_, actor, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f30_local0 = {}
    if distance >= 6 then
        f30_local0[1] = 0
        f30_local0[2] = 10
        f30_local0[3] = 0
        f30_local0[4] = 20
        f30_local0[5] = 20
        f30_local0[6] = 50
    elseif distance >= 3 then
        f30_local0[1] = 0
        f30_local0[2] = 0
        f30_local0[3] = 0
        f30_local0[4] = 20
        f30_local0[5] = 30
        f30_local0[6] = 0
    else
        f30_local0[1] = 20
        f30_local0[2] = 0
        f30_local0[3] = 0
        f30_local0[4] = 0
        f30_local0[5] = 0
        f30_local0[6] = 0
    end
    local f30_local1 = SelectOddsIndex(actor, f30_local0)
    if f30_local1 == 1 then
    elseif f30_local1 == 2 then
        BossDaughterHU_602010_Act85(actor, arg2, paramTbl)
    elseif f30_local1 == 3 then
        BossDaughterHU_602010_Act86(actor, arg2, paramTbl)
    elseif f30_local1 == 4 then
        BossDaughterHU_602010_Act82(actor, arg2, paramTbl)
    elseif f30_local1 == 5 then
        if random < 50 then
            BossDaughterHU_602010_Act83(actor, arg2, paramTbl)
        else
            BossDaughterHU_602010_Act83(actor, arg2, paramTbl)
        end
    elseif f30_local1 == 6 then
        BossDaughterHU_602010_Act81(actor, arg2, paramTbl)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
