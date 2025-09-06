REGISTER_GOAL_NO_SUB_GOAL(GOAL_StormyKing501000_Battle, true)
RegisterTableGoal(GOAL_SkeletonKing_516000_HeatUp_Battle, "SkeletonKingHeatUpBattle")
REGISTER_GOAL_NO_UPDATE(GOAL_SkeletonKing_516000_HeatUp_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetNumber(4, 1)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 0)
    actor:SetStringIndexedNumber("Dist_BackStep", 0)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    Init_Pseudo_Global(actor, goals)
    if actor:IsEventFlag(13804813) == true and actor:GetNumber(0) == 1 and actor:GetNumber(1) == 1 and actor:GetNumber(3) == 1 then
        actor:SetTimer(1, 20)
        actor:SetNumber(1, 2)
    end
    actor:SetNumber(4, actor:GetNumber(4) + 1)
    if actor:GetNumber(4) >= 4 then
        probabilities[1] = 100
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 12258) and not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and actor:GetNumber(5) == 0 then
        probabilities[12] = 100
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 12256) then
        if not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 50 then
            probabilities[11] = 100
        elseif random <= 10 * actor:GetNumber(4) then
            probabilities[1] = 100
        else
            if InsideDir(actor, goals, 90, 180) then
                probabilities[4] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -30, 30) and distance < 25 then
                probabilities[6] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -10, 20) and distance > 30 then
                probabilities[7] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -30, 70) and distance > 30 then
                probabilities[10] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            probabilities[5] = 40
            probabilities[8] = 20
            probabilities[9] = 40
        end
    elseif actor:HasSpecialEffectId(TARGET_SELF, 12257) then
        if not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 50 then
            probabilities[11] = 100
        elseif random <= 10 * actor:GetNumber(4) then
            probabilities[1] = 100
        else
            if InsideDir(actor, goals, 90, 180) then
                probabilities[4] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -30, 30) and distance < 25 then
                probabilities[6] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -10, 20) and distance > 30 then
                probabilities[7] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -30, 70) and distance > 30 then
                probabilities[10] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            probabilities[5] = 40
            probabilities[8] = 20
            probabilities[9] = 40
        end
    elseif actor:HasSpecialEffectId(TARGET_SELF, 12258) then
        if not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 50 then
            probabilities[11] = 100
        elseif random <= 10 * actor:GetNumber(4) then
            probabilities[1] = 100
        else
            if InsideDir(actor, goals, 90, 180) then
                probabilities[4] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -30, 30) and distance < 25 then
                probabilities[6] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -10, 20) and distance > 30 then
                probabilities[7] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            if InsideDir(actor, goals, -30, 70) and distance > 30 then
                probabilities[10] = 70
                probabilities[5] = 10
                probabilities[8] = 10
                probabilities[9] = 10
            end
            probabilities[5] = 40
            probabilities[8] = 20
            probabilities[9] = 40
        end
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 60, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3012, 60, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3013, 60, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3001, 60, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3002, 60, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3003, 60, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3004, 60, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3005, 60, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3006, 60, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3007, 60, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3011, 60, probabilities[11], 1)
    acts[1] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act01)
    acts[4] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act04)
    acts[5] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act06)
    acts[7] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act07)
    acts[8] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act08)
    acts[9] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act09)
    acts[10] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act10)
    acts[11] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act11)
    acts[12] = REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_Act12)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, SkeletonKingHeatUpBattle_ActAfter_AdjustSpace), f2_local0)
end

function SkeletonKingHeatUpBattle_Act01(arg0, goals, _)
    arg0:SetNumber(4, 1)
    local f3_local0 = 3000
    local f3_local1 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f3_local2 = 0
    local f3_local3 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f3_local0, TARGET_ENE_0, f3_local1, f3_local2, f3_local3)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act04(arg0, goals, _)
    local f4_local0 = 999
    local f4_local1 = 998
    local f4_local2 = 999
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 0
    local f4_local6 = 0
    Approach_Act_Flex(arg0, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local f4_local7 = 3001
    local f4_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local9 = 5
    local f4_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f4_local7, TARGET_ENE_0, f4_local8, f4_local9, f4_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act05(arg0, goals, _)
    local f5_local0 = 999
    local f5_local1 = 998
    local f5_local2 = 999
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 0
    local f5_local6 = 0
    Approach_Act_Flex(arg0, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 3002
    local f5_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local9 = 5
    local f5_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f5_local7, TARGET_ENE_0, f5_local8, f5_local9, f5_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act06(arg0, goals, _)
    local f6_local0 = 999
    local f6_local1 = 998
    local f6_local2 = 999
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 0
    local f6_local6 = 0
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3003
    local f6_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local9 = 5
    local f6_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f6_local7, TARGET_ENE_0, f6_local8, f6_local9, f6_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act07(arg0, goals, _)
    local f7_local0 = 999
    local f7_local1 = 998
    local f7_local2 = 999
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 0
    local f7_local6 = 0
    Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local f7_local7 = 3004
    local f7_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local9 = 5
    local f7_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f7_local7, TARGET_ENE_0, f7_local8, f7_local9, f7_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act08(arg0, goals, _)
    local f8_local0 = 999
    local f8_local1 = 998
    local f8_local2 = 999
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 0
    local f8_local6 = 0
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = 3005
    local f8_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local9 = 5
    local f8_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f8_local7, TARGET_ENE_0, f8_local8, f8_local9, f8_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act09(arg0, goals, _)
    local f9_local0 = 999
    local f9_local1 = 998
    local f9_local2 = 999
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 0
    local f9_local6 = 0
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local f9_local7 = 3006
    local f9_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local9 = 5
    local f9_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f9_local7, TARGET_ENE_0, f9_local8, f9_local9, f9_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act10(arg0, goals, _)
    local f10_local0 = 999
    local f10_local1 = 998
    local f10_local2 = 999
    local f10_local3 = 0
    local f10_local4 = 0
    local f10_local5 = 0
    local f10_local6 = 0
    Approach_Act_Flex(arg0, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local f10_local7 = 3007
    local f10_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f10_local9 = 5
    local f10_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f10_local7, TARGET_ENE_0, f10_local8, f10_local9, f10_local10)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act11(arg0, goals, _)
    local f11_local0 = 999
    local f11_local1 = 998
    local f11_local2 = 999
    local f11_local3 = 0
    local f11_local4 = 0
    local f11_local5 = 0
    local f11_local6 = 0
    Approach_Act_Flex(arg0, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    local f11_local7 = 3011
    local f11_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f11_local9 = 5
    local f11_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f11_local7, TARGET_ENE_0, f11_local8, f11_local9, f11_local10)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SkeletonKingHeatUpBattle_Act12(arg0, goals, _)
    arg0:SetNumber(5, 1)
    local f12_local0 = 999
    local f12_local1 = 998
    local f12_local2 = 999
    local f12_local3 = 0
    local f12_local4 = 0
    local f12_local5 = 0
    local f12_local6 = 0
    Approach_Act_Flex(arg0, goals, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
    local f12_local7 = 3011
    local f12_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f12_local9 = 5
    local f12_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f12_local7, TARGET_ENE_0, f12_local8, f12_local9, f12_local10)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end
