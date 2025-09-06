local f0_local0 = false
RegisterTableGoal(GOAL_NPC_Yellow_Substitute, "GOAL_NPC_Yellow_Substitute")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_NPC_Yellow_Substitute, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_Rolling", 4.4)
    actor:SetStringIndexedNumber("Dist_BackStep", 2.5)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
    local f2_local1 = actor:GetSp(TARGET_SELF)
    if f2_local1 <= 40 and distance <= 3.2 then
        probabilities[1] = 1
        probabilities[24] = 200
        probabilities[40] = 1
        probabilities[41] = 800
    elseif f2_local1 <= 60 and distance > 3.2 then
        probabilities[1] = 1
        probabilities[40] = 1000
        probabilities[41] = 1
    elseif actor:GetTeamOrder(ORDER_TYPE_Role) ~= ROLE_TYPE_Kankyaku and actor:GetTeamOrder(ORDER_TYPE_Role) ~= ROLE_TYPE_Torimaki and actor:IsFinishTimer(2) then
        if actor:IsBothHandMode(TARGET_SELF) then
            if distance >= 6 then
                probabilities[1] = 100
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 1000
                probabilities[15] = 0
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 0
                probabilities[24] = 0
                probabilities[40] = 0
                probabilities[41] = 0
                probabilities[25] = 1000
            elseif distance >= 4.5 then
                probabilities[1] = 0
                probabilities[2] = 100
                probabilities[3] = 0
                probabilities[4] = 400
                probabilities[15] = 0
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 0
                probabilities[24] = 0
                probabilities[40] = 0
                probabilities[41] = 0
                probabilities[50] = 200
                probabilities[25] = 500
            elseif distance >= 2.7 + 0 then
                probabilities[1] = 100
                probabilities[2] = 100
                probabilities[3] = 0
                probabilities[4] = 200
                probabilities[15] = 0
                probabilities[20] = 0
                probabilities[21] = 0
                probabilities[22] = 0
                probabilities[23] = 0
                probabilities[24] = 0
                probabilities[41] = 0
                probabilities[50] = 400
                probabilities[25] = 500
            elseif distance >= 1 then
                probabilities[1] = 50
                probabilities[2] = 200
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[15] = 0
                probabilities[20] = 0
                probabilities[21] = 150
                probabilities[22] = 0
                probabilities[23] = 250
                probabilities[24] = 200
                probabilities[40] = 0
                probabilities[41] = 0
                probabilities[25] = 500
            else
                probabilities[1] = 100
                probabilities[2] = 100
                probabilities[3] = 0
                probabilities[4] = 0
                probabilities[15] = 50
                probabilities[20] = 0
                probabilities[21] = 200
                probabilities[22] = 0
                probabilities[23] = 100
                probabilities[24] = 350
                probabilities[40] = 0
                probabilities[41] = 0
                if actor:IsTargetGuard(TARGET_ENE_0) then
                    probabilities[15] = probabilities[15] + 300
                end
            end
        elseif distance >= 8 then
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[3] = 0
            probabilities[4] = 1000
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[40] = 1
            probabilities[41] = 0
            probabilities[25] = 1000
        elseif distance >= 6 then
            probabilities[1] = 1
            probabilities[2] = 1
            probabilities[3] = 0
            probabilities[4] = 1000
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[40] = 1
            probabilities[41] = 0
            probabilities[50] = 100
            probabilities[25] = 1000
        elseif distance >= 4 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 100
            probabilities[4] = 200
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 0
            probabilities[40] = 300
            probabilities[41] = 100
            probabilities[50] = 0
            probabilities[25] = 1000
        elseif distance >= 1 then
            probabilities[1] = 50
            probabilities[2] = 50
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 0
            probabilities[24] = 200
            probabilities[40] = 200
            probabilities[41] = 0
            probabilities[25] = 0
        else
            probabilities[1] = 150
            probabilities[2] = 100
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[15] = 0
            probabilities[20] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            probabilities[23] = 100
            probabilities[24] = 250
            probabilities[40] = 300
            probabilities[41] = 0
        end
    elseif distance >= 8 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[6] = 600
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 400
        probabilities[41] = 0
        probabilities[25] = 1000
    elseif distance >= 6 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[6] = 600
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[40] = 400
        probabilities[41] = 0
        probabilities[50] = 0
        probabilities[25] = 500
    elseif distance >= 4 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 300
        probabilities[40] = 200
        probabilities[41] = 300
        probabilities[50] = 0
        probabilities[25] = 500
    elseif distance >= 1 then
        probabilities[1] = 150
        probabilities[2] = 100
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 100
        probabilities[40] = 500
        probabilities[41] = 0
        probabilities[25] = 0
    else
        probabilities[1] = 100
        probabilities[2] = 50
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[15] = 0
        probabilities[20] = 0
        probabilities[21] = 50
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 350
        probabilities[40] = 0
        probabilities[41] = 0
    end
    if not actor:HasSpecialEffectId(TARGET_SELF, 9133) then
        probabilities[25] = 0
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[50] = 0
    end
    if not actor:IsFinishTimer(3) then
        probabilities[21] = 0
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
    if f2_local1 <= 0 then
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act01)
    acts[2] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act02)
    acts[3] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act03)
    acts[4] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act04)
    acts[5] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act05)
    acts[6] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act06)
    acts[15] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act15)
    acts[20] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act20)
    acts[21] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act21)
    acts[22] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act22)
    acts[23] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act23)
    acts[24] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act24)
    acts[25] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act25)
    acts[26] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act26)
    acts[40] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act40)
    acts[41] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act41)
    acts[42] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act42)
    acts[43] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act43)
    acts[44] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act44)
    acts[45] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act45)
    acts[46] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act46)
    acts[47] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act47)
    acts[50] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act50)
    acts[80] = REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_Act80)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, NPC_Yellow_Substitute_ActAfter_AdjustSpace), f2_local0)
end

function NPC_Yellow_Substitute_Act01(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 2.5
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.5
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f3_local1 = success_distance
    local f3_local2 = success_distance + 1.3
    local f3_local3 = success_distance + 1.3
    local f3_local4 = 100
    local f3_local5 = 1.8
    local f3_local6 = 2
    if f3_local0 < 20 then
        local f3_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f3_local1, f3_local2, f3_local3, f3_local4, f3_local7, f3_local5, f3_local6)
    if f3_local0 >= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act02(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    local f4_local0 = actor:GetSp(TARGET_SELF)
    local success_distance = 3.1
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        success_distance = 2.6
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    local f4_local1 = success_distance
    local f4_local2 = success_distance + 1.3
    local f4_local3 = success_distance + 1.3
    local f4_local4 = 100
    local f4_local5 = 1.8
    local f4_local6 = 2
    if f4_local0 < 20 then
        local f4_local7 = 0
    end
    NPC_Approach_Act_Flex(actor, goals, f4_local1, f4_local2, f4_local3, f4_local4, f4_local7, f4_local5, f4_local6)
    if f4_local0 >= 35 and random > 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R2, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act03(arg0, goals, _)
    local f5_local0 = 3.8 + 1
    local f5_local1 = f5_local0 + 2
    local f5_local2 = f5_local0 + 2
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 1.8
    local f5_local6 = 2
    arg0:GetSp(TARGET_SELF)
    NPC_Approach_Act_Flex(arg0, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, NPC_ATK_Up_R2, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act04(actor, goals, _)
    local distance = 2.7
    local random = actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) < 5 then
        if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            if random <= 30 then
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
        end
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    elseif not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    local f6_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.3, TARGET_ENE_0, distance, TARGET_SELF, true, NPC_ATK_L2)
    f6_local0:SetLifeEndSuccess(true)
    f6_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance, TARGET_SELF, true, NPC_ATK_L2)
    f6_local0:SetTargetRange(0, 2.7, 6)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act05(actor, goals, arg2)
    local distance0 = 6 + 2
    local success_distance = 7
    actor:GetRandam_Int(1, 100)
    local distance1 = actor:GetDist(TARGET_ENE_0)
    local f7_local0 = actor:GetSp(TARGET_SELF)
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    elseif not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if distance0 + 1 < distance1 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance0 + 1, TARGET_SELF, false, -1)
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1.8, TARGET_ENE_0, distance0, TARGET_SELF, true, NPC_ATK_L2)
    if f7_local0 > 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, success_distance, 0, 0)
        NPC_Yellow_Substitute_Act22(actor, goals, arg2)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act06(actor, goals, _)
    local distance0 = 10
    local random0 = actor:GetRandam_Int(1, 100)
    local distance1 = actor:GetDist(TARGET_ENE_0)
    actor:GetSp(TARGET_SELF)
    local random1 = actor:GetRandam_Int(0, 1)
    local f8_local0 = 90
    if actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    end
    if distance1 < distance0 then
        local f8_local1 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1, TARGET_ENE_0, 999, TARGET_ENE_0, true, NPC_ATK_L2)
        f8_local1:SetLifeEndSuccess(true)
    elseif distance0 + 2 < distance1 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, distance0, TARGET_SELF, true, NPC_ATK_L2)
    else
        local f8_local1 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, random1, f8_local0, true, true, NPC_ATK_L2)
        f8_local1:SetLifeEndSuccess(true)
    end
    if distance1 < 8 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif random0 < 35 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act15(arg0, goals, _)
    local f9_local0 = 2.5
    local f9_local1 = f9_local0
    local f9_local2 = f9_local0 + 2
    local f9_local3 = 70
    local f9_local4 = 0
    local f9_local5 = 1.8
    local f9_local6 = 2
    if arg0:IsBothHandMode(TARGET_SELF) then
        f9_local4 = 50
    end
    NPC_Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_R1, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act20(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f10_local0 = 3.8 + 1
    local f10_local1 = 3.1
    if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
        f10_local0 = 3.8 + 1
        f10_local1 = 2.6
    end
    if distance <= f10_local0 + 1 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, 3, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 100 then
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f10_local0, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_DashTarget, 3, TARGET_ENE_0, f10_local1, TARGET_SELF, 0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R2, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act21(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f11_local0 = actor:GetSp(TARGET_SELF)
    local f11_local1 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    f11_local1:TimingSetTimer(3, 5, AI_TIMING_SET__ACTIVATE)
    if actor:GetRandam_Int(1, 100) <= 70 and f11_local0 > 0 then
        f11_local1 = 3.8 + 1
        local f11_local2 = 3.1
        local f11_local3 = 100
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f11_local1 = 3.8 + 1
            f11_local2 = 2.6
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f11_local1, f11_local2, f11_local3)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act22(actor, goals, _)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    actor:GetMp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) >= 3.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 45, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_UpLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act23(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = actor:GetSp(TARGET_SELF)
    local f13_local1 = actor:GetMp(TARGET_SELF)
    if SpaceCheck(actor, goals, -90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 90, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if random1 <= 80 and f13_local0 > 0 and f13_local1 >= 0 then
        local f13_local2 = 2.5
        local f13_local3 = 2.5
        local f13_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f13_local2 = 2.5
            f13_local3 = 2.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, f13_local2, f13_local3, f13_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act24(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f14_local0 = actor:GetSp(TARGET_SELF)
    local f14_local1 = actor:GetMp(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 1 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, -135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif SpaceCheck(actor, goals, 135, actor:GetStringIndexedNumber("Dist_Rolling")) == false then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownRight_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_DownLeft_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    if actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 0.5, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
        local f14_local2 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(45, 60), true, true, NPC_ATK_L1Hold)
        f14_local2:TimingSetTimer(10, 0.5, AI_TIMING_SET__ACTIVATE)
    elseif random1 <= 80 and f14_local0 > 0 and f14_local1 >= 0 then
        local f14_local2 = 2.5
        local f14_local3 = 2.5
        local f14_local4 = 60
        if actor:GetEquipWeaponIndex(ARM_R) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            f14_local2 = 2.5
            f14_local3 = 2.5
        end
        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 2, TARGET_ENE_0, f14_local2, f14_local3, f14_local4)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act25(arg0, goals, _)
    if not arg0:HasSpecialEffectId(TARGET_SELF, 18010) then
        arg0:ChangeEquipItem(2)
    else
        arg0:ChangeEquipItem(3)
    end
    if arg0:GetDist(TARGET_ENE_0) < 4 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Down_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    local f15_local0 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    f15_local0:TimingSetTimer(2, 10, AI_TIMING_SET__ACTIVATE)
    if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Left_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Right_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act40(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Float(2, 2)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f16_local0 = actor:GetSp(TARGET_SELF)
    local f16_local1 = -1
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, true, true, NPC_ATK_L2Hold)
    elseif actor:IsBothHandMode(TARGET_SELF) then
        local f16_local2 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, true, true, f16_local1)
        f16_local2:SetTargetRange(1, 4, 8)
    elseif distance < 5 and f16_local0 > 30 then
        local f16_local2 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, true, true, NPC_ATK_L1Hold)
        f16_local2:TimingSetTimer(10, 0.6, AI_TIMING_SET__ACTIVATE)
    else
        local f16_local2 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, true, true, f16_local1)
        f16_local2:SetTargetRange(1, 4, 8)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act41(actor, goals, _)
    local random0 = actor:GetRandam_Float(1, 1.5)
    local distance = actor:GetDist(TARGET_ENE_0) + 2
    local f17_local0 = 0
    local f17_local1 = 100
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
    elseif not actor:IsBothHandMode(TARGET_SELF) then
        distance = 6.5
    else
        distance = 6.5
    end
    if random1 <= f17_local0 then
    end
    if random2 <= f17_local1 then
    end
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        local is_walking = false
        local action = -1
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, distance, TARGET_ENE_0, is_walking, action)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act42(actor, goals, _)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 3020)
    actor:ChangeEquipItem(0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act43(arg0, goals, _)
    arg0:ChangeEquipItem(1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ButtonSquare, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act44(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyRight, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act45(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act46(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture00, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act47(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_Gesture03, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act50(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Float(2, 2.5)
    local random1 = actor:GetRandam_Int(0, 1)
    local random2 = actor:GetRandam_Int(45, 60)
    local random3 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f24_local0 = actor:GetSp(TARGET_SELF)
    local f24_local1 = 50
    local f24_local2 = -1
    if actor:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ArrowKeyLeft, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    elseif not actor:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonTriangle, TARGET_ENE_0, 999, 0, 0)
    end
    if distance < 2 and f24_local1 < f24_local0 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, true, true, NPC_ATK_L1Hold)
    elseif distance < 7 and f24_local1 < f24_local0 then
        if distance > 2.7 + 0 + 1 then
            local f24_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3.5, TARGET_ENE_0, 2.7 + 0 + 0.5, TARGET_SELF, true, NPC_ATK_L2)
            f24_local3:SetTargetRange(0, 2.7, 6)
        end
        local f24_local3 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, true, true, NPC_ATK_L2Hold)
        f24_local3:SetTargetRange(0, 2.7, 6)
        if random3 <= 15 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, random1, random2, true, true, f24_local2)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_Act80(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Float(1, 1.5)
    actor:GetRandam_Int(0, 1)
    actor:GetRandam_Int(45, 60)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_Guard, WaitTime, NPC_ATK_L1Hold, TARGET_ENE_0, true, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function NPC_Yellow_Substitute_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local f29_local0 = actor:GetSp(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) then
        if actor:IsTargetOutOfRangeInterruptSlot(0) and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            if distance < 4 then
                goals:ClearSubGoal()
                if random0 <= 50 or f0_local0 == false then
                    if f29_local0 > 30 then
                        local f29_local1 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
                        f29_local1:SetTargetRange(3, -1, 2.5 + 0.5)
                    else
                        local f29_local1 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
                        f29_local1:SetTargetRange(3, -1, 2.7 - 1)
                    end
                elseif random0 <= 75 then
                    if f29_local0 > 30 then
                        local f29_local1 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                        f29_local1:TimingSetTimer(3, 5, AI_TIMING_SET__ACTIVATE)
                        goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, 3.8 + 1, 2.6, 100)
                    else
                        local f29_local1 = goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                        f29_local1:TimingSetTimer(3, 5, AI_TIMING_SET__ACTIVATE)
                    end
                else
                    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, NPC_ATK_Up_ButtonXmark, TARGET_ENE_0, 999, 0, 0)
                    goals:AddSubGoal(GOAL_COMMON_NPCStepAttack, 10, TARGET_ENE_0, 3.8 + 1, 2.6, 100)
                end
                return true
            elseif actor:IsFinishTimer(4) then
                goals:ClearSubGoal()
                local f29_local1 = goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
                f29_local1:SetTargetRange(2, 2.7 + 0, 999)
                actor:SetTimer(4, actor:GetRandam_Float(0.5, 3))
                return true
            end
        end
        if actor:IsTargetOutOfRangeInterruptSlot(2) and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            if f29_local0 > 30 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
                return true
            elseif f29_local0 > 0 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
                return true
            end
        end
        if actor:IsTargetOutOfRangeInterruptSlot(3) and actor:GetEquipWeaponIndex(ARM_L) == WEP_Primary and actor:IsBothHandMode(TARGET_SELF) then
            if f29_local0 > 30 and distance > 6 and actor:IsFinishTimer(4) then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R1, TARGET_ENE_0, 999, 0, 0)
                actor:SetTimer(4, actor:GetRandam_Float(0.5, 3))
                return true
            elseif f29_local0 > 20 and distance >= 2.7 + 0 then
                goals:ClearSubGoal()
                NPC_Yellow_Substitute_Act50(actor, goals, paramTbl)
                return true
            end
        end
        if actor:IsTargetOutOfRangeInterruptSlot(1) then
            goals:ClearSubGoal()
            actor:Replaning()
        end
    end
    if not actor:IsBothHandMode(TARGET_SELF) and actor:IsInterupt(INTERUPT_ParryTiming) and actor:IsTargetGuard(TARGET_SELF) and actor:IsFinishTimer(10) and distance <= 2 then
        actor:SetTimer(10, 3)
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 0.5, NPC_ATK_L2, TARGET_ENE_0, 999, 0, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_SuccessParry) then
        goals:ClearSubGoal()
        local f29_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
        f29_local1:SetLifeEndSuccess(true)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_GuardBreak) then
        goals:ClearSubGoal()
        if actor:HasSpecialEffectId(TARGET_SELF, 100250) then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_L2Hold_R2, TARGET_ENE_0, 999, 0, 0)
        elseif distance < 1.5 then
            local f29_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, -1, TARGET_SELF, false, 0)
            f29_local1:SetLifeEndSuccess(true)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, NPC_ATK_R1, TARGET_ENE_0, 999, 0, -1)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_FindAttack) and distance < 1.8 and random0 <= 60 and f29_local0 > 60 then
        goals:ClearSubGoal()
        NPC_Yellow_Substitute_Act23(actor, goals)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) then
        if random0 <= 70 and f29_local0 >= 20 and actor:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 20, 999) then
            goals:ClearSubGoal()
            if random1 < 65 then
                NPC_Yellow_Substitute_Act22(actor, goals, paramTbl)
            else
                NPC_Yellow_Substitute_Act23(actor, goals, paramTbl)
            end
            return true
        elseif not actor:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 20, 999) and distance >= 4 then
            goals:ClearSubGoal()
            NPC_Yellow_Substitute_Act20(actor, goals, paramTbl)
        end
    end
    return false
end
