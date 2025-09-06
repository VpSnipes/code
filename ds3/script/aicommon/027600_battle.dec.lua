RegisterTableGoal(GOAL_NPC_GenericD, "GOAL_NPC_GenericD")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_GenericD, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    if actor:GetNpcThinkParamID() == 27620 then
        actor:SetStringIndexedNumber("NPC_PointFrontWall", 3802835)
        goals:AddSubGoal(GOAL_NPC_WhiteGhost_Battle, 2)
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
    local f2_local1 = actor:GetSp(TARGET_SELF)
    actor:GetMp(TARGET_ENE_0)
    if actor:GetHpRate(TARGET_SELF) <= 0.5 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) then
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
    elseif f2_local1 < 40 then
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
        probabilities[4] = 10
        probabilities[5] = 0
        probabilities[20] = 10
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 10
        probabilities[41] = 0
        probabilities[46] = 20
        probabilities[47] = 100
        probabilities[48] = 100
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 10
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 10
        probabilities[41] = 10
        probabilities[46] = 0
        probabilities[47] = 120
        probabilities[48] = 120
    elseif distance >= 3 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 10
        probabilities[41] = 20
        probabilities[46] = 20
        probabilities[47] = 120
        probabilities[48] = 120
    elseif distance >= 1 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 20
        probabilities[46] = 20
        probabilities[47] = 140
        probabilities[48] = 140
    else
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 10
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 20
        probabilities[46] = 20
        probabilities[47] = 100
        probabilities[48] = 100
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
    else
    end
    probabilities[46] = 0
    if actor:HasSpecialEffectId(TARGET_SELF, 102431000) then
        probabilities[47] = 0
    end
    if actor:IsFinishTimer(2) == false or actor:HasSpecialEffectId(TARGET_ENE_0, 102420000) then
        probabilities[48] = 0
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
    acts[1] = REGIST_FUNC(actor, goals, NPC_GenericD_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_GenericD_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_GenericD_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_GenericD_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_GenericD_Act05)
    acts[20] = REGIST_FUNC(actor, goals, NPC_GenericD_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_GenericD_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_GenericD_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_GenericD_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_GenericD_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_GenericD_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_GenericD_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_GenericD_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_GenericD_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_GenericD_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_GenericD_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_GenericD_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_GenericD_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_GenericD_Act47)
    acts[48] = REGIST_FUNC(actor, goals, NPC_GenericD_Act48)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_GenericD_ActAfter_AdjustSpace), f2_local0)
end

function NPC_GenericD_Act01(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 0
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 + 25
            end
            if random0 <= f3_local1 then
                success_distance = 4.2
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f3_local1 = 100
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f3_local1 = f3_local1 - 50
            end
            if random0 <= f3_local1 then
                success_distance = 4.6
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f3_local1 = success_distance
    local f3_local2 = success_distance + 0
    local f3_local3 = success_distance + 2
    local f3_local4 = 100
    local f3_local5 = 1.8
    local f3_local6 = 2
    if f3_local0 < 50 then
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
    if f3_local0 >= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif f3_local0 >= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local success_distance = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 0
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 + 25
            end
            if random0 <= f4_local1 then
                success_distance = 5.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) then
            local f4_local1 = 100
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f4_local1 = f4_local1 - 50
            end
            if random0 <= f4_local1 then
                success_distance = 4.8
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
    if f4_local0 < 50 then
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

function NPC_GenericD_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    local f5_local1 = 2
    if actor:IsBothHandMode(TARGET_SELF) then
        f5_local1 = 2
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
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

function NPC_GenericD_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 4.8
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 4.6
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1 + 0
    local f6_local4 = f6_local1 + 2
    local f6_local5 = 100
    local f6_local6 = 1.8
    local f6_local7 = 2
    if f6_local0 < 50 then
        local f6_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 7.8
    local f7_local2 = 0
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local3 = f7_local1
    local f7_local4 = f7_local1 + 0
    local f7_local5 = f7_local1 + 2
    local f7_local6 = 100
    local f7_local7 = 1.8
    local f7_local8 = 2
    if f7_local0 < 50 then
        f7_local2 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f7_local3, f7_local4, f7_local5, f7_local6, f7_local2, f7_local7, f7_local8)
    if f7_local0 >= 20 then
        local f7_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, f7_local1, 0, 0)
        f7_local9:TimingSetTimer(5, 8, UPDATE_SUCCESS)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function NPC_GenericD_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local1 = nil
    if distance >= 1 then
        if not actor:IsBothHandMode(TARGET_SELF) then
            local f8_local2 = 10
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f8_local2 = f8_local2 + 15
            end
            if random <= f8_local2 then
                f8_local1 = 4.2
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        elseif actor:IsBothHandMode(TARGET_SELF) and random <= 30 then
            local f8_local2 = 50
            if actor:IsTargetGuard(TARGET_ENE_0) then
                f8_local2 = f8_local2 - 25
            end
            if random <= f8_local2 then
                f8_local1 = 4.8
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
            end
        end
    end
    local f8_local2 = f8_local1
    if f8_local0 < 50 then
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

function NPC_GenericD_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f9_local0 > 0 then
        local f9_local1 = 4.2
        local f9_local2 = 2.6
        local f9_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f9_local1 = 4.2
            f9_local2 = 3.8
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f9_local1, f9_local2, f9_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act22(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f10_local0 > 0 then
        local f10_local1 = 8.6
        local f10_local2 = 7.2
        local f10_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f10_local1 = 8.6
            f10_local2 = 8.4
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f10_local1, f10_local2, f10_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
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
    if random1 <= 80 and f11_local0 > 0 then
        local f11_local1 = 8.6 - 2
        local f11_local2 = 7.2 - 2
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 8.6 - 2
            f11_local2 = 8.4 - 2
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f12_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random0 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
    end
    if random1 <= 80 and f12_local0 > 0 then
        local f12_local1 = 8.6 - 4
        local f12_local2 = 7.2 - 4
        local f12_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 8.6 - 4
            f12_local2 = 8.4 - 4
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 3, TARGET_ENE_0, f12_local1, f12_local2, f12_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    arg0:SetStringIndexedNumber("item_Knife", arg0:GetStringIndexedNumber("item_Knife") - 1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act40(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    local f14_local1 = 40
    local f14_local2 = 5
    local f14_local3 = 1.8
    local f14_local4 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f14_local1 <= f14_local0 and random <= 0 then
            f14_local4 = NPC_ATK_L1Hold
        end
    elseif f14_local1 <= f14_local0 and random <= 0 then
        f14_local4 = NPC_ATK_L1Hold
    end
    local f14_local5 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f14_local5 = 0
            else
                f14_local5 = 1
            end
        else
            f14_local5 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f14_local5 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    if distance < f14_local2 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f14_local3, TARGET_ENE_0, f14_local5, actor:GetRandam_Int(75, 90), false, true, f14_local4)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f14_local3, TARGET_ENE_0, f14_local5, actor:GetRandam_Int(75, 90), true, true, f14_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act41(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f15_local0 = actor:GetSp(TARGET_SELF)
    local f15_local1 = 40
    local f15_local2 = 5
    local f15_local3 = 1.8
    local distance1 = 5
    local action = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        if f15_local1 <= f15_local0 and random <= 0 then
            action = NPC_ATK_L1Hold
        end
    elseif f15_local1 <= f15_local0 and random <= 0 then
        action = NPC_ATK_L1Hold
    end
    if distance0 < f15_local2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f15_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, false, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f15_local3, TARGET_ENE_0, distance1, TARGET_ENE_0, true, action)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act46(actor, goals, _)
    actor:ChangeEquipMagic(0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f20_local0 = actor:GetSp(TARGET_SELF)
    local f20_local1 = 13.2
    local f20_local2 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f20_local3 = f20_local1
    local f20_local4 = f20_local1 + 0
    local f20_local5 = f20_local1 + 2
    local f20_local6 = 100
    local f20_local7 = 1.8
    local f20_local8 = 2
    if f20_local0 < 50 then
        f20_local2 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f20_local3, f20_local4, f20_local5, f20_local6, f20_local2, f20_local7, f20_local8)
    local f20_local9 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2.5, 3), TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(75, 90), false, true, 6)
    f20_local9:TimingSetTimer(0, actor:GetRandam_Float(5, 10), UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act47(actor, goals, _)
    actor:ChangeEquipMagic(1)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f21_local0 = actor:GetSp(TARGET_SELF)
    local f21_local1 = 999
    local f21_local2 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f21_local3 = f21_local1
    local f21_local4 = f21_local1 + 0
    local f21_local5 = f21_local1 + 2
    local f21_local6 = 100
    local f21_local7 = 1.8
    local f21_local8 = 2
    if f21_local0 < 50 then
        f21_local2 = 0
    end
    if distance <= 5 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        NPC_GenericD_Act24(actor, goals)
    end
    NPC_Approach_Act_Flex(actor, goals, f21_local3, f21_local4, f21_local5, f21_local6, f21_local2, f21_local7, f21_local8)
    local f21_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, f21_local1, 0, 0)
    f21_local9:TimingSetTimer(1, actor:GetRandam_Float(10, 12), UPDATE_SUCCESS)
    if SpaceCheck(actor, goals, 180, 2) == true then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 999, TARGET_ENE_0, false, 0)
    elseif SpaceCheck(actor, goals, 90, 2) == true and SpaceCheck(actor, goals, 270, 2) == true then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
        end
    elseif SpaceCheck(actor, goals, 270, 2) == true then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
    elseif SpaceCheck(actor, goals, 90, 2) == true then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 3.5, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_Act48(actor, goals, _)
    actor:ChangeEquipMagic(2)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f22_local0 = actor:GetSp(TARGET_SELF)
    local f22_local1 = 7
    local f22_local2 = 0
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f22_local3 = f22_local1
    local f22_local4 = f22_local1 + 0
    local f22_local5 = f22_local1 + 2
    local f22_local6 = 100
    local f22_local7 = 1.8
    local f22_local8 = 2
    if f22_local0 < 50 then
        f22_local2 = 0
    end
    if distance <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
    else
    end
    NPC_Approach_Act_Flex(actor, goals, f22_local3, f22_local4, f22_local5, f22_local6, f22_local2, f22_local7, f22_local8)
    local f22_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L1, TARGET_ENE_0, f22_local1, 0, 0)
    f22_local9:TimingSetTimer(2, 8, UPDATE_SUCCESS)
    if SpaceCheck(actor, goals, 180, 2) == true then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 999, TARGET_ENE_0, false, 0)
    elseif SpaceCheck(actor, goals, 90, 2) == true and SpaceCheck(actor, goals, 270, 2) == true then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
        end
    elseif SpaceCheck(actor, goals, 270, 2) == true then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
    elseif SpaceCheck(actor, goals, 90, 2) == true then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 3.5), TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 3.5, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_GenericD_ActAfter_AdjustSpace(_, _, _)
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
    local f26_local1 = 2.6
    local f26_local2 = 100
    if GuardBreak_Act(actor, goals, f26_local1, f26_local2) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) and random <= 50 and distance <= 5 then
        goals:ClearSubGoal()
        NPC_GenericD_Act24(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) and random <= 70 and distance <= 5 then
        goals:ClearSubGoal()
        NPC_GenericD_Act24(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and random <= 33 and f26_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_GenericD_Act24(actor, goals)
        return true
    else
        return false
    end
end
