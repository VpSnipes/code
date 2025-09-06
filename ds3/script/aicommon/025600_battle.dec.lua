RegisterTableGoal(GOAL_NPC_Magic_Pyromancy_Merchant, "GOAL_NPC_Magic_Pyromancy_Merchant")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Magic_Pyromancy_Merchant, true)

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
    actor:GetMp(TARGET_ENE_0)
    if f2_local2 <= 20 and distance <= 2 then
        probabilities[24] = 10
        probabilities[40] = 0
        probabilities[41] = 20
    elseif f2_local2 <= 50 then
        probabilities[40] = 10
        probabilities[41] = 0
    elseif f2_local1 <= 0.5 and not actor:HasSpecialEffectId(TARGET_SELF, 5110) then
        if distance <= 5 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[41] = 40
        else
            probabilities[42] = 10
        end
    elseif distance >= 7 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 10
        probabilities[41] = 0
        probabilities[46] = 40
        probabilities[47] = 10
        probabilities[48] = 20
    elseif distance >= 5 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 10
        probabilities[41] = 10
        probabilities[46] = 20
        probabilities[47] = 10
        probabilities[48] = 10
    elseif distance >= 3 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 10
        probabilities[41] = 10
        probabilities[46] = 20
        probabilities[47] = 10
        probabilities[48] = 10
    elseif distance >= 1 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 10
        probabilities[46] = 20
        probabilities[47] = 10
        probabilities[48] = 10
    else
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 10
        probabilities[46] = 0
        probabilities[47] = 0
        probabilities[48] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5111) then
        probabilities[25] = 0
    end
    if actor:IsTargetGuard(TARGET_ENE_0) then
    else
    end
    if actor:IsFinishTimer(0) == false then
        probabilities[46] = 0
    end
    if actor:IsFinishTimer(1) == false then
        probabilities[47] = 1
    end
    if actor:IsFinishTimer(2) == false then
        probabilities[48] = 1
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 120500) then
        probabilities[5] = 0
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == false then
        probabilities[21] = 0
    end
    if SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false or SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false or SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false or SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, 1) == false then
        probabilities[41] = 0
    end
    if SpaceCheck(actor, goals, -90, 1) == false or SpaceCheck(actor, goals, 90, 1) == false then
        probabilities[40] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act05)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act47)
    acts[48] = REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_Act48)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Magic_Pyromancy_Merchant_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Magic_Pyromancy_Merchant_Act01(_, _, _)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act02(_, _, _)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act03(_, _, _)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act04(_, _, _)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act05(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    if not actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    end
    if f7_local0 >= 20 then
        local f7_local1 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, AttDist, 0, 0)
        f7_local1:TimingSetTimer(3, 15, UPDATE_SUCCESS)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act20(_, _, _)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act22(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) >= 5 and SpaceCheck(actor, goals, 0, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random <= 50 then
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
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random <= 50 then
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
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act24(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 and SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
        if SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == true then
            if random <= 50 then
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
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(2)
    arg0:SetStringIndexedNumber("item_Knife", arg0:GetStringIndexedNumber("item_Knife") - 1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act40(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    local f14_local0 = 5
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        if distance <= f14_local0 then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.8, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), false, true, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.8, TARGET_ENE_0, 0, actor:GetRandam_Int(75, 90), true, true, 0)
        end
    elseif distance <= f14_local0 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.8, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), false, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.8, TARGET_ENE_0, 1, actor:GetRandam_Int(75, 90), true, true, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act41(arg0, goals, _)
    arg0:GetSp(TARGET_SELF)
    if arg0:GetDist(TARGET_ENE_0) <= 5 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.8, TARGET_ENE_0, 4, TARGET_ENE_0, false, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.8, TARGET_ENE_0, 4, TARGET_ENE_0, true, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act46(actor, goals, _)
    actor:ChangeEquipMagic(0)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f20_local0 = actor:GetSp(TARGET_SELF)
    local f20_local1 = GreatFireball_DIST_MAX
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
    local f20_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, f20_local1, 0, 0)
    f20_local9:TimingSetTimer(0, actor:GetRandam_Int(8, 12), UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act47(actor, goals, _)
    actor:ChangeEquipMagic(1)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f21_local0 = actor:GetSp(TARGET_SELF)
    local f21_local1 = GreatCombustion_DIST_MAX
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
    NPC_Approach_Act_Flex(actor, goals, f21_local3, f21_local4, f21_local5, f21_local6, f21_local2, f21_local7, f21_local8)
    local f21_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, f21_local1, 0, 0)
    f21_local9:TimingSetTimer(1, actor:GetRandam_Int(2, 4), UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_Act48(actor, goals, _)
    actor:ChangeEquipMagic(2)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f22_local0 = actor:GetSp(TARGET_SELF)
    local f22_local1 = Firestorm_DIST_MAX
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
    NPC_Approach_Act_Flex(actor, goals, f22_local3, f22_local4, f22_local5, f22_local6, f22_local2, f22_local7, f22_local8)
    local f22_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, f22_local1, 0, 0)
    f22_local9:TimingSetTimer(2, actor:GetRandam_Int(0, 2), UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Magic_Pyromancy_Merchant_ActAfter_AdjustSpace(_, _, _)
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
    elseif actor:IsInterupt(INTERUPT_FindAttack) and random <= 25 and distance <= 3 and f26_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_Magic_Pyromancy_Merchant_Act24(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) and random <= 50 and distance <= 3 and f26_local0 >= 20 then
        goals:ClearSubGoal()
        NPC_Magic_Pyromancy_Merchant_Act24(actor, goals)
        return true
    else
        return false
    end
end
