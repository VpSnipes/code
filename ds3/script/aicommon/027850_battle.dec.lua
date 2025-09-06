RegisterTableGoal(GOAL_NPC_SpecialB_Claw, "GOAL_NPC_SpecialB_Claw")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_SpecialB_Claw, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    if actor:GetNpcThinkParamID() == 27820 then
        actor:SetStringIndexedNumber("NPC_PointFrontWall", 3302805)
        goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
    elseif actor:GetNpcThinkParamID() == 27821 then
        actor:SetStringIndexedNumber("NPC_PointFrontWall", 3702852)
        goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
    elseif actor:GetNpcThinkParamID() == 27822 then
        actor:SetStringIndexedNumber("NPC_PointFrontWall", 4102805)
        goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
    end
    if actor:GetNpcThinkParamID() == 27890 or actor:GetNpcThinkParamID() == 27891 then
        goals:AddSubGoal(GOAL_NPC_BlackGhost_Battle, 2)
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
    actor:GetHpRate(TARGET_SELF)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    actor:GetNumber(0)
    if f2_local1 < 40 then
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
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 0
        probabilities[20] = 20
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 40
        probabilities[40] = 20
        probabilities[41] = 0
        probabilities[46] = 140
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 10
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 30
        probabilities[40] = 20
        probabilities[41] = 0
        probabilities[46] = 160
    elseif distance >= 3 then
        probabilities[1] = 20
        probabilities[2] = 40
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 10
        probabilities[40] = 0
        probabilities[41] = 10
        probabilities[46] = 220
    elseif distance >= 1 then
        probabilities[1] = 40
        probabilities[2] = 20
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 20
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 10
        probabilities[46] = 0
    else
        probabilities[1] = 40
        probabilities[2] = 20
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 20
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 10
        probabilities[46] = 0
    end
    if not not actor:HasSpecialEffectId(TARGET_ENE_0, 3110) or actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:IsFinishTimer(0) == false then
        probabilities[46] = 0
    end
    if distance <= 3 and actor:IsBothHandMode(TARGET_SELF) then
        probabilities[23] = probabilities[23] + 20
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
    else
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
    if f2_local1 < 20 then
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act05)
    acts[20] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act47)
    acts[48] = REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_Act48)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_SpecialB_Claw_ActAfter_AdjustSpace), f2_local0)
end

function NPC_SpecialB_Claw_Act01(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        if actor:GetRandam_Int(1, 100) <= 50 then
        end
    else
        if actor:GetRandam_Int(1, 100) <= 20 then
        elseif random0 <= 70 then
        end
        if actor:GetRandam_Int(1, 100) <= 20 then
        elseif random0 <= 70 then
        end
        if actor:GetRandam_Int(1, 100) <= 20 then
        elseif random0 <= 70 then
        end
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    local random2 = nil
    local action = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 80
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 + 25
            end
            if random0 <= f3_local1 then
                success_distance = 1.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
                if actor:GetRandam_Int(1, 100) <= 20 then
                elseif random0 <= 70 then
                end
                if actor:GetRandam_Int(1, 100) <= 20 then
                elseif random0 <= 70 then
                end
                random2 = actor:GetRandam_Int(1, 100)
                if random2 <= 20 then
                    action = NPC_ATK_R2
                elseif random0 <= 70 then
                    action = NPC_ATK_L1
                end
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 20
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 - 25
            end
            if random0 <= f3_local1 then
                success_distance = 1.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
                random2 = actor:GetRandam_Int(1, 100)
                if random2 <= 50 then
                    action = NPC_ATK_R2
                end
            end
        end
    end
    local f3_local1 = success_distance
    local f3_local2 = success_distance + 0
    local f3_local3 = success_distance + 2
    local f3_local4 = 100
    local f3_local5 = 1.8
    local f3_local6 = 2
    if f3_local0 < 60 then
        local f3_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f3_local1, f3_local2, f3_local3, f3_local4, f3_local7, f3_local5, f3_local6)
    if random1 <= 50 and f3_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f3_local0 >= 70 and random2 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, REG12, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, REG13, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, action, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    elseif f3_local0 >= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, REG12, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, REG13, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, action, TARGET_ENE_0, 999, 0, 0)
    elseif f3_local0 >= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, REG12, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, REG13, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, REG12, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 80
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 + 25
            end
            if random0 <= f4_local1 then
                success_distance = 2.4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 20
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 - 25
            end
            if random0 <= f4_local1 then
                success_distance = 2.4
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 0
    local f4_local3 = success_distance + 2
    local f4_local4 = 100
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 60 then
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
    if f4_local0 >= 60 and random0 > 67 then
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

function NPC_SpecialB_Claw_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    local f5_local1 = 2
    if actor:IsBothHandMode(TARGET_SELF) then
        f5_local1 = 2
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f5_local2 = f5_local1
    local f5_local3 = f5_local1 + 0
    local f5_local4 = f5_local1 + 2
    local f5_local5 = 100
    local f5_local6 = 1.8
    local f5_local7 = 2
    if f5_local0 < 50 then
        local f5_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f5_local2, f5_local3, f5_local4, f5_local5, f5_local8, f5_local6, f5_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 3.8
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 3.8
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1 + 0
    local f6_local4 = f6_local1 + 2
    local f6_local5 = 100
    local f6_local6 = 1.8
    local f6_local7 = 2
    if f6_local0 < 60 then
        local f6_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act05(actor, goals, _)
    local distance0 = 3
    local distance1 = KManikinClaws_BOTH_ArtR2_DIST_MAX
    local random = actor:GetRandam_Int(1, 100)
    local distance2 = actor:GetDist(TARGET_ENE_0)
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 50 then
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
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local1 = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f8_local2 = 80
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f8_local2 = f8_local2 + 25
            end
            if random <= f8_local2 then
                f8_local1 = 1.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f8_local2 = 20
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f8_local2 = f8_local2 - 25
            end
            if random <= f8_local2 then
                f8_local1 = 1.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f8_local2 = f8_local1
    if f8_local0 < 60 then
        local f8_local3 = -1
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f8_local2, TARGET_SELF, f8_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f8_local2, TARGET_SELF, f8_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f9_local0 > 60 then
        local f9_local1 = 1.6
        local f9_local2 = 0.6
        local f9_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f9_local1 = 1.6
            f9_local2 = 0.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f9_local1, f9_local2, f9_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act22(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    local success_distance = nil
    if not actor:IsBothHandMode(TARGET_SELF) then
        if random1 <= 50 then
            success_distance = 7.2 - "Dist_Rolling"
        else
            success_distance = 5.2 - "Dist_Rolling"
        end
    elseif random1 <= 33 then
        success_distance = 7.2 - "Dist_Rolling"
    elseif random1 <= 67 then
        success_distance = 5.2 - "Dist_Rolling"
    else
        success_distance = 7.2 - "Dist_Rolling"
    end
    if distance >= 5 and SpaceCheck(actor, goals, 0, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
    else
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        end
    elseif random1 <= 33 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    elseif random1 <= 67 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if not actor:IsBothHandMode(TARGET_SELF) then
                if random0 <= 50 then
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                end
            elseif random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.1, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), false, true, 0)
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.5, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), false, true, NPC_ATK_L2Hold)
            else
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.1, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), false, true, 0)
                goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.5, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), false, true, NPC_ATK_L2Hold)
            end
        elseif not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.5, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), false, true, NPC_ATK_L2Hold)
        end
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if not actor:IsBothHandMode(TARGET_SELF) then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.5, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), false, true, NPC_ATK_L2Hold)
        end
    end
    if random1 <= 100 and f11_local0 > 60 then
        local f11_local1 = 7.2 - 2
        local f11_local2 = 5.2 - 2
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 7.2 - 2
            f11_local2 = 5.2 - 2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act24(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    local success_distance = nil
    if not actor:IsBothHandMode(TARGET_SELF) then
        if fate3 <= 50 then
            success_distance = 7.2 - "Dist_Rolling"
        else
            success_distance = 5.2 - "Dist_Rolling"
        end
    elseif fate3 <= 33 then
        success_distance = 7.2 - "Dist_Rolling"
    elseif fate3 <= 67 then
        success_distance = 5.2 - "Dist_Rolling"
    else
        success_distance = 7.2 - "Dist_Rolling"
    end
    if distance <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, success_distance, 0, 0)
    else
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        if fate3 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        end
    elseif fate3 <= 33 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    elseif fate3 <= 67 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act25(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:ChangeEquipItem(2)
    actor:SetStringIndexedNumber("Firebomb", actor:GetStringIndexedNumber("Firebomb") - 1)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    if random <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act40(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    local f14_local1 = 40
    local f14_local2 = 40
    local f14_local3 = 5
    local f14_local4 = 1.8
    local f14_local5 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f14_local2 <= f14_local0 and random <= 50 then
            f14_local5 = NPC_ATK_L2Hold
        end
    elseif actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and f14_local1 <= f14_local0 and random <= 100 then
        f14_local5 = NPC_ATK_L1Hold
    end
    local f14_local6 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f14_local6 = 0
            else
                f14_local6 = 1
            end
        else
            f14_local6 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f14_local6 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    if distance < f14_local3 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f14_local4, TARGET_ENE_0, f14_local6, actor:GetRandam_Int(75, 90), false, true, f14_local5)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f14_local4, TARGET_ENE_0, f14_local6, actor:GetRandam_Int(75, 90), true, true, f14_local5)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    local f15_local1 = 40
    local f15_local2 = 40
    local f15_local3 = 5
    local f15_local4 = 1.8
    local distance1 = 5
    local action = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f15_local2 <= f15_local0 and random <= 50 then
            action = NPC_ATK_L2Hold
        end
    elseif actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and f15_local1 <= f15_local0 and random <= 100 then
        action = NPC_ATK_L1Hold
    end
    if distance0 < f15_local3 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f15_local4, TARGET_ENE_0, distance1, TARGET_ENE_0, false, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f15_local4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, action)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act46(actor, goals, _)
    actor:ChangeEquipMagic(0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    if not not actor:IsBothHandMode(TARGET_SELF) or actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f20_local0 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, 999, 0, 0)
    f20_local0 = f20_local0:TimingSetTimer(0, actor:GetRandam_Int(10, 20), UPDATE_SUCCESS)
    f20_local0:SetLifeEndSuccess(true)
    goals:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_Act48(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SpecialB_Claw_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f26_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Damaged) and f26_local0 >= 20 then
        if actor:IsBothHandMode(TARGET_SELF) then
            if random <= 50 then
                goals:ClearSubGoal()
                NPC_SpecialB_Claw_Act23(actor, goals)
                return true
            end
        elseif random <= 50 then
            goals:ClearSubGoal()
            NPC_SpecialB_Claw_Act23(actor, goals)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_FindAttack) and distance < 1.4 and f26_local0 >= 40 then
        if actor:IsBothHandMode(TARGET_SELF) then
            if random <= 50 then
                goals:ClearSubGoal()
                NPC_SpecialB_Claw_Act23(actor, goals)
                return true
            elseif distance < 1 and random <= 90 then
                goals:ClearSubGoal()
                NPC_SpecialB_Claw_Act24(actor, goals)
                return true
            end
        elseif random <= 50 then
            goals:ClearSubGoal()
            NPC_SpecialB_Claw_Act23(actor, goals)
            return true
        elseif distance < 1 and random <= 90 then
            goals:ClearSubGoal()
            NPC_SpecialB_Claw_Act24(actor, goals)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_Shoot) and random <= 33 and f26_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_SpecialB_Claw_Act23(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_GuardBreak) then
        if distance <= 5 and random <= 50 and f26_local0 >= 20 then
            goals:ClearSubGoal()
            NPC_SpecialB_Claw_Act04(actor, goals)
            return true
        elseif random <= 100 and f26_local0 >= 40 then
            goals:ClearSubGoal()
            NPC_SpecialB_Claw_Act20(actor, goals)
            return true
        else
            return true
        end
    else
        return false
    end
end
