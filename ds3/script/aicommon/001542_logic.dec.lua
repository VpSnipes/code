function AutoTest1542_Logic(arg0)
    arg0:StartDash()
    arg0:AddTopGoal(GOAL_COMMON_MoveToSomewhere, 5, POINT_AutoWalkAroundTest, AI_DIR_TYPE_CENTER, 1, TARGET_LOCALPLAYER, true)
end

function AutoTest1542_Interupt(arg0, goals)
    if arg0:DbgAutoRemo_IsWaitCommand() then
        goals:ClearSubGoal()
        local f2_local0 = arg0:DbgAutoRemo_GetWaitCommandTime()
        arg0:AddTopGoal(GOAL_COMMON_Wait, f2_local0, TARGET_NONE, 0, 0, 0)
        arg0:DbgAutoRemo_ResetWaitCommand()
        return true
    else
        return false
    end
end
