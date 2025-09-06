RegisterTableGoal(GOAL_GiantTree_Battle, "GOAL_GiantTree_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_GiantTree_Battle, true)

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
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    actor:GetRandam_Int(1, 100)
    local f2_local1 = actor:GetEventRequest()
    local f2_local2 = 0
    local f2_local3 = 0
    local f2_local4 = 0
    local f2_local5 = 0
    local f2_local6 = 0
    local f2_local7 = 0
    local f2_local8 = 0
    local f2_local9 = 0
    local f2_local10 = 0
    local f2_local11 = 0
    local f2_local12 = 0
    local f2_local13 = 0
    if InsideRange(actor, goals, 25, 35, 8 + 3 - actor:GetMapHitRadius(TARGET_SELF), 17 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local2 = 1
    end
    if InsideRange(actor, goals, -25, 35, 8 + 3 - actor:GetMapHitRadius(TARGET_SELF), 17 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local3 = 1
    end
    if InsideRange(actor, goals, 90, 35, 8 + 3 - actor:GetMapHitRadius(TARGET_SELF), 16.5 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local4 = 1
    end
    if InsideRange(actor, goals, 270, 35, 8 + 3 - actor:GetMapHitRadius(TARGET_SELF), 16.5 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local5 = 1
    end
    if not not InsideRange(actor, goals, 100, 40, 9, 12) or InsideRange(actor, goals, 140, 40, 13.5, 17) then
        f2_local6 = 1
    end
    if not not InsideRange(actor, goals, -100, 40, 9, 12) or InsideRange(actor, goals, -140, 40, 13.5, 17) then
        f2_local7 = 1
    end
    if distance <= 8 + 3 - actor:GetMapHitRadius(TARGET_SELF) then
    end
    if InsideRange(actor, goals, 0, 70, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 13 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
    end
    if InsideRange(actor, goals, 0, 90, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 9.5 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local8 = 1
    end
    if InsideRange(actor, goals, -15, 90, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 14 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local9 = 1
    end
    if InsideRange(actor, goals, 15, 90, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 12 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local10 = 1
    end
    if InsideRange(actor, goals, 0, 45, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 6 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local11 = 1
    end
    if InsideRange(actor, goals, 0, 45, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 22 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local12 = 1
    end
    if InsideRange(actor, goals, 0, 60, 25 + 3 - actor:GetMapHitRadius(TARGET_SELF), 50 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
    end
    if InsideRange(actor, goals, 0, 45, 20 + 3 - actor:GetMapHitRadius(TARGET_SELF), 27 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
    end
    if InsideRange(actor, goals, 0, 360, -99 + 3 - actor:GetMapHitRadius(TARGET_SELF), 8 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
        f2_local13 = 1
    end
    if InsideRange(actor, goals, 0, 60, 18 + 3 - actor:GetMapHitRadius(TARGET_SELF), 28 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
    end
    if InsideRange(actor, goals, 0, 60, 25 + 3 - actor:GetMapHitRadius(TARGET_SELF), 35 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
    end
    if actor:GetNumber(0) == 0 then
        local f2_local14 = 0
        local f2_local15 = 0
        local f2_local16 = 0
    end
    if actor:IsFinishTimer(1) == false then
        local f2_local17 = 0
        local f2_local18 = 0
    end
    if f2_local1 == 10 and actor:HasSpecialEffectId(TARGET_SELF, 11451) == false then
        probabilities[20] = 100
    elseif f2_local9 == 1 and actor:GetAttackPassedTime(3009) >= 35 and actor:GetRandam_Int(1, 100) <= 80 then
        probabilities[10] = 100
    elseif f2_local10 == 1 and actor:GetAttackPassedTime(3010) >= 35 and actor:GetRandam_Int(1, 100) <= 80 then
        probabilities[11] = 100
    elseif f2_local2 == 1 and actor:GetAttackPassedTime(3000) >= 12 and actor:GetRandam_Int(1, 100) <= 60 then
        probabilities[1] = 100
    elseif f2_local3 == 1 and actor:GetAttackPassedTime(3001) >= 12 and actor:GetRandam_Int(1, 100) <= 60 then
        probabilities[2] = 100
    elseif f2_local4 == 1 and actor:GetAttackPassedTime(3002) >= 12 and actor:GetRandam_Int(1, 100) <= 60 then
        probabilities[3] = 100
    elseif f2_local5 == 1 and actor:GetAttackPassedTime(3003) >= 12 and actor:GetRandam_Int(1, 100) <= 60 then
        probabilities[4] = 100
    elseif f2_local6 == 1 and actor:GetAttackPassedTime(3004) >= 12 and actor:GetRandam_Int(1, 100) <= 75 then
        probabilities[5] = 100
    elseif f2_local7 == 1 and actor:GetAttackPassedTime(3005) >= 12 and actor:GetRandam_Int(1, 100) <= 75 then
        probabilities[6] = 100
    elseif f2_local17 == 1 and actor:GetAttackPassedTime(3006) >= 20 and actor:GetRandam_Int(1, 100) <= 25 then
        probabilities[7] = 100
    elseif f2_local18 == 1 and actor:GetAttackPassedTime(3007) >= 20 and actor:GetRandam_Int(1, 100) <= 25 then
        probabilities[8] = 100
    elseif f2_local8 == 1 and actor:GetAttackPassedTime(3008) >= 10 and actor:GetRandam_Int(1, 100) <= 60 then
        probabilities[9] = 100
    elseif f2_local11 == 1 and actor:GetAttackPassedTime(3011) >= 10 and actor:GetRandam_Int(1, 100) <= 60 then
        probabilities[12] = 100
    elseif f2_local13 == 1 and actor:GetAttackPassedTime(3019) >= 20 and actor:GetRandam_Int(1, 100) <= 50 then
        probabilities[16] = 100
    elseif f2_local12 == 1 and actor:GetAttackPassedTime(3012) >= 10 and actor:GetRandam_Int(1, 100) <= 80 then
        probabilities[13] = 100
    elseif f2_local15 == 1 and actor:GetAttackPassedTime(3018) >= 20 and actor:GetRandam_Int(1, 100) <= 50 then
        probabilities[15] = 100
    elseif f2_local16 == 1 and actor:GetAttackPassedTime(3020) >= 20 and actor:GetRandam_Int(1, 100) <= 50 then
        probabilities[17] = 100
    elseif f2_local15 == 1 and actor:GetAttackPassedTime(3018) >= 10 and actor:GetRandam_Int(1, 100) <= 100 then
        probabilities[18] = 100
    elseif f2_local14 == 1 and actor:GetAttackPassedTime(3017) >= 20 and actor:GetRandam_Int(1, 100) <= 100 then
        probabilities[14] = 100
    else
        if distance >= 15 then
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[12] = 0
            probabilities[21] = 100
            probabilities[23] = 0
            probabilities[24] = 0
        elseif distance >= 8 then
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[12] = 0
            probabilities[21] = 100
            probabilities[23] = 0
            probabilities[24] = 0
        elseif distance >= 3 then
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[12] = 0
            probabilities[21] = 10
            probabilities[23] = 10
            probabilities[24] = 80
        else
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[12] = 0
            probabilities[21] = 0
            probabilities[23] = 20
            probabilities[24] = 80
        end
        if actor:IsFinishTimer(0) == false and probabilities[24] > 0 then
            probabilities[24] = 1
        end
    end
    acts[1] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act10)
    acts[11] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act11)
    acts[12] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act12)
    acts[13] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act13)
    acts[14] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act14)
    acts[15] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act15)
    acts[16] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act16)
    acts[17] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act17)
    acts[18] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act18)
    acts[20] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act21)
    acts[23] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act23)
    acts[24] = REGIST_FUNC(actor, goals, GiantTree_Battle_Act24)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GiantTree_Battle_ActAfter_AdjustSpace), f2_local0)
end

function GiantTree_Battle_Act01(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act02(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3001, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act03(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    local f5_local0 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, 999, 0, 0)
    f5_local0:SetTargetAngle(0, 90, 45)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act04(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    local f6_local0 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, 999, 0, 0)
    f6_local0:SetTargetAngle(1, 270, 45)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act05(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act06(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act07(arg0, goals, _)
    local f9_local0 = 8 + 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 999
    local f9_local2 = 999
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 5
    local f9_local6 = 5
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local f9_local7 = 3006
    local f9_local8 = 999
    local f9_local9 = 0
    local f9_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f9_local7, TARGET_ENE_0, f9_local8, f9_local9, f9_local10, 0, 0)
    arg0:SetTimer(1, 20)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act08(arg0, goals, _)
    local f10_local0 = 13 + 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 999
    local f10_local2 = 999
    local f10_local3 = 0
    local f10_local4 = 0
    local f10_local5 = 5
    local f10_local6 = 5
    Approach_Act_Flex(arg0, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local f10_local7 = 3007
    local f10_local8 = 999
    local f10_local9 = 1.5
    local f10_local10 = 40
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f10_local7, TARGET_ENE_0, f10_local8, f10_local9, f10_local10, 0, 0)
    arg0:SetTimer(1, 20)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act09(arg0, goals, _)
    local f11_local0 = 9.5 + 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f11_local1 = 999
    local f11_local2 = 999
    local f11_local3 = 0
    local f11_local4 = 0
    local f11_local5 = 5
    local f11_local6 = 5
    Approach_Act_Flex(arg0, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    local f11_local7 = 3008
    local f11_local8 = 999
    local f11_local9 = 1.5
    local f11_local10 = 45
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f11_local7, TARGET_ENE_0, f11_local8, f11_local9, f11_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act10(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3009, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act11(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act12(actor, goals, _)
    local f14_local0 = 6 + 3 - actor:GetMapHitRadius(TARGET_SELF)
    local f14_local1 = 999
    local f14_local2 = 999
    local f14_local3 = 0
    local f14_local4 = 0
    local f14_local5 = 5
    local f14_local6 = 5
    Approach_Act_Flex(actor, goals, f14_local0, f14_local1, f14_local2, f14_local3, f14_local4, f14_local5, f14_local6)
    local f14_local7 = 3011
    local f14_local8 = 999
    local f14_local9 = 1.5
    local f14_local10 = 25
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f14_local7, TARGET_ENE_0, f14_local8, f14_local9, f14_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act13(arg0, goals, _)
    local f15_local0 = 22 + 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f15_local1 = 999
    local f15_local2 = 999
    local f15_local3 = 0
    local f15_local4 = 0
    local f15_local5 = 5
    local f15_local6 = 5
    Approach_Act_Flex(arg0, goals, f15_local0, f15_local1, f15_local2, f15_local3, f15_local4, f15_local5, f15_local6)
    local f15_local7 = 3012
    local f15_local8 = 999
    local f15_local9 = 1.5
    local f15_local10 = 10
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f15_local7, TARGET_ENE_0, f15_local8, f15_local9, f15_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act14(arg0, goals, _)
    local f16_local0 = 50 + 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f16_local1 = 999
    local f16_local2 = 999
    local f16_local3 = 0
    local f16_local4 = 0
    local f16_local5 = 5
    local f16_local6 = 5
    Approach_Act_Flex(arg0, goals, f16_local0, f16_local1, f16_local2, f16_local3, f16_local4, f16_local5, f16_local6)
    local f16_local7 = 3017
    local f16_local8 = 999
    local f16_local9 = 1.5
    local f16_local10 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f16_local7, TARGET_ENE_0, f16_local8, f16_local9, f16_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act15(arg0, goals, _)
    local f17_local0 = 27 + 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f17_local1 = 999
    local f17_local2 = 999
    local f17_local3 = 0
    local f17_local4 = 0
    local f17_local5 = 5
    local f17_local6 = 5
    Approach_Act_Flex(arg0, goals, f17_local0, f17_local1, f17_local2, f17_local3, f17_local4, f17_local5, f17_local6)
    local f17_local7 = 3018
    local f17_local8 = 999
    local f17_local9 = 1.5
    local f17_local10 = 45
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f17_local7, TARGET_ENE_0, f17_local8, f17_local9, f17_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act16(_, goals, _)
    local f18_local0 = 3019
    local f18_local1 = 999
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f18_local0, TARGET_ENE_0, f18_local1, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act17(arg0, goals, _)
    local f19_local0 = 28 + 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f19_local1 = 999
    local f19_local2 = 999
    local f19_local3 = 0
    local f19_local4 = 0
    local f19_local5 = 5
    local f19_local6 = 5
    Approach_Act_Flex(arg0, goals, f19_local0, f19_local1, f19_local2, f19_local3, f19_local4, f19_local5, f19_local6)
    local f19_local7 = 3020
    local f19_local8 = 999
    local f19_local9 = 1.5
    local f19_local10 = 45
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f19_local7, TARGET_ENE_0, f19_local8, f19_local9, f19_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act18(_, goals, _)
    local f20_local0 = 3021
    local f20_local1 = 999
    local f20_local2 = 1.5
    local f20_local3 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f20_local0, TARGET_ENE_0, f20_local1, f20_local2, f20_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3030, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act21(arg0, goals, _)
    local f22_local0 = 4
    local f22_local1 = 999
    local f22_local2 = 999
    local f22_local3 = 0
    local f22_local4 = 0
    local f22_local5 = 3
    local f22_local6 = 3
    Approach_Act_Flex(arg0, goals, f22_local0, f22_local1, f22_local2, f22_local3, f22_local4, f22_local5, f22_local6)
    goals:AddSubGoal(GOAL_COMMON_Turn, arg0:GetRandam_Float(3, 4), TARGET_ENE_0, 30)
end

function GiantTree_Battle_Act23(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, arg0:GetRandam_Float(3, 4), TARGET_ENE_0, 15)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GiantTree_Battle_Act24(arg0, goals, _)
    arg0:SetTimer(0, 10)
    goals:AddSubGoal(GOAL_COMMON_Wait, arg0:GetRandam_Float(0.5, 0.5), TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GiantTree_Battle_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_GiantTree_Battle_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        actor:GetDist(TARGET_ENE_0)
        actor:GetRandam_Int(1, 100)
        if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and InsideRange(actor, goals, 25, 35, 7 + 3 - actor:GetMapHitRadius(TARGET_SELF), 17 + 3 - actor:GetMapHitRadius(TARGET_SELF) + 1) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 999, 0, 0)
            return true
        end
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
        if actor:GetSpecialEffectActivateInterruptType(0) == 5026 and InsideRange(actor, goals, -25, 35, 7 + 3 - actor:GetMapHitRadius(TARGET_SELF), 17 + 3 - actor:GetMapHitRadius(TARGET_SELF) + 1) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 999, 0, 0)
            return true
        end
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
        if actor:GetSpecialEffectActivateInterruptType(0) == 5027 and InsideRange(actor, goals, 90, 35, 8 + 3 - actor:GetMapHitRadius(TARGET_SELF), 16.5 + 3 - actor:GetMapHitRadius(TARGET_SELF) + 1) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 999, 0, 0)
            return true
        end
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
        if actor:GetSpecialEffectActivateInterruptType(0) == 5028 and InsideRange(actor, goals, -90, 35, 8 + 3 - actor:GetMapHitRadius(TARGET_SELF), 16.5 + 3 - actor:GetMapHitRadius(TARGET_SELF) + 1) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, 999, 0, 0)
            return true
        end
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    end
    if actor:IsInterupt(INTERUPT_TargetOutOfAngle) then
        if actor:IsTargetOutOfAngleInterruptSlot(0) then
            if InsideRange(actor, goals, -15, 90, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 12 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3009, TARGET_ENE_0, SuccessDist, 0, 0)
                return true
            elseif InsideRange(actor, goals, 105, 60, 9 + 3 - actor:GetMapHitRadius(TARGET_SELF), 12 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, SuccessDist, 0, 0)
                return true
            end
        elseif actor:IsTargetOutOfAngleInterruptSlot(1) then
            if InsideRange(actor, goals, 15, 90, -999 + 3 - actor:GetMapHitRadius(TARGET_SELF), 14 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, SuccessDist, 0, 0)
                return true
            elseif InsideRange(actor, goals, 255, 60, 9 + 3 - actor:GetMapHitRadius(TARGET_SELF), 12 + 3 - actor:GetMapHitRadius(TARGET_SELF)) then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, SuccessDist, 0, 0)
                return true
            end
        end
    end
    return false
end

RegisterTableGoal(GOAL_GiantTree_Battle_AfterAttackAct, "GiantTree_Battle_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_GiantTree_Battle_AfterAttackAct, true)

Goal.Activate = function (_, actor, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetNumber(0, 1)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
