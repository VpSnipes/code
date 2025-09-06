REGISTER_GOAL_NO_SUB_GOAL(GOAL_StormyKing501000_Battle, true)
RegisterTableGoal(GOAL_SkeletonKing_516000_Default_Battle, "SkeletonKingDefaultBattle")

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetNumber(0, 0)
    arg1:SetNumber(1, 0)
    arg1:SetNumber(3, 0)
    arg1:SetNumber(5, 0)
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
    if actor:IsEventFlag(13804813) == true and actor:GetNumber(0) == 1 and actor:GetNumber(1) == 1 and actor:GetNumber(3) == 1 then
        actor:SetTimer(1, 20)
        actor:SetNumber(1, 2)
    end
    if actor:IsEventFlag(13804813) == true and actor:IsFinishTimer(1) == true and actor:GetNumber(1) == 2 then
        probabilities[12] = 100
    end
    if actor:IsFinishTimer(2) == true and actor:GetNumber(0) == 1 and actor:GetNumber(3) == 0 then
        actor:SetNumber(1, 1)
        actor:SetNumber(3, 1)
    end
    if actor:GetHpRate(TARGET_SELF) <= 0.97 and actor:GetNumber(0) == 0 then
        probabilities[12] = 100
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 12258) and not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and actor:GetNumber(5) == 0 then
        actor:SetNumber(5, 1)
        probabilities[13] = 100
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 12256) then
        if actor:GetHpRate(TARGET_SELF) <= 0.95 and actor:GetNumber(0) == 1 and actor:IsEventFlag(13804813) == false then
            if not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 40 then
                probabilities[11] = 100
            elseif random <= 40 then
                probabilities[7] = 100
            else
                if InsideDir(actor, goals, 0, 60) and distance < 25 then
                    probabilities[10] = 70
                    probabilities[6] = 30
                end
                if InsideDir(actor, goals, -30, 30) then
                    probabilities[5] = 100
                end
                if InsideDir(actor, goals, 90, 140) then
                    probabilities[1] = 100
                end
                if InsideDir(actor, goals, -90, 140) then
                    probabilities[3] = 100
                end
                if InsideDir(actor, goals, -90, 180) then
                    probabilities[5] = 100
                end
                probabilities[2] = 60
                probabilities[6] = 30
                probabilities[7] = 10
            end
        elseif not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 40 then
            probabilities[11] = 100
        else
            if InsideDir(actor, goals, 0, 60) and distance < 25 then
                probabilities[10] = 70
                probabilities[6] = 30
            end
            if InsideDir(actor, goals, -30, 30) then
                probabilities[5] = 100
            end
            if InsideDir(actor, goals, 90, 140) then
                probabilities[1] = 100
            end
            if InsideDir(actor, goals, -90, 140) then
                probabilities[3] = 100
            end
            if InsideDir(actor, goals, -90, 180) then
                probabilities[5] = 100
            end
            probabilities[2] = 65
            probabilities[6] = 35
        end
    elseif actor:HasSpecialEffectId(TARGET_SELF, 12257) then
        if actor:IsEventFlag(13804813) == true then
            if not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 40 then
                probabilities[11] = 100
            else
                if InsideDir(actor, goals, 0, 60) and distance < 25 then
                    probabilities[10] = 70
                    probabilities[6] = 30
                end
                if InsideDir(actor, goals, -30, 30) then
                    probabilities[5] = 100
                end
                if InsideDir(actor, goals, 90, 140) then
                    probabilities[1] = 100
                end
                if InsideDir(actor, goals, -90, 140) then
                    probabilities[3] = 100
                end
                if InsideDir(actor, goals, -90, 180) then
                    probabilities[5] = 100
                end
                probabilities[2] = 65
                probabilities[6] = 35
            end
        elseif not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 40 then
            probabilities[11] = 100
        elseif random <= 40 then
            probabilities[7] = 100
        else
            if InsideDir(actor, goals, 0, 60) and distance < 25 then
                probabilities[10] = 70
                probabilities[6] = 30
            end
            if InsideDir(actor, goals, -30, 30) then
                probabilities[5] = 100
            end
            if InsideDir(actor, goals, 90, 140) then
                probabilities[1] = 100
            end
            if InsideDir(actor, goals, -90, 140) then
                probabilities[3] = 100
            end
            if InsideDir(actor, goals, -90, 180) then
                probabilities[5] = 100
            end
            probabilities[2] = 60
            probabilities[6] = 30
            probabilities[7] = 10
        end
    elseif actor:HasSpecialEffectId(TARGET_SELF, 12258) then
        if actor:IsEventFlag(13804813) == true then
            if not actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 40 then
                probabilities[11] = 100
            else
                if InsideDir(actor, goals, 0, 60) and distance < 25 then
                    probabilities[10] = 70
                    probabilities[6] = 30
                end
                if InsideDir(actor, goals, -30, 30) then
                    probabilities[5] = 100
                end
                if InsideDir(actor, goals, 90, 140) then
                    probabilities[1] = 100
                end
                if InsideDir(actor, goals, -90, 140) then
                    probabilities[3] = 100
                end
                if InsideDir(actor, goals, -90, 180) then
                    probabilities[5] = 100
                end
                probabilities[2] = 65
                probabilities[6] = 35
            end
        elseif random <= 40 then
            probabilities[7] = 100
        else
            if InsideDir(actor, goals, 0, 60) and distance < 25 then
                probabilities[10] = 70
                probabilities[6] = 30
            end
            if InsideDir(actor, goals, -30, 30) then
                probabilities[5] = 100
            end
            if InsideDir(actor, goals, 90, 140) then
                probabilities[1] = 100
            end
            if InsideDir(actor, goals, -90, 140) then
                probabilities[3] = 100
            end
            if InsideDir(actor, goals, -90, 180) then
                probabilities[5] = 100
            end
            probabilities[2] = 60
            probabilities[6] = 30
            probabilities[7] = 10
        end
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 60, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3001, 60, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3002, 60, probabilities[3], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3004, 60, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3005, 60, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3006, 60, probabilities[7], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3010, 60, probabilities[10], 1)
    acts[1] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act01)
    acts[2] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act02)
    acts[3] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act03)
    acts[5] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act06)
    acts[7] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act07)
    acts[10] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act10)
    acts[11] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act11)
    acts[12] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act12)
    acts[13] = REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_Act13)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, SkeletonKingDefaultBattle_ActAfter_AdjustSpace), f2_local0)
end

function SkeletonKingDefaultBattle_Act01(arg0, goals, _)
    local f3_local0 = 999
    local f3_local1 = 998
    local f3_local2 = 999
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 0
    local f3_local6 = 0
    Approach_Act_Flex(arg0, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local f3_local7 = 3000
    local f3_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f3_local9 = 5
    local f3_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f3_local7, TARGET_ENE_0, f3_local8, f3_local9, f3_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act02(arg0, goals, _)
    local f4_local0 = 999
    local f4_local1 = 998
    local f4_local2 = 999
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 0
    local f4_local6 = 0
    Approach_Act_Flex(arg0, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3001
    local f4_local7 = 3009
    local success_distance = 999
    local f4_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 5
    local front_decision_angle = 180
    if arg0:GetRandam_Int(1, 100) <= 20 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f4_local8, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, f4_local8, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act03(arg0, goals, _)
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

function SkeletonKingDefaultBattle_Act05(arg0, goals, _)
    local f6_local0 = 999
    local f6_local1 = 998
    local f6_local2 = 999
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 0
    local f6_local6 = 0
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3004
    local f6_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local9 = 5
    local f6_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f6_local7, TARGET_ENE_0, f6_local8, f6_local9, f6_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act06(arg0, goals, _)
    local f7_local0 = 999
    local f7_local1 = 998
    local f7_local2 = 999
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 0
    local f7_local6 = 0
    Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local f7_local7 = 3005
    local f7_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local9 = 5
    local f7_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f7_local7, TARGET_ENE_0, f7_local8, f7_local9, f7_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act07(arg0, goals, _)
    local f8_local0 = 3006
    local f8_local1 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local2 = 0
    local f8_local3 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f8_local0, TARGET_ENE_0, f8_local1, f8_local2, f8_local3)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act10(arg0, goals, _)
    local f9_local0 = 999
    local f9_local1 = 998
    local f9_local2 = 999
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 0
    local f9_local6 = 0
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local f9_local7 = 3010
    local f9_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local9 = 5
    local f9_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f9_local7, TARGET_ENE_0, f9_local8, f9_local9, f9_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act11(arg0, goals, _)
    local f10_local0 = 999
    local f10_local1 = 998
    local f10_local2 = 999
    local f10_local3 = 0
    local f10_local4 = 0
    local f10_local5 = 0
    local f10_local6 = 0
    Approach_Act_Flex(arg0, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local f10_local7 = 3011
    local f10_local8 = 9999 - arg0:GetMapHitRadius(TARGET_SELF)
    local f10_local9 = 5
    local f10_local10 = 180
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, f10_local7, TARGET_ENE_0, f10_local8, f10_local9, f10_local10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act12(actor, goals, _)
    actor:SetNumber(0, 1)
    actor:SetNumber(3, 0)
    actor:SetTimer(2, 15)
    local f11_local0 = 3003
    local f11_local1 = 9999 - actor:GetMapHitRadius(TARGET_SELF)
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, f11_local0, TARGET_ENE_0, f11_local1, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SkeletonKingDefaultBattle_Act13(arg0, goals, _)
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
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end
