TRUE = 1
FALSE = 0
INVALID = -1
MOVE_TYPE_NONE = 0
MOVE_TYPE_WALK_FRONT = 1
MOVE_TYPE_WALK_BACK = 2
MOVE_TYPE_WALK_LEFT = 3
MOVE_TYPE_WALK_RIGHT = 4
INDEX_TURN_DIRECTION_LEFT90 = 0
INDEX_TURN_DIRECTION_RIGHT90 = 1
INDEX_TURN_DIRECTION_LEFT180 = 2
INDEX_TURN_DIRECTION_RIGHT180 = 3
move_table_battle = {"W_WalkFrontBattle", "W_WalkBackBattle", "W_WalkLeftBattle", "W_WalkRightBattle"}
g_FrameCount = 0
g_DebugCounter = -1

function Fire(event)
    hkbFireEvent(event)
end

function IsExistAnime(id)
    return env(1114, id)
end

function SetVariable(name, val)
    hkbSetVariable(name, val)
end

function GetVariable(name)
    local f4_local0 = hkbGetVariable(name)
    return f4_local0
end

function ExecTurn()
    local turn_angle = GetVariable("TurnAngle")
    if math.abs(turn_angle) < 45 then
        return FALSE
    end
    local dir = INVALID
    if math.abs(turn_angle) < 135 then
        if turn_angle < 0 then
            dir = INDEX_TURN_DIRECTION_LEFT90
        else
            dir = INDEX_TURN_DIRECTION_RIGHT90
        end
        act(9105, 90)
    else
        if turn_angle < 0 then
            dir = INDEX_TURN_DIRECTION_LEFT180
        else
            dir = INDEX_TURN_DIRECTION_RIGHT180
        end
        act(9105, 180)
    end
    local event = "W_TurnBattle"
    if dir == INDEX_TURN_DIRECTION_LEFT90 then
        event = event .. "_Left90"
    elseif dir == INDEX_TURN_DIRECTION_RIGHT90 then
        event = event .. "_Right90"
    elseif dir == INDEX_TURN_DIRECTION_LEFT180 then
        event = event .. "_Left180"
    elseif dir == INDEX_TURN_DIRECTION_RIGHT180 then
        event = event .. "_Right180"
    end
    act(9104)
    Fire(event)
    return TRUE
end

function GetMoveDir(move_speed_level)
    local move_angle = GetVariable("MoveAngle")
    if math.abs(move_angle) <= 45 then
        return MOVE_TYPE_WALK_FRONT
    elseif move_angle >= 45 and move_angle <= 135 then
        return MOVE_TYPE_WALK_RIGHT
    elseif move_angle >= -135 and move_angle <= -45 then
        return MOVE_TYPE_WALK_LEFT
    else
        return MOVE_TYPE_WALK_BACK
    end
end

function ExecMove(move_type, is_on_cancel)
    local move_speed_level = GetVariable("MoveSpeedLevel")
    if move_speed_level <= 0 then
        return FALSE
    end
    if is_on_cancel == TRUE and env(2000) == FALSE then
        return FALSE
    end
    local move_dir = GetMoveDir(move_speed_level)
    if move_type == move_dir then
        return FALSE
    end
    Fire(move_table_battle[move_dir])
    return TRUE
end

function ExecStop()
    if GetVariable("MoveSpeedLevel") > 0 then
        return FALSE
    end
    Fire("W_Idle")
    return TRUE
end

function IdleCommonFunction()
    if ExecTurn() == TRUE then
        return TRUE
    end
    if ExecMove(MOVE_TYPE_NONE, FALSE) == TRUE then
        return TRUE
    end
    return FALSE
end

function MoveCommonFunction(move_type)
    if ExecMove(move_type, FALSE) == TRUE then
        return TRUE
    end
    if ExecStop() == TRUE then
        return TRUE
    end
    return FALSE
end

function TurnCommonFunction()
    act(9104)
    if ExecMove(MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function Init_onUpdate()
    Fire("W_Idle")
    return
end

function Idle_onUpdate()
    if IdleCommonFunction() == TRUE then
        return
    end
end

function WalkFrontBattle_onUpdate()
    if MoveCommonFunction(MOVE_TYPE_WALK_FRONT) == TRUE then
        return
    end
end

function WalkLeftBattle_onUpdate()
    if MoveCommonFunction(MOVE_TYPE_WALK_LEFT) == TRUE then
        return
    end
end

function WalkBackBattle_onUpdate()
    if MoveCommonFunction(MOVE_TYPE_WALK_BACK) == TRUE then
        return
    end
end

function WalkRightBattle_onUpdate()
    if MoveCommonFunction(MOVE_TYPE_WALK_RIGHT) == TRUE then
        return
    end
end

function TurnBattle_Left90_onUpdate()
    if TurnCommonFunction() == TRUE then
        return
    end
end

function TurnBattle_Right90_onUpdate()
    if TurnCommonFunction() == TRUE then
        return
    end
end

function TurnBattle_Left180_onUpdate()
    if TurnCommonFunction() == TRUE then
        return
    end
end

function TurnBattle_Right180_onUpdate()
    if TurnCommonFunction() == TRUE then
        return
    end
end

function Update()
    g_FrameCount = g_FrameCount + 1
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
