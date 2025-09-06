g_LogicTable = {}
g_GoalTable = {}
Logic = nil
Goal = nil

function RegisterTableLogic(arg0)
    REGISTER_LOGIC_FUNC(arg0, "TableLogic_" .. arg0, "TableLogic_" .. arg0 .. "_Interrupt")
    Logic = {}
    g_LogicTable[arg0] = Logic
end

function RegisterTableGoal(arg0, arg1)
    REGISTER_GOAL(arg0, arg1)
    Goal = {}
    g_GoalTable[arg0] = Goal
end

function SetupScriptLogicInfo(arg0, arg1)
    local f3_local0 = g_LogicTable[arg0]
    if f3_local0 ~= nil then
        local f3_local1 = _CreateInterruptTypeInfoTable(f3_local0)
        f3_local0.InterruptInfoTable = f3_local1
        arg1:SetTableLogic(f3_local0.Update ~= nil, _IsInterruptFuncExist(f3_local1, f3_local0))
    else
        arg1:SetNormalLogic()
    end
end

function SetupScriptGoalInfo(arg0, arg1)
    local f4_local0 = g_GoalTable[arg0]
    if f4_local0 ~= nil then
        local f4_local1 = _CreateInterruptTypeInfoTable(f4_local0)
        f4_local0.InterruptInfoTable = f4_local1
        arg1:SetTableGoal(f4_local0.Update ~= nil, f4_local0.Terminate ~= nil, _IsInterruptFuncExist(f4_local1, f4_local0), f4_local0.Initialize ~= nil)
    else
        arg1:SetNormalGoal()
    end
end

function ExecTableLogic(arg0, arg1)
    local f5_local0 = g_LogicTable[arg1]
    if f5_local0 ~= nil then
        local f5_local1 = f5_local0.Main
        if f5_local1 ~= nil then
            f5_local1(f5_local0, arg0)
        end
    end
end

function UpdateTableLogic(arg0, arg1)
    local f6_local0 = g_LogicTable[arg1]
    if f6_local0 ~= nil then
        local f6_local1 = f6_local0.Update
        if f6_local1 ~= nil then
            f6_local1(f6_local0, arg0)
        end
    end
end

function InitializeTableGoal(arg0, arg1, arg2)
    local f7_local0 = false
    local f7_local1 = g_GoalTable[arg2]
    if f7_local1 ~= nil then
        local f7_local2 = f7_local1.Initialize
        if f7_local2 ~= nil then
            f7_local2(f7_local1, arg0, arg1, arg0:GetChangeBattleStateCount())
            f7_local0 = true
        end
    end
    return f7_local0
end

function ActivateTableGoal(arg0, arg1, arg2)
    local f8_local0 = false
    local f8_local1 = g_GoalTable[arg2]
    if f8_local1 ~= nil then
        local f8_local2 = f8_local1.Activate
        if f8_local2 ~= nil then
            f8_local0 = f8_local2(f8_local1, arg0, arg1)
        end
    end
    return f8_local0
end

function UpdateTableGoal(arg0, arg1, arg2)
    local f9_local0 = GOAL_RESULT_Continue
    local f9_local1 = g_GoalTable[arg2]
    if f9_local1 ~= nil then
        local f9_local2 = f9_local1.Update
        if f9_local2 ~= nil then
            f9_local0 = f9_local2(f9_local1, arg0, arg1)
        end
    end
    return f9_local0
end

function TerminateTableGoal(arg0, arg1, arg2)
    local f10_local0 = false
    local f10_local1 = g_GoalTable[arg2]
    if f10_local1 ~= nil then
        local f10_local2 = f10_local1.Terminate
        if f10_local2 ~= nil then
            f10_local0 = f10_local2(f10_local1, arg0, arg1)
        end
    end
    return f10_local0
end

function InterruptTableLogic(arg0, arg1, arg2, arg3)
    local f11_local0 = false
    local f11_local1 = g_LogicTable[arg2]
    if f11_local1 ~= nil then
        f11_local0 = _InterruptTableGoal_TypeCall(arg0, arg1, f11_local1, arg3)
    end
    return f11_local0
end

function InterruptTableGoal(arg0, arg1, arg2, arg3)
    local f12_local0 = false
    local f12_local1 = g_GoalTable[arg2]
    if f12_local1 ~= nil then
        f12_local0 = _InterruptTableGoal_TypeCall(arg0, arg1, f12_local1, arg3)
    end
    return f12_local0
end

function InterruptTableGoal_Common(arg0, arg1, arg2)
    local f13_local0 = false
    local f13_local1 = g_GoalTable[arg2]
    if f13_local1 ~= nil and f13_local1.Interrupt ~= nil then
        if f13_local1:Interrupt(arg0, arg1) then
        end
        if arg1:IsInterruptSubGoalChanged() then
            f13_local0 = true
        end
    end
    return f13_local0
end

function _IsInterruptFuncExist(arg0, _)
    for , INTERUPT_Last, INTERUPT_First - 1 do
        if not arg0[f14_local1].bEmpty then
            return true
        end
    end
    return false

end

function _InterruptTableGoal_TypeCall(arg0, arg1, arg2, arg3)
    if arg2.InterruptInfoTable[arg3].func(arg0, arg1, arg2) then
        return true
    else
        return false
    end
end

function _CreateInterruptTypeInfoTable(arg0)
    local f16_local0 = {}

    local f16_local1 = function (arg0, arg1, arg2)
        local f28_local0 = _GetInterruptFunc(arg2.Interrupt_FindEnemy)
        if f28_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_FindEnemy == nil
    f16_local0[INTERUPT_FindEnemy] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f29_local0 = _GetInterruptFunc(arg2.Interrupt_FindAttack)
        if f29_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_FindAttack == nil
    f16_local0[INTERUPT_FindAttack] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f30_local0 = _GetInterruptFunc(arg2.Interrupt_Damaged)
        if f30_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_Damaged == nil
    f16_local0[INTERUPT_Damaged] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f31_local0 = _GetInterruptFunc(arg2.Interrupt_Damaged_Stranger)
        if f31_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_Damaged_Stranger == nil
    f16_local0[INTERUPT_Damaged_Stranger] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f32_local0 = _GetInterruptFunc(arg2.Interrupt_FindMissile)
        if f32_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_FindMissile == nil
    f16_local0[INTERUPT_FindMissile] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f33_local0 = _GetInterruptFunc(arg2.Interrupt_SuccessGuard)
        if f33_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_SuccessGuard == nil
    f16_local0[INTERUPT_SuccessGuard] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f34_local0 = _GetInterruptFunc(arg2.Interrupt_MissSwing)
        if f34_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_MissSwing == nil
    f16_local0[INTERUPT_MissSwing] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f35_local0 = _GetInterruptFunc(arg2.Interrupt_GuardBegin)
        if f35_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_GuardBegin == nil
    f16_local0[INTERUPT_GuardBegin] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f36_local0 = _GetInterruptFunc(arg2.Interrupt_GuardFinish)
        if f36_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_GuardFinish == nil
    f16_local0[INTERUPT_GuardFinish] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f37_local0 = _GetInterruptFunc(arg2.Interrupt_GuardBreak)
        if f37_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_GuardBreak == nil
    f16_local0[INTERUPT_GuardBreak] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f38_local0 = _GetInterruptFunc(arg2.Interrupt_Shoot)
        if f38_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_Shoot == nil
    f16_local0[INTERUPT_Shoot] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f39_local0 = _GetInterruptFunc(arg2.Interrupt_ShootReady)
        if f39_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_ShootReady == nil
    f16_local0[INTERUPT_ShootReady] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f40_local0 = _GetInterruptFunc(arg2.Interrupt_UseItem)
        if f40_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_UseItem == nil
    f16_local0[INTERUPT_UseItem] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f41_local0 = _GetInterruptFunc(arg2.Interrupt_EnterBattleArea)
        if f41_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_EnterBattleArea == nil
    f16_local0[INTERUPT_EnterBattleArea] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f42_local0 = _GetInterruptFunc(arg2.Interrupt_LeaveBattleArea)
        if f42_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_LeaveBattleArea == nil
    f16_local0[INTERUPT_LeaveBattleArea] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f43_local0 = _GetInterruptFunc(arg2.Interrupt_CANNOT_MOVE)
        if f43_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_CANNOT_MOVE == nil
    f16_local0[INTERUPT_CANNOT_MOVE] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_Inside_ObserveArea(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_Inside_ObserveArea == nil
    f16_local0[INTERUPT_Inside_ObserveArea] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f45_local0 = _GetInterruptFunc(arg2.Interrupt_ReboundByOpponentGuard)
        if f45_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_ReboundByOpponentGuard == nil
    f16_local0[INTERUPT_ReboundByOpponentGuard] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f46_local0 = _GetInterruptFunc(arg2.Interrupt_ForgetTarget)
        if f46_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_ForgetTarget == nil
    f16_local0[INTERUPT_ForgetTarget] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f47_local0 = _GetInterruptFunc(arg2.Interrupt_FriendRequestSupport)
        if f47_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_FriendRequestSupport == nil
    f16_local0[INTERUPT_FriendRequestSupport] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f48_local0 = _GetInterruptFunc(arg2.Interrupt_TargetIsGuard)
        if f48_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_TargetIsGuard == nil
    f16_local0[INTERUPT_TargetIsGuard] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f49_local0 = _GetInterruptFunc(arg2.Interrupt_HitEnemyWall)
        if f49_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_HitEnemyWall == nil
    f16_local0[INTERUPT_HitEnemyWall] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f50_local0 = _GetInterruptFunc(arg2.Interrupt_SuccessParry)
        if f50_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_SuccessParry == nil
    f16_local0[INTERUPT_SuccessParry] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f51_local0 = _GetInterruptFunc(arg2.Interrupt_CANNOT_MOVE_DisableInterupt)
        if f51_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_CANNOT_MOVE_DisableInterupt == nil
    f16_local0[INTERUPT_CANNOT_MOVE_DisableInterupt] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f52_local0 = _GetInterruptFunc(arg2.Interrupt_ParryTiming)
        if f52_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_ParryTiming == nil
    f16_local0[INTERUPT_ParryTiming] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f53_local0 = _GetInterruptFunc(arg2.Interrupt_RideNode_LadderBottom)
        if f53_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_RideNode_LadderBottom == nil
    f16_local0[INTERUPT_RideNode_LadderBottom] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f54_local0 = _GetInterruptFunc(arg2.Interrupt_FLAG_RideNode_Door)
        if f54_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_FLAG_RideNode_Door == nil
    f16_local0[INTERUPT_FLAG_RideNode_Door] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f55_local0 = _GetInterruptFunc(arg2.Interrupt_StraightByPath)
        if f55_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_StraightByPath == nil
    f16_local0[INTERUPT_StraightByPath] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f56_local0 = _GetInterruptFunc(arg2.Interrupt_ChangedAnimIdOffset)
        if f56_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_ChangedAnimIdOffset == nil
    f16_local0[INTERUPT_ChangedAnimIdOffset] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f57_local0 = _GetInterruptFunc(arg2.Interrupt_SuccessThrow)
        if f57_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_SuccessThrow == nil
    f16_local0[INTERUPT_SuccessThrow] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f58_local0 = _GetInterruptFunc(arg2.Interrupt_LookedTarget)
        if f58_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_LookedTarget == nil
    f16_local0[INTERUPT_LookedTarget] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f59_local0 = _GetInterruptFunc(arg2.Interrupt_LoseSightTarget)
        if f59_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_LoseSightTarget == nil
    f16_local0[INTERUPT_LoseSightTarget] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f60_local0 = _GetInterruptFunc(arg2.Interrupt_RideNode_InsideWall)
        if f60_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_RideNode_InsideWall == nil
    f16_local0[INTERUPT_RideNode_InsideWall] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f61_local0 = _GetInterruptFunc(arg2.Interrupt_MissSwingSelf)
        if f61_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_MissSwingSelf == nil
    f16_local0[INTERUPT_MissSwingSelf] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f62_local0 = _GetInterruptFunc(arg2.Interrupt_GuardBreakBlow)
        if f62_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_GuardBreakBlow == nil
    f16_local0[INTERUPT_GuardBreakBlow] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_TargetOutOfRange(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_TargetOutOfRange == nil
    f16_local0[INTERUPT_TargetOutOfRange] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f64_local0 = _GetInterruptFunc(arg2.Interrupt_UnstableFloor)
        if f64_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_UnstableFloor == nil
    f16_local0[INTERUPT_UnstableFloor] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f65_local0 = _GetInterruptFunc(arg2.Interrupt_BreakFloor)
        if f65_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_BreakFloor == nil
    f16_local0[INTERUPT_BreakFloor] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f66_local0 = _GetInterruptFunc(arg2.Interrupt_BreakObserveObj)
        if f66_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_BreakObserveObj == nil
    f16_local0[INTERUPT_BreakObserveObj] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f67_local0 = _GetInterruptFunc(arg2.Interrupt_EventRequest)
        if f67_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_EventRequest == nil
    f16_local0[INTERUPT_EventRequest] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_Outside_ObserveArea(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_Outside_ObserveArea == nil
    f16_local0[INTERUPT_Outside_ObserveArea] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_TargetOutOfAngle(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_TargetOutOfAngle == nil
    f16_local0[INTERUPT_TargetOutOfAngle] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f70_local0 = _GetInterruptFunc(arg2.Interrupt_PlatoonAiOrder)
        if f70_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_PlatoonAiOrder == nil
    f16_local0[INTERUPT_PlatoonAiOrder] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_ActivateSpecialEffect(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_ActivateSpecialEffect == nil
    f16_local0[INTERUPT_ActivateSpecialEffect] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_InactivateSpecialEffect(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_InactivateSpecialEffect == nil
    f16_local0[INTERUPT_InactivateSpecialEffect] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f73_local0 = _GetInterruptFunc(arg2.Interrupt_MovedEnd_OnFailedPath)
        if f73_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_MovedEnd_OnFailedPath == nil
    f16_local0[INTERUPT_MovedEnd_OnFailedPath] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f74_local0 = _GetInterruptFunc(arg2.Interrupt_ChangeSoundTarget)
        if f74_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_ChangeSoundTarget == nil
    f16_local0[INTERUPT_ChangeSoundTarget] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f75_local0 = _GetInterruptFunc(arg2.Interrupt_OnCreateDamage)
        if f75_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_OnCreateDamage == nil
    f16_local0[INTERUPT_OnCreateDamage] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_InvadeTriggerRegion(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_InvadeTriggerRegion == nil
    f16_local0[INTERUPT_InvadeTriggerRegion] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        if _InterruptTableGoal_LeaveTriggerRegion(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_LeaveTriggerRegion == nil
    f16_local0[INTERUPT_LeaveTriggerRegion] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f78_local0 = _GetInterruptFunc(arg2.Interrupt_AIGuardBroken)
        if f78_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_AIGuardBroken == nil
    f16_local0[INTERUPT_AIGuardBroken] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f79_local0 = _GetInterruptFunc(arg2.Interrupt_AIReboundByOpponentGuard)
        if f79_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_AIReboundByOpponentGuard == nil
    f16_local0[INTERUPT_AIReboundByOpponentGuard] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}

    f16_local1 = function (arg0, arg1, arg2)
        local f80_local0 = _GetInterruptFunc(arg2.Interrupt_BackstabRisk)
        if f80_local0(arg2, arg0, arg1) then
            return true
        elseif arg1:IsInterruptSubGoalChanged() then
            return true
        else
            return false
        end
    end

    f16_local1 = arg0.Interrupt_BackstabRisk == nil
    f16_local0[INTERUPT_BackstabRisk] = {["func"] = f16_local1, ["bEmpty"] = f16_local1}
    return f16_local0
end

function _GetInterruptFunc(arg0)
    if arg0 ~= nil then
        return arg0
    else
        return _InterruptTableGoal_TypeCall_Dummy
    end
end

function _InterruptTableGoal_TypeCall_Dummy()
    return false
end

function _InterruptTableGoal_TargetOutOfRange_Common(arg0, arg1, arg2, arg3, arg4)
    for , 31, 0 - 1 do
        if arg3(f19_local1) then
            if arg4(arg0, arg1, arg2, f19_local1) then
                return true
            end
        end
    end
    if bSlotEnable then
        return false
    else
        return arg4(arg0, arg1, arg2, -1)
    end

end

function _InterruptTableGoal_TargetOutOfRange(arg0, _, _)
    _GetInterruptFunc(arg0.Interrupt_TargetOutOfRange)
    return _InterruptTableGoal_TargetOutOfRange_Common()
end

function _InterruptTableGoal_TargetOutOfAngle(arg0, _, _)
    _GetInterruptFunc(arg0.Interrupt_TargetOutOfAngle)
    return _InterruptTableGoal_TargetOutOfRange_Common()
end

function _InterruptTableGoal_Inside_ObserveArea(arg0, arg1, arg2)
    for i = arg1:GetAreaObserveSlotNum(AI_AREAOBSERVE_INTERRUPT__INSIDE), i - 1, 0 - 1 do
        local f22_local3 = _GetInterruptFunc(arg0.Interrupt_Inside_ObserveArea)
        if f22_local3(arg0, arg1, arg2, arg1:GetAreaObserveSlot(AI_AREAOBSERVE_INTERRUPT__INSIDE, f22_local2)) then
            return true
        end
    end

end

function _InterruptTableGoal_Outside_ObserveArea(arg0, arg1, arg2)
    for i = arg1:GetAreaObserveSlotNum(AI_AREAOBSERVE_INTERRUPT__OUTSIDE), i - 1, 0 - 1 do
        local f23_local3 = _GetInterruptFunc(arg0.Interrupt_Outside_ObserveArea)
        if f23_local3(arg0, arg1, arg2, arg1:GetAreaObserveSlot(AI_AREAOBSERVE_INTERRUPT__OUTSIDE, f23_local2)) then
            return true
        end
    end

end

function _InterruptTableGoal_ActivateSpecialEffect(arg0, arg1, arg2)
    for i = arg1:GetSpecialEffectActivateInterruptNum(), i - 1, 0 - 1 do
        local f24_local3 = _GetInterruptFunc(arg0.Interrupt_ActivateSpecialEffect)
        if f24_local3(arg0, arg1, arg2, arg1:GetSpecialEffectActivateInterruptType(f24_local2)) then
            return true
        end
    end

end

function _InterruptTableGoal_InactivateSpecialEffect(arg0, arg1, arg2)
    for i = arg1:GetSpecialEffectInactivateInterruptNum(), i - 1, 0 - 1 do
        local f25_local3 = _GetInterruptFunc(arg0.Interrupt_InactivateSpecialEffect)
        if f25_local3(arg0, arg1, arg2, arg1:GetSpecialEffectInactivateInterruptType(f25_local2)) then
            return true
        end
    end

end

function _InterruptTableGoal_InvadeTriggerRegion(arg0, arg1, arg2)
    for i = arg1:GetInvadeTriggerRegionCategoryNum(), i - 1, 0 - 1 do
        local f26_local3 = _GetInterruptFunc(arg0.Interrupt_InvadeTriggerRegion)
        if f26_local3(arg0, arg1, arg2, arg1:GetInvadeTriggerRegionCategory(f26_local2)) then
            return true
        end
    end

end

function _InterruptTableGoal_LeaveTriggerRegion(arg0, arg1, arg2)
    for i = arg1:GetLeaveTriggerRegionCategoryNum(), i - 1, 0 - 1 do
        local f27_local3 = _GetInterruptFunc(arg0.Interrupt_InvadeTriggerRegion)
        if f27_local3(arg0, arg1, arg2, arg1:GetLeaveTriggerRegionCategory(f27_local2)) then
            return true
        end
    end

end
