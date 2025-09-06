function CommonNPC_ChangeWepL1(arg0, goals)
    if arg0:GetEquipWeaponIndex(ARM_L) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_L1, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepR1(arg0, goals)
    if arg0:GetEquipWeaponIndex(ARM_R) ~= WEP_Primary then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_R1, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepL2(arg0, goals)
    if arg0:GetEquipWeaponIndex(ARM_L) ~= WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_L2, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepR2(arg0, goals)
    if arg0:GetEquipWeaponIndex(ARM_R) ~= WEP_Secondary then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_R2, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_SwitchBothHandMode(arg0, goals)
    if not arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_SwitchWep, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_SwitchOneHandMode(arg0, goals)
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_SwitchWep, TARGET_NONE, DIST_None)
    end
end

function NPC_Approach_Act_Flex(actor, goals, distance0, arg3, arg4, arg5, arg6, arg7, arg8)
    if arg7 == nil then
        arg7 = 3
    end
    if arg8 == nil then
        arg8 = 8
    end
    local distance1 = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local is_walking = true
    if arg4 <= distance1 then
        is_walking = false
    elseif arg3 <= distance1 and random <= arg5 then
        is_walking = false
    end
    local action = -1
    if actor:GetRandam_Int(1, 100) <= arg6 then
        action = 4
    end
    if is_walking == true then
        life = arg7
    else
        life = arg8
    end
    if distance0 <= distance1 then
        if is_walking == true then
            distance0 = distance0 + actor:GetStringIndexedNumber("AddDistWalk")
        else
            distance0 = distance0 + actor:GetStringIndexedNumber("AddDistRun")
        end
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, life, TARGET_ENE_0, distance0, TARGET_SELF, is_walking, action)
    end
end

function NPC_KATATE_Switch(arg0, goals)
    if arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_NonspinningComboAttack, 10, NPC_ATK_SwitchWep, TARGET_ENE_0, DIST_None, 0)
    end
end

function NPC_RYOUTE_Switch(arg0, goals)
    if not arg0:IsBothHandMode(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_NonspinningComboAttack, 10, NPC_ATK_SwitchWep, TARGET_ENE_0, DIST_None, 0)
    end
end

function Damaged_StepCount_NPCPlayer(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Damaged) and distance < arg2 and random0 <= arg3 then
        goals:ClearSubGoal()
        if random1 <= arg6 then
            goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepB, TARGET_ENE_0, DIST_None, 0)
        elseif random1 <= arg6 + arg7 then
            goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepL, TARGET_ENE_0, DIST_None, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepR, TARGET_ENE_0, DIST_None, 0)
        end
        if random2 <= arg4 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttack, 10, arg5, TARGET_ENE_0, DIST_Middle, 0)
        end
        return true
    else
    end
end

function FindAttack_Step_NPCPlayer(actor, goals, arg2, arg3, arg4, arg5, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_FindAttack) and distance <= arg2 and random0 <= arg3 then
        goals:ClearSubGoal()
        if random1 <= arg4 then
            goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepB, TARGET_ENE_0, DIST_None, 0)
        elseif random1 <= arg4 + arg5 then
            goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepL, TARGET_ENE_0, DIST_None, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepR, TARGET_ENE_0, DIST_None, 0)
        end
        return true
    else
    end
end

function FindAttack_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_FindAttack) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function FindAttack_Step(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f13_local0 = GET_PARAM_IF_NIL_DEF(arg4, 50)
    local f13_local1 = GET_PARAM_IF_NIL_DEF(arg5, 25)
    GET_PARAM_IF_NIL_DEF(arg6, 25)
    local f13_local2 = GET_PARAM_IF_NIL_DEF(arg7, 3)
    if actor:IsInterupt(INTERUPT_FindAttack) and distance <= arg2 and random0 <= arg3 then
        goals:ClearSubGoal()
        if random1 <= f13_local0 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, f13_local2)
        elseif random1 <= f13_local0 + f13_local1 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, f13_local2)
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, f13_local2)
        end
        return true
    else
    end
end

function FindAttack_Guard(actor, goals, arg2, arg3, arg4, arg5, arg6)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f14_local0 = GET_PARAM_IF_NIL_DEF(arg4, 40)
    local f14_local1 = GET_PARAM_IF_NIL_DEF(arg5, 4)
    local distance1 = GET_PARAM_IF_NIL_DEF(arg6, 3)
    if actor:IsInterupt(INTERUPT_FindAttack) and distance0 <= arg2 and random0 <= arg3 then
        goals:ClearSubGoal()
        if random1 <= f14_local0 then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
        else
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, f14_local1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    else
    end
end

function FindAttack_Step_or_Guard(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    local f15_local0 = GET_PARAM_IF_NIL_DEF(arg5, 50)
    local f15_local1 = GET_PARAM_IF_NIL_DEF(arg6, 25)
    GET_PARAM_IF_NIL_DEF(arg7, 25)
    local f15_local2 = GET_PARAM_IF_NIL_DEF(arg8, 3)
    local f15_local3 = GET_PARAM_IF_NIL_DEF(arg9, 40)
    local f15_local4 = GET_PARAM_IF_NIL_DEF(arg10, 4)
    local distance1 = GET_PARAM_IF_NIL_DEF(arg11, 3)
    if actor:IsInterupt(INTERUPT_FindAttack) and distance0 <= arg2 and random0 <= arg3 then
        if random1 <= arg4 then
            goals:ClearSubGoal()
            if random2 <= f15_local0 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, f15_local2)
            elseif random2 <= f15_local0 + f15_local1 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, f15_local2)
            else
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, f15_local2)
            end
            return true
        end
        goals:ClearSubGoal()
        if random2 <= f15_local3 then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
        else
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, f15_local4, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    else
    end
end

function Damaged_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Damaged) and distance < arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function Damaged_Guard(actor, goals, arg2, arg3, arg4, arg5, arg6)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f17_local0 = GET_PARAM_IF_NIL_DEF(arg4, 40)
    local f17_local1 = GET_PARAM_IF_NIL_DEF(arg5, 4)
    local distance1 = GET_PARAM_IF_NIL_DEF(arg6, 3)
    if actor:IsInterupt(INTERUPT_Damaged) and distance0 <= arg2 and random0 <= arg3 then
        goals:ClearSubGoal()
        if random1 <= f17_local0 then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
        else
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, f17_local1, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    else
    end
end

function Damaged_Step(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f18_local0 = GET_PARAM_IF_NIL_DEF(arg4, 50)
    local f18_local1 = GET_PARAM_IF_NIL_DEF(arg5, 25)
    GET_PARAM_IF_NIL_DEF(arg6, 25)
    local f18_local2 = GET_PARAM_IF_NIL_DEF(arg7, 3)
    if actor:IsInterupt(INTERUPT_Damaged) and distance <= arg2 and random0 <= arg3 then
        goals:ClearSubGoal()
        if random1 <= f18_local0 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, f18_local2)
        elseif random1 <= f18_local0 + f18_local1 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, f18_local2)
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, f18_local2)
        end
        return true
    else
    end
end

function Damaged_Step_or_Guard(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    local f19_local0 = GET_PARAM_IF_NIL_DEF(arg5, 50)
    local f19_local1 = GET_PARAM_IF_NIL_DEF(arg6, 25)
    GET_PARAM_IF_NIL_DEF(arg7, 25)
    local f19_local2 = GET_PARAM_IF_NIL_DEF(arg8, 3)
    local f19_local3 = GET_PARAM_IF_NIL_DEF(arg9, 40)
    local f19_local4 = GET_PARAM_IF_NIL_DEF(arg10, 4)
    local distance1 = GET_PARAM_IF_NIL_DEF(arg11, 3)
    if actor:IsInterupt(INTERUPT_Damaged) and distance0 <= arg2 and random0 <= arg3 then
        if random1 <= arg4 then
            goals:ClearSubGoal()
            if random2 <= f19_local0 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, f19_local2)
            elseif random2 <= f19_local0 + f19_local1 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, f19_local2)
            else
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, f19_local2)
            end
            return true
        end
        goals:ClearSubGoal()
        if random2 <= f19_local3 then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
        else
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, 9910)
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, f19_local4, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    else
    end
end

function GuardBreak_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function GuardBreak_Attack(actor, goals, arg2, arg3, arg4)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, arg4, TARGET_ENE_0, DIST_Middle, 0)
        return true
    else
        return false
    end
end

function MissSwing_Int(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_MissSwing) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function MissSwing_Attack(actor, goals, arg2, arg3, arg4)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_MissSwing) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, arg4, TARGET_ENE_0, DIST_Middle, 0)
        return true
    else
        return false
    end
end

function UseItem_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_UseItem) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function Shoot_1kind(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    GET_PARAM_IF_NIL_DEF(bkStepPer, 50)
    GET_PARAM_IF_NIL_DEF(leftStepPer, 25)
    GET_PARAM_IF_NIL_DEF(rightStepPer, 25)
    GET_PARAM_IF_NIL_DEF(safetyDist, 3)
    if actor:IsInterupt(INTERUPT_Shoot) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function Shoot_2dist(actor, goals, arg2, arg3, arg4, arg5)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Shoot) then
        if distance <= arg2 then
            if random <= arg4 then
                goals:ClearSubGoal()
                return 1
            end
        elseif distance <= arg3 then
            if random <= arg5 then
                goals:ClearSubGoal()
                return 2
            end
        else
            return 0
        end
    end
    return 0
end

function MissSwingSelf_Step(actor, goals, arg2, arg3, arg4, arg5, arg6)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f27_local0 = GET_PARAM_IF_NIL_DEF(arg3, 50)
    local f27_local1 = GET_PARAM_IF_NIL_DEF(arg4, 25)
    GET_PARAM_IF_NIL_DEF(arg5, 25)
    local f27_local2 = GET_PARAM_IF_NIL_DEF(arg6, 3)
    if actor:IsInterupt(INTERUPT_MissSwingSelf) and random0 <= arg2 then
        goals:ClearSubGoal()
        if random1 <= f27_local0 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, f27_local2)
        elseif random1 <= f27_local0 + f27_local1 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, f27_local2)
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, f27_local2)
        end
        return true
    else
    end
end

function RebByOpGuard_Step(actor, goals, arg2, arg3, arg4, arg5, arg6)
    actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f28_local0 = GET_PARAM_IF_NIL_DEF(arg3, 50)
    local f28_local1 = GET_PARAM_IF_NIL_DEF(arg4, 25)
    GET_PARAM_IF_NIL_DEF(arg5, 25)
    local f28_local2 = GET_PARAM_IF_NIL_DEF(arg6, 3)
    if actor:IsInterupt(INTERUPT_ReboundByOpponentGuard) and random0 <= arg2 then
        goals:ClearSubGoal()
        if random1 <= f28_local0 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, f28_local2)
        elseif random1 <= f28_local0 + f28_local1 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, f28_local2)
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, f28_local2)
        end
        return true
    else
    end
end

function SuccessGuard_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_SuccessGuard) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function SuccessGuard_Attack(actor, goals, arg2, arg3, arg4)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_SuccessGuard) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, arg4, TARGET_ENE_0, DIST_Middle, 0)
        return true
    else
        return false
    end
end

function FarDamaged_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Damaged) and arg2 <= distance and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function MissSwing_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_MissSwing) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function FindGuardBreak_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardBreak) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function FindGuardFinish_Act(actor, goals, arg2, arg3)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_GuardFinish) and distance <= arg2 and random <= arg3 then
        goals:ClearSubGoal()
        return true
    else
        return false
    end
end

function FindShoot_Act(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_Shoot) then
        if distance <= arg5 and random <= arg2 then
            goals:ClearSubGoal()
            return 1
        elseif distance <= arg6 and random <= arg3 then
            goals:ClearSubGoal()
            return 2
        elseif distance <= arg7 and random <= arg4 then
            goals:ClearSubGoal()
            return 3
        else
            goals:ClearSubGoal()
            return 0
        end
    else
        return 0
    end
end

function BusyApproach_Act(arg0, goals, distance, arg3, arg4)
    local action = -1
    if arg0:GetRandam_Int(1, 100) <= arg4 then
        action = 9910
    end
    if arg3 <= arg0:GetDist(TARGET_ENE_0) then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, distance, TARGET_SELF, false, action)
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, distance, TARGET_SELF, true, action)
    end
end

function Approach_and_Attack_Act(arg0, goals, distance, arg3, arg4, arg5, arg6, arg7, arg8)
    local is_walking = true
    if arg3 <= arg0:GetDist(TARGET_ENE_0) then
        is_walking = false
    end
    local action = -1
    if arg0:GetRandam_Int(1, 100) <= arg4 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, distance, TARGET_SELF, is_walking, action)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, arg5, TARGET_ENE_0, arg6, GET_PARAM_IF_NIL_DEF(arg7, 1.5), GET_PARAM_IF_NIL_DEF(arg8, 20))
end

function KeepDist_and_Attack_Act(arg0, goals, arg2, arg3, arg4, arg5, arg6, arg7)
    local f38_local0 = true
    if arg4 <= arg0:GetDist(TARGET_ENE_0) then
        f38_local0 = false
    end
    local f38_local1 = -1
    if arg0:GetRandam_Int(1, 100) <= arg5 then
        f38_local1 = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_KeepDist, 10, TARGET_ENE_0, arg2, arg3, TARGET_ENE_0, f38_local0, f38_local1)
    goals:AddSubGoal(GOAL_COMMON_Attack, 10, arg6, TARGET_ENE_0, arg7, 0)
end

function Approach_and_GuardBreak_Act(arg0, goals, distance, arg3, arg4, arg5, arg6, arg7, arg8)
    local is_walking = true
    if arg3 <= arg0:GetDist(TARGET_ENE_0) then
        is_walking = false
    end
    local action = -1
    if arg0:GetRandam_Int(1, 100) <= arg4 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, distance, TARGET_SELF, is_walking, action)
    goals:AddSubGoal(GOAL_COMMON_GuardBreakAttack, 10, arg5, TARGET_ENE_0, arg6, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, arg7, TARGET_ENE_0, arg8, 0)
end

function GetWellSpace_Act(actor, goals, arg2, arg3, arg4, arg5, arg6, _)
    local action = -1
    if actor:GetRandam_Int(1, 100) <= arg2 then
        action = 9910
    end
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(0, 1)
    local f40_local0 = actor:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L + random1, TARGET_ENE_0, 2)
    if random0 <= arg3 then
    elseif random0 <= arg3 + arg4 and f40_local0 < 2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 2, TARGET_ENE_0, true, action)
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, random1, actor:GetRandam_Int(30, 45), true, true, action)
    elseif random0 <= arg3 + arg4 + arg5 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 3, TARGET_ENE_0, true, action)
    elseif random0 <= arg3 + arg4 + arg5 + arg6 then
        goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
    end
end

function GetWellSpace_Act_IncludeSidestep(actor, goals, arg2, arg3, arg4, arg5, arg6, arg7, _)
    local action = -1
    if actor:GetRandam_Int(1, 100) <= arg2 then
        action = 9910
    end
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(0, 1)
    local f41_local0 = actor:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L + random1, TARGET_ENE_0, 2)
    if random0 <= arg3 then
    elseif random0 <= arg3 + arg4 and f41_local0 < 2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 2, TARGET_ENE_0, true, action)
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, random1, actor:GetRandam_Int(30, 45), true, true, action)
    elseif random0 <= arg3 + arg4 + arg5 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 3, TARGET_ENE_0, true, action)
    elseif random0 <= arg3 + arg4 + arg5 + arg6 then
        goals:AddSubGoal(GOAL_COMMON_Wait, actor:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
    elseif random0 <= arg3 + arg4 + arg5 + arg6 + arg7 then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
    elseif actor:GetRandam_Int(1, 100) <= 50 then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 4)
    else
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 4)
    end
end

function Shoot_Act(_, goals, arg2, action, arg4)
    if arg4 == 1 then
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, arg2, TARGET_ENE_0, DIST_None, 0)
    elseif arg4 >= 2 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttack, 10, arg2, TARGET_ENE_0, DIST_None, 0)
        if arg4 >= 3 then
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action, TARGET_ENE_0, DIST_None, 0)
            if arg4 >= 4 then
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action, TARGET_ENE_0, DIST_None, 0)
                if arg4 >= 5 then
                    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action, TARGET_ENE_0, DIST_None, 0)
                end
            end
        end
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action, TARGET_ENE_0, DIST_None, 0)
    end
end

function Approach_Act(arg0, goals, distance, arg3, arg4, arg5)
    if arg5 == nil then
        arg5 = 10
    end
    local is_walking = true
    if arg3 <= arg0:GetDist(TARGET_ENE_0) then
        is_walking = false
    end
    local action = -1
    if arg0:GetRandam_Int(1, 100) <= arg4 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, arg5, TARGET_ENE_0, distance, TARGET_SELF, is_walking, action)
end

function Approach_or_Leave_Act(actor, goals, distance0, distance1, arg4, arg5)
    local distance2 = actor:GetDist(TARGET_ENE_0)
    local is_walking = true
    if arg4 ~= -1 and arg4 <= distance2 then
        is_walking = false
    end
    local action = -1
    if actor:GetRandam_Int(1, 100) <= arg5 then
        action = 9910
    end
    if distance0 <= distance2 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, distance1, TARGET_SELF, is_walking, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, distance0, TARGET_ENE_0, true, action)
    end
end

function Watching_Parry_Chance_Act(actor, goals)
    FirstDist = actor:GetRandam_Float(2, 4)
    SecondDist = actor:GetRandam_Float(2, 4)
    goals:AddSubGoal(GOAL_COMMON_KeepDist, 5, TARGET_ENE_0, FirstDist, FirstDist + 0.5, TARGET_ENE_0, true, 9920)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 5), TARGET_ENE_0, actor:GetRandam_Int(0, 1), 180, true, true, 9920)
    goals:AddSubGoal(GOAL_COMMON_KeepDist, 5, TARGET_ENE_0, SecondDist, SecondDist + 0.5, TARGET_ENE_0, true, 9920)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(3, 5), TARGET_ENE_0, actor:GetRandam_Int(0, 1), 180, true, true, 9920)
end

function Parry_Act(actor, goals, arg2, arg3, arg4, arg5)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:IsInterupt(INTERUPT_ParryTiming) then
        if distance <= arg2 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, arg3) and not actor:IsActiveGoal(GOAL_COMMON_Parry) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_Parry, 1.25, 4000, TARGET_SELF, 0)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_SuccessParry) and distance <= arg4 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, arg5) then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
        local random = actor:GetRandam_Float(0.3, 0.6)
        goals:AddSubGoal(GOAL_COMMON_Wait, random, TARGET_ENE_0)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3110, TARGET_ENE_0, 3, 0, -1)
        return true
    end
end

function ObserveAreaForBackstab(arg0, _, arg2, arg3, arg4)
    arg0:AddObserveArea(arg2, TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_B, arg4, arg3)
end

function Backstab_Act(arg0, goals, arg2, distance, arg4, arg5)
    if arg0:IsInterupt(INTERUPT_Inside_ObserveArea) and arg0:IsThrowing() == false and arg0:IsFinishTimer(arg4) == true and arg0:IsInsideObserve(arg2) then
        arg0:SetTimer(arg4, arg5)
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, distance, TARGET_SELF, false, -1)
        goals:AddSubGoal(GOAL_COMMON_Attack, 10, 3110, TARGET_ENE_0, 3, 0)
        return true
    else
    end
end

function Torimaki_Act(actor, goals, arg2)
    local action = -1
    if actor:GetRandam_Int(1, 100) <= arg2 then
        action = 9910
    end
    local distance = actor:GetDist(TARGET_ENE_0)
    if distance >= 15 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 4.5, TARGET_SELF, true, -1)
    elseif distance >= 6 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 4.5, TARGET_SELF, true, -1)
    elseif distance >= 3 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 4, TARGET_ENE_0, true, action)
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, action)
end

function Kankyaku_Act(actor, goals, arg2)
    local action = -1
    if actor:GetRandam_Int(1, 100) <= arg2 then
        action = 9910
    end
    local distance = actor:GetDist(TARGET_ENE_0)
    if distance >= 15 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 6.5, TARGET_SELF, true, -1)
    elseif distance >= 8 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 6.5, TARGET_SELF, true, -1)
    elseif distance >= 4 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, action)
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 6, TARGET_ENE_0, true, action)
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, action)
end

function ClearTableParam(arg0, arg1)
    for i = 50, i, 1 - 1 do
        arg0[f51_local2] = 0
        arg1[f51_local2] = {}
    end

end

function SelectOddsIndex(actor, arg1)
    local f52_local0 = table.getn(arg1)
    for i = 0, f52_local0, 1 - 1 do
        local i = i + arg1[j]
    end
    for j = actor:GetRandam_Int(0, i - 1), f52_local0, 1 - 1 do
        local f52_local4 = arg1[f52_local2]
        if j < f52_local4 then
            return f52_local2
        end
        local j = j - f52_local4
    end
    return -1


end

function SelectFunc(arg0, arg1, arg2)
    local f53_local0 = SelectOddsIndex(arg0, arg1)
    if f53_local0 < 1 then
        return nil
    else
        return arg2[f53_local0]
    end
end

function SelectGoalFunc(arg0, arg1, arg2)
    return SelectFunc(arg1, arg2, _GetGoalActFuncTable(arg0))
end

function CallAttackAndAfterFunc(arg0, arg1, arg2, arg3, arg4, arg5)
    local f55_local0 = SelectOddsIndex(arg1, arg3)
    local f55_local1 = 0
    if f55_local0 >= 1 then
        local f55_local2 = _GetGoalActFuncTable(arg0)
        local f55_local3 = nil
        if arg4 ~= nil then
            f55_local3 = arg4[f55_local0]
        end
        f55_local1 = f55_local2[f55_local0](arg0, arg1, arg2, f55_local3)
    end
    if arg1:GetRandam_Int(1, 100) <= f55_local1 then
        if arg0.ActAfter ~= nil then
            arg0:ActAfter(arg1, arg2, arg5)
        else
            HumanCommon_ActAfter_AdjustSpace(arg1, arg2, arg5)
        end
    end
end

function _GetGoalActFuncTable(arg0)
    local f56_local0 = arg0.Act01
    local f56_local1 = arg0.Act02
    local f56_local2 = arg0.Act03
    local f56_local3 = arg0.Act04
    local f56_local4 = arg0.Act05
    local f56_local5 = arg0.Act06
    local f56_local6 = arg0.Act07
    local f56_local7 = arg0.Act08
    local f56_local8 = arg0.Act09
    local f56_local9 = arg0.Act10
    local f56_local10 = arg0.Act11
    local f56_local11 = arg0.Act12
    local f56_local12 = arg0.Act13
    local f56_local13 = arg0.Act14
    local f56_local14 = arg0.Act15
    local f56_local15 = arg0.Act16
    local f56_local16 = arg0.Act17
    local f56_local17 = arg0.Act18
    local f56_local18 = arg0.Act19
    local f56_local19 = arg0.Act20
    return {f56_local0, f56_local1, f56_local2, f56_local3, f56_local4, f56_local5, f56_local6, f56_local7, f56_local8, f56_local9, f56_local10, f56_local11, f56_local12, f56_local13, f56_local14, f56_local15, f56_local16, f56_local17, f56_local18, f56_local19}
end

function GetTargetAngle(arg0, arg1)
    if arg0:IsInsideTarget(arg1, AI_DIR_TYPE_F, 90) then
        if arg0:IsInsideTarget(arg1, AI_DIR_TYPE_F, 90) then
            return TARGET_ANGLE_FRONT
        elseif arg0:IsInsideTarget(arg1, AI_DIR_TYPE_L, 180) then
            return TARGET_ANGLE_LEFT
        else
            return TARGET_ANGLE_RIGHT
        end
    elseif arg0:IsInsideTarget(arg1, AI_DIR_TYPE_L, 90) then
        return TARGET_ANGLE_LEFT
    elseif arg0:IsInsideTarget(arg1, AI_DIR_TYPE_R, 90) then
        return TARGET_ANGLE_RIGHT
    else
        return TARGET_ANGLE_BACK
    end
end
