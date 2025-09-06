RegisterTableGoal(GOAL_NPC_SnakeShaman_Minion1, "GOAL_NPC_SnakeShaman_Minion1")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_SnakeShaman_Minion1, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    goals:AddSubGoal(GOAL_NPC_BlackGhost_Battle, 2)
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
    local f2_local3 = actor:GetMp(TARGET_SELF)
    actor:GetNumber(0)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 130201500)
    if actor:IsBothHandMode(TARGET_SELF) then
        Madmode = 1
    else
        Madmode = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 130201500) and not actor:IsBothHandMode(TARGET_SELF) then
        probabilities[48] = 100
    elseif f2_local1 <= 0.7 and not actor:IsBothHandMode(TARGET_SELF) and f2_local2 > 20 and distance >= 3 then
        probabilities[6] = 100
    elseif f2_local3 <= 50 then
        if distance <= 5 then
            probabilities[2] = 10
            probabilities[21] = 20
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 30
            probabilities[41] = 40
            probabilities[43] = 1
        else
            probabilities[43] = 100
        end
    elseif f2_local2 < 10 then
        if distance >= 5 then
            probabilities[1] = 10
            probabilities[2] = 1
            probabilities[22] = 20
            probabilities[40] = 20
        else
            probabilities[1] = 10
            probabilities[2] = 1
            probabilities[22] = 20
            probabilities[40] = 20
        end
    elseif distance >= 5 then
        probabilities[1] = 30
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 30
        probabilities[5] = 0
        probabilities[20] = 30 * Madmode
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 30
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 10
        probabilities[23] = 10
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 40
        probabilities[41] = 0
    elseif distance >= 1 then
        probabilities[1] = 40
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 20
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    else
        probabilities[1] = 30
        probabilities[2] = 20
        probabilities[3] = 20
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 20
        probabilities[22] = 10
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
        probabilities[2] = probabilities[2] + 10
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
    acts[1] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act06)
    acts[19] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act47)
    acts[48] = REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_Act48)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_SnakeShaman_Minion1_ActAfter_AdjustSpace), f2_local0)
end

function NPC_SnakeShaman_Minion1_Act19(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local f3_local1 = 3.4
    if actor:IsBothHandMode(TARGET_SELF) then
        f3_local1 = 2.8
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
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act01(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 3.4
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.8
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 0
    local f4_local3 = 999
    local f4_local4 = 0
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 40 then
        local f4_local7 = 0
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        f4_local2 = success_distance
        f4_local3 = success_distance
        f4_local4 = 100
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if random <= 50 and f4_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f4_local0 >= 100 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f4_local0 >= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 3.8
    if actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 4
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f5_local1 = success_distance
    local f5_local2 = success_distance + 0
    local f5_local3 = 999
    local f5_local4 = 0
    local f5_local5 = 1.8
    local f5_local6 = 2
    if f5_local0 < 40 then
        local f5_local7 = 0
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        f5_local2 = success_distance
        f5_local3 = success_distance
        f5_local4 = 100
    end
    NPC_Approach_Act_Flex(actor, goals, f5_local1, f5_local2, f5_local3, f5_local4, f5_local7, f5_local5, f5_local6)
    if random1 <= 50 and f5_local7 > 0 and success_distance <= distance then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.3, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
        end
    end
    if f5_local0 >= 80 and random0 > 67 then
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

function NPC_SnakeShaman_Minion1_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 1.4
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 1.4
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1 + 0
    local f6_local4 = 999
    local f6_local5 = 0
    local f6_local6 = 1.8
    local f6_local7 = 2
    if f6_local0 < 30 then
        local f6_local8 = 0
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local3 = f6_local1
        f6_local4 = f6_local1
        f6_local5 = 100
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 5.6
    if actor:IsBothHandMode(TARGET_SELF) then
        f7_local1 = 5.8
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local2 = f7_local1
    local f7_local3 = f7_local1 + 0
    local f7_local4 = 999
    local f7_local5 = 0
    local f7_local6 = 1.8
    local f7_local7 = 2
    if f7_local0 < 40 then
        local f7_local8 = 0
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        f7_local3 = f7_local1
        f7_local4 = f7_local1
        f7_local5 = 100
    end
    NPC_Approach_Act_Flex(actor, goals, f7_local2, f7_local3, f7_local4, f7_local5, f7_local8, f7_local6, f7_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if f8_local0 < 60 then
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act06(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if f9_local0 < 60 then
    end
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    local f10_local1 = 3.8
    if actor:IsBothHandMode(TARGET_SELF) then
        f10_local1 = 3.6
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f10_local2 = f10_local1
    if f10_local0 < 40 then
        local f10_local3 = -1
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f10_local2, TARGET_SELF, f10_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f10_local2, TARGET_SELF, f10_local3)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f11_local0 > 60 then
        local f11_local1 = 3.8
        local f11_local2 = 1.8
        local f11_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 3.6
            f11_local2 = 1.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, f11_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 100 and f12_local0 > 70 then
        local f12_local1 = 4.8
        local f12_local2 = 4.8
        local f12_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 3.8
            f12_local2 = 3.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, f12_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 100 and f13_local0 > 70 then
        local f13_local1 = 4.8 - 2
        local f13_local2 = 4.8 - 2
        local f13_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 3.8 - 2
            f13_local2 = 3.8 - 2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, f13_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f14_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 100 and f14_local0 > 70 then
        local f14_local1 = 4.8 - 4
        local f14_local2 = 4.8 - 4
        local f14_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local1 = 3.8 - 4
            f14_local2 = 3.8 - 4
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f14_local1, f14_local2, f14_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(3)
    arg0:SetStringIndexedNumber("Firebomb", arg0:GetStringIndexedNumber("Firebomb") - 1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act40(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = 10
    local f16_local2 = 0
    local f16_local3 = 2.5
    if actor:IsBothHandMode(TARGET_SELF) then
        if f16_local1 <= f16_local0 and random <= 0 then
            Guard = NPC_ATK_L1Hold
        end
        f16_local2 = 999
    elseif f16_local1 <= f16_local0 and random <= 100 then
        Guard = NPC_ATK_L1Hold
    end
    local f16_local4 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f16_local4 = 0
            else
                f16_local4 = 1
            end
        else
            f16_local4 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f16_local4 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    if distance < f16_local2 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f16_local3, TARGET_ENE_0, f16_local4, actor:GetRandam_Int(75, 90), false, true, NPC_ATK_L1Hold)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f16_local3, TARGET_ENE_0, f16_local4, actor:GetRandam_Int(75, 90), true, true, NPC_ATK_L1Hold)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f17_local0 = actor:GetSp(TARGET_SELF)
    local f17_local1 = 30
    local f17_local2 = 0
    local f17_local3 = 1.8
    local distance1 = 5
    local action = 100
    if actor:IsBothHandMode(TARGET_SELF) then
        if f17_local1 <= f17_local0 and random <= 0 then
        end
        f17_local2 = 999
    elseif f17_local1 <= f17_local0 and random <= 100 then
        action = NPC_ATK_L1Hold
    end
    if distance0 < f17_local2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f17_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, false, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f17_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, true, action)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_Act48(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_SnakeShaman_Minion1_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f28_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_FindAttack) and distance < 3 and f28_local0 >= 20 and random <= 50 then
        goals:ClearSubGoal()
        NPC_SnakeShaman_Minion1_Act40(actor, goals, paramTbl)
        return true
    else
        return false
    end
end
