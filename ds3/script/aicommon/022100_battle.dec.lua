RegisterTableGoal(GOAL_NPC_BlackBigHummer, "GOAL_NPC_BlackBigHummer")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_BlackBigHummer, true)

Goal.Initialize = function (_, arg1, arg2, _)
    NPC_BlackBigHummer_Act50(arg1, arg2, paramTbl)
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
    actor:GetHpRate(TARGET_SELF)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    actor:GetNumber(0)
    if f2_local1 < 65 then
        if distance >= 5 then
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[40] = 1000
            probabilities[41] = 0
        else
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[24] = 300
            probabilities[40] = 0
            probabilities[41] = 50
        end
    elseif distance >= 7 then
        probabilities[1] = 30
        probabilities[2] = 5
        probabilities[3] = 0
        probabilities[4] = 5
        probabilities[5] = 0
        probabilities[20] = 30
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    elseif distance >= 5 then
        probabilities[1] = 20
        probabilities[2] = 5
        probabilities[3] = 0
        probabilities[4] = 5
        probabilities[5] = 0
        probabilities[20] = 15
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 20
        probabilities[41] = 0
    elseif distance >= 3 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 5
        probabilities[5] = 15
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 10
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 20
        probabilities[41] = 0
    elseif distance >= 1 then
        probabilities[1] = 15
        probabilities[2] = 5
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[20] = 0
        probabilities[21] = 10
        probabilities[22] = 10
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
    else
        probabilities[1] = 25
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 35
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 15
        probabilities[24] = 10
        probabilities[25] = 0
        probabilities[40] = 0
        probabilities[41] = 0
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
    acts[1] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act05)
    acts[19] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act19)
    acts[20] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act25)
    acts[40] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act47)
    acts[50] = REGIST_FUNC(actor, goals, NPC_BlackBigHummer_Act50)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_BlackBigHummer_ActAfter_AdjustSpace), f2_local0)
end

function NPC_BlackBigHummer_Act19(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local f3_local1 = 2.8
    if actor:IsBothHandMode(TARGET_SELF) then
        f3_local1 = DBlackBigHummer_BOTH_R1_DIST_MAX
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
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

function NPC_BlackBigHummer_Act01(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if distance >= 1 and not actor:IsBothHandMode(TARGET_SELF) then
        local success_distance = 2.4
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 0
    local f4_local3 = success_distance + 4
    local f4_local4 = 0
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 60 then
        local f4_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if f4_local0 >= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act02(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f5_local0 = actor:GetSp(TARGET_SELF)
    if actor:IsBothHandMode(TARGET_SELF) then
    end
    if distance >= 1 and not actor:IsBothHandMode(TARGET_SELF) then
        local success_distance = 4.9
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f5_local1 = success_distance
    local f5_local2 = success_distance + 0
    local f5_local3 = success_distance + 4
    local f5_local4 = 0
    local f5_local5 = 1.8
    local f5_local6 = 2
    if f5_local0 < 60 then
        local f5_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f5_local1, f5_local2, f5_local3, f5_local4, f5_local7, f5_local5, f5_local6)
    if f5_local0 >= 70 and random0 > 67 then
        if random1 <= 20 then
            local f5_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            f5_local8:SetTargetAngle(0, 0, 180)
            f5_local8 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
            f5_local8:SetTargetAngle(0, 0, 180)
        elseif random1 <= 60 then
            local f5_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
            f5_local8:SetTargetAngle(0, 0, 180)
            f5_local8 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, 999, 0, 0)
            f5_local8:SetTargetAngle(0, 0, 180)
        else
            local f5_local8 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
            f5_local8:SetTargetAngle(0, 0, 180)
            f5_local8 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
            f5_local8:SetTargetAngle(0, 0, 180)
        end
    elseif random1 <= 50 then
        local f5_local8 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2_Hold, TARGET_ENE_0, success_distance, 0, 0)
        f5_local8:SetTargetAngle(0, 0, 180)
    else
        local f5_local8 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        f5_local8:SetTargetAngle(0, 0, 180)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act03(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = actor:GetSp(TARGET_SELF)
    local f6_local1 = 1.4
    if actor:IsBothHandMode(TARGET_SELF) then
        f6_local1 = 1.4
    end
    local f6_local2 = f6_local1
    local f6_local3 = f6_local1 + 0
    local f6_local4 = f6_local1 + 4
    local f6_local5 = 0
    local f6_local6 = 1.8
    local f6_local7 = 2
    if f6_local0 < 50 then
        local f6_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f6_local2, f6_local3, f6_local4, f6_local5, f6_local8, f6_local6, f6_local7)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act04(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    local f7_local1 = 4.8
    if actor:IsBothHandMode(TARGET_SELF) then
        f7_local1 = 4.8
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f7_local2 = f7_local1
    local f7_local3 = f7_local1 + 0
    local f7_local4 = f7_local1 + 4
    local f7_local5 = 0
    local f7_local6 = 1.8
    local f7_local7 = 2
    if f7_local0 < 60 then
        local f7_local8 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f7_local2, f7_local3, f7_local4, f7_local5, f7_local8, f7_local6, f7_local7)
    local f7_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    f7_local9:SetTargetAngle(0, 0, 180)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act05(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = actor:GetSp(TARGET_SELF)
    local f8_local1 = 2.3 + 0.5
    local f8_local2 = 0
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f8_local3 = f8_local1
    local f8_local4 = f8_local1 + 0
    local f8_local5 = f8_local1 + 4
    local f8_local6 = 0
    local f8_local7 = 1.8
    local f8_local8 = 2
    if f8_local0 < 60 then
        f8_local2 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f8_local3, f8_local4, f8_local5, f8_local6, f8_local2, f8_local7, f8_local8)
    if f8_local0 > 60 and random <= 75 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
        local f8_local9 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
        f8_local9:SetTargetAngle(0, 0, 180)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act20(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f9_local0 = actor:GetSp(TARGET_SELF)
    local f9_local1 = 3
    if actor:IsBothHandMode(TARGET_SELF) then
        f9_local1 = 3
    end
    if not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f9_local2 = f9_local1
    if f9_local0 < 60 then
    end
    if random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local2, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f9_local2, TARGET_SELF, -1)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f10_local0 = actor:GetSp(TARGET_SELF)
    if SpaceCheck(actor, goals, 180, actor:GetStringIndexedNumber("Dist_BackStep")) == true then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random <= 80 and f10_local0 > 40 then
        local f10_local1 = 3
        local f10_local2 = 1.4
        local f10_local3 = 70
        if actor:IsBothHandMode(TARGET_SELF) then
            f10_local1 = 3
            f10_local2 = 4.9
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f10_local1 + 1.3, f10_local2 + 1.3, f10_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act22(actor, goals, _)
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
    if random1 <= 100 and f11_local0 > 60 then
        local f11_local1 = 2.5
        local f11_local2 = 2.5
        local f11_local3 = 70
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 2.5 + 1
            f11_local2 = 2.5 + 1
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, f11_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act23(actor, goals, _)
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
    if random1 <= 100 and f12_local0 > 60 then
        local f12_local1 = 2.5 - 0.5
        local f12_local2 = 2.5 - 0.5
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f12_local1 = 2.5 - 0.5
            f12_local2 = 2.5 - 0.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f12_local1, f12_local2, R1Fate)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act24(actor, goals, _)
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
    if random1 <= 100 and f13_local0 > 60 then
        local f13_local1 = 2.5 - 1.5
        local f13_local2 = 2.5 - 1.5
        local f13_local3 = 50
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local1 = 2.5 - 1.5
            f13_local2 = 2.5 - 1.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local1, f13_local2, f13_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act25(arg0, goals, _)
    arg0:ChangeEquipItem(3)
    arg0:SetStringIndexedNumber("Firebomb", arg0:GetStringIndexedNumber("Firebomb") - 1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act40(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    local f15_local0 = 1.8
    local f15_local1 = -1
    local f15_local2 = nil
    if SpaceCheck(actor, goals, -90, 1) == true then
        if SpaceCheck(actor, goals, 90, 1) == true then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f15_local2 = 0
            else
                f15_local2 = 1
            end
        else
            f15_local2 = 0
        end
    elseif SpaceCheck(actor, goals, 90, 1) == true then
        f15_local2 = 1
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, f15_local0, TARGET_ENE_0, f15_local2, actor:GetRandam_Int(75, 90), true, true, f15_local1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act41(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = 1.8
    local distance = 5
    local action = -1
    if actor:GetDist(TARGET_ENE_0) < 2 and f16_local0 > 40 then
        action = NPC_ATK_L1Hold
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, f16_local1, TARGET_ENE_0, distance, TARGET_ENE_0, true, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act43(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_Act50(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f23_local0 = actor:GetSp(TARGET_SELF)
    local f23_local1 = 1.4
    if actor:IsBothHandMode(TARGET_SELF) then
        f23_local1 = 1.4
    end
    local f23_local2 = 6
    local f23_local3 = f23_local1 + 999
    local f23_local4 = f23_local1 + 999
    local f23_local5 = 0
    local f23_local6 = 6
    local f23_local7 = 2
    if f23_local0 < 50 then
    end
    if distance >= 1 and not actor:IsBothHandMode(TARGET_SELF) then
        local f23_local8 = 0
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    NPC_Approach_Act_Flex(actor, goals, f23_local2, f23_local3, f23_local4, f23_local5, f23_local8, f23_local6, f23_local7)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_BlackBigHummer_ActAfter_AdjustSpace(_, _, _)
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
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance < 2.5 and f27_local0 > 20 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_TargetOutOfAngle) and actor:IsTargetOutOfAngleInterruptSlot(0) and f27_local0 > 0 then
        goals:ClearSubGoal()
        NPC_BlackBigHummer_Act23(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_FindAttack) and distance < 1.8 and f27_local0 >= 80 then
        goals:ClearSubGoal()
        if random < 55 then
            NPC_BlackBigHummer_Act01(actor, goals)
        else
            NPC_BlackBigHummer_Act24(actor, goals)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) then
        goals:ClearSubGoal()
        if distance > 5 then
            if random <= 70 then
                NPC_BlackBigHummer_Act22(actor, goals, paramTbl)
            else
                NPC_BlackBigHummer_Act23(actor, goals, paramTbl)
            end
        elseif random <= 30 then
            NPC_BlackBigHummer_Act22(actor, goals, paramTbl)
        elseif random <= 55 then
            NPC_BlackBigHummer_Act23(actor, goals, paramTbl)
        end
        return true
    else
        return false
    end
end
