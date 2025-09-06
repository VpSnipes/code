RegisterTableGoal(GOAL_NPC_Anri, "GOAL_NPC_Anri")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Anri, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    if actor:GetNpcThinkParamID() == 26020 then
        actor:SetStringIndexedNumber("NPC_PointFrontWall", 3702852)
        goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
    elseif actor:GetNpcThinkParamID() == 26021 then
        actor:SetStringIndexedNumber("NPC_PointFrontWall", 3502805)
        goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
    end
    actor:SetStringIndexedNumber("Adjust", 0)
    if actor:GetNpcThinkParamID() == 26008 and actor:GetEventRequest(3) == 100 then
        actor:SetStringIndexedNumber("Adjust", 1)
    elseif actor:GetNpcThinkParamID() == 26005 or actor:GetNpcThinkParamID() == 26009 then
        actor:SetStringIndexedNumber("Adjust", 1)
    end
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
    if actor:GetEventRequest(1) == 20 then
        probabilities[43] = 10
    elseif actor:GetNpcThinkParamID() == 26008 and actor:GetNumber(0) <= 1 then
        probabilities[48] = 100
    elseif f2_local1 <= 0.5 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) and actor:GetNpcThinkParamID() ~= 26005 and actor:GetNpcThinkParamID() ~= 26009 then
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
    elseif f2_local2 <= 0 and distance <= 2 then
        probabilities[40] = 20
        probabilities[41] = 60
    elseif f2_local2 <= 50 and distance <= 2 then
        probabilities[24] = 20
        probabilities[40] = 20
        probabilities[41] = 60
    elseif f2_local2 <= 50 then
        probabilities[40] = 100
        probabilities[41] = 0
    elseif distance >= 4.5 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 10
        probabilities[6] = 0
        probabilities[15] = 0
        probabilities[20] = 50
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 50
        probabilities[2] = 30
        probabilities[3] = 30
        probabilities[6] = 20
        probabilities[15] = 0
        probabilities[20] = 20
        probabilities[21] = 0
        probabilities[22] = 20
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 20
        probabilities[41] = 10
    elseif distance >= 1 then
        probabilities[1] = 50
        probabilities[2] = 30
        probabilities[3] = 10
        probabilities[6] = 30
        probabilities[15] = 0
        probabilities[20] = 10
        probabilities[21] = 10
        probabilities[22] = 10
        probabilities[23] = 10
        probabilities[24] = 0
        probabilities[40] = 20
        probabilities[41] = 10
    else
        probabilities[1] = 50
        probabilities[2] = 40
        probabilities[3] = 20
        probabilities[6] = 20
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[40] = 15
        probabilities[41] = 10
    end
    if not not actor:HasSpecialEffectId(TARGET_SELF, 5111) or actor:HasSpecialEffectId(TARGET_SELF, 2110) then
        probabilities[25] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
        probabilities[3] = probabilities[3] + 25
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
    acts[1] = REGIST_FUNC(actor, goals, NPC_Anri_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Anri_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Anri_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Anri_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Anri_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Anri_Act06)
    acts[10] = REGIST_FUNC(actor, goals, NPC_Anri_Act10)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Anri_Act15)
    acts[19] = REGIST_FUNC(actor, goals, NPC_Anri_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Anri_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Anri_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Anri_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Anri_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Anri_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Anri_Act25)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Anri_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Anri_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Anri_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Anri_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Anri_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Anri_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Anri_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Anri_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Anri_Act47)
    acts[48] = REGIST_FUNC(actor, goals, NPC_Anri_Act48)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Anri_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Anri_Act19(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local f3_local1 = 2.2 - actor:GetStringIndexedNumber("Adjust")
    if actor:IsBothHandMode(TARGET_SELF) then
        f3_local1 = 2.4 - actor:GetStringIndexedNumber("Adjust")
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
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
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), false, true, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act01(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local0 = f4_local0 + 30
            end
            if random0 <= f4_local0 then
                Odds_Guard = 0
                success_distance = 2.4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) and random0 <= 30 then
            local f4_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local0 = f4_local0 - 10
            end
            if random0 <= f4_local0 then
                Odds_Guard = 100
                success_distance = 2.2
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f4_local0 = success_distance
    local f4_local1 = success_distance + 1
    local f4_local2 = success_distance + 1
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 1.8
    local f4_local6 = 2
    local f4_local7 = actor:GetSp(TARGET_SELF)
    local f4_local8 = 1
    if not not actor:HasSpecialEffectId(TARGET_SELF, 5111) or actor:HasSpecialEffectId(TARGET_SELF, 2110) then
        f4_local8 = 0
    end
    if f4_local7 > 50 and not actor:IsBothHandMode(TARGET_SELF) then
        f4_local4 = 100
    end
    if success_distance < distance then
        NPC_Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    end
    if random1 <= 50 and f4_local7 > 50 and success_distance <= distance and not actor:IsBothHandMode(TARGET_SELF) then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f4_local7 > 44 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        if f4_local8 == 1 and random2 <= 60 then
            actor:ChangeEquipItem(2)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
        end
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f4_local7 > 22 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        if f4_local8 == 1 and random2 <= 60 then
            actor:ChangeEquipItem(2)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
        end
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f5_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local0 = f5_local0 + 30
            end
            if random0 <= f5_local0 then
                Odds_Guard = 100
                success_distance = 2.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) and random0 <= 30 then
            local f5_local0 = 30
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f5_local0 = f5_local0 - 10
            end
            if random0 <= f5_local0 then
                Odds_Guard = 100
                success_distance = 2.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f5_local0 = success_distance
    local f5_local1 = success_distance + 1
    local f5_local2 = success_distance + 1
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 1.8
    local f5_local6 = 2
    local f5_local7 = actor:GetSp(TARGET_SELF)
    local f5_local8 = 1
    if not not actor:HasSpecialEffectId(TARGET_SELF, 5111) or actor:HasSpecialEffectId(TARGET_SELF, 2110) then
        f5_local8 = 0
    end
    if f5_local7 > 50 and not actor:IsBothHandMode(TARGET_SELF) then
        f5_local4 = 100
    end
    if success_distance < distance then
        NPC_Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    end
    if random1 <= 50 and f5_local7 > 50 and success_distance <= distance and not actor:IsBothHandMode(TARGET_SELF) then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f5_local7 > 38 and random0 > 60 then
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            if f5_local8 == 1 and random2 <= 60 and actor:IsBothHandMode(TARGET_SELF) then
                actor:ChangeEquipItem(2)
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
            end
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        elseif random1 <= 75 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            if f5_local8 == 1 and random2 <= 60 and actor:IsBothHandMode(TARGET_SELF) then
                actor:ChangeEquipItem(2)
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
            end
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
            if f5_local8 == 1 and random2 <= 60 and actor:IsBothHandMode(TARGET_SELF) then
                actor:ChangeEquipItem(2)
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
            end
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random1 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act03(actor, goals, _)
    local distance0 = 2.6 - actor:GetStringIndexedNumber("Adjust")
    local distance1 = 4.4 - actor:GetStringIndexedNumber("Adjust")
    local random = actor:GetRandam_Int(1, 100)
    local distance2 = actor:GetDist(TARGET_ENE_0)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsTargetGuard(TARGET_ENE_0) and random <= 90 then
        if distance0 < distance2 then
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance0, TARGET_SELF, false, NPC_ATK_L2Hold)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpHold_L2Hold, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random <= 50 then
        if distance0 < distance2 then
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance0, TARGET_SELF, false, NPC_ATK_L2Hold)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpHold_L2Hold, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif distance1 < distance2 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance1, TARGET_SELF, false, NPC_ATK_L2Hold)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpHold_L2Hold, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act06(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    local distance1 = 2.6 - actor:GetStringIndexedNumber("Adjust")
    local distance2 = 4.4 - actor:GetStringIndexedNumber("Adjust")
    local random1 = actor:GetRandam_Float(1.5, 4.5)
    local random2 = actor:GetRandam_Float(3, 4.5)
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L2Hold)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L2Hold)
    end
    if actor:IsTargetGuard(TARGET_ENE_0) and random0 <= 90 then
        if distance1 < distance0 then
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance1, TARGET_SELF, false, NPC_ATK_L2Hold)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, NPC_L2Hold_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random0 <= 60 then
        if distance1 < distance0 then
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, random2, TARGET_ENE_0, distance1, TARGET_SELF, false, NPC_ATK_L2Hold)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, NPC_L2Hold_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif distance2 < distance0 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, random2, TARGET_ENE_0, distance2, TARGET_SELF, false, NPC_ATK_L2Hold)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act15(arg0, goals, _)
    local f8_local0 = 2.2
    local f8_local1 = 2.2 + 2
    local f8_local2 = 2.2 + 2
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 1.8
    local f8_local6 = 2
    NPC_Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act20(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f9_local0 = 3 + 1 - actor:GetStringIndexedNumber("Adjust")
    local f9_local1 = 2.4 + 1 - actor:GetStringIndexedNumber("Adjust")
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f9_local0 = 4
        f9_local1 = 4.4
    end
    if actor:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local0, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local1, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f10_local0 > 0 then
        local f10_local1 = 3 - actor:GetStringIndexedNumber("Adjust")
        local f10_local2 = 2.4 - actor:GetStringIndexedNumber("Adjust")
        local f10_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f10_local1 = 4 - actor:GetStringIndexedNumber("Adjust")
            f10_local2 = 4.4 - actor:GetStringIndexedNumber("Adjust")
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f10_local1, f10_local2, f10_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) >= 5 and SpaceCheck(actor, goals, 0, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random1 <= 80 and f11_local0 > 0 then
        local f11_local1 = 1.2 - actor:GetStringIndexedNumber("Adjust")
        local f11_local2 = 1.4 - actor:GetStringIndexedNumber("Adjust")
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 1.2 - actor:GetStringIndexedNumber("Adjust")
            f11_local2 = 1.4 - actor:GetStringIndexedNumber("Adjust")
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f12_local0 > 0 then
        local f12_local1 = 1.2 - actor:GetStringIndexedNumber("Adjust")
        local f12_local2 = 1.4 - actor:GetStringIndexedNumber("Adjust")
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 1.2 - actor:GetStringIndexedNumber("Adjust")
            f12_local2 = 1.4 - actor:GetStringIndexedNumber("Adjust")
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f13_local0 > 0 then
        local f13_local1 = 1.2 - actor:GetStringIndexedNumber("Adjust")
        local f13_local2 = 1.4 - actor:GetStringIndexedNumber("Adjust")
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 1.2 - actor:GetStringIndexedNumber("Adjust")
            f13_local2 = 1.4 - actor:GetStringIndexedNumber("Adjust")
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act40(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    local f15_local1 = 30
    local f15_local2 = 40
    local random1 = actor:GetRandam_Float(2.5, 3.1)
    if actor:IsBothHandMode(TARGET_SELF) and random0 <= 90 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f15_local3 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f15_local2 <= f15_local0 and random0 <= 90 then
            f15_local3 = NPC_ATK_L1Hold
        end
    elseif f15_local1 <= f15_local0 and random0 <= 100 then
        f15_local3 = NPC_ATK_L1Hold
    end
    local f15_local4 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f15_local4 = 0
            else
                f15_local4 = 1
            end
        else
            f15_local4 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f15_local4 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, f15_local4, actor:GetRandam_Int(75, 90), true, true, f15_local3)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = 30
    local f16_local2 = 2
    local f16_local3 = 1.8
    local distance1 = 4
    if actor:IsBothHandMode(TARGET_SELF) and random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local action = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f16_local1 <= f16_local0 and random <= 90 then
            action = NPC_ATK_L1Hold
        end
    elseif f16_local1 <= f16_local0 and random <= 100 then
        action = NPC_ATK_L1Hold
    end
    if distance0 < f16_local2 and f16_local0 <= 30 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f16_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, false, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f16_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, true, action)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_Act48(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 20, TARGET_SELF, true, 0)
    arg0:SetNumber(0, arg0:GetNumber(0) + 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Anri_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f27_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 4 and random <= 50 then
        goals:ClearSubGoal()
        local f27_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f27_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_ParryTiming) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance < 2 and random <= 25 and f27_local0 >= 20 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.1, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
                return true
            end
        elseif distance < 2 and random <= 25 and f27_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_Anri_Act23(actor, goals)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_SuccessParry) then
        goals:ClearSubGoal()
        local f27_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f27_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance < 2 and random <= 25 and f27_local0 >= 20 then
                goals:ClearSubGoal()
                NPC_Anri_Act24(actor, goals)
                return true
            end
        elseif distance < 2 and random <= 25 and f27_local0 >= 20 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_FindAttack) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance < 4 and random <= 50 and f27_local0 >= 12 then
                goals:ClearSubGoal()
                NPC_Anri_Act21(actor, goals)
                return true
            end
        elseif distance < 4 and random <= 50 and f27_local0 >= 12 then
            goals:ClearSubGoal()
            NPC_Anri_Act21(actor, goals)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_UseItem) then
        if distance < 4 then
            if random <= 100 and f27_local0 >= 20 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
            end
        elseif random <= 100 and f27_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_Anri_Act20(actor, goals)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and random <= 33 and f27_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_Anri_Act23(actor, goals)
        return true
    else
        return false
    end
end
