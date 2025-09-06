RegisterTableGoal(GOAL_NPC_Descendant_Of_Catarina, "GOAL_NPC_Descendant_Of_Catarina")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Descendant_Of_Catarina, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_Rolling", 4.4)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.6)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f2_local1 = actor:GetHpRate(TARGET_SELF)
    local f2_local2 = actor:GetSp(TARGET_SELF)
    if actor:IsEventFlag(73100370) == false and distance >= 10 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_EVENT, 5, TARGET_SELF, false, -1)
    elseif actor:GetEventRequest(1) == 20 then
        probabilities[43] = 10
    elseif f2_local1 <= 0.5 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) then
        if distance >= 5 then
            probabilities[42] = 100
        else
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[21] = 20
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 40
            probabilities[41] = 40
            probabilities[42] = 25
        end
    elseif actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        probabilities[45] = 10
    elseif f2_local2 < 40 then
        if distance >= 5 then
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[40] = 10
            probabilities[41] = 0
        else
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[24] = 10
            probabilities[40] = 0
            probabilities[41] = 20
        end
    elseif distance >= 7 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[10] = 80
        probabilities[11] = 160
        probabilities[20] = 20
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 20
        probabilities[41] = 0
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[10] = 80
        probabilities[11] = 160
        probabilities[20] = 20
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 20
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 0
        probabilities[4] = 10
        probabilities[5] = 20
        probabilities[6] = 0
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 10
    elseif distance >= 1 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 10
        probabilities[6] = 10
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[20] = 0
        probabilities[21] = 10
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    else
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 10
        probabilities[6] = 10
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[20] = 0
        probabilities[21] = 10
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:IsFinishTimer(0) == false then
        probabilities[10] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 103563000) then
        probabilities[11] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
        probabilities[5] = probabilities[5] + 20
    end
    if f2_local2 <= 40 then
        probabilities[5] = 0
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == false then
        probabilities[21] = 0
    end
    if SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false and SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false and SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false and SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, 1) == false then
        probabilities[41] = 0
    end
    if SpaceCheck(actor, goals, -90, 1) == false and SpaceCheck(actor, goals, 90, 1) == false then
        probabilities[40] = 0
    end
    if f2_local2 < 20 then
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act06)
    acts[10] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act10)
    acts[11] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act11)
    acts[19] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_Act47)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Descendant_Of_Catarina_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Descendant_Of_Catarina_Act19(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local f3_local1 = 2.4
    if actor:IsBothHandMode(TARGET_SELF) then
        f3_local1 = 2.6
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f3_local2 = f3_local1
    local f3_local3 = f3_local1 + 0
    local f3_local4 = f3_local1 + 2
    local f3_local5 = 100
    local f3_local6 = 1.8
    local f3_local7 = 2
    local distance = f3_local2 + 3
    if f3_local0 < 50 then
        local f3_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f3_local2, f3_local3, f3_local4, f3_local5, f3_local8, f3_local6, f3_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, f3_local1, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, distance, TARGET_ENE_0, false, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act01(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 33
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 + 34
            end
            if random0 <= f4_local1 then
                success_distance = 2.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 33
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 - 33
            end
            if random0 <= f4_local1 then
                success_distance = 2.4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 2
    local f4_local3 = success_distance + 4
    local f4_local4 = 50
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 20 then
        local f4_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if random1 <= 50 and f4_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f4_local0 >= 80 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f4_local0 >= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f5_local1 = 33
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local1 = f5_local1 + 34
            end
            if random0 <= f5_local1 then
                success_distance = 2.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f5_local1 = 33
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local1 = f5_local1 - 33
            end
            if random0 <= f5_local1 then
                success_distance = 2.4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f5_local1 = success_distance
    local f5_local2 = success_distance + 2
    local f5_local3 = success_distance + 4
    local f5_local4 = 50
    local f5_local5 = 1.8
    local f5_local6 = 2
    if f5_local0 < 20 then
        local f5_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f5_local1, f5_local2, f5_local3, f5_local4, f5_local7, f5_local5, f5_local6)
    if random1 <= 50 and f5_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f5_local0 >= 60 and random0 > 67 then
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        elseif random1 <= 75 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random1 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 2.2
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 2
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1 + 2
    local f6_local4 = f6_local1 + 4
    local f6_local5 = 50
    local f6_local6 = 1.8
    local f6_local7 = 2
    if f6_local0 < 20 then
        local f6_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    if random <= 50 and f6_local8 > 0 and f6_local1 <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 5
    if actor:IsBothHandMode(TARGET_SELF) then
        f7_local1 = 5
    end
    local f7_local2 = f7_local1
    local f7_local3 = f7_local1 + 2
    local f7_local4 = f7_local1 + 4
    local f7_local5 = 50
    local f7_local6 = 1.8
    local f7_local7 = 2
    if f7_local0 < 20 then
        local f7_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f7_local2, f7_local3, f7_local4, f7_local5, f7_local8, f7_local6, f7_local7)
    if random <= 50 and f7_local8 > 0 and f7_local1 <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 4
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local1 = success_distance
    local f8_local2 = success_distance + 2
    local f8_local3 = success_distance + 4
    local f8_local4 = 50
    local f8_local5 = 1.8
    local f8_local6 = 2
    if f8_local0 < 20 then
        local f8_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f8_local1, f8_local2, f8_local3, f8_local4, f8_local7, f8_local5, f8_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2, TARGET_ENE_0, success_distance, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act06(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    local f9_local1 = 2.4
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f9_local2 = f9_local1
    local f9_local3 = f9_local1 + 2
    local f9_local4 = f9_local1 + 4
    local f9_local5 = 50
    local f9_local6 = 1.8
    local f9_local7 = 2
    if f9_local0 < 20 then
        local f9_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f9_local2, f9_local3, f9_local4, f9_local5, f9_local8, f9_local6, f9_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act10(actor, goals, _)
    actor:ChangeEquipMagic(0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    local f10_local1 = 14
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    elseif actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    else
    end
    local f10_local2 = f10_local1
    local f10_local3 = f10_local1 + 2
    local f10_local4 = f10_local1 + 4
    local f10_local5 = 50
    local f10_local6 = 1.8
    local f10_local7 = 2
    if f10_local0 < 20 then
        local f10_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f10_local2, f10_local3, f10_local4, f10_local5, f10_local8, f10_local6, f10_local7)
    local f10_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f10_local9 = f10_local9:TimingSetTimer(0, actor:GetRandam_Int(8, 12), UPDATE_SUCCESS)
    f10_local9:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act11(arg0, goals, _)
    arg0:ChangeEquipMagic(1)
    if arg0:IsBothHandMode(TARGET_SELF) then
        if arg0:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        end
    elseif arg0:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    else
    end
    local f11_local0 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f11_local0:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    local f12_local1 = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f12_local2 = 33
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f12_local2 = f12_local2 + 34
            end
            if random <= f12_local2 then
                f12_local1 = 4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f12_local2 = 33
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f12_local2 = f12_local2 - 33
            end
            if random <= f12_local2 then
                f12_local1 = 3.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f12_local2 = f12_local1
    if f12_local0 < 80 then
        local f12_local3 = -1
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f12_local2, TARGET_SELF, f12_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f12_local2, TARGET_SELF, f12_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f13_local0 > 0 then
        local f13_local1 = 3.6
        local f13_local2 = 2.6
        local f13_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 4
            f13_local2 = 2.2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, f13_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) >= 5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f14_local0 > 0 then
        local f14_local1 = 5
        local f14_local2 = 5
        local f14_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local1 = 5
            f14_local2 = 5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f14_local1, f14_local2, f14_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random1 <= 80 and f15_local0 > 0 then
        local f15_local1 = 5 - 3
        local f15_local2 = 5 - 3
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f15_local1 = 5 - 3
            f15_local2 = 5 - 3
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f15_local1, f15_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random1 <= 80 and f16_local0 > 0 then
        local f16_local1 = 5 - 5
        local f16_local2 = 5 - 5
        local f16_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f16_local1 = 5 - 5
            f16_local2 = 5 - 5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f16_local1, f16_local2, f16_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    arg0:SetStringIndexedNumber("item_Knife", arg0:GetStringIndexedNumber("item_Knife") - 1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act40(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f18_local0 = actor:GetSp(TARGET_SELF)
    local f18_local1 = 40
    local f18_local2 = 0
    local f18_local3 = 1.8
    local f18_local4 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f18_local1 <= f18_local0 and random <= 0 then
            f18_local4 = NPC_ATK_L1Hold
        end
    elseif f18_local1 <= f18_local0 and random <= 100 then
        f18_local4 = NPC_ATK_L1Hold
    end
    local f18_local5 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f18_local5 = 0
            else
                f18_local5 = 1
            end
        else
            f18_local5 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f18_local5 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    if distance < f18_local2 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f18_local3, TARGET_ENE_0, f18_local5, actor:GetRandam_Int(75, 90), false, true, f18_local4)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f18_local3, TARGET_ENE_0, f18_local5, actor:GetRandam_Int(75, 90), true, true, f18_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f19_local0 = actor:GetSp(TARGET_SELF)
    local f19_local1 = 40
    local f19_local2 = 0
    local f19_local3 = 1.8
    local distance1 = 5
    local action = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f19_local1 <= f19_local0 and random <= 0 then
            action = NPC_ATK_L1Hold
        end
    elseif f19_local1 <= f19_local0 and random <= 100 then
        action = NPC_ATK_L1Hold
    end
    if distance0 < f19_local2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f19_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, false, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f19_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, true, action)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Descendant_Of_Catarina_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f29_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 4 and random <= 33 and f29_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_Descendant_Of_Catarina_Act05(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance < 4 and random <= 33 and f29_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_Descendant_Of_Catarina_Act24(actor, goals)
                return true
            end
        elseif actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
            if distance < 2 and random <= 33 and f29_local0 >= 20 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
                return true
            end
        elseif distance < 2 and random <= 33 and f29_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_Descendant_Of_Catarina_Act24(actor, goals)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_FindAttack) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance < 2 and random <= 17 and f29_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_Descendant_Of_Catarina_Act21(actor, goals)
                return true
            end
        elseif actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
            if distance < 2 and random <= 17 and f29_local0 >= 20 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
                return true
            end
        elseif distance < 2 and random <= 17 and f29_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_Descendant_Of_Catarina_Act21(actor, goals)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_Shoot) and random <= 33 and f29_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_Descendant_Of_Catarina_Act23(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_UseItem) then
        if distance < 6 then
            if random <= 100 and f29_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_Descendant_Of_Catarina_Act05(actor, goals)
            end
        elseif random <= 100 and f29_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_Descendant_Of_Catarina_Act20(actor, goals)
        end
        return true
    else
        return false
    end
end
