REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_DoorAct, 0.2, 0.3)

function DoorAct_Activate(arg0, _)
    arg0:PrintText("[DoorAct_Activate]Notice ObjAct")
    arg0:SetAllowTriggerNearObjAct()
end

function DoorAct_Update(arg0, goals)
    local f2_local0 = arg0:HasGoal(GOAL_COMMON_ObjActTest)
    if arg0:IsExistReqObjAct() and f2_local0 == false then
        goals:AddSubGoal(GOAL_COMMON_ObjActTest, 10, OBJ_ACT_TYPE_DOOR)
    end
    goals:AddLifeParentSubGoal(0.3)
    return GOAL_RESULT_Continue
end

function DoorAct_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DoorAct, true)

function DoorAct_Interupt(_, _)
    return false
end
