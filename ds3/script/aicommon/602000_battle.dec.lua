RegisterTableGoal(GOAL_BossDaughter_602000_Battle, "GOAL_BossDaughter_602000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BossDaughter_602000_Battle, true)

Goal.Initialize = function (_, _, _, _)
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
    local f2_local1 = actor:GetHpRate(TARGET_SELF)
    actor:GetEventRequest(0)
    local f2_local2 = actor:HasSpecialEffectId(TARGET_SELF, 13210)
    local f2_local3 = actor:HasSpecialEffectId(TARGET_SELF, 5407)
    actor:GetTimer(1)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 13210)
    if actor:GetNumber(5) <= 1 then
        probabilities[70] = 10000
    elseif InsideRange(actor, goals, 180, 180, -999, 5) then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_SideStep")) == true then
            probabilities[88] = 1000
            probabilities[85] = 1
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_SideStep")) == true then
            probabilities[89] = 1000
            probabilities[85] = 1
        else
            probabilities[86] = 1000
            probabilities[85] = 1
        end
    elseif InsideRange(actor, goals, 180, 240, -999, 20) then
        probabilities[80] = 1000
    elseif not not actor:HasSpecialEffectId(TARGET_SELF, 5404) or actor:HasSpecialEffectId(TARGET_SELF, 5406) then
        probabilities[11] = 1000
    elseif f2_local3 then
        if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
            probabilities[41] = 1000
        elseif actor:HasSpecialEffectId(TARGET_SELF, 13210) then
            if actor:GetNumber(6) >= 1 then
                probabilities[45] = 1000
            else
                probabilities[44] = 1000
            end
        elseif distance >= 15 then
            probabilities[8] = 900
            probabilities[85] = 100
        elseif distance >= 8 then
            probabilities[10] = 100
            probabilities[30] = 0
            probabilities[31] = 100
            probabilities[32] = 0
            probabilities[33] = 50
            probabilities[34] = 75
            probabilities[42] = 150
            probabilities[35] = 150
            probabilities[37] = 0
            probabilities[38] = 0
            probabilities[40] = 25
            probabilities[41] = 75
            probabilities[43] = 75
            probabilities[8] = 10000
            probabilities[77] = 200
            probabilities[81] = 0
            probabilities[82] = 0
            probabilities[85] = 0
            probabilities[86] = 0
            probabilities[87] = 0
        elseif distance >= 5 then
            probabilities[10] = 50
            probabilities[30] = 25
            probabilities[31] = 100
            probabilities[32] = 50
            probabilities[33] = 100
            probabilities[34] = 75
            probabilities[42] = 100
            probabilities[35] = 50
            probabilities[37] = 50
            probabilities[38] = 50
            probabilities[40] = 100
            probabilities[41] = 50
            probabilities[43] = 50
            probabilities[8] = 3000
            probabilities[77] = 100
            probabilities[81] = 0
            probabilities[82] = 0
            probabilities[85] = 0
            probabilities[86] = 50
            probabilities[87] = 0
        elseif distance >= 2.5 then
            probabilities[10] = 50
            probabilities[30] = 225
            probabilities[31] = 0
            probabilities[32] = 250
            probabilities[33] = 175
            probabilities[34] = 0
            probabilities[42] = 0
            probabilities[35] = 0
            probabilities[37] = 150
            probabilities[38] = 50
            probabilities[39] = 0
            probabilities[40] = 50
            probabilities[41] = 0
            probabilities[77] = 50
            probabilities[81] = 0
            probabilities[82] = 0
            probabilities[85] = 0
            probabilities[86] = 0
            probabilities[87] = 0
        else
            probabilities[30] = 150
            probabilities[31] = 0
            probabilities[32] = 150
            probabilities[33] = 0
            probabilities[34] = 0
            probabilities[42] = 0
            probabilities[35] = 0
            probabilities[37] = 200
            probabilities[38] = 75
            probabilities[39] = 0
            probabilities[40] = 25
            probabilities[41] = 0
            probabilities[77] = 100
            probabilities[81] = 0
            probabilities[82] = 0
            probabilities[85] = 0
            probabilities[86] = 300
            probabilities[87] = 0
        end
    elseif f2_local2 then
        if distance >= 20 then
            probabilities[85] = 1000
        else
            probabilities[13] = 1000
        end
    elseif distance >= 15 then
        probabilities[8] = 3000
        probabilities[85] = 1000
    elseif distance >= 9 then
        probabilities[1] = 50
        probabilities[2] = 0
        probabilities[4] = 0
        probabilities[5] = 50
        probabilities[8] = 5000
        probabilities[9] = 0
        probabilities[10] = 325
        probabilities[11] = 0
        probabilities[12] = 250
        probabilities[77] = 25
        probabilities[78] = 0
        probabilities[79] = 0
        probabilities[81] = 300
        probabilities[82] = 0
        probabilities[85] = 0
        probabilities[86] = 0
        probabilities[87] = 100
    elseif distance >= 5 then
        probabilities[1] = 50
        probabilities[2] = 50
        probabilities[4] = 200
        probabilities[5] = 50
        probabilities[8] = 2000
        probabilities[9] = 0
        probabilities[10] = 150
        probabilities[11] = 0
        probabilities[12] = 50
        probabilities[77] = 50
        probabilities[78] = 100
        probabilities[79] = 0
        probabilities[81] = 100
        probabilities[82] = 0
        probabilities[85] = 0
        probabilities[86] = 0
        probabilities[87] = 200
    else
        probabilities[1] = 100
        probabilities[2] = 100
        probabilities[4] = 350
        probabilities[5] = 100
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[77] = 50
        probabilities[78] = 250
        probabilities[79] = 0
        probabilities[81] = 0
        probabilities[82] = 0
        probabilities[85] = 0
        probabilities[86] = 0
        probabilities[87] = 0
        if f2_local1 <= 0.7 and actor:GetNumber(7) == 0 and not actor:HasSpecialEffectId(TARGET_SELF, 5406) and not actor:HasSpecialEffectId(TARGET_SELF, 5407) then
            probabilities[8] = 800
        end
    end
    if actor:IsFinishTimer(1) == false or actor:IsFinishTimer(2) == false or actor:IsFinishTimer(3) == false then
        probabilities[4] = 0
        probabilities[8] = 1
        probabilities[36] = 1
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 3, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3005, 3, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3007, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3013, 15, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3008, 3, probabilities[5], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3021, 30, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 1200, 13, probabilities[10], 1)
    probabilities[12] = SetCoolTime(actor, goals, 3010, 3, probabilities[12], 1)
    probabilities[10] = SetCoolTime(actor, goals, 4001200, 15, probabilities[10], 1)
    probabilities[30] = SetCoolTime(actor, goals, 4003000, 4, probabilities[30], 1)
    probabilities[31] = SetCoolTime(actor, goals, 4003004, 4, probabilities[31], 1)
    probabilities[32] = SetCoolTime(actor, goals, 4003010, 4, probabilities[32], 1)
    probabilities[33] = SetCoolTime(actor, goals, 4003016, 8, probabilities[33], 1)
    probabilities[34] = SetCoolTime(actor, goals, 4003017, 12, probabilities[34], 1)
    probabilities[42] = SetCoolTime(actor, goals, 4003037, 12, probabilities[34], 1)
    probabilities[35] = SetCoolTime(actor, goals, 4003018, 12, probabilities[35], 1)
    probabilities[37] = SetCoolTime(actor, goals, 4003021, 3, probabilities[37], 1)
    probabilities[38] = SetCoolTime(actor, goals, 4003026, 15, probabilities[38], 1)
    probabilities[40] = SetCoolTime(actor, goals, 4003032, 10, probabilities[40], 1)
    if actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        probabilities[41] = SetCoolTime(actor, goals, 4003028, 22, probabilities[41], 1)
    end
    probabilities[43] = SetCoolTime(actor, goals, 4003015, 22, probabilities[43], 1)
    probabilities[76] = SetCoolTime(actor, goals, 3036, 6, probabilities[76], 1)
    probabilities[76] = SetCoolTime(actor, goals, 4003036, 6, probabilities[76], 1)
    probabilities[77] = SetCoolTime(actor, goals, 3023, 4, probabilities[77], 1)
    probabilities[77] = SetCoolTime(actor, goals, 3024, 4, probabilities[77], 1)
    probabilities[78] = SetCoolTime(actor, goals, 3026, 8, probabilities[78], 1)
    acts[1] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act01)
    acts[2] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act02)
    acts[3] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act03)
    acts[4] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act04)
    acts[5] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act05)
    acts[6] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act06)
    acts[8] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act08)
    acts[9] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act09)
    acts[10] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act10)
    acts[11] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act11)
    acts[12] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act12)
    acts[13] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act13)
    acts[30] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act30)
    acts[31] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act31)
    acts[32] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act32)
    acts[33] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act33)
    acts[34] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act34)
    acts[35] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act35)
    acts[36] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act36)
    acts[37] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act37)
    acts[38] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act38)
    acts[39] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act39)
    acts[40] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act40)
    acts[41] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act41)
    acts[42] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act42)
    acts[43] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act43)
    acts[44] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act44)
    acts[45] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act45)
    acts[50] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act50)
    acts[70] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act70)
    acts[76] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act76)
    acts[77] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act77)
    acts[78] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act78)
    acts[79] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act79)
    acts[80] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act80)
    acts[81] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act81)
    acts[82] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act82)
    acts[83] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act83)
    acts[84] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act84)
    acts[85] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act85)
    acts[86] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act86)
    acts[87] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act87)
    acts[88] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act88)
    acts[89] = REGIST_FUNC(actor, goals, BossDaughter_602000_Act89)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, BossDaughter_602000_ActAfter_AdjustSpace), f2_local0)
end

function BossDaughter_602000_Act01(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    local f3_local0 = 4.4 - actor:GetMapHitRadius(TARGET_SELF) + 1.2
    local f3_local1 = 4.4 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f3_local2 = 4.4 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 1
    local f3_local6 = 4
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(0, 1)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 8, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act02(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    local f4_local0 = 4.6 - actor:GetMapHitRadius(TARGET_SELF) + 1.6
    local f4_local1 = 4.6 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f4_local2 = 4.6 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 1
    local f4_local6 = 4
    actor:GetRandam_Int(0, 1)
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 8, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act03(actor, goals, _)
    local f5_local0 = 5.1 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local f5_local1 = 5.1 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f5_local2 = 5.1 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 1
    local f5_local6 = 4
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local8 = 0
    local f5_local9 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3007, TARGET_ENE_0, f5_local7, f5_local8, f5_local9, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act04(actor, goals, _)
    local f6_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 0
    local f6_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetNumber(1)
    actor:GetNumber(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_ENE_0, f6_local0, f6_local1, f6_local2, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act05(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    local f7_local0 = 4.6 - actor:GetMapHitRadius(TARGET_SELF) + 1.8
    local f7_local1 = 4.6 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f7_local2 = 4.6 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 1
    local f7_local6 = 4
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, 8, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3009, TARGET_ENE_0, 8, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act06(actor, goals, _)
    local f8_local0 = 15 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 15 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local2 = 15 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 1
    local f8_local6 = 4
    Approach_Act_Flex(actor, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local8 = 0
    local f8_local9 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, f8_local7, f8_local8, f8_local9, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act08(actor, goals, _)
    local f9_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 0
    local f9_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetNumber(1)
    actor:GetNumber(2)
    if actor:GetNumber(7) == 0 and actor:GetDist(TARGET_ENE_0) < 6 and SpaceCheck(actor, goals, 180, 7) == true then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, f9_local0, f9_local1, f9_local2, 0, 0)
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3020, TARGET_ENE_0, f9_local0, f9_local1, f9_local2, 0, 0)
    actor:SetNumber(6, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act09(actor, goals, _)
    local f10_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 5.5 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f10_local2 = 5.5 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f10_local3 = 0
    local f10_local4 = 0
    local f10_local5 = 6
    local f10_local6 = 4
    Approach_Act_Flex(actor, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local f10_local7 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local8 = 0
    local f10_local9 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, f10_local7, f10_local8, f10_local9, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act10(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Float(0.5, 3)
    if distance > 14 then
        actor:GetRandam_Float(2.5, 4)
        if not not actor:HasSpecialEffectId(TARGET_SELF, 5406) or actor:HasSpecialEffectId(TARGET_SELF, 5407) then
            actor:GetRandam_Float(0.1, 1)
        end
        if random < 40 then
            local f11_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, actor:GetRandam_Int(0, 1), 60, true, true, 9920)
            f11_local0:SetLifeEndSuccess(true)
        else
            local f11_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, 10, TARGET_ENE_0, 0, TARGET_SELF, true, 9920)
            f11_local0:SetLifeEndSuccess(true)
        end
    elseif distance > 8 then
        actor:GetRandam_Float(2, 3)
        if not not actor:HasSpecialEffectId(TARGET_SELF, 5406) or actor:HasSpecialEffectId(TARGET_SELF, 5407) then
            actor:GetRandam_Float(0.1, 1)
        end
        if random < 70 then
            local f11_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, actor:GetRandam_Int(0, 1), 60, true, true, 9920)
            f11_local0:SetLifeEndSuccess(true)
        else
            local f11_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, 10, TARGET_ENE_0, 0, TARGET_SELF, true, 9920)
            f11_local0:SetLifeEndSuccess(true)
        end
    else
        actor:GetRandam_Float(0.1, 2)
        if not not actor:HasSpecialEffectId(TARGET_SELF, 5406) or actor:HasSpecialEffectId(TARGET_SELF, 5407) then
            actor:GetRandam_Float(0.1, 0.5)
        end
        if random < 40 then
            local f11_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, actor:GetRandam_Int(0, 1), 60, true, true, 9920)
            f11_local0:SetLifeEndSuccess(true)
        else
            local f11_local0 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 999, TARGET_ENE_0, true, 9920)
            f11_local0:SetLifeEndSuccess(true)
        end
    end
    actor:SetTimer(5, REG14)
    if distance >= 25 then
    elseif distance >= 19 then
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 999, 0, 0, 0, 0)
    elseif distance >= 11.8 then
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 999, 0, 0, 0, 0)
    elseif distance >= 10.5 then
        if random < 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 999, 0, 0, 0, 0)
        else
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3203, TARGET_ENE_0, 999, 0, 0, 0, 0)
        end
    elseif distance >= 9.2 then
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3203, TARGET_ENE_0, 999, 0, 0, 0, 0)
    elseif distance >= 4.8 then
        if random < 50 then
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3203, TARGET_ENE_0, 999, 0, 0, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act11(actor, goals, _)
    local f12_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f12_local1 = 0
    local f12_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 1500, TARGET_ENE_0, f12_local0, f12_local1, f12_local2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act12(actor, goals, _)
    local f13_local0 = 7.7 - actor:GetMapHitRadius(TARGET_SELF) + 4.4
    local f13_local1 = 7.7 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f13_local2 = 7.7 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f13_local3 = 0
    local f13_local4 = 0
    local f13_local5 = 1.2
    local f13_local6 = 4
    if f13_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, Dist_Step)
    elseif f13_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    local action0 = 3010
    local f13_local7 = 3001
    local f13_local8 = 3002
    local action1 = 3003
    local f13_local9 = 3004
    local success_distance0 = 4.2 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance1 = 3.6 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance2 = 4.2 - actor:GetMapHitRadius(TARGET_SELF)
    if random < 33 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, 10, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local7, TARGET_ENE_0, 999, 0, 0)
    elseif random < 66 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local8, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local9, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act13(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3037, TARGET_ENE_0, 8, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act30(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    local f15_local0 = 5.9 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f15_local1 = 5.9 - actor:GetMapHitRadius(TARGET_SELF)
    local f15_local2 = 5.9 - actor:GetMapHitRadius(TARGET_SELF) + 999
    local f15_local3 = 0
    local f15_local4 = 0
    local f15_local5 = 1
    local f15_local6 = 4
    local f15_local7 = 0
    if f15_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, f15_local7)
    elseif f15_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f15_local0, f15_local1, f15_local2, f15_local3, f15_local4, f15_local5, f15_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 999, 0, 0, 0, 0)
    if actor:GetRandam_Int(1, 100) < 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3001, TARGET_ENE_0, 10, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3005, TARGET_ENE_0, 10, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act31(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    local f16_local0 = 8.3 - actor:GetMapHitRadius(TARGET_SELF) + 2.8
    local f16_local1 = 8.3 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f16_local2 = 8.3 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f16_local3 = 0
    local f16_local4 = 0
    local f16_local5 = 1
    local f16_local6 = 4
    local f16_local7 = 0
    if f16_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, f16_local7)
    elseif f16_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f16_local0, f16_local1, f16_local2, f16_local3, f16_local4, f16_local5, f16_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3004, TARGET_ENE_0, 999, 0, 0, 0, 0)
    if actor:GetRandam_Int(1, 100) < 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3001, TARGET_ENE_0, 10, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3005, TARGET_ENE_0, 10, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act32(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    local f17_local0 = 6.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.2
    local f17_local1 = 6.2 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f17_local2 = 6.2 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f17_local3 = 0
    local f17_local4 = 0
    local f17_local5 = 1
    local f17_local6 = 4
    local f17_local7 = 0
    if f17_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, f17_local7)
    elseif f17_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f17_local0, f17_local1, f17_local2, f17_local3, f17_local4, f17_local5, f17_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3012, TARGET_ENE_0, 10, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act33(actor, goals, _)
    local f18_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f18_local1 = 0
    local f18_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, f18_local0, f18_local1, f18_local2, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act34(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3017, TARGET_ENE_0, 999, 0, 0, 0, 0)
    if arg0:GetRandam_Int(1, 100) < 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3019, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act35(actor, goals, _)
    local f20_local0 = 12.1 - actor:GetMapHitRadius(TARGET_SELF) + 2.3
    local f20_local1 = 12.1 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f20_local2 = 12.1 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f20_local3 = 0
    local f20_local4 = 0
    local f20_local5 = 1
    local f20_local6 = 4
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:HasSpecialEffectId(TARGET_SELF, 13210) then
        if distance <= 7 then
            local f20_local7 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(2.5, 3), TARGET_ENE_0, distance + 5, TARGET_ENE_0, true, -1)
            f20_local7:SetLifeEndSuccess(true)
        elseif distance <= 15 then
            local f20_local7 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2.5, 3), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(50, 65), true, true, -1)
            f20_local7:SetLifeEndSuccess(true)
        else
            Approach_Act_Flex(actor, goals, 10, 10, 999, 0, 0, actor:GetRandam_Float(2.5, 3), actor:GetRandam_Float(1, 1.5))
        end
    elseif f20_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, Dist_Step)
    elseif f20_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f20_local0, f20_local1, f20_local2, f20_local3, f20_local4, f20_local5, f20_local6)
    local f20_local7 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f20_local8 = 0
    local f20_local9 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3018, TARGET_ENE_0, f20_local7, f20_local8, f20_local9, 0, 0)
    actor:SetNumber(6, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act36(actor, goals, _)
    local f21_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f21_local1 = 0
    local f21_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3020, TARGET_ENE_0, f21_local0, f21_local1, f21_local2, 0, 0)
    actor:SetNumber(6, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act37(actor, goals, _)
    local f22_local0 = 4.5 - actor:GetMapHitRadius(TARGET_SELF) + 1.2
    local f22_local1 = 4.5 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f22_local2 = 4.5 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f22_local3 = 0
    local f22_local4 = 0
    local f22_local5 = 1
    local f22_local6 = 4
    local f22_local7 = 0
    if f22_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, f22_local7)
    elseif f22_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f22_local0, f22_local1, f22_local2, f22_local3, f22_local4, f22_local5, f22_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3021, TARGET_ENE_0, 10, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3022, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act38(actor, goals, _)
    local f23_local0 = 6.8 - actor:GetMapHitRadius(TARGET_SELF) + 1.8
    local f23_local1 = 6.8 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f23_local2 = 6.8 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f23_local3 = 0
    local f23_local4 = 0
    local f23_local5 = 1
    local f23_local6 = 4
    local f23_local7 = 0
    if f23_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, f23_local7)
    elseif f23_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f23_local0, f23_local1, f23_local2, f23_local3, f23_local4, f23_local5, f23_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, 10, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act39(actor, goals, _)
    local f24_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f24_local1 = 0
    local f24_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 1500, TARGET_ENE_0, f24_local0, f24_local1, f24_local2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act40(actor, goals, _)
    local f25_local0 = 9.5 - actor:GetMapHitRadius(TARGET_SELF) + 0.7
    local f25_local1 = 9.5 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f25_local2 = 9.5 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f25_local3 = 0
    local f25_local4 = 0
    local f25_local5 = 1
    local f25_local6 = 4
    local f25_local7 = 0
    if f25_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, f25_local7)
    elseif f25_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f25_local0, f25_local1, f25_local2, f25_local3, f25_local4, f25_local5, f25_local6)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3032, TARGET_ENE_0, 5.5, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3033, TARGET_ENE_0, 5.5, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3034, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act41(actor, goals, _)
    local f26_local0 = 17.5 - actor:GetMapHitRadius(TARGET_SELF) + 4
    local f26_local1 = 17.5 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f26_local2 = 17.5 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f26_local3 = 0
    local f26_local4 = 0
    local f26_local5 = 1
    local f26_local6 = 4
    actor:GetDist(TARGET_ENE_0)
    if f26_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, Dist_Step)
    elseif f26_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    elseif actor:GetDist(TARGET_ENE_0) < 4 and SpaceCheck(actor, goals, 180, 3) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    Approach_Act_Flex(actor, goals, f26_local0, f26_local1, f26_local2, f26_local3, f26_local4, f26_local5, f26_local6)
    local f26_local7 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f26_local8 = 0
    local f26_local9 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3028, TARGET_ENE_0, f26_local7, f26_local8, f26_local9, 0, 0)
    actor:SetNumber(6, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act42(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3037, TARGET_ENE_0, 999, 0, 0, 0, 0)
    if arg0:GetRandam_Int(1, 100) < 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3038, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act43(actor, goals, _)
    local f28_local0 = 17.5 - actor:GetMapHitRadius(TARGET_SELF) + 4
    local f28_local1 = 17.5 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f28_local2 = 17.5 - actor:GetMapHitRadius(TARGET_SELF) + 6
    local f28_local3 = 0
    local f28_local4 = 0
    local f28_local5 = 1
    local f28_local6 = 4
    actor:GetDist(TARGET_ENE_0)
    if f28_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, Dist_Step)
    elseif f28_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    elseif actor:GetDist(TARGET_ENE_0) < 4 and SpaceCheck(actor, goals, 180, 3) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    Approach_Act_Flex(actor, goals, f28_local0, f28_local1, f28_local2, f28_local3, f28_local4, f28_local5, f28_local6)
    local f28_local7 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f28_local8 = 0
    local f28_local9 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, f28_local7, f28_local8, f28_local9, 0, 0)
    actor:SetNumber(6, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act44(actor, goals, _)
    if actor:GetDist(TARGET_ENE_0) < 6 and SpaceCheck(actor, goals, 180, 3) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    local f29_local0 = 0
    local f29_local1 = 0
    actor:GetDist(TARGET_ENE_0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3038, TARGET_ENE_0, 999, f29_local0, f29_local1, 0, 0)
    if actor:GetRandam_Int(1, 100) < 50 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, 999, f29_local0, f29_local1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3038, TARGET_ENE_0, 999, f29_local0, f29_local1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, 999, f29_local0, f29_local1, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 999, f29_local0, f29_local1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3038, TARGET_ENE_0, 999, f29_local0, f29_local1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 999, f29_local0, f29_local1, 0, 0)
    end
    actor:SetNumber(6, actor:GetNumber(6) + 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act45(actor, goals, _)
    local f30_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f30_local1 = 0
    local f30_local2 = 0
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if distance <= 7 then
        local f30_local3 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(1.5, 2), TARGET_ENE_0, distance + 5, TARGET_ENE_0, true, -1)
        f30_local3:SetLifeEndSuccess(true)
    elseif distance <= 15 then
        local f30_local3 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(1.5, 2), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(50, 65), true, true, -1)
        f30_local3:SetLifeEndSuccess(true)
    else
        local f30_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, actor:GetRandam_Float(1.5, 2), TARGET_ENE_0, 13, TARGET_SELF, true, -1)
        f30_local3:SetLifeEndSuccess(true)
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3035, TARGET_ENE_0, f30_local0, f30_local1, f30_local2, 0, 0)
    actor:SetNumber(6, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act50(actor, goals, _)
    local f31_local0 = 10
    local f31_local1 = 10
    local f31_local2 = 10
    local f31_local3 = 0
    local f31_local4 = 0
    local f31_local5 = 1
    local f31_local6 = 4
    local f31_local7 = 0
    if f31_local0 + 2 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, f31_local7)
    elseif f31_local0 + 5 < actor:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    end
    Approach_Act_Flex(actor, goals, f31_local0, f31_local1, f31_local2, f31_local3, f31_local4, f31_local5, f31_local6)
    local f31_local8 = 0
    local f31_local9 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttack_SuccessAngle180, 10, 3008, TARGET_ENE_0, 10, f31_local8, f31_local9, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3009, TARGET_ENE_0, 10, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, 10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act70(arg0, goals, _)
    arg0:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 180, 4.5)
    local f32_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 8, TARGET_ENE_0, 10, TARGET_SELF, true, -1)
    f32_local0:SetLifeEndSuccess(true)
    arg0:SetTimer(1, 2)
    arg0:SetTimer(2, 2)
    arg0:SetTimer(3, 20)
    if arg0:GetNumber(5) == 0 then
        arg0:SetNumber(5, 1)
    else
        arg0:SetNumber(5, 2)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act76(actor, goals, _)
    local f33_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f33_local1 = 0
    local f33_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, f33_local0, f33_local1, f33_local2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act77(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local f34_local0 = nil
    if actor:GetRandam_Int(1, 2) == 1 then
        f34_local0 = 3023
    else
        f34_local0 = 3024
    end
    if SpaceCheck(actor, goals, 90, 7) == true and SpaceCheck(actor, goals, 270, 7) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f34_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    elseif SpaceCheck(actor, goals, 90, 7) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 3023, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
    elseif SpaceCheck(actor, goals, 270, 7) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 3024, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
    elseif SpaceCheck(actor, goals, 90, 4) == true and SpaceCheck(actor, goals, 270, 4) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f34_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    elseif SpaceCheck(actor, goals, 90, 4) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 3023, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
    elseif SpaceCheck(actor, goals, 270, 4) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 3024, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f34_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act78(actor, goals, _)
    local f35_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f35_local1 = 0
    local f35_local2 = 0
    actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, 180, 7) == true then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, f35_local0, f35_local1, f35_local2, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act79(actor, goals, _)
    local f36_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f36_local1 = 0
    local f36_local2 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, f36_local0, f36_local1, f36_local2, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act80(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, arg0:GetRandam_Int(20, 30))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act81(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Float(1, 3)
    local f38_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(50, 65), true, true, -1)
    f38_local0:SetTargetRange(1, 4.5, 999)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act82(arg0, goals, _)
    local f39_local0 = 6002
    if arg0:GetRandam_Int(1, 2) == 1 then
        f39_local0 = 6003
    end
    if SpaceCheck(arg0, goals, 90, 4) == true and SpaceCheck(arg0, goals, 270, 4) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f39_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    elseif SpaceCheck(arg0, goals, 90, 4) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
    elseif SpaceCheck(arg0, goals, 270, 4) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act83(actor, goals, _)
    local f40_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f40_local1 = 0
    local f40_local2 = 0
    actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, 90, 7) == true then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, f40_local0, f40_local1, f40_local2, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act84(actor, goals, _)
    local f41_local0 = 5.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f41_local1 = 0
    local f41_local2 = 0
    actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, 270, 7) == true then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, f41_local0, f41_local1, f41_local2, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act85(arg0, goals, _)
    if arg0:GetDist(TARGET_ENE_0) > 18 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3025, TARGET_ENE_0, SuccessDist, TurnTime, FrontAngle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act86(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act87(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1, TARGET_ENE_0, arg0:GetDist(TARGET_ENE_0) + 5, TARGET_ENE_0, true, -1)
end

function BossDaughter_602000_Act88(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, arg0:GetStringIndexedNumber("Dist_SideStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_Act89(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, arg0:GetStringIndexedNumber("Dist_SideStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function BossDaughter_602000_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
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
    local random2 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Inside_ObserveArea) and actor:IsInsideObserve(0) then
        goals:ClearSubGoal()
        actor:Replaning()
        actor:DeleteObserve(0)
        return true
    elseif actor:IsInterupt(INTERUPT_TargetOutOfRange) and actor:IsTargetOutOfRangeInterruptSlot(1) then
        goals:ClearSubGoal()
        actor:Replaning()
        if actor:HasSpecialEffectId(TARGET_SELF, 13210) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(1, 1.5), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(50, 65), true, true, -1)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) then
        local distance1 = actor:GetDist(TARGET_ENE_0)
        if actor:HasSpecialEffectId(TARGET_SELF, 5821) then
            goals:ClearSubGoal()
            if distance1 >= 20 then
                actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3203, TARGET_ENE_0, 999, 0, 0, 0, 0)
            elseif distance1 >= 10.5 then
                if random0 < 50 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 999, 0, 0, 0, 0)
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
                end
            elseif distance1 >= 6.5 then
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
            elseif distance1 >= 6.5 then
                if random0 < 50 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0, 0, 0, 0)
                end
            elseif random0 < 40 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0, 0, 0, 0)
            end
        elseif random0 <= 80 and distance1 > 5 then
            goals:ClearSubGoal()
            if random1 <= 40 then
                goals:AddSubGoal(GOAL_EnemyStepLR, 1, TARGET_ENE_0, -99)
            else
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 1, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            end
        end
        return true
    elseif distance0 < 3 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) and not actor:HasSpecialEffectId(TARGET_SELF, 5406) and not actor:HasSpecialEffectId(TARGET_SELF, 5407) and SpaceCheck(actor, goals, 180, 3) == false then
        local distance1 = 20
        local f50_local0 = 3018
        if Counter_Act(actor, goals, distance1, f50_local0) then
        else
        end
    end
    if actor:IsInterupt(INTERUPT_Damaged) and random0 < 30 then
        goals:ClearSubGoal()
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and SpaceCheck(actor, goals, 270, actor:GetStringIndexedNumber("Dist_SideStep")) == true then
            BossDaughter_602000_Act88(actor, goals, paramTbl)
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_SideStep")) == true then
            BossDaughter_602000_Act89(actor, goals, paramTbl)
        elseif random0 < 30 then
            goals:AddSubGoal(GOAL_EnemyStepLR, 1, TARGET_ENE_0, -99)
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 1, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
        end
    end
    local distance1 = 3
    local f50_local1 = 60
    local f50_local0 = nil
    if actor:GetRandam_Int(1, 2) == 1 then
        f50_local0 = 3023
    else
        f50_local0 = 3024
    end
    if ReactBackstab_Act(actor, goals, distance1, f50_local0, f50_local1) then
        return true
    elseif actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if actor:GetSpecialEffectActivateInterruptType(0) == 5025 then
            goals:ClearSubGoal()
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
            if distance0 >= 4 then
                if random0 < 60 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3029, TARGET_ENE_0, 999, 0, 0)
                elseif random0 < 80 then
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3001, TARGET_ENE_0, 6, 0, 0)
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 999, 0, 0)
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3005, TARGET_ENE_0, 6, 0, 0)
                end
            elseif random0 < 40 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3029, TARGET_ENE_0, 999, 0, 0)
            elseif random0 < 70 then
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3001, TARGET_ENE_0, 6, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3005, TARGET_ENE_0, 6, 0, 0)
            end
            goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5026 then
            goals:ClearSubGoal()
            if distance0 >= 5 then
                if random0 < 30 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 999, 0, 0)
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3030, TARGET_ENE_0, 999, 0, 0)
                    if random2 < 70 then
                        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3019, TARGET_ENE_0, 999, 0, 0)
                    end
                end
            else
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 999, 0, 0)
            end
            goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5027 then
            goals:ClearSubGoal()
            if distance0 >= 4 then
                if random0 < 30 then
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3012, TARGET_ENE_0, 6, 0, 0)
                    if random1 < 90 then
                        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3013, TARGET_ENE_0, 5.5, 0, 0)
                        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3034, TARGET_ENE_0, 999, 0, 0)
                    end
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3030, TARGET_ENE_0, 999, 0, 0)
                    if random2 < 70 then
                        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3019, TARGET_ENE_0, 999, 0, 0)
                    end
                end
            else
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3012, TARGET_ENE_0, 6, 0, 0)
                if random1 < 90 then
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3013, TARGET_ENE_0, 5.5, 0, 0)
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3034, TARGET_ENE_0, 999, 0, 0)
                end
            end
            goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5028 then
            goals:ClearSubGoal()
            if distance0 >= 2.6 then
                if random1 < 40 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 999, 0, 0)
                elseif random1 < 90 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 999, 0, 0)
                end
            elseif random1 < 60 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 999, 0, 0)
            elseif random1 < 90 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 999, 0, 0)
            end
            goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5029 then
            goals:ClearSubGoal()
            if distance0 >= 4 then
                if random2 < 40 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 999, 0, 0)
                elseif random2 < 80 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, 999, 0, 0)
                end
            elseif random2 < 40 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 999, 0, 0)
            elseif random2 < 80 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, 999, 0, 0)
            end
            goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5030 and (actor:IsFinishTimer(5) == true or distance0 <= 4.5) then
            goals:ClearSubGoal()
            if distance0 >= 20 then
                actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3204, TARGET_ENE_0, 999, 0, 0, 0, 0)
            elseif distance0 >= 14 then
                if random0 < 20 and not actor:HasSpecialEffectId(TARGET_SELF, 5406) then
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3203, TARGET_ENE_0, 999, 0, 0, 0, 0)
                elseif random0 < 60 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 999, 0, 0, 0, 0)
                else
                    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3204, TARGET_ENE_0, 999, 0, 0, 0, 0)
                end
            elseif distance0 >= 10.5 then
                if random0 < 35 and not actor:HasSpecialEffectId(TARGET_SELF, 5406) then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3203, TARGET_ENE_0, 999, 0, 0, 0, 0)
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 999, 0, 0, 0, 0)
                end
            elseif distance0 >= 7.5 then
                if random0 < 40 and not actor:HasSpecialEffectId(TARGET_SELF, 5406) then
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3203, TARGET_ENE_0, 999, 0, 0, 0, 0)
                else
                    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3204, TARGET_ENE_0, 999, 0, 0, 0, 0)
                end
            elseif distance0 >= 6.5 then
                if random0 < 70 then
                    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0, 0, 0, 0)
                end
            elseif random0 < 70 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3202, TARGET_ENE_0, 999, 0, 0, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0, 0, 0, 0)
            end
            goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5031 then
            goals:ClearSubGoal()
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
            if distance0 >= 8 then
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3038, TARGET_ENE_0, 999, 0, 0, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 999, 0, 0, 0, 0)
                goals:AddSubGoal(GOAL_BossDaughter_602000_AfterAttackAct, 10)
            end
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 13210 then
            goals:ClearSubGoal()
            if actor:HasSpecialEffectId(TARGET_SELF, 5407) then
                actor:SetTimer(2, 90)
            else
                actor:SetTimer(1, 19)
            end
            actor:SetNumber(7, 1)
            if distance0 <= 5 then
                if SpaceCheck(actor, goals, 180, 7) == true and not actor:HasSpecialEffectId(TARGET_SELF, 5407) then
                    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
                elseif SpaceCheck(actor, goals, 180, 2) == true then
                    goals:AddSubGoal(GOAL_COMMON_SpinStep, 1, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                end
            end
            if random0 < 45 then
                BossDaughter_602000_Act77(actor, goals, paramTbl)
            else
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, 999, 0, 0, 0, 0)
            end
            if distance0 <= 7 then
                local f50_local2 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(1.5, 2), TARGET_ENE_0, 999, TARGET_ENE_0, true, -1)
                f50_local2:SetLifeEndSuccess(true)
            elseif distance0 <= 15 then
                local f50_local2 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(1.5, 2), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(50, 65), true, true, -1)
                f50_local2:SetLifeEndSuccess(true)
            else
                local f50_local2 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, actor:GetRandam_Float(1.5, 2), TARGET_ENE_0, 13, TARGET_SELF, true, -1)
                f50_local2:SetLifeEndSuccess(true)
            end
        end
        return true
    else
        return false
    end
end

RegisterTableGoal(GOAL_BossDaughter_602000_AfterAttackAct, "GOAL_BossDaughter_602000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BossDaughter_602000_AfterAttackAct, true)

Goal.Activate = function (_, actor, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f51_local0 = {}
    if actor:HasSpecialEffectId(TARGET_SELF, 5404) then
        if distance >= 6 then
            f51_local0[1] = 60
            f51_local0[2] = 15
            f51_local0[3] = 0
            f51_local0[4] = 5
            f51_local0[5] = 20
            f51_local0[6] = 0
        elseif distance >= 3 then
            f51_local0[1] = 50
            f51_local0[2] = 10
            f51_local0[3] = 0
            f51_local0[4] = 30
            f51_local0[5] = 10
        else
            f51_local0[1] = 50
            f51_local0[2] = 0
            f51_local0[3] = 5
            f51_local0[4] = 30
            f51_local0[5] = 15
        end
    elseif distance >= 7 then
        f51_local0[1] = 40
        f51_local0[2] = 0
        f51_local0[3] = 0
        f51_local0[4] = 0
        f51_local0[5] = 0
        f51_local0[6] = 40
        f51_local0[7] = 0
        f51_local0[8] = 20
    elseif distance >= 4 then
        f51_local0[1] = 70
        f51_local0[2] = 0
        f51_local0[3] = 0
        f51_local0[4] = 0
        f51_local0[5] = 0
        f51_local0[7] = 10
        f51_local0[8] = 20
    else
        f51_local0[1] = 80
        f51_local0[2] = 0
        f51_local0[3] = 0
        f51_local0[4] = 0
        f51_local0[5] = 0
        f51_local0[7] = 10
        f51_local0[8] = 10
    end
    local f51_local1 = SelectOddsIndex(actor, f51_local0)
    if f51_local1 == 1 then
    elseif f51_local1 == 2 then
        BossDaughter_602000_Act85(actor, arg2, paramTbl)
    elseif f51_local1 == 3 then
        BossDaughter_602000_Act86(actor, arg2, paramTbl)
    elseif f51_local1 == 4 then
        BossDaughter_602000_Act82(actor, arg2, paramTbl)
    elseif f51_local1 == 5 then
        BossDaughter_602000_Act77(actor, arg2, paramTbl)
    elseif f51_local1 == 6 then
        BossDaughter_602000_Act81(actor, arg2, paramTbl)
    elseif f51_local1 == 7 then
        BossDaughter_602000_Act78(actor, arg2, paramTbl)
    elseif f51_local1 == 8 then
        BossDaughter_602000_Act87(actor, arg2, paramTbl)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
