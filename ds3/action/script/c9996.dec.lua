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
THROW_INVALID = 255
THROW_DEFAULT = 0
THROW_STATE_NONE = 0
DAMAGE_LEVEL_NONE = 0
DAMAGE_LEVEL_SMALL = 1
DAMAGE_LEVEL_MIDDLE = 2
DAMAGE_LEVEL_LARGE = 3
DAMAGE_LEVEL_LARGE_BLOW = 4
DAMAGE_LEVEL_PUSH = 5
DAMAGE_LEVEL_FLING = 6
DAMAGE_LEVEL_SMALL_BLOW = 7
DAMAGE_LEVEL_MINIMUM = 8
DAMAGE_LEVEL_UPPER = 9
DAMAGE_LEVEL_EX_BLAST = 10
DAMAGE_LEVEL_BREATH = 11
DAMAGE_FLAG_MINIMUM = 0
DAMAGE_FLAG_SMALL = 1
DAMAGE_FLAG_MEDIUM = 2
DAMAGE_FLAG_LARGE = 3
DAMAGE_FLAG_SMALL_BLOW = 4
DAMAGE_FLAG_LARGE_BLOW = 5
DAMAGE_FLAG_FLING = 6
DAMAGE_FLAG_BLAST = 7
DAMAGE_FLAG_PUSH = 8
DAMAGE_FLAG_BREATH = 9
DAMAGE_FLAG_WEAK = 10
DAMAGE_FLAG_GUARD_SMALL = 11
DAMAGE_FLAG_GUARD_LARGE = 12
DAMAGE_FLAG_GUARD_EXLARGE = 13
DAMAGE_FLAG_GUARD_BREAK = 14
DIRECTION_LEFT = 0
DIRECTION_RIGHT = 1
DIRECTION_FORWARD = 2
DIRECTION_BACK = 3
FRONT_ADD = 0
BACK_ADD = 1
LEFT_ADD = 2
RIGHT_ADD = 3
FRONTUP_ADD = 4
FRONTDOWN_ADD = 5
DAMAGE_TYPE_DEATH = 2
DAMAGE_TYPE_GUARD = 3
DAMAGE_TYPE_PARRY = 5
DAMAGE_TYPE_DEATHIDLE = 8
DAMAGE_TYPE_WEAK_FRAME = 10
DAMAGE_TYPE_GUARDED_BOUND_ENEMY1 = 1008
DAMAGE_TYPE_GUARDED_BOUND_ENEMY2 = 1009
DAMAGE_TYPE_GUARDED_BOUND_ENEMY3 = 1010
DAMAGE_TYPE_PARRY_ENEMY1 = 1011
DAMAGE_TYPE_PARRY_ENEMY2 = 1012
DAMAGE_TYPE_PARRY_ENEMY3 = 1013
DAMAGE_TYPE_WALL_ENEMY1 = 1014
DAMAGE_TYPE_WALL_ENEMY2 = 1015
DAMAGE_TYPE_WALL_ENEMY3 = 1016
DAMAGE_TYPE_NONE = 99999
DAMAGE_ELEMENT_FIRE = 2
HEIGHT_TRANS_TO_LAND = 2
HEIGHT_FORCE_DEATH = 60
ATTACK_DIR_FRONT = 0
ATTACK_DIR_UP = 1
ATTACK_DIR_DOWN = 2
ATTACK_DIR_LEFT = 3
ATTACK_DIR_RIGHT = 4
move_table_battle = {"W_WalkFrontBattle", "W_WalkBackBattle", "W_WalkLeftBattle", "W_WalkRightBattle"}
g_FrameCount = 0

function IncNum(num)
    local str = nil
    if num < 10 then
        str = "Debug0"
    else
        str = "Debug"
    end
    local vec = GetVariable(str .. num)
    vec[0] = vec[0] + 1
    vec[1] = g_FrameCount
    SetVariable(str .. num, vec)
end

function DebugPrint(pos, val)
    local str = nil
    if pos < 10 then
        str = "Debug0"
    else
        str = "Debug"
    end
    vector = GetVariable(str .. pos)
    vector[0] = val
    vector[1] = g_FrameCount
    SetVariable(str .. pos, vector)
end

function Fire(event)
    hkbFireEvent(event)
end

function IsExistAnime(id)
    return env(1114, id)
end

function Replanning()
    act("キャンセルタイミングでAIへのリプランニング要求")
end

function SetVariable(name, val)
    hkbSetVariable(name, val)
end

function GetVariable(name)
    local f7_local0 = hkbGetVariable(name)
    return f7_local0
end

function CallActionState(action_type)
    act(9103, action_type)
end

function ExecTurn(is_on_cancel)
    if is_on_cancel == TRUE and env(2000) == FALSE then
        return FALSE
    end
    local turn_angle = GetVariable("TurnAngle")
    if math.abs(turn_angle) <= 0 then
        return FALSE
    end
    if math.abs(turn_angle) < 45 and env(330) == FALSE then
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

function ExecAIAction(is_on_cancel)
    local action_type = -1
    if is_on_cancel == TRUE then
        local action_type_combo = env(107)
        local action_type_cancel = env(120)
        if action_type_combo > 0 then
            action_type = action_type_combo
        elseif action_type_cancel > 0 then
            action_type = action_type_cancel
        end
    else
        action_type = env(106)
    end
    if action_type <= 0 then
        return FALSE
    end
    ExecAttack(action_type)
    return TRUE
end

function ExecAttack(action_number)
    Fire("W_Attack" .. action_number)
end

function ExecGuardAttack(action_number)
    Fire("W_GuardAttack" .. action_number)
end

function ExecStep(action_number)
    Fire("W_Step" .. action_number)
end

function ExecLand()
    local height = env(224) / 100
    if height > HEIGHT_FORCE_DEATH then
        Fire("W_DeathStartDefault")
        return TRUE
    end
    if env(201) == FALSE then
        return FALSE
    end
    if env(1112) == TRUE then
        return TRUE
    end
    if ExecDeath() == TRUE then
        return TRUE
    end
    if env("イベントアニメ再生要求があるか") == TRUE then
        return TRUE
    end
    if height > HEIGHT_TRANS_TO_LAND then
        Replanning()
        Fire("W_LandDefault")
    else
        Fire("W_IdleBattle")
    end
    return TRUE
end

function ExecDeath()
    local damage_type = env(202)
    local hp = env(1000)
    if damage_type ~= DAMAGE_TYPE_DEATH and hp > 0 then
        return FALSE
    end
    Fire("W_DeathStartDefault")
    return TRUE
end

function ExecTransToDeathIdle(death_type)
    if env("アニメ終了か", 1) == FALSE then
        return FALSE
    end
    Fire("W_DeathIdleDefault")
    return TRUE
end

function ExecDamage()
    local damage_level = env(236)
    local damage_type = env(202)
    local is_damaged = env(256)
    if damage_level <= DAMAGE_LEVEL_NONE and is_damaged == FALSE and (damage_type == DAMAGE_TYPE_NONE or damage_type == DAMAGE_TYPE_WEAK_FRAME) then
        return FALSE
    end
    if damage_level <= 0 and is_damaged == TRUE then
        local damage_direction = env(222)
        if damage_direction == DIRECTION_FORWARD then
            Fire("W_SABlend_Add_Front")
        elseif damage_direction == DIRECTION_LEFT then
            Fire("W_SABlend_Add_Left")
        elseif damage_direction == DIRECTION_RIGHT then
            Fire("W_SABlend_Add_Right")
        elseif damage_direction == DIRECTION_BACK then
            Fire("W_SABlend_Add_Back")
        end
        SetVariable("BlendSA", 1)
        return FALSE
    end
    if damage_type ~= DAMAGE_TYPE_NONE then
        if damage_type == DAMAGE_TYPE_PARRY or damage_type >= DAMAGE_TYPE_PARRY_ENEMY1 and damage_type <= DAMAGE_TYPE_PARRY_ENEMY3 then
            if damage_type == DAMAGE_TYPE_PARRY_ENEMY2 then
                Fire("W_DamageParryEnemy2")
            else
                Fire("W_DamageParryEnemy1")
            end
            Replanning()
            return TRUE
        elseif damage_type >= DAMAGE_TYPE_WALL_ENEMY1 and damage_type <= DAMAGE_TYPE_WALL_ENEMY3 then
            if damage_type == DAMAGE_TYPE_WALL_ENEMY2 then
                Fire("W_AttackBoundEnemy2")
            else
                Fire("W_AttackBoundEnemy1")
            end
            Replanning()
            return TRUE
        elseif damage_type >= DAMAGE_TYPE_GUARDED_BOUND_ENEMY1 and damage_type <= DAMAGE_TYPE_GUARDED_BOUND_ENEMY3 then
            if damage_type == DAMAGE_TYPE_GUARDED_BOUND_ENEMY2 then
                Fire("W_AttackBoundEnemy2")
            else
                Fire("W_AttackBoundEnemy1")
            end
            Replanning()
            return TRUE
        end
    end
    if env(265) == TRUE then
        SetVariable("IndexDamageDirection", env(222))
        Replanning()
        act(141, DAMAGE_FLAG_WEAK)
        Fire("W_DamageWeak")
        return TRUE
    end
    if ExecDamageDefault(damage_level) == TRUE then
        return TRUE
    end
    return FALSE
end

function ExecDamageDefault(damage_level)
    SetVariable("BlendDamageDir", 0)
    SetVariable("BlendDamageFire", 0)
    if damage_level == DAMAGE_LEVEL_SMALL then
        SetVariable("DamageDefaultState", 1)
        act(141, DAMAGE_FLAG_SMALL)
        ExecDamageAnimBlend(damage_level)
        Fire("W_DamageSmall")
    elseif damage_level == DAMAGE_LEVEL_LARGE then
        SetVariable("DamageDefaultState", 3)
        act(141, DAMAGE_FLAG_LARGE)
        ExecDamageAnimBlend(damage_level)
        Fire("W_DamageLarge")
    elseif damage_level == DAMAGE_LEVEL_FLING then
        act(141, DAMAGE_FLAG_FLING)
        Fire("W_DamageFling")
    elseif damage_level == DAMAGE_LEVEL_SMALL_BLOW then
        act(125)
        act(141, DAMAGE_FLAG_LARGE_BLOW)
        Fire("W_DamageSmallBlow")
    elseif damage_level == DAMAGE_LEVEL_UPPER then
        act(141, DAMAGE_FLAG_MINIMUM)
        Fire("W_DamageUpper")
    end
    Replanning()
    return TRUE
end

function ExecDamageAnimBlend(damage_level)
    if env(1112) == TRUE then
        return
    end
    if env(285) == DAMAGE_ELEMENT_FIRE then
        local event = "W_FireMiddleDamageBlend_Add"
        if damage_level == DAMAGE_LEVEL_SMALL then
            event = "W_FireSmallDamageBlend_Add"
        end
        SetVariable("BlendDamageFire", 1)
        Fire(event)
        return
    end
    local event = "W_DirDamageSmall"
    if damage_level == DAMAGE_LEVEL_LARGE then
        event = "W_DirDamageLarge"
    end
    local f19_local2 = {"Front_Add", "Back_Add", "Left_Add", "Right_Add", "FrontUp_Add", "FrontDown_Add"}
    SetVariable("BlendDamageDir", 1)
    Fire(event .. f19_local2[GetRealDir() + 1])
    return
end

function GetRealDir()
    local pos_dir = env(222)
    local atk_dir = env(1119)
    SetVariable("IndexDamageDirection", pos_dir)
    local real_dir = FRONT_ADD
    if atk_dir == ATTACK_DIR_FRONT then
        if pos_dir == DIRECTION_FORWARD then
            real_dir = FRONT_ADD
        elseif pos_dir == DIRECTION_RIGHT then
            real_dir = RIGHT_ADD
        elseif pos_dir == DIRECTION_BACK then
            real_dir = BACK_ADD
        elseif pos_dir == DIRECTION_LEFT then
            real_dir = LEFT_ADD
        end
    elseif atk_dir == ATTACK_DIR_UP then
        if pos_dir == DIRECTION_FORWARD then
            real_dir = FRONTUP_ADD
        elseif pos_dir == DIRECTION_RIGHT then
            real_dir = RIGHT_ADD
        elseif pos_dir == DIRECTION_BACK then
            real_dir = BACK_ADD
        elseif pos_dir == DIRECTION_LEFT then
            real_dir = LEFT_ADD
        end
    elseif atk_dir == ATTACK_DIR_DOWN then
        if pos_dir == DIRECTION_FORWARD then
            real_dir = FRONTDOWN_ADD
        elseif pos_dir == DIRECTION_RIGHT then
            real_dir = RIGHT_ADD
        elseif pos_dir == DIRECTION_BACK then
            real_dir = BACK_ADD
        elseif pos_dir == DIRECTION_LEFT then
            real_dir = LEFT_ADD
        end
    elseif atk_dir == ATTACK_DIR_LEFT then
        if pos_dir == DIRECTION_FORWARD then
            real_dir = RIGHT_ADD
        elseif pos_dir == DIRECTION_RIGHT then
            real_dir = BACK_ADD
        elseif pos_dir == DIRECTION_BACK then
            real_dir = LEFT_ADD
        elseif pos_dir == DIRECTION_LEFT then
            real_dir = FRONT_ADD
        end
    elseif atk_dir == ATTACK_DIR_RIGHT then
        if pos_dir == DIRECTION_FORWARD then
            real_dir = LEFT_ADD
        elseif pos_dir == DIRECTION_LEFT then
            real_dir = BACK_ADD
        elseif pos_dir == DIRECTION_BACK then
            real_dir = RIGHT_ADD
        elseif pos_dir == DIRECTION_RIGHT then
            real_dir = FRONT_ADD
        end
    end
    return real_dir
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
    local move_speed_level = GetVariable("MoveSpeedLevel")
    if move_speed_level > 0 then
        return FALSE
    end
    Fire("W_IdleBattle")
    return TRUE
end

function SetThrowFlag(attack, defense)
    act(102, attack)
    act(103, defense)
end

function SetIdleFlag()
    act(139)
end

function SetThrowInvalid()
    SetThrowFlag(THROW_INVALID, THROW_INVALID)
end

function SetThrowDefInvalid()
    SetThrowFlag(THROW_DEFAULT, THROW_INVALID)
end

function ExecPassiveTransition()
    if env(1112) == TRUE then
        return TRUE
    end
    if ExecDeath() == TRUE then
        return TRUE
    end
    if env("イベントアニメ再生要求があるか") == TRUE then
        return TRUE
    end
    if ExecDamage() == TRUE then
        return TRUE
    end
    return FALSE
end

function ExecActiveTransition(is_on_cancel, move_type, enable_turn)
    if ExecAIAction(is_on_cancel) == TRUE then
        return TRUE
    end
    if enable_turn == TRUE and ExecTurn(is_on_cancel) == TRUE then
        return TRUE
    end
    if ExecMove(move_type, is_on_cancel) == TRUE then
        return TRUE
    end
    return FALSE
end

function IdleCommonFunction()
    if ExecPassiveTransition() == TRUE then
        return TRUE
    end
    if ExecActiveTransition(FALSE, MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function MoveCommonFunction(move_type)
    if ExecPassiveTransition() == TRUE then
        return TRUE
    end
    if ExecActiveTransition(FALSE, move_type, FALSE) == TRUE then
        return TRUE
    end
    if ExecStop() == TRUE then
        return TRUE
    end
    return FALSE
end

function TurnCommonFunction()
    act(9104)
    if ExecPassiveTransition() == TRUE then
        return TRUE
    end
    if ExecActiveTransition(TRUE, MOVE_TYPE_NONE, FALSE) == TRUE then
        return TRUE
    end
    return FALSE
end

function GenerateCommonFunction()
    if ExecActiveTransition(TRUE, MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function AttackCommonFunction(action_number)
    CallActionState(action_number)
    if ExecPassiveTransition() == TRUE then
        return TRUE
    end
    if ExecActiveTransition(TRUE, MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function DamageCommonFunction()
    if ExecPassiveTransition() == TRUE then
        return TRUE
    end
    if ExecActiveTransition(TRUE, MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function LandCommonFunction()
    if ExecPassiveTransition() == TRUE then
        return TRUE
    end
    if ExecActiveTransition(TRUE, MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function FallCommonFunction()
    if ExecLand() == TRUE then
        return TRUE
    end
    return FALSE
end

function EventCommonFunction()
    act(9102)
    if ExecPassiveTransition() == TRUE then
        return TRUE
    end
    if ExecActiveTransition(TRUE, MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function ThrowCommonFunction()
    if env(1112) == FALSE then
        if ExecDeath() == TRUE then
            return TRUE
        end
        if env("イベントアニメ再生要求があるか") == TRUE then
            return TRUE
        end
        if ExecDamage() == TRUE then
            return TRUE
        end
    end
    if ExecActiveTransition(TRUE, MOVE_TYPE_NONE, TRUE) == TRUE then
        return TRUE
    end
    return FALSE
end

function Init_onUpdate()
    if env(202) == DAMAGE_TYPE_DEATHIDLE or env(1000) <= 0 then
        Fire("W_DeathIdleDefault")
        return
    end
    if env(254) == TRUE then
        Fire("W_Generate")
        return
    end
    Fire("W_IdleBattle")
    return
end

function IdleBattle_onActivate()
    SetIdleFlag()
end

function IdleBattle_onUpdate()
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

function Attack3000_onActivate()
    CallActionState(3000)
end

function Attack3000_onUpdate()
    if AttackCommonFunction(3000) == TRUE then
        return
    end
end

function Attack3001_onActivate()
    CallActionState(3001)
end

function Attack3001_onUpdate()
    if AttackCommonFunction(3001) == TRUE then
        return
    end
end

function Attack3002_onActivate()
    CallActionState(3002)
end

function Attack3002_onUpdate()
    if AttackCommonFunction(3002) == TRUE then
        return
    end
end

function Attack3003_onActivate()
    CallActionState(3003)
end

function Attack3003_onUpdate()
    if AttackCommonFunction(3003) == TRUE then
        return
    end
end

function Attack3004_onActivate()
    CallActionState(3004)
end

function Attack3004_onUpdate()
    if AttackCommonFunction(3004) == TRUE then
        return
    end
end

function Attack3005_onActivate()
    CallActionState(3005)
end

function Attack3005_onUpdate()
    if AttackCommonFunction(3005) == TRUE then
        return
    end
end

function Attack3006_onActivate()
    CallActionState(3006)
end

function Attack3006_onUpdate()
    if AttackCommonFunction(3006) == TRUE then
        return
    end
end

function Attack3007_onActivate()
    CallActionState(3007)
end

function Attack3007_onUpdate()
    if AttackCommonFunction(3007) == TRUE then
        return
    end
end

function Attack3008_onActivate()
    CallActionState(3008)
end

function Attack3008_onUpdate()
    if AttackCommonFunction(3008) == TRUE then
        return
    end
end

function Attack3009_onActivate()
    CallActionState(3009)
end

function Attack3009_onUpdate()
    if AttackCommonFunction(3009) == TRUE then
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

function DamageSpecialDirection_onActivate()
    CallActionState(0)
end

function DamageSpecialDirection_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageSpecialRandom_onActivate()
    CallActionState(0)
end

function DamageSpecialRandom_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function SABreak_onActivate()
    CallActionState(0)
end

function SABreak_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageSmall_onActivate()
    CallActionState(0)
end

function DamageSmall_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageMiddle_onActivate()
    CallActionState(0)
end

function DamageMiddle_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageLarge_onActivate()
    CallActionState(0)
end

function DamageLarge_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageMinimum_onActivate()
    CallActionState(0)
end

function DamageMinimum_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageLargeBlow_onActivate()
    CallActionState(0)
end

function DamageLargeBlow_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageSmallBlow_onActivate()
    CallActionState(0)
end

function DamageSmallBlow_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageFling_onActivate()
    CallActionState(0)
end

function DamageFling_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamagePush_onActivate()
    CallActionState(0)
end

function DamagePush_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageUpper_onActivate()
    CallActionState(0)
end

function DamageUpper_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageWeak_onActivate()
    CallActionState(0)
end

function DamageWeak_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageSmallFire_onActivate()
    CallActionState(0)
end

function DamageSmallFire_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageLargeFire_onActivate()
    CallActionState(0)
end

function DamageLargeFire_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageParryEnemy1_onActivate()
    CallActionState(0)
end

function DamageParryEnemy1_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DamageParryEnemy2_onActivate()
    CallActionState(0)
end

function DamageParryEnemy2_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function AttackBoundEnemy1_onActivate()
    CallActionState(0)
end

function AttackBoundEnemy1_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function AttackBoundEnemy2_onActivate()
    CallActionState(0)
end

function AttackBoundEnemy2_onUpdate()
    if DamageCommonFunction() == TRUE then
        return
    end
end

function DeathStart_Activate()
    act("イベントアニメ再生要求拒否")
end

function DeathStart_Update()
    act("イベントアニメ再生要求拒否")
end

function DeathStartDefault_onUpdate()
    if ExecTransToDeathIdle() == TRUE then
        return
    end
end

function FallStartDefault_onUpdate()
    if FallCommonFunction() == TRUE then
        return
    end
end

function FallingDefault_onUpdate()
    if FallCommonFunction() == TRUE then
        return
    end
end

function LandDefault_onUpdate()
    if LandCommonFunction() == TRUE then
        return
    end
end

function Throw_Activate()
    SetVariable("ThrowID", env(273))
end

function ThrowAtk_onUpdate()
    if ThrowCommonFunction() == TRUE then
        act(139)
        return
    end
end

function ThrowDef_onActivate()
    Replanning()
end

function ThrowDef_onUpdate()
    if env(276) == TRUE then
        act(139)
        Fire("W_ThrowDefDeath")
        return
    end
    if ThrowCommonFunction() == TRUE then
        act(139)
        return
    end
end

function ThrowDefDeath_onUpdate()
    if ExecTransToDeathIdle() == TRUE then
        return
    end
end

function ThrowDefDeathIdle_onActivate()
    act(136, THROW_STATE_NONE)
end

function Generate_onUpdate()
    if GenerateCommonFunction() == TRUE then
        return
    end
end

function Event14000_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event14001_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event14010_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event14011_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event14020_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function Event14021_onUpdate()
    if EventCommonFunction() == TRUE then
        return
    end
end

function SABlend_NoAdd_onUpdate()
    SetVariable("BlendSA", 0)
end

function DamageBlend_NoAdd_onUpdate()
    SetVariable("BlendDamageDir", 0)
end

function FireDamageBlend_NoAdd_onUpdate()
    SetVariable("BlendDamageFire", 0)
end

function Update()
    g_FrameCount = g_FrameCount + 1
end

function Modifier_onGenerate()
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
