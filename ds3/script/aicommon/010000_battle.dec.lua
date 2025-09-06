RegisterTableGoal(GOAL_ishijunTest10000_Battle, "ishijunTest10000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_ishijunTest10000_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:SetNumber(1, 0)
    actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    probabilities[1] = 0
    probabilities[2] = 100
    probabilities[3] = 0
    probabilities[4] = 0
    probabilities[5] = 0
    probabilities[6] = 0
    probabilities[7] = 0
    probabilities[8] = 0
    probabilities[9] = 0
    probabilities[10] = 0
    probabilities[11] = 0
    probabilities[12] = 0
    probabilities[13] = 0
    probabilities[14] = 0
    probabilities[15] = 0
    probabilities[16] = 0
    probabilities[17] = 0
    probabilities[18] = 0
    probabilities[20] = 0
    probabilities[21] = 0
    probabilities[22] = 0
    probabilities[23] = 0
    probabilities[25] = 0
    probabilities[26] = 0
    probabilities[30] = 0
    probabilities[31] = 0
    probabilities[32] = 0
    probabilities[33] = 0
    probabilities[34] = 0
    probabilities[35] = 0
    probabilities[36] = 0
    probabilities[37] = 0
    probabilities[38] = 0
    probabilities[39] = 0
    probabilities[40] = 0
    acts[1] = REGIST_FUNC(actor, goals, ishijunTest10000_Act01)
    acts[2] = REGIST_FUNC(actor, goals, ishijunTest10000_Act02)
    acts[3] = REGIST_FUNC(actor, goals, ishijunTest10000_Act03)
    acts[4] = REGIST_FUNC(actor, goals, ishijunTest10000_Act04)
    acts[5] = REGIST_FUNC(actor, goals, ishijunTest10000_Act05)
    acts[6] = REGIST_FUNC(actor, goals, ishijunTest10000_Act06)
    acts[7] = REGIST_FUNC(actor, goals, ishijunTest10000_Act07)
    acts[8] = REGIST_FUNC(actor, goals, ishijunTest10000_Act08)
    acts[9] = REGIST_FUNC(actor, goals, ishijunTest10000_Act09)
    acts[10] = REGIST_FUNC(actor, goals, ishijunTest10000_Act10)
    acts[11] = REGIST_FUNC(actor, goals, ishijunTest10000_Act11)
    acts[12] = REGIST_FUNC(actor, goals, ishijunTest10000_Act12)
    acts[13] = REGIST_FUNC(actor, goals, ishijunTest10000_Act13)
    acts[14] = REGIST_FUNC(actor, goals, ishijunTest10000_Act14)
    acts[15] = REGIST_FUNC(actor, goals, ishijunTest10000_Act15)
    acts[16] = REGIST_FUNC(actor, goals, ishijunTest10000_Act16)
    acts[17] = REGIST_FUNC(actor, goals, ishijunTest10000_Act17)
    acts[18] = REGIST_FUNC(actor, goals, ishijunTest10000_Act18)
    acts[20] = REGIST_FUNC(actor, goals, ishijunTest10000_Act20)
    acts[21] = REGIST_FUNC(actor, goals, ishijunTest10000_Act21)
    acts[22] = REGIST_FUNC(actor, goals, ishijunTest10000_Act22)
    acts[23] = REGIST_FUNC(actor, goals, ishijunTest10000_Act23)
    acts[25] = REGIST_FUNC(actor, goals, ishijunTest10000_Act25)
    acts[26] = REGIST_FUNC(actor, goals, ishijunTest10000_Act26)
    acts[30] = REGIST_FUNC(actor, goals, ishijunTest10000_Act30)
    acts[31] = REGIST_FUNC(actor, goals, ishijunTest10000_Act31)
    acts[32] = REGIST_FUNC(actor, goals, ishijunTest10000_Act32)
    acts[33] = REGIST_FUNC(actor, goals, ishijunTest10000_Act33)
    acts[34] = REGIST_FUNC(actor, goals, ishijunTest10000_Act34)
    acts[35] = REGIST_FUNC(actor, goals, ishijunTest10000_Act35)
    acts[36] = REGIST_FUNC(actor, goals, ishijunTest10000_Act36)
    acts[37] = REGIST_FUNC(actor, goals, ishijunTest10000_Act37)
    acts[38] = REGIST_FUNC(actor, goals, ishijunTest10000_Act38)
    acts[39] = REGIST_FUNC(actor, goals, ishijunTest10000_Act39)
    acts[40] = REGIST_FUNC(actor, goals, ishijunTest10000_Act40)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, ishijunTest10000_ActAfter_AdjustSpace), f2_local0)
end

function ishijunTest10000_Act01(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act02(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act03(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 10, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act04(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 0, arg0:GetRandam_Int(30, 45), true, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act05(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 1, arg0:GetRandam_Int(30, 45), true, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act06(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 2, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act07(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 10, TARGET_ENE_0, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act08(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, 0, arg0:GetRandam_Int(30, 45), false, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act09(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, 1, arg0:GetRandam_Int(30, 45), false, true, -1)
end

function ishijunTest10000_Act10(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act11(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act12(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3002, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act13(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act14(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, DIST_None, 0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act15(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, false, -1)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act16(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act17(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act18(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, DIST_None, 0)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act21(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act22(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act23(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act25(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act26(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 10, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_Wait, 5, TARGET_NONE, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act30(arg0, goals, _)
    if arg0:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, walk, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act31(arg0, goals, _)
    if arg0:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 10, TARGET_ENE_0, walk, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act32(arg0, goals, _)
    if arg0:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 0, arg0:GetRandam_Int(30, 45), walk, true, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act33(arg0, goals, _)
    if arg0:IsBothHandMode(TARGET_ENE_0) == true then
        walk = true
    else
        walk = false
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 10, TARGET_ENE_0, 1, arg0:GetRandam_Int(30, 45), walk, true, 9910)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act34(arg0, goals, _)
    if arg0:IsBothHandMode(TARGET_ENE_0) == true then
        goals:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_ENE_0, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_ENE_0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act35(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_ENE_0, true, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act36(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    local f33_local0 = goals:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0)
    f33_local0:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act37(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    local f34_local0 = goals:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0)
    f34_local0:TimingSetNumber(1, 2, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act38(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    local f35_local0 = goals:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0)
    f35_local0:TimingSetNumber(1, 3, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act39(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, true, -1)
    local f36_local0 = goals:AddSubGoal(GOAL_COMMON_Guard, 3, 9910, TARGET_SELF, true, 0)
    f36_local0:TimingSetNumber(1, 4, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_Act40(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3015, TARGET_ENE_0, DIST_None, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, DIST_None, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, 4, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ishijunTest10000_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_ishijunTest10000_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    if actor:IsInterupt(INTERUPT_FindAttack) and actor:GetNumber(1) == 1 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and actor:GetNumber(1) == 2 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_OnCreateDamage) and actor:GetNumber(1) == 3 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2, TARGET_ENE_0, 20, TARGET_ENE_0, true, -1)
        return true
    elseif actor:IsInterupt(INTERUPT_UseItem) and actor:GetNumber(1) == 4 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, DIST_None, 0, 90)
        return true
    else
        return false
    end
end

RegisterTableGoal(GOAL_ishijunTest10000_AfterAttackAct, "ishijunTest10000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_ishijunTest10000_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetStringIndexedNumber("DistMin_AAA", -999)
    actor:SetStringIndexedNumber("DistMax_AAA", 7)
    actor:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    actor:SetStringIndexedNumber("Angle_AAA", 180)
    actor:SetStringIndexedNumber("DistMin_Inter_AAA", 1)
    actor:SetStringIndexedNumber("DistMax_Inter_AAA", 10)
    actor:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    actor:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    if distance >= 5 then
        actor:SetStringIndexedNumber("Odds_Guard_AAA", 80)
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 70)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
    elseif distance >= 2 then
        actor:SetStringIndexedNumber("Odds_Guard_AAA", 80)
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 50)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 10)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 10)
    else
        actor:SetStringIndexedNumber("Odds_Guard_AAA", 80)
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 50)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 10)
        actor:SetStringIndexedNumber("Odds_Back_AAA", 10)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 5)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BsAndSide_AAA", 15)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
