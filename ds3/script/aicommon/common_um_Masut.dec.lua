function MSI_AfterAttakAct_Debug(arg0, goals, arg2)
    local f1_local0 = arg0:GetStringIndexedNumber("DistMin_AAA")
    local f1_local1 = arg0:GetStringIndexedNumber("DistMax_AAA")
    local f1_local2 = arg0:GetStringIndexedNumber("BaseDir_AAA")
    local f1_local3 = arg0:GetStringIndexedNumber("Angle_AAA")
    local f1_local4 = arg0:GetStringIndexedNumber("Odds_Guard_AAA")
    local f1_local5 = arg0:GetStringIndexedNumber("Odds_NoAct_AAA")
    local f1_local6 = arg0:GetStringIndexedNumber("Odds_BackAndSide_AAA")
    local f1_local7 = arg0:GetStringIndexedNumber("Odds_Back_AAA")
    local f1_local8 = arg0:GetStringIndexedNumber("Odds_Backstep_AAA")
    local f1_local9 = arg0:GetStringIndexedNumber("Odds_Sidestep_AAA")
    local f1_local10 = arg0:GetStringIndexedNumber("Odds_BitWait_AAA")
    local f1_local11 = arg0:GetStringIndexedNumber("Odds_BsAndSide_AAA")
    local f1_local12 = arg0:GetStringIndexedNumber("Odds_BsAndSs_AAA")
    if f1_local2 == 1 then
        f1_local2 = 0
    elseif f1_local2 == 2 then
        f1_local2 = 180
    elseif f1_local2 == 3 then
        f1_local2 = -90
    elseif f1_local2 == 4 then
        f1_local2 = 90
    else
    end
    goals:AddSubGoal(arg2, 20, f1_local0, f1_local1, f1_local2, f1_local3, f1_local4, f1_local5, f1_local6, f1_local7, f1_local8, f1_local9, f1_local10, f1_local11, f1_local12)
end

function MSI_SetValue(actor, _, _, arg3, arg4, arg5, arg6, arg7, arg8)
    local target = num_0
    local distance = actor:GetDist(target)
    if arg5 < distance and distance < arg6 and actor:IsInsideTarget(target, arg7, arg8) then
        return arg3
    else
        return arg4
    end
end

function MSI_Probability_Compare_Int(arg0, arg1, arg2, arg3)
    if arg2 == nil then
        arg2 = 1
    end
    if arg3 == nil then
        arg3 = 100
    end
    if arg0:GetRandam_Int(arg2, arg3) <= arg1 then
        return true
    else
        return false
    end
end

function MSI_Probability_Compare_Int(arg0, arg1, arg2, arg3)
    if arg2 == nil then
        arg2 = 1
    end
    if arg3 == nil then
        arg3 = 100
    end
    if arg0:GetRandam_Float(arg2, arg3) <= arg1 then
        return true
    else
        return false
    end
end

function MSI_InsideDir(arg0, _, arg2, arg3, arg4)
    local f5_local0 = nil
    if arg2 == TARGET_SELF then
        f5_local0 = arg0:GetRelativeAngleFromTarget(TARGET_ENE_0)
    elseif arg2 == TARGET_ENE_0 then
        f5_local0 = arg0:GetToTargetAngle(TARGET_ENE_0)
    else
        return false
    end
    local f5_local1 = nil
    if arg3 < 0 then
        f5_local1 = -1
    else
        f5_local1 = 1
    end
    if not (arg3 + arg4 / -2 > f5_local0 or f5_local0 > arg3 + arg4 / 2) or arg3 + arg4 / -2 <= f5_local0 + 360 * f5_local1 and f5_local0 + 360 * f5_local1 <= arg3 + arg4 / 2 then
        return true
    else
        return false
    end
end

function MSI_DbgSetaiNumber(arg0, arg1, arg2)
    if arg0:GetNumber(arg2) == 0 then
        return arg0:GetNumber(arg1)
    elseif arg0:GetNumber(arg2) == 1 then
        return arg0:GetNumber(arg1) * -1
    else
    end
end

function MSI_Dumy(_, _, _)
end

function MSI_SelectStepAndGuard_FindAttackSimple(arg0, arg1, arg2, arg3)
    if arg0:IsInterupt(INTERUPT_FindAttack) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        return Select_StepAndGuard(arg0, arg1, arg2, arg3, 0, 50, 25, 25, arg0:GetRandam_Float(2, 4), 0, 60, 20, 20, 0, 0, 0, 180, 0, 180, -999, 3, false)
    else
        return false
    end
end

function MSI_SelectStepAndGuard_FindAttackNormal(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
    if arg0:IsInterupt(INTERUPT_FindAttack) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 50
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 25
        end
        if arg6 == nil or arg6 < 0 then
            arg6 = 25
        end
        if arg7 == nil or arg7 < 0 then
            arg7 = 60
        end
        if arg8 == nil or arg8 < 0 then
            arg8 = 20
        end
        if arg9 == nil or arg9 < 0 then
            arg9 = 20
        end
        if arg10 == nil or arg10 < 0 then
            arg10 = 0
        end
        if arg11 == nil then
            arg11 = 3
        end
        return Select_StepAndGuard(arg0, arg1, arg2, arg3, 0, arg4, arg5, arg6, arg0:GetRandam_Float(2, 4), 0, arg7, arg8, arg9, arg10, 0, 0, 180, 0, 180, -999, arg11, false)
    else
        return false
    end
end

function MSI_SelectStepAndGuard_FindAttack(actor, arg1, arg2, arg3, arg4, arg5, arg6, random, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16)
    if actor:IsInterupt(INTERUPT_FindAttack) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 50
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 25
        end
        if arg6 == nil or arg6 < 0 then
            arg6 = 25
        end
        if random == nil then
            random = actor:GetRandam_Float(2, 4)
        end
        if arg8 == nil or arg8 < 0 then
            arg8 = 60
        end
        if arg9 == nil or arg9 < 0 then
            arg9 = 20
        end
        if arg10 == nil or arg10 < 0 then
            arg10 = 20
        end
        if arg11 == nil or arg11 < 0 then
            arg11 = 0
        end
        if arg12 == nil then
            arg12 = 0
        end
        if arg13 == nil or arg13 < 0 then
            arg13 = 180
        end
        if arg14 == nil then
            arg14 = 0
        end
        if arg15 == nil or arg15 < 0 then
            arg15 = 180
        end
        if arg16 == nil then
            arg16 = 3
        end
        return Select_StepAndGuard(actor, arg1, arg2, arg3, 0, arg4, arg5, arg6, random, 0, arg8, arg9, arg10, arg11, 0, arg12, arg13, arg14, arg15, -999, arg16, false)
    else
        return false
    end
end

function MSI_Interrupt_DamagedAct_Simple(arg0, arg1, arg2, arg3)
    if arg0:IsInterupt(INTERUPT_Damaged) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        return Select_StepAndGuard(arg0, arg1, arg2, arg3, 0, 50, 25, 25, arg0:GetRandam_Float(2, 4), 0, 60, 20, 20, 0, 0, 0, 240, 0, 360, -999, 3, true)
    else
        return false
    end
end

function MSI_Interrupt_DamagedAct_Normal(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
    if arg0:IsInterupt(INTERUPT_Damaged) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 50
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 25
        end
        if arg6 == nil or arg6 < 0 then
            arg6 = 25
        end
        if arg7 == nil or arg7 < 0 then
            arg7 = 60
        end
        if arg8 == nil or arg8 < 0 then
            arg8 = 20
        end
        if arg9 == nil or arg9 < 0 then
            arg9 = 20
        end
        if arg10 == nil or arg10 < 0 then
            arg10 = 0
        end
        return Select_StepAndGuard(arg0, arg1, arg2, arg3, 0, arg4, arg5, arg6, arg0:GetRandam_Float(2, 4), 0, arg7, arg8, arg9, arg10, 0, 0, 240, 0, 360, -999, 3, true)
    else
        return false
    end
end

function MSI_Interrupt_DamagedAct(actor, arg1, arg2, arg3, arg4, arg5, arg6, random, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15)
    if actor:IsInterupt(INTERUPT_Damaged) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 50
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 25
        end
        if arg6 == nil or arg6 < 0 then
            arg6 = 25
        end
        if random == nil then
            random = actor:GetRandam_Float(2, 4)
        end
        if arg8 == nil or arg8 < 0 then
            arg8 = 60
        end
        if arg9 == nil or arg9 < 0 then
            arg9 = 20
        end
        if arg10 == nil or arg10 < 0 then
            arg10 = 20
        end
        if arg11 == nil or arg11 < 0 then
            arg11 = 0
        end
        if arg12 == nil then
            arg12 = 0
        end
        if arg13 == nil or arg13 < 0 then
            arg13 = 240
        end
        if arg14 == nil then
            arg14 = 3
        end
        if arg15 == nil then
        end
        return Select_StepAndGuard(actor, arg1, arg2, arg3, 0, arg4, arg5, arg6, random, 0, arg8, arg9, arg10, arg11, 0, arg12, arg13, 0, 360, -999, arg14, true)
    else
        return false
    end
end

function MSI_Interrupt_ReboundByOpponentGuardAct_Simple(arg0, arg1, arg2, arg3)
    if arg0:IsInterupt(INTERUPT_ReboundByOpponentGuard) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil then
        end
        return Select_StepAndGuard(arg0, arg1, arg2, 0, 0, 50, 25, 25, 0, 0, 0, 0, 0, 0, 0, 0, 360, 0, 360, -999, 3, false)
    else
        return false
    end
end

function MSI_Interrupt_ReboundByOpponentGuardAct_Normal(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
    if arg0:IsInterupt(INTERUPT_ReboundByOpponentGuard) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 50
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 25
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 25
        end
        if arg6 == nil then
        end
        return Select_StepAndGuard(arg0, arg1, arg2, 0, 0, arg3, arg4, arg5, 0, 0, 0, 0, 0, 0, 0, 0, 360, 0, 360, -999, 3, false)
    else
        return false
    end
end

function MSI_Interrupt_ReboundByOpponentGuardAct(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    if arg0:IsInterupt(INTERUPT_ReboundByOpponentGuard) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 50
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 25
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 25
        end
        if arg6 == nil then
            arg6 = 3
        end
        if arg7 == nil then
        end
        return Select_StepAndGuard(arg0, arg1, arg2, 0, 0, arg3, arg4, arg5, 0, 0, 0, 0, 0, 0, 0, 0, 360, 0, 360, -999, arg6, false)
    else
        return false
    end
end

function MSI_Interrupt_ShootAct_Simple(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
    if arg0:IsInterupt(INTERUPT_Shoot) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        if arg4 == nil then
            arg4 = 0
        end
        if arg5 == nil then
            arg5 = 0
        end
        if arg6 == nil then
            arg6 = false
        end
        return Select_StepAndGuard(arg0, arg1, arg2, arg3, 0, 0, 50, 50, arg0:GetRandam_Float(2, 4), 100, 0, 0, 0, 0, 0, 0, 120, 0, 90, arg4, arg5, arg6)
    else
        return false
    end
end

function MSI_Interrupt_ShootAct_Normal(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12)
    if arg0:IsInterupt(INTERUPT_Shoot) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 0
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 50
        end
        if arg6 == nil or arg6 < 0 then
            arg6 = 50
        end
        if arg7 == nil or arg7 < 0 then
            arg7 = 100
        end
        if arg8 == nil or arg8 < 0 then
            arg8 = 0
        end
        if arg9 == nil or arg9 < 0 then
            arg9 = 0
        end
        if arg10 == nil then
            arg10 = 0
        end
        if arg11 == nil then
            arg11 = 0
        end
        if arg12 == nil then
        end
        return Select_StepAndGuard(arg0, arg1, arg2, arg3, 0, arg4, arg5, arg6, arg0:GetRandam_Float(2, 4), arg7, 0, 0, 0, arg8, arg9, 0, 120, 0, 90, arg10, arg11, false)
    else
        return false
    end
end

function MSI_Interrupt_ShootAct(actor, arg1, arg2, arg3, arg4, arg5, arg6, random, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17)
    if actor:IsInterupt(INTERUPT_Shoot) then
        if arg2 == nil or arg2 < 0 then
            arg2 = 0
        end
        if arg3 == nil or arg3 < 0 then
            arg3 = 0
        end
        if arg4 == nil or arg4 < 0 then
            arg4 = 0
        end
        if arg5 == nil or arg5 < 0 then
            arg5 = 50
        end
        if arg6 == nil or arg6 < 0 then
            arg6 = 50
        end
        if random == nil then
            random = actor:GetRandam_Float(2, 4)
        end
        if arg8 == nil or arg8 < 0 then
            arg8 = 100
        end
        if arg9 == nil or arg9 < 0 then
            arg9 = 0
        end
        if arg10 == nil or arg10 < 0 then
            arg10 = 0
        end
        if arg11 == nil then
            arg11 = 0
        end
        if arg12 == nil or arg12 < 0 then
            arg12 = 120
        end
        if arg13 == nil then
            arg13 = 0
        end
        if arg14 == nil or arg14 < 0 then
            arg14 = 90
        end
        if arg15 == nil then
            arg15 = 0
        end
        if arg16 == nil then
            arg16 = 0
        end
        if arg17 == nil then
            arg17 = false
        end
        return Select_StepAndGuard(actor, arg1, arg2, arg3, 0, arg4, arg5, arg6, random, arg8, 0, 0, 0, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17)
    else
        return false
    end
end

function Select_StepAndGuard(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, _, arg17, arg18, arg19, arg20, arg21)
    if actor:IsStartAttack() == false or arg21 == true then
        local distance = actor:GetDist(TARGET_ENE_0)
        local f20_local0 = actor:GetToTargetAngle(TARGET_ENE_0)
        local f20_local1 = actor:GetRelativeAngleFromTarget(TARGET_ENE_0)
        local f20_local2 = nil
        if arg15 < 0 then
            f20_local2 = -1
        else
            f20_local2 = 1
        end
        local f20_local3 = nil
        if arg17 < 0 then
            f20_local3 = -1
        else
            f20_local3 = 1
        end
        if arg19 <= distance and distance <= arg20 and (not (arg15 + arg18 / -2 > f20_local0 or f20_local0 > arg15 + arg18 / 2) or arg15 + arg18 / -2 <= f20_local0 + 360 * f20_local2 and f20_local0 + 360 * f20_local2 <= arg15 + arg18 / 2) and (not (arg17 + arg18 / -2 > f20_local1 or f20_local1 > arg17 + arg18 / 2) or arg17 + arg18 / -2 <= f20_local1 + 360 * f20_local3 and f20_local1 + 360 * f20_local3 <= arg17 + arg18 / 2) then
            local f20_local4 = {}
            local f20_local5 = 1
            f20_local4[f20_local5] = arg2
            f20_local5 = f20_local5 + 1
            f20_local4[f20_local5] = arg3
            f20_local5 = f20_local5 + 1
            if arg2 + arg3 < 100 then
                f20_local4[f20_local5] = 100 - arg2 + arg3
            end
            local f20_local6 = SelectOddsIndex(actor, f20_local4)
            if f20_local6 == 1 then
                goals:ClearSubGoal()
                return MSI_Select_Step(actor, goals, 1, arg4, arg5, arg6, arg7)
            elseif f20_local6 == 2 then
                goals:ClearSubGoal()
                return MSI_Select_Guard(actor, goals, arg8, arg9, arg10, arg11, arg12, arg13, 1, 5, arg14)
            elseif f20_local6 == 3 then
                return false
            end
        end
    end
    return false
end

function MSI_Select_Step(arg0, goals, arg2, arg3, arg4, arg5, arg6)
    local f21_local0 = {}
    local f21_local1 = {[4] = f21_local5, [3] = f21_local4, [2] = f21_local3, [1] = f21_local2}
    local f21_local2, f21_local3, f21_local4, f21_local5 = MSI_Probe_Safety(arg0, goals, TARGET_SELF, arg0:GetStringIndexedNumber("Dist_BackStep"), arg0:GetStringIndexedNumber("Dist_BackStep"), arg0:GetStringIndexedNumber("Dist_SideStep"), arg0:GetStringIndexedNumber("Dist_SideStep"))
    for f21_local2 = {arg3, arg4, arg5, arg6}, 4, 1 - 1 do
        if f21_local2[f21_local3] <= 0 or f21_local1[f21_local3] == 0 then
            f21_local0[f21_local3] = 0
        else
            f21_local0[f21_local3] = f21_local2[f21_local3]
        end
    end
    f21_local3 = SelectOddsIndex(arg0, f21_local0)
    if f21_local3 == 1 then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, arg2, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_F, -1)
    elseif f21_local3 == 2 then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, arg2, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, -1)
    elseif f21_local3 == 3 then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, arg2, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, -1)
    elseif f21_local3 == 4 then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, arg2, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, -1)
    end
    return true

end

function MSI_Select_Guard(arg0, goals, arg2, arg3, arg4, arg5, arg6, arg7, distance0, distance1, arg10)
    local f22_local0 = {}
    local f22_local1 = {[4] = f22_local9, [3] = is_walking, [2] = f22_local8, [1] = i, [5] = 1}
    local f22_local2 = 1
    local f22_local3 = 1
    local f22_local4 = 1
    local f22_local5 = 1
    local f22_local6 = {arg3, arg4, arg5, arg6, arg7}
    for i, f22_local8, is_walking, f22_local9 = MSI_Probe_Safety(arg0, goals, TARGET_SELF, f22_local2, f22_local3, f22_local4, f22_local5), 5, 1 - 1 do
        if f22_local6[i] <= 0 or f22_local1[i] == 0 then
            f22_local0[i] = 0
        else
            f22_local0[i] = f22_local6[i]
        end
    end
    local i = SelectOddsIndex(arg0, f22_local0)
    if i == 1 then
        is_walking = true
        if arg0:GetRandam_Int(1, 100) <= arg10 then
            is_walking = false
        end
        f22_local9 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, arg2, TARGET_ENE_0, distance0, TARGET_SELF, is_walking, 9910)
        f22_local9:SetLifeEndSuccess(true)
    elseif i == 2 then
        f22_local8 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, arg2, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
        f22_local8:SetLifeEndSuccess(true)
    elseif i == 3 then
        f22_local8 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, arg2, TARGET_ENE_0, 1, 45, true, true, 9910)
        f22_local8:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    elseif i == 4 then
        f22_local8 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, arg2, TARGET_ENE_0, 0, 45, true, true, 9910)
        f22_local8:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    elseif i == 5 then
        f22_local8 = goals:AddSubGoal(GOAL_COMMON_Guard, arg2, 9910, TARGET_ENE_0, true, 0)
        f22_local8:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    end
    return true

end

function MSI_Probe_Safety(arg0, _, arg2, arg3, arg4, arg5, arg6)
    local f23_local0 = arg0:GetMapHitRadius(TARGET_SELF)
    local f23_local1 = 0
    local f23_local2 = 0
    local f23_local3 = 0
    local f23_local4 = 0
    if arg3 <= arg0:GetExistMeshOnLineDistEx(arg2, AI_DIR_TYPE_F, arg3 + 3, f23_local0, f23_local0) then
        f23_local1 = 1
    end
    if arg4 <= arg0:GetExistMeshOnLineDistEx(arg2, AI_DIR_TYPE_B, arg4 + 3, f23_local0, f23_local0) then
        f23_local2 = 1
    end
    if arg5 <= arg0:GetExistMeshOnLineDistEx(arg2, AI_DIR_TYPE_L, arg5 + 3, f23_local0, f23_local0) then
        f23_local3 = 1
    end
    if arg6 <= arg0:GetExistMeshOnLineDistEx(arg2, AI_DIR_TYPE_R, arg6 + 3, f23_local0, f23_local0) then
        f23_local4 = 1
    end
    return f23_local1, f23_local2, f23_local3, f23_local4
end

function MSI_Select_Attack(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23, arg24, arg25, arg26, arg27, arg28, arg29, arg30, arg31)
    local f24_local0 = {arg2, arg8, arg14, arg20, arg26}
    local f24_local1 = {arg3, arg9, arg15, arg21, arg27}
    local f24_local2 = {arg4, arg10, arg16, arg22, arg28}
    local f24_local3 = {arg5, arg11, arg17, arg23, arg29}
    local f24_local4 = {arg6, arg12, arg18, arg24, arg30}
    local f24_local5 = {arg7, arg13, arg19, arg25, arg31}
    local f24_local6 = table.getn(f24_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    for i = actor:GetToTargetAngle(TARGET_ENE_0), f24_local6, 1 - 1 do
        if f24_local2[f24_local9] < distance and distance <= f24_local3[f24_local9] and (not (f24_local4[f24_local9] + f24_local5[f24_local9] / -2 > i or i > f24_local4[f24_local9] + f24_local5[f24_local9] / 2) or f24_local4[f24_local9] + f24_local5[f24_local9] / -2 <= i + 360 * flag1 and i + 360 * flag1 <= f24_local4[f24_local9] + f24_local5[f24_local9] / 2) and actor:GetRandam_Int(1, 100) <= f24_local1[f24_local9] then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, f24_local0[f24_local9], TARGET_ENE_0, 999, 0, -1, 180, 180)
            return true
        end
    end
    return false

end

function MSI_Counter_Act(actor, goals, arg2, action, arg4)
    if arg2 == nil then
        arg2 = 4
    end
    local random = actor:GetRandam_Int(0, 99)
    local f25_local0 = actor:GetNumber(15)
    if actor:IsFinishTimer(15) == true then
        f25_local0 = arg2
        actor:SetNumber(15, 0)
    end
    actor:SetTimer(15, arg4)
    if f25_local0 == 0 then
        f25_local0 = arg2
    end
    actor:SetNumber(15, f25_local0 * 2)
    if f25_local0 >= 100 then
        actor:SetNumber(15, 100)
    end
    if random < actor:GetNumber(15) then
        actor:SetNumber(15, 0)
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 0.5, action, TARGET_ENE_0, DIST_None, 0, 180, 180, 180, 180)
        return true
    else
        return false
    end
end
