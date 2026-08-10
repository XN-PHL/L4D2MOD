printl("[XNP ATS CORE TOP] version=0.8.28");
printl("[XNP ATS BUILD] GR_0828_FOUR_SKILL_DASH_FULL_RELEASE_A");
printl("[XNP ATS RUNTIME] Four-Skill Dash full release");

local XNP_GhostrunnerExecutionBranchTable =
{
    Version = "0.8.28",
    BuildMarker = "GR_0828_FOUR_SKILL_DASH_FULL_RELEASE_A",
    ConfigCoreFile = "xnp_ghostrunner_execution_branch/settings_core.cfg",
    ConfigCombatFile = "xnp_ghostrunner_execution_branch/settings_combat.cfg",
    ThinkName = "xnp_ghostrunner_execution_branch_thinker",
    OverlayMaterial = "vgui/xnp_ghostrunner/ghostwalk_overlay_100",
    Thinker = null,
    EventsRegistered = false,
    NotifiedUsers = {},
    PlayerState = {},
    InternalDamageIgnore = {},
    SpecialHitDedup = {},
    ExplosionSoundDedup = {},
    TankComboExtraDamageGuard = {},
    ProcessedTankMeleeAttackIds = {},
    TankX2SparkDedup = {},
    SkillAttackTankSparkDedup = {},
    SkillImpactSparkDedup = {},
    SkillImpactFxDedup = {},
    ImpactShakeDedup = {},
    TankComboRejectLogDedup = {},
    TeammateComboState = {},
    TeammateComboExtraDamageGuard = {},
    ProcessedTeammateMeleeAttackIds = {},
    TeammateComboRejectLogDedup = {},
    MeleePrimarySparkDedup = {},
    CommonBlastDamageGuard = {},
    DashDamageContext = {},
    AreaStunControllers = {},
    ActiveSpecialLaunches = {},
    WitchMeleeCombo = {},
    WitchComboDamageGuard = {},
    X2MeleeOverdrive = {},
    X2ExtraDamageGuard = {},
    WitchComboSerial = 0,
    X2OverdriveSerial = 0,
    TankStaggerAnimationState = {},
    AreaFxCleanup = {},
    CommonRagdollPending = {},
    SmokerBreakoutPending = {},
    RockDebrisBatches = {},
    RockDebrisEntityIds = {},
    RockDebrisSerial = 0,
    ProcessedRockEntityIds = {},
    RockDestroyVerifications = {},
    RockDestroySerial = 0,
    ParryDamageTransactions = {},
    ParryDamageTransactionSerial = 0,
    SkillFallImmunity = {},
    SkillFallImmunitySerial = 0,
    SkillSelfImpactGuard = {},
    SkillSelfImpactGuardSerial = 0,
    ActiveTankRocks = {},
    RockRegistryNextScanAt = 0.0,
    SecondaryShards = {},
    SecondaryShardBatches = {},
    SecondaryShardSerial = 0,
    SecondaryShardBatchSerial = 0,
    SecondaryShardNextUpdateAt = 0.0,
    BalanceNoticeShown = false,
    TraceTableFailureLogged = false,
    RuntimeHandlerEnterLogged = false,
    ActionSerial = 0,
    AirSessionSerial = 0,
    BoomerBlastEntitySerial = 0,

    STATE_GROUND_IDLE = "GROUND_IDLE",
    STATE_GROUND_HOLD = "GROUND_HOLD",
    STATE_AIR_HOLD = "AIR_HOLD",
    STATE_AIR_HOLD_CHAIN = "AIR_HOLD_CHAIN",
    STATE_AIR_DASH = "AIR_DASH",
    STATE_AIR_SPENT = "AIR_SPENT",
    STATE_RESETTING = "RESETTING",

    Defaults =
    {
        enabled = true,
        version = "0.8.28",
        workshop_id = "LOCAL_TEST",
        walk_button_mask = 131072,
        attack_button_mask = 1,
        attack2_button_mask = 2048,
        duck_button_mask = 4,
        think_interval = 0.03,
        slow_fall_max_down_speed = -35.0,
        dash_speed = 1450.0,
        dash_duration = 0.30,
        dash_max_distance = 500.0,
        dash_sweep_radius = 180.0,
        dash_vertical_component_limit = 0.45,
        dash_damage = 1200.0,
        dash_front_range = 600.0,
        dash_front_half_angle = 50.0,
        knockback_force = 900.0,
        special_heal = 30.0,
        skill_self_damage = 5.0,
        skill_charge_system_enabled = true,
        skill_charge_max = 18,
        skill_charge_initial = 18,
        skill_charge_cost_per_dash = 1, // Deprecated compatibility key; runtime dash costs are mode-specific.
        attack_dash_charge_cost = 3,
        right_dash_charge_cost = 2,
        right_dash_tank_surcharge_charge_cost = 2,
        normal_dash_charge_cost = 1, // Deprecated air-short compatibility key.
        ground_normal_dash_charge_cost = 2,
        air_short_normal_dash_charge_cost = 1,
        ground_normal_dash_health_cost = 1.0,
        air_short_normal_dash_health_cost = 1.0,
        skill_charge_recharge_seconds = 8.0,
        normal_dash_distance_ratio = 0.5,
        special_hit_charge_restore = 2,
        boomer_blast_enabled = true,
        boomer_blast_control_radius = 220.0,
        boomer_blast_particle = "boomer_explode",
        boomer_blast_sound = "BoomerZombie.Detonate",
        boomer_blast_small_special_horizontal = 700.0,
        boomer_blast_small_special_vertical = 110.0,
        boomer_blast_charger_horizontal = 650.0,
        boomer_blast_charger_vertical = 90.0,
        boomer_blast_witch_horizontal = 600.0,
        boomer_blast_witch_vertical = 80.0,
        boomer_blast_tank_horizontal = 360.0,
        boomer_blast_tank_vertical = 45.0,
        boomer_blast_teammate_horizontal = 720.0,
        boomer_blast_teammate_vertical = 130.0,
        skill_charge_preserve_partial_recharge = true,
        skill_requires_confirmed_airborne = true,
        skill_airborne_confirm_ticks = 2,
        skill_airborne_confirm_seconds = 0.06,
        skill_airborne_min_ground_clearance = 6.0,
        ground_vertical_detach_distance = 8.0,
        ground_vertical_detach_actual_rise_min = 6.5,
        ground_vertical_detach_footprint_offset = 12.0,
        ground_detach_acquire_step = 2.0,
        ground_detach_acquire_max_offset = 24.0,
        ground_detach_acquire_timeout = 0.30,
        ground_fast_acquire_primary_offset = 20.0,
        ground_fast_acquire_fallback_step = 2.0,
        ground_fast_acquire_max_offset = 24.0,
        ground_fast_acquire_timeout = 0.15,
        ground_flat_ground_snap_reacquire_ticks = 2,
        ground_flat_hold_duration = 0.25,
        ground_flat_hold_z_tolerance = 0.50,
        ground_flat_hold_max_vertical_correction = 2.0,
        ground_fall_grounded_grace = 0.20,
        ground_wasd_forward_button_mask = 8,
        ground_wasd_back_button_mask = 16,
        ground_wasd_moveleft_button_mask = 512,
        ground_wasd_moveright_button_mask = 1024,
        ground_airborne_pending_timeout = 0.24,
        ground_coast_airborne_observe_watchdog = 1.0,
        skill_ground_press_requires_airborne_repress = true,
        skill_air_session_max_attack_dashes = 3,
        skill_chain_requires_qualified_special_hit = true,
        skill_chain_requires_skill_key_held = true,
        skill_chain_requires_fresh_attack_press = true,
        skill_chain_common_hits_do_not_qualify = true,
        skill_chain_area_stun_does_not_qualify = true,
        skill_jump_input_buffer_enabled = true,
        skill_jump_input_buffer_seconds = 0.12,
        skill_jump_input_buffer_require_upward_motion = true,
        skill_jump_input_buffer_min_upward_velocity = 40.0,
        skill_jump_input_buffer_require_key_still_held = true,
        skill_held_air_activation_enabled = true,
        skill_held_air_activation_once_per_air_session = true,
        skill_held_air_activation_requires_charge = true,
        skill_held_air_activation_requires_melee = true,
        ground_dash_enabled = true,
        ground_dash_requires_melee = true,
        ground_dash_requires_charge = true,
        ground_dash_once_per_skill_hold = true,
        ground_attack_dash_enabled = true,
        ground_normal_dash_enabled = true,
        ground_dash_force_displacement = false,
        ground_dash_use_existing_area_pulse = true,
        ground_dash_smoker_breakout_enabled = true,
        tongue_manual_escape_enabled = true,
        tongue_manual_escape_requires_melee = true,
        tongue_manual_escape_requires_charge = true,
        tongue_manual_escape_charge_cost = 1,
        tongue_manual_escape_health_cost = 1,
        tongue_manual_escape_once_per_grab = true,
        tongue_manual_escape_recent_press_buffer = 0.25,
        tongue_manual_escape_aftershock_enabled = true,
        tongue_manual_escape_regrab_protection_enabled = true,
        airborne_gate_debug = false,
        triple_slash_debug = false,
        tank_stun_verify_debug = false,
        skill_cooldown_enabled = true,
        skill_cooldown_seconds = 8.0,
        skill_cooldown_requires_key_release = true,
        held_dash_loop_enabled = false,
        held_dash_auto_trigger_delay = 0.35,
        held_dash_rearm_delay = 0.08,
        normal_dash_health_cost = 1.0,
        attack_dash_health_cost = 5.0,
        right_dash_health_cost = 3.0,
        XNP_GR_DOUBLE_SPARK_BUNDLES = 2,
        XNP_GR_VISUAL_BLAST_DAMAGE = 0,
        XNP_GR_WITCH_MELEE_COMBO_ENABLED = true,
        XNP_GR_WITCH_MELEE_HITS_REQUIRED = 3,
        XNP_GR_WITCH_MELEE_STAGE_1_MULTIPLIER = 1.0,
        XNP_GR_WITCH_MELEE_STAGE_2_MULTIPLIER = 1.5,
        XNP_GR_WITCH_MELEE_STAGE_3_MULTIPLIER = 2.0,
        XNP_GR_WITCH_MELEE_EVENT_WINDOW = 0.75,
        XNP_GR_X2_OVERDRIVE_ENABLED = true,
        XNP_GR_X2_OVERDRIVE_DURATION = 2.0,
        XNP_GR_X2_OVERDRIVE_MELEE_MULTIPLIER = 2.0,
        XNP_GR_X2_ADRENALINE_REFRESH_INTERVAL = 0.15,
        XNP_GR_X2_ICON_REFRESH_INTERVAL = 0.18,
        XNP_GR_RIGHT_DASH_PUSH_ENABLED = true,
        XNP_GR_RIGHT_DASH_COMMON_EXECUTE = false,
        XNP_GR_RIGHT_DASH_SPEED_SCALE = 0.80,
        XNP_GR_RIGHT_HARD_DEADLINE_EXTRA_SECONDS = 0.05,
        XNP_GR_RIGHT_TERMINAL_GUARD_SECONDS = 0.10,
        XNP_GR_NORMAL_START_CONTROL_RADIUS = 160.0,
        XNP_GR_COMMON_LIVE_PUSH_HORIZONTAL = 720.0,
        XNP_GR_COMMON_LIVE_PUSH_VERTICAL = 55.0,
        XNP_GR_SPECIAL_LIVE_PUSH_HORIZONTAL = 760.0,
        XNP_GR_SPECIAL_LIVE_PUSH_VERTICAL = 70.0,
        XNP_GR_CHARGER_LIVE_PUSH_HORIZONTAL = 620.0,
        XNP_GR_CHARGER_LIVE_PUSH_VERTICAL = 55.0,
        XNP_GR_WITCH_LIVE_PUSH_HORIZONTAL = 620.0,
        XNP_GR_WITCH_LIVE_PUSH_VERTICAL = 60.0,
        XNP_GR_TANK_LIVE_PUSH_HORIZONTAL = 480.0,
        XNP_GR_TANK_LIVE_PUSH_VERTICAL = 35.0,
        XNP_GR_RIGHT_LINE_WIDTH = 112.0,
        XNP_GR_RIGHT_LINE_HEIGHT_TOLERANCE = 96.0,
        XNP_GR_RIGHT_SMALL_SPECIAL_WIDTH = 176.0,
        XNP_GR_RIGHT_SMALL_SPECIAL_HEIGHT = 160.0,
        XNP_GR_RIGHT_SMALL_SPECIAL_PUSH_HORIZONTAL = 760.0,
        XNP_GR_RIGHT_SMALL_SPECIAL_PUSH_VERTICAL = 55.0,
        XNP_GR_RIGHT_SMALL_SPECIAL_DISPLACE = 56.0,
        XNP_GR_RIGHT_CHARGER_LINE_WIDTH = 160.0,
        XNP_GR_RIGHT_CHARGER_LINE_HEIGHT_TOLERANCE = 140.0,
        XNP_GR_RIGHT_TANK_LINE_WIDTH = 210.0,
        XNP_GR_RIGHT_TANK_LINE_HEIGHT_TOLERANCE = 180.0,
        XNP_GR_RIGHT_CHARGER_PUSH_HORIZONTAL = 900.0,
        XNP_GR_RIGHT_CHARGER_PUSH_VERTICAL = 85.0,
        XNP_GR_RIGHT_CHARGER_DISPLACE = 96.0,
        XNP_GR_RIGHT_CHARGER_VERIFY_DELAY = 0.08,
        XNP_GR_RIGHT_CHARGER_VERIFY_MIN_DISTANCE = 64.0,
        XNP_GR_RIGHT_WITCH_PUSH_HORIZONTAL = 620.0,
        XNP_GR_RIGHT_WITCH_PUSH_VERTICAL = 45.0,
        XNP_GR_RIGHT_WITCH_DISPLACE = 48.0,
        XNP_GR_RIGHT_TANK_PUSH_HORIZONTAL = 700.0,
        XNP_GR_RIGHT_TANK_PUSH_VERTICAL = 40.0,
        XNP_GR_RIGHT_TANK_VERIFY_DELAY = 0.15,
        XNP_GR_RIGHT_TANK_VERIFY_MIN_DISTANCE = 24.0,
        XNP_GR_RIGHT_TANK_SAFE_DISPLACEMENT = 36.0,
        XNP_GR_RIGHT_CONTROL_VERIFY_DELAY = 0.08,
        XNP_GR_RIGHT_CONTROL_VERIFY_MIN_DISTANCE = 20.0,
        XNP_GR_VERIFIED_SPECIAL_CONTROL_ENABLED = true,
        XNP_GR_VERIFIED_SMALL_CONTROL_SECONDS = 0.65,
        XNP_GR_VERIFIED_CHARGER_CONTROL_SECONDS = 0.80,
        XNP_GR_VERIFIED_CONTROL_MOVEMENT_SCALE = 0.20,
        XNP_GR_VERIFIED_LAUNCH_INTERVAL = 0.025,
        XNP_GR_VERIFIED_LAUNCH_DURATION = 0.22,
        XNP_GR_VERIFIED_LAUNCH_STEP = 14.0,
        XNP_GR_VERIFIED_SMALL_DESIRED_DISTANCE = 88.0,
        XNP_GR_VERIFIED_RIGHT_CHARGER_DESIRED_DISTANCE = 80.0,
        XNP_GR_VERIFIED_LEFT_CHARGER_DESIRED_DISTANCE = 96.0,
        XNP_GR_VERIFIED_SMALL_MIN_DISTANCE = 56.0,
        XNP_GR_VERIFIED_RIGHT_CHARGER_MIN_DISTANCE = 56.0,
        XNP_GR_VERIFIED_LEFT_CHARGER_MIN_DISTANCE = 64.0,
        XNP_GR_RIGHT_SPECIAL_SAFE_DISPLACEMENT = 60.0,
        XNP_GR_RIGHT_CHARGER_SAFE_DISPLACEMENT = 48.0,
        XNP_GR_RIGHT_WITCH_SAFE_DISPLACEMENT = 48.0,
        XNP_GR_RIGHT_RAGDOLL_HORIZONTAL = 980.0,
        XNP_GR_RIGHT_RAGDOLL_VERTICAL = 220.0,
        XNP_GR_IMPACT_SHAKE_ENABLED = true,
        XNP_GR_IMPACT_SHAKE_SCALE = 1.0,
        XNP_GR_ROCK_BREAK_ENABLED = true,
        XNP_GR_ROCK_CLASSNAME = "tank_rock",
        XNP_GR_ROCK_MELEE_WINDOW_SECONDS = 0.45,
        XNP_GR_ROCK_SCAN_INTERVAL = 0.025,
        XNP_GR_ROCK_SCAN_MAX_PASSES = 18,
        XNP_GR_ROCK_SCAN_RADIUS = 300.0,
        XNP_GR_ROCK_SWING_DISTANCE = 230.0,
        XNP_GR_ROCK_SWING_CAPSULE_RADIUS = 95.0,
        XNP_GR_ROCK_SWING_HEIGHT = 50.0,
        XNP_GR_ROCK_SWING_VERTICAL_TOLERANCE = 120.0,
        XNP_GR_ROCK_MIN_FORWARD_DOT = -0.05,
        XNP_GR_ROCK_PREDICTION_SECONDS = 0.12,
        XNP_GR_ROCK_PLAYER_PROTECTION_RADIUS = 68.0,
        XNP_GR_ROCK_REGISTRY_INTERVAL = 0.03,
        XNP_GR_ROCK_PROBE_RADIUS = 300.0,
        XNP_GR_ROCK_PROBE_INTERVAL = 0.20,
        XNP_GR_ROCK_PROBE_MIN_SPEED = 40.0,
        XNP_GR_ROCK_MIN_FLIGHT_SPEED = 60.0,
        XNP_GR_ROCK_MAX_OBSERVED_AGE = 4.0,
        XNP_GR_ROCK_DESTROY_VERIFY_DELAY = 0.03,
        XNP_GR_ROCK_DESTROY_SOUND = "BaseGrenade.Explode",
        XNP_GR_ROCK_DEBRIS_MODEL = "models/props_debris/concrete_chunk01a.mdl",
        XNP_GR_ROCK_DEBRIS_COUNT_MIN = 3,
        XNP_GR_ROCK_DEBRIS_COUNT_MAX = 6,
        XNP_GR_ROCK_DEBRIS_LIFETIME = 0.90,
        XNP_GR_ROCK_DEBRIS_SPEED_SCALE = 0.28,
        XNP_GR_ROCK_DEBRIS_MAX_ACTIVE = 24,
        XNP_GR_PARRY_DAMAGE_GUARD_ENABLED = true,
        XNP_GR_PARRY_TRANSACTION_SECONDS = 0.35,
        XNP_GR_PARRY_WORLD_FALLBACK_SECONDS = 0.22,
        XNP_GR_PARRY_MAX_TRANSACTIONS_PER_PLAYER = 4,
        XNP_GR_PARRY_RESIDUAL_CHIP_DAMAGE_DEPRECATED = 0,
        XNP_GR_PARRY_TRAJECTORY_MATCH_RADIUS = 120.0,
        XNP_GR_ROCK_SECONDARY_CHANCE_PERCENT = 35,
        XNP_GR_ROCK_SECONDARY_COUNT = 3,
        XNP_GR_ROCK_SECONDARY_SPEED_MIN = 650.0,
        XNP_GR_ROCK_SECONDARY_SPEED_MAX = 900.0,
        XNP_GR_ROCK_SECONDARY_LIFETIME = 2.5,
        XNP_GR_ROCK_SECONDARY_MAX_ACTIVE = 18,
        XNP_GR_ROCK_SECONDARY_GRAVITY_MIN = 600.0,
        XNP_GR_ROCK_SECONDARY_GRAVITY_MAX = 800.0,
        XNP_GR_ROCK_SECONDARY_UPDATE_INTERVAL = 0.025,
        XNP_GR_ROCK_SECONDARY_HULL_RADIUS = 20.0,
        XNP_GR_SHARD_EXPLOSION_DAMAGE = 35.0,
        XNP_GR_SHARD_EXPLOSION_RADIUS = 90.0,
        XNP_GR_COMMON_BLAST_DAMAGE_ENABLED = true,
        XNP_GR_COMMON_BLAST_DAMAGE = 100.0,
        XNP_GR_COMMON_BLAST_RADIUS = 120.0,
        XNP_GR_COMMON_BLAST_MAX_TARGETS = 32,
        XNP_GR_COMMON_RAGDOLL_SECONDARY_FORCE_ENABLED = true,
        XNP_GR_COMMON_RAGDOLL_KILL_DELAY = 0.03,
        XNP_GR_COMMON_RAGDOLL_SEARCH_DELAY = 0.0,
        XNP_GR_COMMON_RAGDOLL_SEARCH_TIMEOUT = 0.12,
        XNP_GR_COMMON_RAGDOLL_MATCH_RADIUS = 96.0,
        XNP_GR_COMMON_RAGDOLL_HORIZONTAL = 900.0,
        XNP_GR_COMMON_RAGDOLL_VERTICAL = 320.0,
        XNP_GR_RIGHT_DASH_RAGDOLL_FORCE_SCALE = 1.15,
        XNP_GR_EXPLOSION_SOUND_NAME = "BaseGrenade.Explode",
        XNP_GR_TANK_MELEE_PROCESSED_TTL = 1.0,
        XNP_GR_TANK_MELEE_IMPLAUSIBLE_BASE_MAX = 1.0,
        XNP_GR_TANK_MELEE_COMBO_RESET_SECONDS = 5.0,
        XNP_GR_TANK_MELEE_COMBO_MULTIPLIER_1 = 1.0,
        XNP_GR_TANK_MELEE_COMBO_MULTIPLIER_2 = 1.5,
        XNP_GR_TANK_MELEE_COMBO_MULTIPLIER_3 = 2.0,
        XNP_GR_TUTORIAL_DASH_RANGE_PUSH_ENABLED = true,
        XNP_GR_TUTORIAL_DASH_RANGE_PUSH_RADIUS = 180.0,
        XNP_GR_TUTORIAL_DASH_RANGE_PUSH_INTERVAL = 0.04,
        XNP_GR_TUTORIAL_DASH_RANGE_PUSH_ONCE_PER_TARGET_NONCE = true,
        XNP_GR_RIGHT_TEAMMATE_PUSH_HORIZONTAL = 700.0,
        XNP_GR_RIGHT_TEAMMATE_PUSH_VERTICAL = 140.0,
        XNP_GR_LEFT_TEAMMATE_LAUNCH_HORIZONTAL = 950.0,
        XNP_GR_LEFT_TEAMMATE_LAUNCH_VERTICAL = 260.0,
        XNP_GR_TEAMMATE_COMBO_RESET_SECONDS = 5.0,
        XNP_GR_TEAMMATE_COMBO_MULTIPLIER_1 = 1.0,
        XNP_GR_TEAMMATE_COMBO_MULTIPLIER_2 = 1.5,
        XNP_GR_TEAMMATE_COMBO_MULTIPLIER_3 = 2.0,
        XNP_GR_TEAMMATE_COMBO_PROCESSED_TTL = 1.0,
        XNP_GR_PRIMARY_SPARK_ONE_PER_SKILL_NONCE = true,
        XNP_GR_PRIMARY_SPARK_ONE_PER_MELEE_SWING = true,
        normal_dash_damage_enabled = false,
        normal_dash_push_enabled = false,
        normal_dash_common_push_horizontal = 260.0,
        normal_dash_common_push_vertical = 65.0,
        normal_dash_special_push_horizontal = 220.0,
        normal_dash_special_push_vertical = 60.0,
        normal_dash_tank_push_horizontal = 80.0,
        normal_dash_tank_push_vertical = 20.0,
        normal_dash_witch_push_horizontal = 60.0,
        normal_dash_witch_push_vertical = 10.0,
        dash_infected_passthrough_enabled = true,
        post_dash_brake_enabled = true,
        post_dash_horizontal_scale = 0.10,
        post_dash_max_horizontal_speed = 60.0,
        effective_health_cap = 100.0,
        one_action_per_airtime = true,
        fast_melee_cooldown_enabled = true,
        melee_speed_multiplier = 1.8,
        melee_speed_min_interval = 0.02,
        attack_dash_input_context_seconds = 0.45,
        attack_dash_active_context_seconds = 0.70,
        attack_dash_post_end_context_seconds = 0.45,
        skill_fall_protection_enabled = false,
        skill_fall_protection_grace = 0.45,
        skill_fall_protection_air_grace = 1.0,
        skill_fall_protection_ground_grace = 0.45,
        skill_fall_protection_max_velocity = 99999.0,
        skill_fall_guard_enabled = false,
        skill_fall_guard_ground_grace = 1.00,
        skill_fall_guard_max_session_seconds = 12.0,
        skill_fall_guard_prelanding_distance = 48.0,
        skill_fall_guard_physical_cushion_enabled = false,
        skill_fall_guard_cushion_trace_distance = 112.0,
        skill_fall_guard_cushion_max_down_speed = 180.0,
        skill_fall_guard_cushion_trigger_speed = 300.0,
        fall_damage_reduction_90_enabled = false,
        fall_damage_reduction_90_scale = 0.10,
        fall_damage_reduction_90_min_damage = 1.0,
        fall_guard_runtime_rescue_enabled = false,
        fall_guard_runtime_rescue_seconds = 0.30,
        fall_guard_runtime_rescue_extra_health = 2.0,
        skill_fall_immunity_enabled = true,
        skill_fall_immunity_landing_grace_seconds = 0.35,
        skill_fall_immunity_required_ground_ticks = 2,
        skill_self_impact_guard_enabled = true,
        skill_self_impact_ground_contact_expected_seconds = 0.45,
        skill_self_impact_landing_grace_seconds = 0.50,
        skill_self_impact_required_ground_ticks = 2,
        skill_self_impact_min_downward_velocity = 180.0,
        skill_self_impact_prelanding_distance = 96.0,
        skill_self_impact_damage_position_radius = 128.0,
        skill_self_impact_guard_max_seconds = 12.0,
        XNP_GR_FALL98_WINDOW_SECONDS = 2.0,
        XNP_GR_FALL98_REMAINING_RATIO = 0.02,
        XNP_GR_FALL98_MIN_DAMAGE = 0.0,
        XNP_GR_THIRD_SLASH_FINISHER_ENABLE = true,
        XNP_GR_THIRD_SLASH_RADIUS_SCALE = 1.35,
        XNP_GR_THIRD_SLASH_COMMON_DAMAGE = 99999.0,
        XNP_GR_CHARGE_READY_FEEDBACK_ENABLE = true,
        XNP_GR_CHARGE_READY_FEEDBACK_TEXT = "DASH READY",
        XNP_GR_CHARGE_READY_FEEDBACK_SOUND = "Buttons.snd11",
        XNP_GR_CHARGE_READY_FEEDBACK_HUD_SECONDS = 1.20,
        XNP_GR_DIRECTIONAL_LAUNCH_COMMON_HORIZONTAL = 900.0,
        XNP_GR_DIRECTIONAL_LAUNCH_COMMON_VERTICAL = 320.0,
        XNP_GR_DIRECTIONAL_LAUNCH_SPECIAL_HORIZONTAL = 980.0,
        XNP_GR_DIRECTIONAL_LAUNCH_SPECIAL_VERTICAL = 330.0,
        XNP_GR_DIRECTIONAL_LAUNCH_CHARGER_HORIZONTAL = 1120.0,
        XNP_GR_DIRECTIONAL_LAUNCH_CHARGER_VERTICAL = 360.0,
        XNP_GR_DIRECTIONAL_LAUNCH_WITCH_HORIZONTAL = 1050.0,
        XNP_GR_DIRECTIONAL_LAUNCH_WITCH_VERTICAL = 340.0,
        XNP_GR_DIRECTIONAL_LAUNCH_TANK_HORIZONTAL = 900.0,
        XNP_GR_DIRECTIONAL_LAUNCH_TANK_VERTICAL = 280.0,
        XNP_GR_ATTACK_KNOCKBACK_ENABLED = true,
        XNP_GR_ATTACK_KNOCKBACK_COMMON_FORCE = 780.0,
        XNP_GR_ATTACK_KNOCKBACK_SPECIAL_FORCE = 620.0,
        XNP_GR_ATTACK_KNOCKBACK_TANK_FORCE = 260.0,
        XNP_GR_ATTACK_KNOCKBACK_VERTICAL_LIFT = 130.0,
        XNP_GR_ATTACK_KNOCKBACK_COMMON_VERTICAL_LIFT = 160.0,
        XNP_GR_ATTACK_KNOCKBACK_TANK_VERTICAL_LIFT = 60.0,
        XNP_GR_ATTACK_KNOCKBACK_WITCH_FORCE = 360.0,
        XNP_GR_ATTACK_KNOCKBACK_WITCH_VERTICAL_LIFT = 80.0,
        XNP_GR_ATTACK_KNOCKBACK_TARGET_COOLDOWN = 0.10,
        XNP_GR_ATTACK_COMMON_INSTANT_KILL = true,
        XNP_GR_ATTACK_COMMON_KILL_DAMAGE = 99999.0,
        XNP_GR_ATTACK_COMMON_KILL_DELAY = 0.01,
        XNP_GR_AIR_SHOVE_ENABLED = true,
        XNP_GR_AIR_SHOVE_CHARGE_COST = 1,
        XNP_GR_AIR_SHOVE_RADIUS = 260.0,
        XNP_GR_AIR_SHOVE_MAX_TARGETS = 32,
        XNP_GR_AIR_SHOVE_COMMON_FORCE = 620.0,
        XNP_GR_AIR_SHOVE_COMMON_VERTICAL = 160.0,
        XNP_GR_AIR_SHOVE_SPECIAL_FORCE = 760.0,
        XNP_GR_AIR_SHOVE_SPECIAL_VERTICAL = 190.0,
        XNP_GR_AIR_SHOVE_CHARGER_FORCE = 900.0,
        XNP_GR_AIR_SHOVE_CHARGER_VERTICAL = 220.0,
        XNP_GR_AIR_SHOVE_WITCH_FORCE = 720.0,
        XNP_GR_AIR_SHOVE_WITCH_VERTICAL = 180.0,
        XNP_GR_AIR_SHOVE_TANK_FORCE = 520.0,
        XNP_GR_AIR_SHOVE_TANK_VERTICAL = 140.0,
        tank_knockback_enabled = true,
        tank_knockback_horizontal = 1050.0,
        tank_knockback_vertical = 220.0,
        tank_knockback_once_per_dash = true,
        tank_impact_duration = 0.18,
        tank_impact_verify_delay = 0.18,
        tank_knockback_verify_delay = 0.18,
        tank_impact_min_displacement = 24.0,
        tank_knockback_min_verified_displacement = 40.0,
        tank_stun_fallback_enabled = true,
        tank_player_separation_enabled = true,
        tank_player_min_separation = 64.0,
        tank_impact_ends_dash = true,
        combo_enabled = true,
        combo_timeout = 8.0,
        combo_multiplier_1 = 1.0,
        combo_multiplier_2 = 1.5,
        combo_multiplier_3 = 3.0,
        fast_switch_adrenaline_seconds = 2.0,
        XNP_GR_SKILL_ADRENALINE_ENABLED = true,
        XNP_GR_SKILL_ADRENALINE_POST_SECONDS = 5.0,
        XNP_GR_SKILL_ADRENALINE_REFRESH_INTERVAL = 1.0,
        center_text_enabled = true,
        overlay_enabled = true,
        overlay_time = 0.22,
        overlay_flash_interval = 0.40,
        load_message = true,
        load_message_text = "当前对局已启用 XNP v0.8.28｜四技能冲刺 / Four-Skill Dash",
        special_hit_temp_health_enabled = true,
        special_hit_temp_health_amount = 40.0,
        tank_hit_temp_health_amount = 5.0,
        witch_hit_temp_health_amount = 40.0,
        special_hit_temp_health_per_target = true,
        special_hit_resets_cooldown = true,
        special_hit_reset_sources_melee = true,
        special_hit_reset_sources_attack_dash = true,
        tank_attack_contact_enabled = true,
        tank_attack_contact_distance = 96.0,
        tank_attack_contact_tolerance = 12.0,
        tank_attack_contact_requires_line_of_sight = true,
        tank_attack_contact_requires_forward_cone = true,
        tank_attack_contact_forward_dot = 0.20,
        tank_contact_center_fallback_distance = 132.0,
        tank_contact_recent_event_max_distance = 150.0,
        tank_contact_surface_gap = 24.0,
        tank_contact_vertical_tolerance = 104.0,
        tank_contact_requires_dash_travel = true,
        tank_contact_min_dash_travel = 24.0,
        tank_contact_post_end_window = 0.45,
        skill_hud_enabled = true,
        skill_hud_update_interval = 0.10,
        skill_hud_segments = 12,
        skill_hud_show_ready = true,
        skill_hud_special_hit_flash_seconds = 0.60,
        skill_hud_show_temp_health_gain = true,
        skill_hud_temp_health_flash_seconds = 0.60,
        skill_hud_x = 0.38,
        skill_hud_y = 0.82,
        skill_charge_hud_enabled = true,
        skill_charge_hud_full_symbol = "#",
        skill_charge_hud_empty_symbol = "-",
        skill_charge_hud_label = "DASH",
        skill_charge_hud_update_interval = 0.10,
        skill_charge_hud_full_hide_delay = 3.0,
        skill_charge_hud_show_when_melee = true,
        skill_charge_hud_show_when_incomplete = true,
        skill_charge_hud_show_next_seconds = true,
        skill_charge_hud_next_label = "NEXT",
        skill_charge_hud_seconds_suffix = "s",
        version_notice_enabled = false,
        version_notice_line1 = "XNP v0.8.28",
        version_notice_line2 = "四技能冲刺 / Four-Skill Dash",
        version_notice_show_seconds = 7.0,
        version_notice_show_on_spawn = true,
        version_notice_show_on_late_join = true,
        version_notice_once_per_map = true,
        tank_stun_enabled = true,
        tank_stun_duration = 1.50,
        tank_stun_movement_scale = 0.05,
        tank_stun_refresh_on_hit = true,
        tank_stagger_animation_enabled = true,
        tank_stagger_animation_min_interval = 0.60,
        tank_stagger_animation_once_per_token = true,
        tank_stagger_animation_runtime_unverified = true,
        tank_player_recoil_enabled = true,
        tank_player_recoil_horizontal = 850.0,
        tank_player_recoil_vertical = 220.0,
        tank_player_recoil_max_speed = 950.0,
        tank_player_recoil_verify_delay = 0.10,
        tank_player_recoil_min_displacement = 96.0,
        post_dash_overlap_escape_enabled = true,
        post_dash_overlap_escape_impulse = 260.0,
        post_dash_overlap_escape_vertical = 40.0,
        post_dash_overlap_escape_max_restore_distance = 64.0,
        dash_wall_slide_enabled = true,
        dash_wall_slide_tangent_scale = 0.65,
        dash_wall_slide_max_speed = 420.0,
        dash_wall_normal_z_threshold = 0.45,
        aerial_chain_enabled = true,
        aerial_chain_max_charges = 1,
        aerial_chain_window = 3.0,
        aerial_chain_reenable_slow_fall = true,
        aerial_chain_requires_special_kill = true,
        probe_eligibility_debug = false,
        common_aoe_push_enabled = true,
        common_aoe_push_radius = 160.0,
        normal_dash_common_aoe_horizontal = 360.0,
        normal_dash_common_aoe_vertical = 90.0,
        attack_dash_common_aoe_horizontal = 520.0,
        attack_dash_common_aoe_vertical = 140.0,
        common_aoe_push_once_per_nonce = true,
        common_aoe_push_max_targets_per_step = 24,
        dash_area_stun_enabled = true,
        dash_area_stun_radius = 180.0,
        dash_area_stun_scan_interval = 0.08,
        dash_area_stun_requires_line_of_sight = true,
        dash_area_stun_once_per_target_per_nonce = true,
        dash_area_stun_max_targets_per_scan = 32,
        dash_area_stun_common_duration = 0.65,
        dash_area_stun_special_duration = 1.10,
        dash_area_stun_tank_duration = 1.60,
        dash_area_stun_witch_duration = 1.10,
        dash_area_stun_common_movement_scale = 0.20,
        dash_area_stun_special_movement_scale = 0.05,
        dash_area_stun_tank_movement_scale = 0.05,
        dash_area_stun_witch_movement_scale = 0.10,
        tank_area_stun_enforcement_interval = 0.20,
        tank_area_stun_repeat_stagger = true,
        tank_area_stun_repeat_stagger_interval = 0.40,
        tank_area_stun_zero_horizontal_velocity = true,
        tank_area_stun_attack_lock_enabled = true,
        tank_area_stun_attack_lock_verify = true,
        tank_area_stun_require_visible_verification = true,
        tank_area_knockback_enabled = true,
        normal_dash_tank_knockback_horizontal = 650.0,
        normal_dash_tank_knockback_vertical = 120.0,
        attack_dash_tank_knockback_horizontal = 950.0,
        attack_dash_tank_knockback_vertical = 220.0,
        tank_area_knockback_verify_delay = 0.15,
        tank_area_knockback_normal_min_displacement = 28.0,
        tank_area_knockback_attack_min_displacement = 44.0,
        tank_area_knockback_retry_enabled = true,
        tank_area_knockback_retry_scale = 0.70,
        tank_knockback_stun_velocity_grace = 0.30,
        tank_stun_spark_trail_enabled = true,
        tank_stun_spark_trail_interval = 0.25,
        tank_stun_spark_trail_max_bursts = 6,
        tank_stun_spark_trail_sparks_per_burst = 2,
        dash_skill_fx_enabled = true,
        normal_dash_skill_fx_scale = 0.75,
        attack_dash_skill_fx_scale = 1.00,
        tank_dash_skill_fx_scale = 1.30,
        witch_dash_skill_fx_scale = 1.00,
        dash_skill_fx_use_sparks = true,
        dash_skill_fx_use_light_flash = true,
        dash_skill_fx_use_sound = true,
        dash_skill_fx_use_particle_secondary = true,
        dash_skill_fx_damage = false,
        dash_skill_fx_ignite = false,
        normal_dash_fx_spark_count = 5,
        attack_dash_fx_spark_count = 8,
        tank_fx_spark_count = 10,
        witch_fx_spark_count = 8,
        tank_melee_strong_stun_enabled = false,
        tank_melee_minor_stagger_enabled = true,
        tank_melee_minor_stagger_cooldown = 0.60,
        special_melee_impact_enabled = true,
        special_melee_knockback_horizontal = 260.0,
        special_melee_knockback_vertical = 90.0,
        special_dash_impact_enabled = true,
        special_dash_knockback_horizontal = 520.0,
        special_dash_knockback_vertical = 180.0,
        special_dash_impact_stagger_enabled = true,
        special_hit_dissolve_on_kill_enabled = false,
        special_hit_dissolve_live_targets = false,
        special_hit_dissolve_tank = false,
        special_hit_dissolve_witch = false,
        tank_death_dissolve_fx_enabled = false,
        tank_live_dissolve_enabled = false,
        special_death_dissolve_fx_enabled = false,
        smoker_breakout_enabled = true,
        smoker_breakout_kill_smoker = true,
        smoker_breakout_protection_seconds = 1.50,
        smoker_breakout_release_verify_seconds = 0.75,
        smoker_breakout_push_radius = 260.0,
        smoker_breakout_aftershock_duration = 1.25,
        smoker_breakout_aftershock_interval = 0.25,
        smoker_breakout_target_repeat_cooldown = 0.45,
        smoker_breakout_common_horizontal = 560.0,
        smoker_breakout_common_vertical = 130.0,
        smoker_breakout_special_horizontal = 460.0,
        smoker_breakout_special_vertical = 110.0,
        smoker_breakout_witch_horizontal = 360.0,
        smoker_breakout_witch_vertical = 90.0,
        smoker_breakout_include_tank = true,
        debug_state = false,
        debug_damage = false,
        debug_probe = false,
    },

    Settings = null,

    function Log(text)
    {
        printl("[XNP GR] " + text);
    },

    function Probe(text)
    {
        if (this.Settings != null && "debug_probe" in this.Settings && this.Settings.debug_probe)
        {
            printl("[XNP GR PROBE] " + text);
        }
    },

    function GetCurrentTime()
    {
        try { return Time(); } catch (error) {}
        return 0.0;
    },

    function CopyDefaultSettings()
    {
        local data = {};
        foreach (key, value in this.Defaults)
        {
            data[key] <- value;
        }
        return data;
    },

    function ApplyConfigValue(key, value)
    {
        if (!(key in this.Settings))
        {
            this.Log("config unknown_key=" + key);
            return;
        }
        local defaultType = typeof this.Settings[key];
        local valueType = typeof value;
        local numericDefault = defaultType == "integer" || defaultType == "float";
        local numericValue = valueType == "integer" || valueType == "float";
        if (defaultType != valueType && !(numericDefault && numericValue))
        {
            this.Log("config type_mismatch key=" + key + " expected=" + defaultType + " actual=" + valueType + " using_default=true");
            return;
        }
        this.Settings[key] = value;
    },

    function LoadConfigFile(configFile, displayName)
    {
        local raw = null;
        try { raw = FileToString(configFile); } catch (error)
        {
            this.Log("[XNP GR CONFIG] read_failed file=" + displayName + " error=" + error);
            return false;
        }
        if (raw == null || raw == "")
        {
            this.Log("[XNP GR CONFIG] read_failed file=" + displayName + " reason=empty");
            return false;
        }
        local data = null;
        try { data = compilestring("return " + raw)(); } catch (error2)
        {
            this.Log("[XNP GR CONFIG] parse_failed file=" + displayName + " error=" + error2);
            return false;
        }
        if (data == null || typeof data != "table")
        {
            this.Log("[XNP GR CONFIG] parse_failed file=" + displayName + " reason=not_table");
            return false;
        }
        foreach (key, value in data)
        {
            this.ApplyConfigValue(key, value);
        }
        this.Log("[XNP GR CONFIG] loaded file=" + displayName + " bytes=" + raw.len().tostring());
        return true;
    },

    function LoadSettings()
    {
        this.Settings = this.CopyDefaultSettings();
        this.LoadConfigFile(this.ConfigCoreFile, "settings_core.cfg");
        this.LoadConfigFile(this.ConfigCombatFile, "settings_combat.cfg");
        this.Log("[XNP GR CONFIG] effective_health_costs attack=" + this.Settings.attack_dash_health_cost.tostring() + " right=" + this.Settings.right_dash_health_cost.tostring() + " normal=" + this.Settings.normal_dash_health_cost.tostring());
        this.Log("[XNP GR CONFIG] effective_charge_costs attack=" + this.Settings.attack_dash_charge_cost.tostring() + " right=" + this.Settings.right_dash_charge_cost.tostring() + " normal=" + this.Settings.normal_dash_charge_cost.tostring() + " max=" + this.Settings.skill_charge_max.tostring());
        this.Log("[XNP GR CONFIG] effective_recharge_interval=" + this.Settings.skill_charge_recharge_seconds.tostring());
    },

    function IsUsableEntity(entity)
    {
        if (entity == null) { return false; }
        try
        {
            if ("IsValid" in entity && !entity.IsValid()) { return false; }
        }
        catch (error) {}
        return true;
    },

    function GetEntityIndexSafe(entity)
    {
        if (!this.IsUsableEntity(entity)) { return -1; }
        try { return entity.GetEntityIndex(); } catch (error) {}
        try { return entity.entindex(); } catch (error2) {}
        return -1;
    },

    function GetClassname(entity)
    {
        if (!this.IsUsableEntity(entity)) { return ""; }
        try { return entity.GetClassname(); } catch (error) {}
        return "";
    },

    function GetModelNameSafe(entity)
    {
        if (!this.IsUsableEntity(entity)) { return ""; }
        try { return entity.GetModelName(); } catch (error) {}
        return "";
    },

    function ReadIntProp(entity, propName, fallback)
    {
        if (!this.IsUsableEntity(entity)) { return fallback; }
        try { return NetProps.GetPropInt(entity, propName); } catch (error) {}
        return fallback;
    },

    function ReadFloatProp(entity, propName, fallback)
    {
        if (!this.IsUsableEntity(entity)) { return fallback; }
        try { return NetProps.GetPropFloat(entity, propName); } catch (error) {}
        return fallback;
    },

    function SetFloatProp(entity, propName, value)
    {
        if (!this.IsUsableEntity(entity)) { return false; }
        try
        {
            NetProps.SetPropFloat(entity, propName, value);
            return true;
        }
        catch (error) {}
        return false;
    },

    function ReadEntityPropSafe(entity, propName)
    {
        if (!this.IsUsableEntity(entity)) { return null; }
        try { return NetProps.GetPropEntity(entity, propName); } catch (error) {}
        return null;
    },

    function HasPropSafe(entity, propName)
    {
        if (!this.IsUsableEntity(entity)) { return false; }
        try { return NetProps.HasProp(entity, propName); }
        catch (error) {}
        return false;
    },

    function GetHealthSafe(entity)
    {
        if (!this.IsUsableEntity(entity)) { return 0; }
        try { return entity.GetHealth(); } catch (error) {}
        return this.ReadIntProp(entity, "m_iHealth", 0);
    },

    function SetHealthSafe(entity, value)
    {
        if (!this.IsUsableEntity(entity)) { return false; }
        local intValue = value.tointeger();
        if (intValue < 1) { intValue = 1; }
        try { entity.SetHealth(intValue); return true; } catch (error) {}
        try { NetProps.SetPropInt(entity, "m_iHealth", intValue); return true; } catch (error2) {}
        return false;
    },

    function GetOriginSafe(entity)
    {
        if (!this.IsUsableEntity(entity)) { return null; }
        try { return entity.GetOrigin(); } catch (error) {}
        return null;
    },

    function GetEntityFromIndex(index)
    {
        if (index == null) { return null; }
        try { return EntIndexToHScript(index.tointeger()); } catch (error) {}
        return null;
    },

    function IsPlayerDead(player)
    {
        if (!this.IsUsableEntity(player)) { return true; }
        try { if (player.IsDead()) { return true; } } catch (error) {}
        return this.GetHealthSafe(player) <= 0;
    },

    function IsSurvivorPlayer(player)
    {
        return this.IsUsableEntity(player) && this.GetClassname(player) == "player" && this.ReadIntProp(player, "m_iTeamNum", 0) == 2;
    },

    function IsHumanPlayer(player)
    {
        if (!this.IsSurvivorPlayer(player)) { return false; }
        try { if (player.IsFakeClient()) { return false; } } catch (error) {}
        return true;
    },

    function IsEligibleSurvivor(player)
    {
        return this.IsSurvivorPlayer(player) && !this.IsPlayerDead(player) && this.ReadIntProp(player, "m_isIncapacitated", 0) == 0;
    },

    function IsOnGround(player)
    {
        local flags = this.ReadIntProp(player, "m_fFlags", 0);
        return (flags & 1) != 0;
    },

    function MeasureGroundClearance(player)
    {
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return 0.0; }
        local distance = 128.0;
        local trace =
        {
            start = origin + Vector(0.0, 0.0, 8.0),
            end = origin - Vector(0.0, 0.0, distance),
            ignore = player,
        };
        try
        {
            TraceLine(trace);
        }
        catch (error)
        {
            if (!this.TraceTableFailureLogged)
            {
                this.TraceTableFailureLogged = true;
                this.Log("BLOCKER trace_table_call_failed error=" + error);
            }
            return 0.0;
        }
        if ("startsolid" in trace && trace.startsolid) { return 0.0; }
        if (!("hit" in trace) || !trace.hit) { return distance; }
        if ("fraction" in trace) { return trace.fraction * distance; }
        return 0.0;
    },

    function IsOnLadder(player)
    {
        local moveType = this.ReadIntProp(player, "movetype", 0);
        return moveType == 9;
    },

    function GetActiveWeapon(player)
    {
        if (!this.IsUsableEntity(player)) { return null; }
        local weapon = null;
        try { weapon = player.GetActiveWeapon(); } catch (error) { weapon = null; }
        if (this.IsUsableEntity(weapon)) { return weapon; }
        try { weapon = NetProps.GetPropEntity(player, "m_hActiveWeapon"); } catch (error2) { weapon = null; }
        if (this.IsUsableEntity(weapon)) { return weapon; }
        return null;
    },

    function IsMeleeWeapon(weapon)
    {
        return this.GetClassname(weapon) == "weapon_melee";
    },

    function IsMeleeDamageEvent(attacker, params)
    {
        if (!this.IsEligibleSurvivor(attacker)) { return false; }
        local weapon = this.GetActiveWeapon(attacker);
        if (!this.IsMeleeWeapon(weapon)) { return false; }
        if (params != null && typeof params == "table" && "weapon" in params)
        {
            local w = params.weapon.tostring();
            if (w != "" && w.find("melee") == null && w != "weapon_melee") { return false; }
        }
        return true;
    },

    function GetDamageAmountFromParams(params)
    {
        if (params == null || typeof params != "table") { return 0.0; }
        if ("dmg_health" in params) { return params.dmg_health.tofloat(); }
        if ("damage" in params) { return params.damage.tofloat(); }
        if ("amount" in params) { return params.amount.tofloat(); }
        return 0.0;
    },

    function GetEyePosition(player)
    {
        try { return player.EyePosition(); } catch (error) {}
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return null; }
        return origin + Vector(0.0, 0.0, 64.0);
    },

    function GetViewForward(player)
    {
        try { return player.EyeAngles().Forward(); } catch (error) {}
        return null;
    },

    function VectorLength(vec)
    {
        if (vec == null) { return 0.0; }
        return sqrt((vec.x * vec.x) + (vec.y * vec.y) + (vec.z * vec.z));
    },

    function NormalizeVector(vec)
    {
        local len = this.VectorLength(vec);
        if (len < 0.01) { return null; }
        return Vector(vec.x / len, vec.y / len, vec.z / len);
    },

    function DotProduct(a, b)
    {
        if (a == null || b == null) { return 0.0; }
        return (a.x * b.x) + (a.y * b.y) + (a.z * b.z);
    },

    function DistancePointToSegment(point, a, b)
    {
        local ab = b - a;
        local ap = point - a;
        local abLenSq = this.DotProduct(ab, ab);
        if (abLenSq <= 0.01) { return this.VectorLength(point - a); }
        local t = this.DotProduct(ap, ab) / abLenSq;
        if (t < 0.0) { t = 0.0; }
        if (t > 1.0) { t = 1.0; }
        local closest = Vector(a.x + (ab.x * t), a.y + (ab.y * t), a.z + (ab.z * t));
        return this.VectorLength(point - closest);
    },

    function ClampDashDirection(dir)
    {
        if (dir == null) { return null; }
        local z = dir.z;
        if (z > this.Settings.dash_vertical_component_limit) { z = this.Settings.dash_vertical_component_limit; }
        if (z < (0.0 - this.Settings.dash_vertical_component_limit)) { z = 0.0 - this.Settings.dash_vertical_component_limit; }
        return this.NormalizeVector(Vector(dir.x, dir.y, z));
    },

    function ReadButtons(player)
    {
        try { return NetProps.GetPropInt(player, "m_nButtons"); } catch (error) {}
        this.Log("BLOCKER button_read_failed prop=m_nButtons");
        return 0;
    },

    function GetTargetCenter(entity)
    {
        local origin = this.GetOriginSafe(entity);
        if (origin == null) { return null; }
        if (this.GetClassname(entity) == "infected") { return origin + Vector(0.0, 0.0, 38.0); }
        return origin + Vector(0.0, 0.0, 45.0);
    },

    function IsCommonTarget(entity)
    {
        return this.GetClassname(entity) == "infected" && this.GetHealthSafe(entity) > 0;
    },

    function GetSpecialType(entity)
    {
        if (this.GetClassname(entity) != "player" || this.ReadIntProp(entity, "m_iTeamNum", 0) != 3) { return ""; }
        local zc = this.ReadIntProp(entity, "m_zombieClass", -1);
        if (zc == 1) { return "smoker"; }
        if (zc == 2) { return "boomer"; }
        if (zc == 3) { return "hunter"; }
        if (zc == 4) { return "spitter"; }
        if (zc == 5) { return "jockey"; }
        if (zc == 6) { return "charger"; }
        if (zc == 8) { return "tank"; }
        return "";
    },

    function IsSmokerPlayer(entity)
    {
        return this.IsUsableEntity(entity) && this.GetSpecialType(entity) == "smoker" && this.GetHealthSafe(entity) > 0;
    },

    function GetSpecialInfectedType(entity)
    {
        if (this.GetClassname(entity) == "witch") { return "witch"; }
        return this.GetSpecialType(entity);
    },

    function IsQualifiedSpecialInfected(entity)
    {
        if (!this.IsUsableEntity(entity)) { return false; }
        local t = this.GetSpecialInfectedType(entity);
        return t == "smoker" || t == "boomer" || t == "hunter" || t == "spitter" || t == "jockey" || t == "charger" || t == "tank" || t == "witch";
    },

    function IsWitchTarget(entity)
    {
        return this.GetClassname(entity) == "witch" && this.GetHealthSafe(entity) > 0;
    },

    function GetTargetType(entity)
    {
        if (this.IsCommonTarget(entity)) { return "common"; }
        if (this.IsWitchTarget(entity)) { return "witch"; }
        return this.GetSpecialType(entity);
    },

    function GetDashAreaTargetType(entity)
    {
        if (!this.IsUsableEntity(entity) || this.GetHealthSafe(entity) <= 0) { return "invalid"; }
        if (this.IsCommonTarget(entity)) { return "common"; }
        if (this.IsWitchTarget(entity)) { return "witch"; }
        local t = this.GetSpecialType(entity);
        if (t == "smoker" || t == "boomer" || t == "hunter" || t == "spitter" || t == "jockey" || t == "charger" || t == "tank") { return t; }
        return "invalid";
    },

    function IsSpecialPlayerTarget(entity)
    {
        local t = this.GetDashAreaTargetType(entity);
        return t == "smoker" || t == "boomer" || t == "hunter" || t == "spitter" || t == "jockey" || t == "charger";
    },

    function IsTankTarget(entity)
    {
        return this.GetDashAreaTargetType(entity) == "tank";
    },

    function IsQualifiedSkillFxTarget(entity)
    {
        local t = this.GetDashAreaTargetType(entity);
        return t == "smoker" || t == "boomer" || t == "hunter" || t == "spitter" || t == "jockey" || t == "charger" || t == "tank" || t == "witch";
    },

    function IsAllowedDamageTarget(entity)
    {
        if (!this.IsUsableEntity(entity) || this.GetHealthSafe(entity) <= 0) { return false; }
        local t = this.GetTargetType(entity);
        return t == "common" || t == "smoker" || t == "boomer" || t == "hunter" || t == "spitter" || t == "jockey" || t == "charger" || t == "witch" || t == "tank";
    },

    function IsSpecialHealTargetType(t)
    {
        return t == "smoker" || t == "boomer" || t == "hunter" || t == "spitter" || t == "jockey" || t == "charger" || t == "witch" || t == "tank";
    },

    function GRTraceVisible(startPos, endPos, ignoreEntity)
    {
        local trace =
        {
            start = startPos,
            end = endPos,
            ignore = ignoreEntity,
        };
        try
        {
            TraceLine(trace);
        }
        catch (error)
        {
            if (!this.TraceTableFailureLogged)
            {
                this.TraceTableFailureLogged = true;
                this.Log("BLOCKER trace_table_call_failed error=" + error);
            }
            return false;
        }
        if ("startsolid" in trace && trace.startsolid) { return false; }
        if (!("hit" in trace)) { return true; }
        if (!trace.hit) { return true; }
        if ("fraction" in trace && trace.fraction >= 0.97) { return true; }
        if ("enthit" in trace)
        {
            local hitIndex = this.GetEntityIndexSafe(trace.enthit);
            local ignoreIndex = this.GetEntityIndexSafe(ignoreEntity);
            if (hitIndex >= 0 && hitIndex == ignoreIndex) { return true; }
        }
        return false;
    },

    function GRTraceBlockedByStaticWorld(startPos, endPos, ignoreEntity, targetEntity)
    {
        local trace =
        {
            start = startPos,
            end = endPos,
            ignore = ignoreEntity,
        };
        try
        {
            TraceLine(trace);
        }
        catch (error)
        {
            if (!this.TraceTableFailureLogged)
            {
                this.TraceTableFailureLogged = true;
                this.Log("BLOCKER trace_table_call_failed error=" + error);
            }
            return true;
        }
        if ("startsolid" in trace && trace.startsolid) { return true; }
        if (!("hit" in trace) || !trace.hit) { return false; }
        if ("fraction" in trace && trace.fraction >= 0.97) { return false; }
        if ("enthit" in trace)
        {
            local hitEntity = trace.enthit;
            local hitIndex = this.GetEntityIndexSafe(hitEntity);
            local targetIndex = this.GetEntityIndexSafe(targetEntity);
            local ignoreIndex = this.GetEntityIndexSafe(ignoreEntity);
            if (hitIndex >= 0 && (hitIndex == targetIndex || hitIndex == ignoreIndex)) { return false; }
            local hitType = this.GetDashAreaTargetType(hitEntity);
            if (hitType != "invalid") { return false; }
        }
        return true;
    },

    function GRTraceBlockedByWorld(startPos, endPos, ignoreEntity, state)
    {
        local trace =
        {
            start = startPos,
            end = endPos,
            ignore = ignoreEntity,
        };
        try
        {
            TraceLine(trace);
        }
        catch (error)
        {
            if (!this.TraceTableFailureLogged)
            {
                this.TraceTableFailureLogged = true;
                this.Log("BLOCKER trace_table_call_failed error=" + error);
            }
            return true;
        }
        if ("startsolid" in trace && trace.startsolid) { return true; }
        if (!("hit" in trace) || !trace.hit) { return false; }
        if ("fraction" in trace && trace.fraction >= 0.97) { return false; }
        if (state != null && "fraction" in trace) { state.last_world_trace_fraction = trace.fraction; }
        if (state != null)
        {
            if ("plane_normal" in trace) { state.last_world_trace_normal = trace.plane_normal; }
            else if ("normal" in trace) { state.last_world_trace_normal = trace.normal; }
            else { state.last_world_trace_normal = null; }
        }
        if ("enthit" in trace)
        {
            local hitEntity = trace.enthit;
            local hitIndex = this.GetEntityIndexSafe(hitEntity);
            local ignoreIndex = this.GetEntityIndexSafe(ignoreEntity);
            if (hitIndex >= 0 && hitIndex == ignoreIndex) { return false; }
            if (this.IsAllowedDamageTarget(hitEntity))
            {
                this.RecordDashPassthrough(state, hitEntity);
                return false;
            }
        }
        return true;
    },

    function RecordDashPassthrough(state, entity)
    {
        if (state == null || state.action_nonce <= 0) { return; }
        local targetType = this.GetTargetType(entity);
        if (targetType == "tank" || targetType == "witch") { return; }
        state.dash_common_passthrough_count += 1;
        if (state.dash_common_passthrough_logged_nonce == state.action_nonce) { return; }
        state.dash_common_passthrough_logged_nonce = state.action_nonce;
        this.Log("dash_common_passthrough nonce=" + state.action_nonce.tostring() + " target=" + this.GetEntityIndexSafe(entity).tostring() + " type=" + targetType);
    },

    function TryInfectedPhysicsPassthrough(player, state, origin, next)
    {
        if (!this.Settings.dash_infected_passthrough_enabled || state == null || state.action_nonce <= 0) { return; }
        if (state.dash_common_passthrough_count <= 0) { return; }
        if (origin == null || next == null) { return; }
        if (this.GRTraceBlockedByWorld(origin + Vector(0, 0, 32), next + Vector(0, 0, 32), player, null)) { return; }
        local before = this.GetOriginSafe(player);
        if (before == null) { return; }
        try { player.SetOrigin(next); } catch (error) { return; }
        local after = this.GetOriginSafe(player);
        if (after == null) { return; }
        local corrected = this.VectorLength(after - before);
        if (state.dash_passthrough_correction_logged_nonce != state.action_nonce)
        {
            state.dash_passthrough_correction_logged_nonce = state.action_nonce;
            this.Log("infected_physics_passthrough nonce=" + state.action_nonce.tostring() + " corrected_distance=" + corrected.tostring());
        }
    },

    function EnsurePlayerStateSchema(state, player)
    {
        if (state == null || typeof state != "table") { return state; }
        local repaired = [];
        if (!("charge_ready_feedback_armed" in state)) { state.charge_ready_feedback_armed <- false; repaired.append("charge_ready_feedback_armed"); }
        if (!("charge_ready_feedback_last_at" in state)) { state.charge_ready_feedback_last_at <- 0.0; repaired.append("charge_ready_feedback_last_at"); }
        if (!("fall98_active" in state)) { state.fall98_active <- false; repaired.append("fall98_active"); }
        if (!("fall98_until" in state)) { state.fall98_until <- 0.0; repaired.append("fall98_until"); }
        if (!("fall_guard_until" in state)) { state.fall_guard_until <- 0.0; repaired.append("fall_guard_until"); }
        if (!("fall98_skill_nonce" in state)) { state.fall98_skill_nonce <- 0; repaired.append("fall98_skill_nonce"); }
        if (!("fall98_skill_name" in state)) { state.fall98_skill_name <- ""; repaired.append("fall98_skill_name"); }
        if (!("third_slash_finisher_nonce" in state)) { state.third_slash_finisher_nonce <- 0; repaired.append("third_slash_finisher_nonce"); }
        if (!("fall98_expired_logged" in state)) { state.fall98_expired_logged <- true; repaired.append("fall98_expired_logged"); }
        if (!("fall98_residual_reapply_active" in state)) { state.fall98_residual_reapply_active <- false; repaired.append("fall98_residual_reapply_active"); }
        if (!("skill_adrenaline_active" in state)) { state.skill_adrenaline_active <- false; repaired.append("skill_adrenaline_active"); }
        if (!("skill_adrenaline_until" in state)) { state.skill_adrenaline_until <- 0.0; repaired.append("skill_adrenaline_until"); }
        if (!("skill_adrenaline_next_refresh" in state)) { state.skill_adrenaline_next_refresh <- 0.0; repaired.append("skill_adrenaline_next_refresh"); }
        if (!("skill_adrenaline_skill" in state)) { state.skill_adrenaline_skill <- ""; repaired.append("skill_adrenaline_skill"); }
        if (!("skill_adrenaline_expired_logged" in state)) { state.skill_adrenaline_expired_logged <- true; repaired.append("skill_adrenaline_expired_logged"); }
        if (!("air_shove_hit_targets" in state)) { state.air_shove_hit_targets <- {}; repaired.append("air_shove_hit_targets"); }
        if (!("air_shove_nonce" in state)) { state.air_shove_nonce <- 0; repaired.append("air_shove_nonce"); }
        if (!("dash_cost_applied" in state)) { state.dash_cost_applied <- false; repaired.append("dash_cost_applied"); }
        if (!("dash_cost_amount_applied" in state)) { state.dash_cost_amount_applied <- 0.0; repaired.append("dash_cost_amount_applied"); }
        if (!("dash_cost_health_before" in state)) { state.dash_cost_health_before <- 0; repaired.append("dash_cost_health_before"); }
        if (!("dash_cost_buffer_before" in state)) { state.dash_cost_buffer_before <- 0.0; repaired.append("dash_cost_buffer_before"); }
        if (!("dash_cost_buffer_after" in state)) { state.dash_cost_buffer_after <- 0.0; repaired.append("dash_cost_buffer_after"); }
        if (!("dash_cost_temp_spent" in state)) { state.dash_cost_temp_spent <- 0.0; repaired.append("dash_cost_temp_spent"); }
        if (!("dash_cost_hp_spent" in state)) { state.dash_cost_hp_spent <- 0; repaired.append("dash_cost_hp_spent"); }
        if (!("dash_cost_source" in state)) { state.dash_cost_source <- ""; repaired.append("dash_cost_source"); }
        if (!("pending_cost_nonce" in state)) { state.pending_cost_nonce <- 0; repaired.append("pending_cost_nonce"); }
        if (!("active_dash_nonce" in state)) { state.active_dash_nonce <- 0; repaired.append("active_dash_nonce"); }
        if (!("skill_charge_consumed_nonce" in state)) { state.skill_charge_consumed_nonce <- 0; repaired.append("skill_charge_consumed_nonce"); }
        if (!("attack_hit_explosion_sound_fired" in state)) { state.attack_hit_explosion_sound_fired <- false; repaired.append("attack_hit_explosion_sound_fired"); }
        if (!("attack_hit_explosion_sound_nonce" in state)) { state.attack_hit_explosion_sound_nonce <- 0; repaired.append("attack_hit_explosion_sound_nonce"); }
        if (!("right_tank_push_attempted" in state)) { state.right_tank_push_attempted <- false; repaired.append("right_tank_push_attempted"); }
        if (!("right_tank_push_applied" in state)) { state.right_tank_push_applied <- false; repaired.append("right_tank_push_applied"); }
        if (!("right_tank_surcharge_spent" in state)) { state.right_tank_surcharge_spent <- false; repaired.append("right_tank_surcharge_spent"); }
        if (!("right_tank_target_entindex" in state)) { state.right_tank_target_entindex <- -1; repaired.append("right_tank_target_entindex"); }
        if (!("tank_control_suppressed_nonce" in state)) { state.tank_control_suppressed_nonce <- 0; repaired.append("tank_control_suppressed_nonce"); }
        if (!("attack_boomer_tank_control_suppressed_nonce" in state)) { state.attack_boomer_tank_control_suppressed_nonce <- 0; repaired.append("attack_boomer_tank_control_suppressed_nonce"); }
        if (!("boomer_blast_triggered_nonce" in state)) { state.boomer_blast_triggered_nonce <- 0; repaired.append("boomer_blast_triggered_nonce"); }
        if (!("boomer_blast_pending_nonce" in state)) { state.boomer_blast_pending_nonce <- 0; repaired.append("boomer_blast_pending_nonce"); }
        if (!("boomer_blast_center" in state)) { state.boomer_blast_center <- null; repaired.append("boomer_blast_center"); }
        if (!("boomer_blast_primary_target" in state)) { state.boomer_blast_primary_target <- -1; repaired.append("boomer_blast_primary_target"); }
        if (!("boomer_blast_affected_targets" in state)) { state.boomer_blast_affected_targets <- {}; repaired.append("boomer_blast_affected_targets"); }
        if (!("boomer_blast_temp_entity_names" in state)) { state.boomer_blast_temp_entity_names <- {}; repaired.append("boomer_blast_temp_entity_names"); }
        if (!("skill_busy" in state)) { state.skill_busy <- false; repaired.append("skill_busy"); }
        if (!("last_lifecycle_recovery_time" in state)) { state.last_lifecycle_recovery_time <- 0.0; repaired.append("last_lifecycle_recovery_time"); }
        if (!("tank_melee_combo" in state)) { state.tank_melee_combo <- {}; repaired.append("tank_melee_combo"); }
        if (!("attack_common_kill_targets" in state)) { state.attack_common_kill_targets <- {}; repaired.append("attack_common_kill_targets"); }
        if (!("natural_push_targets" in state)) { state.natural_push_targets <- {}; repaired.append("natural_push_targets"); }
        if (!("normal_start_control_targets" in state)) { state.normal_start_control_targets <- {}; repaired.append("normal_start_control_targets"); }
        if (!("normal_start_control_pulse_nonce" in state)) { state.normal_start_control_pulse_nonce <- 0; repaired.append("normal_start_control_pulse_nonce"); }
        if (!("right_line_sweep_targets" in state)) { state.right_line_sweep_targets <- {}; repaired.append("right_line_sweep_targets"); }
        if (!("right_line_sweep_logged_nonce" in state)) { state.right_line_sweep_logged_nonce <- 0; repaired.append("right_line_sweep_logged_nonce"); }
        if (!("right_dash_path_points" in state)) { state.right_dash_path_points <- []; repaired.append("right_dash_path_points"); }
        if (!("right_dash_path_distance" in state)) { state.right_dash_path_distance <- 0.0; repaired.append("right_dash_path_distance"); }
        if (!("right_dash_previous_budget_origin" in state)) { state.right_dash_previous_budget_origin <- null; repaired.append("right_dash_previous_budget_origin"); }
        if (!("right_dash_cap_snapshot" in state)) { state.right_dash_cap_snapshot <- 0.0; repaired.append("right_dash_cap_snapshot"); }
        if (!("right_dash_speed_snapshot" in state)) { state.right_dash_speed_snapshot <- 0.0; repaired.append("right_dash_speed_snapshot"); }
        if (!("right_dash_hard_deadline" in state)) { state.right_dash_hard_deadline <- 0.0; repaired.append("right_dash_hard_deadline"); }
        if (!("right_terminal_guard_active" in state)) { state.right_terminal_guard_active <- false; repaired.append("right_terminal_guard_active"); }
        if (!("right_terminal_guard_until" in state)) { state.right_terminal_guard_until <- 0.0; repaired.append("right_terminal_guard_until"); }
        if (!("right_terminal_guard_direction" in state)) { state.right_terminal_guard_direction <- null; repaired.append("right_terminal_guard_direction"); }
        if (!("right_terminal_guard_nonce" in state)) { state.right_terminal_guard_nonce <- 0; repaired.append("right_terminal_guard_nonce"); }
        if (!("ground_skill_raw_prev_down" in state)) { state.ground_skill_raw_prev_down <- false; repaired.append("ground_skill_raw_prev_down"); }
        if (!("ground_skill_raw_armed" in state)) { state.ground_skill_raw_armed <- true; repaired.append("ground_skill_raw_armed"); }
        if (!("right_target_previous_origins" in state)) { state.right_target_previous_origins <- {}; repaired.append("right_target_previous_origins"); }
        if (!("right_final_path_catch_nonce" in state)) { state.right_final_path_catch_nonce <- 0; repaired.append("right_final_path_catch_nonce"); }
        if (!("tutorial_range_push_targets" in state)) { state.tutorial_range_push_targets <- {}; repaired.append("tutorial_range_push_targets"); }
        if (!("tutorial_range_push_last_scan_time" in state)) { state.tutorial_range_push_last_scan_time <- 0.0; repaired.append("tutorial_range_push_last_scan_time"); }
        if (!("primary_spark_candidate" in state)) { state.primary_spark_candidate <- null; repaired.append("primary_spark_candidate"); }
        if (!("primary_spark_played_nonce" in state)) { state.primary_spark_played_nonce <- 0; repaired.append("primary_spark_played_nonce"); }
        if (!("left_dash_teammate_contacts" in state)) { state.left_dash_teammate_contacts <- {}; repaired.append("left_dash_teammate_contacts"); }
        if (!("right_dash_latched" in state)) { state.right_dash_latched <- false; repaired.append("right_dash_latched"); }
        if (!("right_dash_nonce" in state)) { state.right_dash_nonce <- 0; repaired.append("right_dash_nonce"); }
        if (!("right_dash_until" in state)) { state.right_dash_until <- 0.0; repaired.append("right_dash_until"); }
        if (!("right_dash_last_trigger_time" in state)) { state.right_dash_last_trigger_time <- 0.0; repaired.append("right_dash_last_trigger_time"); }
        if (!("right_dash_velocity_logged_nonce" in state)) { state.right_dash_velocity_logged_nonce <- 0; repaired.append("right_dash_velocity_logged_nonce"); }
        if (!("dash_duration_snapshot" in state)) { state.dash_duration_snapshot <- 0.0; repaired.append("dash_duration_snapshot"); }
        if (!("dash_max_distance_snapshot" in state)) { state.dash_max_distance_snapshot <- 0.0; repaired.append("dash_max_distance_snapshot"); }
        if (!("ground_dash_pending" in state)) { state.ground_dash_pending <- false; repaired.append("ground_dash_pending"); }
        if (!("ground_dash_nonce" in state)) { state.ground_dash_nonce <- 0; repaired.append("ground_dash_nonce"); }
        if (!("ground_dash_commit_at" in state)) { state.ground_dash_commit_at <- 0.0; repaired.append("ground_dash_commit_at"); }
        if (!("ground_dash_direction" in state)) { state.ground_dash_direction <- Vector(0.0, 0.0, 0.0); repaired.append("ground_dash_direction"); }
        if (!("ground_dash_speed" in state)) { state.ground_dash_speed <- 0.0; repaired.append("ground_dash_speed"); }
        if (!("ground_dash_start_origin" in state)) { state.ground_dash_start_origin <- null; repaired.append("ground_dash_start_origin"); }
        if (!("ground_dash_cost_committed" in state)) { state.ground_dash_cost_committed <- false; repaired.append("ground_dash_cost_committed"); }
        if (!("ground_dash_lift_applied" in state)) { state.ground_dash_lift_applied <- false; repaired.append("ground_dash_lift_applied"); }
        if (!("ground_dash_verify_origin" in state)) { state.ground_dash_verify_origin <- null; repaired.append("ground_dash_verify_origin"); }
        if (!("ground_dash_displacement_check_at" in state)) { state.ground_dash_displacement_check_at <- 0.0; repaired.append("ground_dash_displacement_check_at"); }
        if (!("ground_dash_reapply_count" in state)) { state.ground_dash_reapply_count <- 0; repaired.append("ground_dash_reapply_count"); }
        if (!("ground_dash_verify_phase" in state)) { state.ground_dash_verify_phase <- "none"; repaired.append("ground_dash_verify_phase"); }
        if (!("ground_dash_submode" in state)) { state.ground_dash_submode <- ""; repaired.append("ground_dash_submode"); }
        if (!("ground_dash_speed_snapshot" in state)) { state.ground_dash_speed_snapshot <- 0.0; repaired.append("ground_dash_speed_snapshot"); }
        if (!("ground_dash_direction_snapshot" in state)) { state.ground_dash_direction_snapshot <- Vector(0.0, 0.0, 0.0); repaired.append("ground_dash_direction_snapshot"); }
        if (!("ground_dash_max_distance_snapshot" in state)) { state.ground_dash_max_distance_snapshot <- 0.0; repaired.append("ground_dash_max_distance_snapshot"); }
        if (!("ground_airborne_launch_pending" in state)) { state.ground_airborne_launch_pending <- false; repaired.append("ground_airborne_launch_pending"); }
        if (!("ground_airborne_launch_started_at" in state)) { state.ground_airborne_launch_started_at <- 0.0; repaired.append("ground_airborne_launch_started_at"); }
        if (!("ground_airborne_launch_deadline" in state)) { state.ground_airborne_launch_deadline <- 0.0; repaired.append("ground_airborne_launch_deadline"); }
        if (!("ground_airborne_launch_direction" in state)) { state.ground_airborne_launch_direction <- Vector(0.0, 0.0, 0.0); repaired.append("ground_airborne_launch_direction"); }
        if (!("ground_airborne_launch_speed" in state)) { state.ground_airborne_launch_speed <- 0.0; repaired.append("ground_airborne_launch_speed"); }
        if (!("ground_airborne_launch_press_serial" in state)) { state.ground_airborne_launch_press_serial <- 0; repaired.append("ground_airborne_launch_press_serial"); }
        if (!("ground_vertical_detach_applied" in state)) { state.ground_vertical_detach_applied <- false; repaired.append("ground_vertical_detach_applied"); }
        if (!("ground_vertical_detach_actual_rise" in state)) { state.ground_vertical_detach_actual_rise <- 0.0; repaired.append("ground_vertical_detach_actual_rise"); }
        if (!("ground_vertical_detach_origin" in state)) { state.ground_vertical_detach_origin <- null; repaired.append("ground_vertical_detach_origin"); }
        if (!("ground_vertical_detach_trace_count" in state)) { state.ground_vertical_detach_trace_count <- 0; repaired.append("ground_vertical_detach_trace_count"); }
        if (!("ground_detach_base_z" in state)) { state.ground_detach_base_z <- 0.0; repaired.append("ground_detach_base_z"); }
        if (!("ground_detach_target_offset" in state)) { state.ground_detach_target_offset <- 0.0; repaired.append("ground_detach_target_offset"); }
        if (!("ground_detach_started_at" in state)) { state.ground_detach_started_at <- 0.0; repaired.append("ground_detach_started_at"); }
        if (!("ground_detach_airborne_seen" in state)) { state.ground_detach_airborne_seen <- false; repaired.append("ground_detach_airborne_seen"); }
        if (!("ground_detach_acquired_z" in state)) { state.ground_detach_acquired_z <- 0.0; repaired.append("ground_detach_acquired_z"); }
        if (!("ground_detach_next_step_at" in state)) { state.ground_detach_next_step_at <- 0.0; repaired.append("ground_detach_next_step_at"); }
        if (!("ground_flat_grounded_tick_count" in state)) { state.ground_flat_grounded_tick_count <- 0; repaired.append("ground_flat_grounded_tick_count"); }
        if (!("ground_airborne_coast_active" in state)) { state.ground_airborne_coast_active <- false; repaired.append("ground_airborne_coast_active"); }
        if (!("ground_airborne_coast_finishing" in state)) { state.ground_airborne_coast_finishing <- false; repaired.append("ground_airborne_coast_finishing"); }
        if (!("ground_airborne_coast_nonce" in state)) { state.ground_airborne_coast_nonce <- 0; repaired.append("ground_airborne_coast_nonce"); }
        if (!("ground_airborne_coast_direction" in state)) { state.ground_airborne_coast_direction <- Vector(0.0, 0.0, 0.0); repaired.append("ground_airborne_coast_direction"); }
        if (!("ground_airborne_coast_speed" in state)) { state.ground_airborne_coast_speed <- 0.0; repaired.append("ground_airborne_coast_speed"); }
        if (!("ground_airborne_coast_last_speed_log_at" in state)) { state.ground_airborne_coast_last_speed_log_at <- 0.0; repaired.append("ground_airborne_coast_last_speed_log_at"); }
        if (!("ground_airborne_coast_landing_armed" in state)) { state.ground_airborne_coast_landing_armed <- false; repaired.append("ground_airborne_coast_landing_armed"); }
        if (!("ground_airborne_coast_started_at" in state)) { state.ground_airborne_coast_started_at <- 0.0; repaired.append("ground_airborne_coast_started_at"); }
        if (!("ground_airborne_coast_airborne_observed_at" in state)) { state.ground_airborne_coast_airborne_observed_at <- 0.0; repaired.append("ground_airborne_coast_airborne_observed_at"); }
        if (!("ground_airborne_coast_suppress_release_serial" in state)) { state.ground_airborne_coast_suppress_release_serial <- 0; repaired.append("ground_airborne_coast_suppress_release_serial"); }
        if (!("ground_airborne_launch_hold_z" in state)) { state.ground_airborne_launch_hold_z <- 0.0; repaired.append("ground_airborne_launch_hold_z"); }
        if (!("ground_airborne_launch_right" in state)) { state.ground_airborne_launch_right <- Vector(0.0, 0.0, 0.0); repaired.append("ground_airborne_launch_right"); }
        if (!("ground_airborne_coast_phase" in state)) { state.ground_airborne_coast_phase <- "GROUND_END"; repaired.append("ground_airborne_coast_phase"); }
        if (!("ground_airborne_coast_flat_hold_z" in state)) { state.ground_airborne_coast_flat_hold_z <- 0.0; repaired.append("ground_airborne_coast_flat_hold_z"); }
        if (!("ground_airborne_coast_flat_started_at" in state)) { state.ground_airborne_coast_flat_started_at <- 0.0; repaired.append("ground_airborne_coast_flat_started_at"); }
        if (!("ground_airborne_coast_launch_forward" in state)) { state.ground_airborne_coast_launch_forward <- Vector(0.0, 0.0, 0.0); repaired.append("ground_airborne_coast_launch_forward"); }
        if (!("ground_airborne_coast_launch_right" in state)) { state.ground_airborne_coast_launch_right <- Vector(0.0, 0.0, 0.0); repaired.append("ground_airborne_coast_launch_right"); }
        if (!("ground_airborne_coast_last_direction" in state)) { state.ground_airborne_coast_last_direction <- Vector(0.0, 0.0, 0.0); repaired.append("ground_airborne_coast_last_direction"); }
        if (!("ground_airborne_coast_last_steer_label" in state)) { state.ground_airborne_coast_last_steer_label <- ""; repaired.append("ground_airborne_coast_last_steer_label"); }
        if (!("ground_airborne_coast_last_input_mask" in state)) { state.ground_airborne_coast_last_input_mask <- 0; repaired.append("ground_airborne_coast_last_input_mask"); }
        if (!("ground_fall_contact_armed" in state)) { state.ground_fall_contact_armed <- false; repaired.append("ground_fall_contact_armed"); }
        if (!("ground_fall_started_at" in state)) { state.ground_fall_started_at <- 0.0; repaired.append("ground_fall_started_at"); }
        if (!("ground_fall_start_z" in state)) { state.ground_fall_start_z <- 0.0; repaired.append("ground_fall_start_z"); }
        if (!("ground_fall_descent_observed_at" in state)) { state.ground_fall_descent_observed_at <- 0.0; repaired.append("ground_fall_descent_observed_at"); }
        if (!("dash_submode" in state)) { state.dash_submode <- ""; repaired.append("dash_submode"); }
        if (!("dash_ground_speed_snapshot" in state)) { state.dash_ground_speed_snapshot <- 0.0; repaired.append("dash_ground_speed_snapshot"); }
        if (!("dash_ground_direction_snapshot" in state)) { state.dash_ground_direction_snapshot <- Vector(0.0, 0.0, 0.0); repaired.append("dash_ground_direction_snapshot"); }
        if (!("dash_ground_max_distance_snapshot" in state)) { state.dash_ground_max_distance_snapshot <- 0.0; repaired.append("dash_ground_max_distance_snapshot"); }
        if (!("dash_ground_drive_until" in state)) { state.dash_ground_drive_until <- 0.0; repaired.append("dash_ground_drive_until"); }
        if (!("right_heavy_verify" in state)) { state.right_heavy_verify <- {}; repaired.append("right_heavy_verify"); }
        if (!("right_heavy_safe_displacement_targets" in state)) { state.right_heavy_safe_displacement_targets <- {}; repaired.append("right_heavy_safe_displacement_targets"); }
        if (!("rock_melee_window_attack_id" in state)) { state.rock_melee_window_attack_id <- 0; repaired.append("rock_melee_window_attack_id"); }
        if (!("rock_melee_window_until" in state)) { state.rock_melee_window_until <- 0.0; repaired.append("rock_melee_window_until"); }
        if (!("rock_melee_next_scan_at" in state)) { state.rock_melee_next_scan_at <- 0.0; repaired.append("rock_melee_next_scan_at"); }
        if (!("rock_melee_scan_count" in state)) { state.rock_melee_scan_count <- 0; repaired.append("rock_melee_scan_count"); }
        if (!("rock_melee_processed" in state)) { state.rock_melee_processed <- {}; repaired.append("rock_melee_processed"); }
        if (!("rock_melee_active" in state)) { state.rock_melee_active <- false; repaired.append("rock_melee_active"); }
        if (!("rock_melee_complete_logged" in state)) { state.rock_melee_complete_logged <- false; repaired.append("rock_melee_complete_logged"); }
        if (!("rock_melee_previous_origins" in state)) { state.rock_melee_previous_origins <- {}; repaired.append("rock_melee_previous_origins"); }
        if (!("rock_melee_previous_velocities" in state)) { state.rock_melee_previous_velocities <- {}; repaired.append("rock_melee_previous_velocities"); }
        if (!("rock_melee_first_seen_at" in state)) { state.rock_melee_first_seen_at <- {}; repaired.append("rock_melee_first_seen_at"); }
        if (!("rock_melee_probe_logged" in state)) { state.rock_melee_probe_logged <- {}; repaired.append("rock_melee_probe_logged"); }
        if (!("rock_melee_enum_logged" in state)) { state.rock_melee_enum_logged <- {}; repaired.append("rock_melee_enum_logged"); }
        if (!("rock_melee_enum_seen_ids" in state)) { state.rock_melee_enum_seen_ids <- {}; repaired.append("rock_melee_enum_seen_ids"); }
        if (!("rock_melee_next_probe_at" in state)) { state.rock_melee_next_probe_at <- 0.0; repaired.append("rock_melee_next_probe_at"); }
        if (!("rock_melee_previous_swing_start" in state)) { state.rock_melee_previous_swing_start <- null; repaired.append("rock_melee_previous_swing_start"); }
        if (!("rock_melee_previous_swing_end" in state)) { state.rock_melee_previous_swing_end <- null; repaired.append("rock_melee_previous_swing_end"); }
        if (!("rock_melee_entities_seen" in state)) { state.rock_melee_entities_seen <- 0; repaired.append("rock_melee_entities_seen"); }
        if (!("rock_melee_candidate_count" in state)) { state.rock_melee_candidate_count <- 0; repaired.append("rock_melee_candidate_count"); }
        if (!("rock_melee_intersection_count" in state)) { state.rock_melee_intersection_count <- 0; repaired.append("rock_melee_intersection_count"); }
        if (!("rock_melee_destroyed_count" in state)) { state.rock_melee_destroyed_count <- 0; repaired.append("rock_melee_destroyed_count"); }
        if (!("rock_entity_destroyed_count" in state)) { state.rock_entity_destroyed_count <- 0; repaired.append("rock_entity_destroyed_count"); }
        if (!("rock_parry_success_count" in state)) { state.rock_parry_success_count <- 0; repaired.append("rock_parry_success_count"); }
        if (!("rock_parry_player_failure_count" in state)) { state.rock_parry_player_failure_count <- 0; repaired.append("rock_parry_player_failure_count"); }
        if (!("rock_melee_confirmed_contact_count" in state)) { state.rock_melee_confirmed_contact_count <- 0; repaired.append("rock_melee_confirmed_contact_count"); }
        if (!("rock_melee_remove_failures" in state)) { state.rock_melee_remove_failures <- 0; repaired.append("rock_melee_remove_failures"); }
        if (!("rock_melee_pending_verify" in state)) { state.rock_melee_pending_verify <- 0; repaired.append("rock_melee_pending_verify"); }
        if (!("previousAttack2Down" in state)) { state.previousAttack2Down <- false; repaired.append("previousAttack2Down"); }
        if (!("input_tick_serial" in state)) { state.input_tick_serial <- 0; repaired.append("input_tick_serial"); }
        if (!("skill_commit_tick" in state)) { state.skill_commit_tick <- -1; repaired.append("skill_commit_tick"); }
        if (!("pending_skill_activation_token" in state)) { state.pending_skill_activation_token <- ""; repaired.append("pending_skill_activation_token"); }
        if (!("last_committed_skill_activation_token" in state)) { state.last_committed_skill_activation_token <- ""; repaired.append("last_committed_skill_activation_token"); }
        if (!("last_started_skill_activation_token" in state)) { state.last_started_skill_activation_token <- ""; repaired.append("last_started_skill_activation_token"); }
        if (!("walk_activation_armed" in state)) { state.walk_activation_armed <- true; repaired.append("walk_activation_armed"); }
        if (!("walk_release_ticks" in state)) { state.walk_release_ticks <- 2; repaired.append("walk_release_ticks"); }
        if (!("walk_released_at" in state)) { state.walk_released_at <- 0.0; repaired.append("walk_released_at"); }
        if (!("attack_activation_armed" in state)) { state.attack_activation_armed <- true; repaired.append("attack_activation_armed"); }
        if (!("attack_activation_serial" in state)) { state.attack_activation_serial <- 0; repaired.append("attack_activation_serial"); }
        if (!("attack_release_ticks" in state)) { state.attack_release_ticks <- 2; repaired.append("attack_release_ticks"); }
        if (!("attack_released_at" in state)) { state.attack_released_at <- 0.0; repaired.append("attack_released_at"); }
        if (!("right_activation_armed" in state)) { state.right_activation_armed <- true; repaired.append("right_activation_armed"); }
        if (!("right_activation_serial" in state)) { state.right_activation_serial <- 0; repaired.append("right_activation_serial"); }
        if (!("right_release_ticks" in state)) { state.right_release_ticks <- 2; repaired.append("right_release_ticks"); }
        if (!("right_released_at" in state)) { state.right_released_at <- 0.0; repaired.append("right_released_at"); }
        if (!("melee_swing_armed" in state)) { state.melee_swing_armed <- true; repaired.append("melee_swing_armed"); }
        if (!("melee_swing_token_serial" in state)) { state.melee_swing_token_serial <- 0; repaired.append("melee_swing_token_serial"); }
        if (!("melee_swing_active_token" in state)) { state.melee_swing_active_token <- 0; repaired.append("melee_swing_active_token"); }
        if (!("melee_window_started_token" in state)) { state.melee_window_started_token <- 0; repaired.append("melee_window_started_token"); }
        if (!("melee_speed_applied_token" in state)) { state.melee_speed_applied_token <- 0; repaired.append("melee_speed_applied_token"); }
        if (!("right_line_rejection_logged" in state)) { state.right_line_rejection_logged <- {}; repaired.append("right_line_rejection_logged"); }
        if (!("common_blast_trigger_keys" in state)) { state.common_blast_trigger_keys <- {}; repaired.append("common_blast_trigger_keys"); }
        if (!("common_blast_damage_targets" in state)) { state.common_blast_damage_targets <- {}; repaired.append("common_blast_damage_targets"); }
        if (!("last_weapon_category" in state)) { state.last_weapon_category <- ""; repaired.append("last_weapon_category"); }
        if (!("last_weapon_entindex" in state)) { state.last_weapon_entindex <- -1; repaired.append("last_weapon_entindex"); }
        if (!("last_reset_reason" in state)) { state.last_reset_reason <- ""; repaired.append("last_reset_reason"); }
        if (!("last_eligibility_reason" in state)) { state.last_eligibility_reason <- ""; repaired.append("last_eligibility_reason"); }
        if (!("last_eligibility_log_time" in state)) { state.last_eligibility_log_time <- 0.0; repaired.append("last_eligibility_log_time"); }
        if (!("air_session_active" in state)) { state.air_session_active <- false; repaired.append("air_session_active"); }
        if (!("landed_event_consumed" in state)) { state.landed_event_consumed <- true; repaired.append("landed_event_consumed"); }
        if (!("state_schema_ready_logged" in state)) { state.state_schema_ready_logged <- false; repaired.append("state_schema_ready_logged"); }
        if (!("state_schema_repaired_logged" in state)) { state.state_schema_repaired_logged <- false; repaired.append("state_schema_repaired_logged"); }
        if (repaired.len() > 0 && !state.state_schema_repaired_logged)
        {
            state.state_schema_repaired_logged = true;
            local repairedText = "";
            foreach (fieldName in repaired)
            {
                if (repairedText != "") { repairedText += ","; }
                repairedText += fieldName;
            }
            this.Log("[XNP GR STATE] schema_repaired ent=" + this.GetEntityIndexSafe(player).tostring() + " fields=" + repairedText);
        }
        if (!state.state_schema_ready_logged)
        {
            state.state_schema_ready_logged = true;
            this.Log("[XNP GR STATE] schema_ready ent=" + this.GetEntityIndexSafe(player).tostring());
        }
        return state;
    },


    function GetPlayerState(player)
    {
        local index = this.GetEntityIndexSafe(player);
        if (index < 0 || !this.IsSurvivorPlayer(player)) { return null; }
        if (!(index in this.PlayerState))
        {
            this.PlayerState[index] <- {
                state_name = this.STATE_GROUND_IDLE,
                state_start_time = 0.0,
                was_on_ground = true,
                is_on_ground = true,
                is_authoritatively_grounded = true,
                airborne_candidate_since = 0.0,
                airborne_confirmed_at = 0.0,
                airborne_consecutive_ticks = 0,
                last_confirmed_ground_time = 0.0,
                last_confirmed_ground_origin = null,
                last_ground_trace_distance = 0.0,
                ground_press_blocked_until_release = false,
                ground_press_rejected_logged = false,
                pending_jump_skill_press = false,
                pending_jump_skill_press_at = 0.0,
                pending_jump_skill_press_serial = 0,
                pending_jump_skill_origin_z = 0.0,
                pending_jump_skill_upward_velocity = 0.0,
                skill_key_press_serial = 0,
                skill_key_press_time = 0.0,
                skill_key_press_was_airborne = false,
                air_session_id = 0,
                air_session_attack_count = 0,
                held_air_activation_consumed = false,
                held_air_activation_session_id = 0,
                held_air_activation_entered_at = 0.0,
                ground_activation_consumed = false,
                ground_activation_press_serial = 0,
                normal_button_down = false,
                normal_fresh_press = false,
                normal_fresh_release = false,
                normal_press_serial = 0,
                normal_consumed_press_serial = 0,
                dash_started_from_ground = false,
                air_action_spent = false,
                air_session_nonce = 0,
                previous_buttons = 0,
                current_buttons = 0,
                skill_key_down = false,
                skill_key_was_down = false,
                attack_key_down = false,
                attack_key_was_down = false,
                attack2_key_down = false,
                attack2_key_was_down = false,
                previousAttack2Down = false,
                duck_key_down = false,
                input_tick_serial = 0,
                skill_commit_tick = -1,
                pending_skill_activation_token = "",
                last_committed_skill_activation_token = "",
                last_started_skill_activation_token = "",
                walk_activation_armed = true,
                walk_release_ticks = 2,
                walk_released_at = 0.0,
                attack_activation_armed = true,
                attack_activation_serial = 0,
                attack_release_ticks = 2,
                attack_released_at = 0.0,
                right_activation_armed = true,
                right_activation_serial = 0,
                right_release_ticks = 2,
                right_released_at = 0.0,
                hold_loop_active = false,
                hold_cycle_id = 0,
                hold_charge_started_at = 0.0,
                hold_auto_dash_at = 0.0,
                hold_rearm_at = 0.0,
                dash_mode = "",
                dash_started_for_current_cycle = false,
                attack_input_consumed = false,
                dash_cost_applied = false,
                dash_cost_amount_applied = 0.0,
                dash_cost_health_before = 0,
                dash_cost_buffer_before = 0.0,
                dash_cost_buffer_after = 0.0,
                dash_cost_temp_spent = 0.0,
                dash_cost_hp_spent = 0,
                dash_cost_source = "",
                pending_cost_nonce = 0,
                active_dash_nonce = 0,
                skill_charge_consumed_nonce = 0,
                attack_hit_explosion_sound_fired = false,
                attack_hit_explosion_sound_nonce = 0,
                right_tank_push_attempted = false,
                right_tank_push_applied = false,
                right_tank_surcharge_spent = false,
                right_tank_target_entindex = -1,
                tank_control_suppressed_nonce = 0,
                attack_boomer_tank_control_suppressed_nonce = 0,
                skill_busy = false,
                last_lifecycle_recovery_time = 0.0,
                dash_aborted = false,
                skill_cooldown_until = 0.0,
                skill_cooldown_active = false,
                skill_cooldown_ready_logged = false,
                skill_cooldown_block_logged = false,
                cooldown_requires_skill_release = false,
                skill_key_released_after_cooldown = true,
                skill_cooldown_started_at = 0.0,
                skill_cooldown_duration_snapshot = 0.0,
                skill_hud_next_update_time = 0.0,
                skill_hud_last_text = "",
                skill_hud_flash_until = 0.0,
                skill_hud_temp_gain = 0,
                skill_hud_hidden = false,
                ground_dash_pending = false,
                ground_dash_nonce = 0,
                ground_dash_commit_at = 0.0,
                ground_dash_direction = Vector(0.0, 0.0, 0.0),
                ground_dash_speed = 0.0,
                ground_dash_start_origin = null,
                ground_dash_cost_committed = false,
                ground_dash_lift_applied = false,
                ground_dash_verify_origin = null,
                ground_dash_displacement_check_at = 0.0,
                ground_dash_reapply_count = 0,
                ground_dash_verify_phase = "none",
                ground_dash_submode = "",
                ground_dash_speed_snapshot = 0.0,
                ground_dash_direction_snapshot = Vector(0.0, 0.0, 0.0),
                ground_dash_max_distance_snapshot = 0.0,
                ground_airborne_launch_pending = false,
                ground_airborne_launch_started_at = 0.0,
                ground_airborne_launch_deadline = 0.0,
                ground_airborne_launch_direction = Vector(0.0, 0.0, 0.0),
                ground_airborne_launch_speed = 0.0,
                ground_airborne_launch_press_serial = 0,
                ground_vertical_detach_applied = false,
                ground_vertical_detach_actual_rise = 0.0,
                ground_vertical_detach_origin = null,
                ground_vertical_detach_trace_count = 0,
                ground_detach_base_z = 0.0,
                ground_detach_target_offset = 0.0,
                ground_detach_started_at = 0.0,
                ground_detach_airborne_seen = false,
                ground_detach_acquired_z = 0.0,
                ground_detach_next_step_at = 0.0,
                ground_flat_grounded_tick_count = 0,
                ground_airborne_coast_active = false,
                ground_airborne_coast_finishing = false,
                ground_airborne_coast_nonce = 0,
                ground_airborne_coast_direction = Vector(0.0, 0.0, 0.0),
                ground_airborne_coast_speed = 0.0,
                ground_airborne_coast_last_speed_log_at = 0.0,
                ground_airborne_coast_landing_armed = false,
                ground_airborne_coast_started_at = 0.0,
                ground_airborne_coast_airborne_observed_at = 0.0,
                ground_airborne_coast_suppress_release_serial = 0,
                ground_airborne_launch_hold_z = 0.0,
                ground_airborne_launch_right = Vector(0.0, 0.0, 0.0),
                ground_airborne_coast_phase = "GROUND_END",
                ground_airborne_coast_flat_hold_z = 0.0,
                ground_airborne_coast_flat_started_at = 0.0,
                ground_airborne_coast_launch_forward = Vector(0.0, 0.0, 0.0),
                ground_airborne_coast_launch_right = Vector(0.0, 0.0, 0.0),
                ground_airborne_coast_last_direction = Vector(0.0, 0.0, 0.0),
                ground_airborne_coast_last_steer_label = "",
                ground_airborne_coast_last_input_mask = 0,
                ground_fall_contact_armed = false,
                ground_fall_started_at = 0.0,
                ground_fall_start_z = 0.0,
                ground_fall_descent_observed_at = 0.0,
                dash_submode = "",
                dash_ground_speed_snapshot = 0.0,
                dash_ground_direction_snapshot = Vector(0.0, 0.0, 0.0),
                dash_ground_max_distance_snapshot = 0.0,
                dash_ground_drive_until = 0.0,
                skill_charges = 0,
                skill_charge_next_at = 0.0,
                skill_charge_last_change_at = 0.0,
                skill_charge_full_at = 0.0,
                skill_charge_hud_visible_until = 0.0,
                skill_charge_hud_last_text = "",
                skill_charge_hud_next_update_time = 0.0,
                skill_charge_hud_hidden = false,
                skill_charge_hud_last_seconds = -1,
                skill_charge_hud_last_visible = false,
                skill_charge_initialized = false,
                skill_charge_block_empty_logged = false,
                skill_charge_last_weapon_is_melee = false,
                skill_charge_timer_repair_logged = false,
                charge_reward_dedupe = {},
                tank_melee_combo = {},
                version_notice_shown = false,
                version_notice_until = 0.0,
                smoker_breakout_protection_until = 0.0,
                smoker_breakout_protection_logged_end = true,
                smoker_breakout_grab_dedupe = {},
                smoker_breakout_aftershock_active = false,
                smoker_breakout_aftershock_until = 0.0,
                smoker_breakout_aftershock_next_at = 0.0,
                smoker_breakout_aftershock_targets = {},
                smoker_breakout_aftershock_nonce = 0,
                tongue_escape_armed = false,
                tongue_escape_token = 0,
                tongue_escape_victim_userid = 0,
                tongue_escape_smoker_userid = 0,
                tongue_escape_smoker_entindex = -1,
                tongue_escape_grabbed_at = 0.0,
                tongue_escape_consumed = false,
                tongue_escape_last_skill_press_at = 0.0,
                tongue_escape_waiting_for_fresh_press = false,
                tongue_escape_duplicate_logged = false,
                tongue_escape_reject_reasons = {},
                suppress_skill_until_release_after_tongue_escape = false,
                action_nonce = 0,
                boomer_blast_triggered_nonce = 0,
                boomer_blast_pending_nonce = 0,
                boomer_blast_center = null,
                boomer_blast_primary_target = -1,
                boomer_blast_affected_targets = {},
                boomer_blast_temp_entity_names = {},
                action_self_damage_nonce = 0,
                action_heal_nonce = 0,
                action_hit_count = 0,
                action_special_count = 0,
                current_slash_index = 0,
                slash_qualified_this_dash = false,
                slash_qualified_target = -1,
                slash_qualified_type = "",
                skill_key_released_during_dash = false,
                target_hit_entindices = {},
                dash_previous_origin = null,
                dash_current_origin = null,
                dash_direction = null,
                dash_start_origin = null,
                dash_travelled_distance = 0.0,
                last_safe_dash_origin = null,
                last_safe_dash_time = 0.0,
                dash_start_time = 0.0,
                dash_duration_snapshot = 0.0,
                dash_max_distance_snapshot = 0.0,
                dash_trigger_source = "",
                dash_finish_done = false,
                dash_finish_requested = false,
                dash_finish_reason = "",
                post_dash_brake_nonce = 0,
                tank_overlap_checked_nonce = 0,
                tank_overlap_resolved_nonce = 0,
                tank_overlap_failed_nonce = 0,
                tank_stun_target = null,
                tank_stun_target_entindex = -1,
                tank_stun_until = 0.0,
                tank_stun_original_speed = 1.0,
                tank_stun_restore_logged = false,
                tank_recoil_nonce = 0,
                pending_tank_target = null,
                pending_tank_entindex = -1,
                pending_tank_nonce = 0,
                pending_tank_detected_at = 0.0,
                pending_tank_initial_distance = 0.0,
                pending_tank_contact_nonce = 0,
                pending_tank_candidate_log_nonce = 0,
                pending_tank_not_reached_nonce = 0,
                pending_tank_damage_context_nonce = 0,
                pending_tank_native_melee_hint = false,
                pending_tank_native_melee_entindex = -1,
                pending_tank_contact_method = "",
                pending_tank_contact_surface_gap = 99999.0,
                pending_tank_step_start = null,
                pending_tank_step_end = null,
                tank_melee_minor_stagger_until = 0.0,
                overlay_entity = null,
                overlay_targetname = "",
                next_text_time = 0.0,
                fast_last_primary = 0.0,
                fast_last_player = 0.0,
                fast_last_secondary = 0.0,
                fast_melee_apply_serial = 0,
                fast_melee_pending_serial = 0,
                fast_melee_applied_serial = 0,
                fast_melee_pending_until = 0.0,
                tank_knockback_nonce = 0,
                tank_knockback_failed_reasons = {},
                tank_impact_target = null,
                tank_impact_target_entindex = -1,
                tank_impact_nonce = 0,
                tank_impact_until = 0.0,
                tank_impact_direction = null,
                tank_impact_origin = null,
                tank_impact_verify_time = 0.0,
                tank_impact_verified = false,
                tank_impact_verify_retry_done = false,
                tank_impact_stun_attempted = false,
                tank_impact_failure_logged = false,
                tank_stun_token = 0,
                tank_stun_verify_time = 0.0,
                tank_stun_verified = false,
                tank_area_knockback_targets = {},
                tank_area_knockback_verify = {},
                attack_knockback_target_cooldown = {},
                tank_knockback_velocity_grace_until = 0.0,
                tank_knockback_grace_nonce = 0,
                fall_protection_active = false,
                fall_protection_until = 0.0,
                fall_protection_air_until = 0.0,
                fall_protection_ground_contact_time = 0.0,
                fall_protection_ground_until = 0.0,
                fall_protection_pending_finish = false,
                fall_protection_source = "",
                fall_protection_session = 0,
                fall_protection_armed_logged = false,
                fall_protection_consumed_logged = false,
                fall_protection_block_logged = false,
                fall_protection_failure_logged = false,
                fall_velocity_clamp_count = 0,
                fall_guard_active = false,
                fall_guard_session = 0,
                fall_guard_until = 0.0,
                fall_guard_ground_until = 0.0,
                fall_guard_landed = false,
                fall_guard_prelanding_reset_done = false,
                fall_guard_cushion_used = false,
                fall_guard_hook_seen = false,
                fall_guard_last_damage_type = -1,
                fall_guard_last_damage_amount = 0.0,
                fall_guard_health_before = 0,
                fall_guard_health_after = 0,
                fall_guard_runtime_rescue_pending = false,
                fall_guard_runtime_rescue_until = 0.0,
                fall_guard_runtime_rescue_session = 0,
                fall_guard_runtime_rescue_old_health = 0,
                fall_guard_runtime_rescue_raw_damage = 0.0,
                fall_guard_runtime_rescue_scaled_damage = 0,
                fall_guard_runtime_rescue_final_health = 0,
                fall_guard_runtime_rescue_pre_health = 0,
                fall98_active = false,
                fall98_until = 0.0,
                fall98_skill_nonce = 0,
                fall98_skill_name = "",
                third_slash_finisher_nonce = 0,
                charge_ready_feedback_armed = false,
                charge_ready_feedback_last_at = 0.0,
                state_schema_ready_logged = false,
                state_schema_repaired_logged = false,
                fall98_expired_logged = true,
                fall98_residual_reapply_active = false,
                skill_adrenaline_active = false,
                skill_adrenaline_until = 0.0,
                skill_adrenaline_next_refresh = 0.0,
                skill_adrenaline_skill = "",
                skill_adrenaline_expired_logged = true,
                air_shove_hit_targets = {},
                air_shove_nonce = 0,
                attack_common_kill_targets = {},
                natural_push_targets = {},
                normal_start_control_targets = {},
                normal_start_control_pulse_nonce = 0,
                right_line_sweep_targets = {},
                right_line_sweep_logged_nonce = 0,
                right_dash_path_points = [],
                right_dash_path_distance = 0.0,
                right_dash_previous_budget_origin = null,
                right_dash_cap_snapshot = 0.0,
                right_dash_speed_snapshot = 0.0,
                right_dash_hard_deadline = 0.0,
                right_terminal_guard_active = false,
                right_terminal_guard_until = 0.0,
                right_terminal_guard_direction = null,
                right_terminal_guard_nonce = 0,
                ground_skill_raw_prev_down = false,
                ground_skill_raw_armed = true,
                right_target_previous_origins = {},
                right_final_path_catch_nonce = 0,
                tutorial_range_push_targets = {},
                tutorial_range_push_last_scan_time = 0.0,
                primary_spark_candidate = null,
                primary_spark_played_nonce = 0,
                left_dash_teammate_contacts = {},
                right_dash_latched = false,
                right_dash_nonce = 0,
                right_dash_until = 0.0,
                right_dash_last_trigger_time = 0.0,
                right_dash_velocity_logged_nonce = 0,
                common_blast_trigger_keys = {},
                common_blast_damage_targets = {},
                slow_fall_active = false,
                fall_damage_guard_active = false,
                attack_dash_input_context_active = false,
                attack_dash_input_context_nonce = 0,
                attack_dash_input_context_started_at = 0.0,
                attack_dash_input_context_expires_at = 0.0,
                attack_dash_input_context_attack_serial = 0,
                attack_dash_context_attacker_entindex = -1,
                attack_dash_context_dash_started_at = 0.0,
                attack_dash_context_dash_ended_at = 0.0,
                attack_dash_context_recent_until = 0.0,
                attack_dash_context_dash_start_origin = null,
                attack_dash_context_dash_last_origin = null,
                attack_dash_context_dash_direction = null,
                attack_dash_context_dash_travelled = 0.0,
                attack_dash_context_pending_tank = null,
                attack_dash_context_pending_tank_entindex = -1,
                attack_dash_context_resolved_targets = {},
                attack_dash_input_context_logged_targets = {},
                tank_player_recoil_verify_nonce = 0,
                tank_player_recoil_verify_time = 0.0,
                tank_player_recoil_verify_origin = null,
                tank_player_recoil_direction = null,
                tank_player_recoil_verify_target_entindex = -1,
                tank_player_recoil_verify_logged = false,
                tank_player_recoil_retry_done = false,
                aerial_chain_available = false,
                aerial_chain_charges = 0,
                aerial_chain_token = 0,
                aerial_chain_expires_at = 0.0,
                aerial_chain_source_victim = -1,
                aerial_chain_granted_logged = false,
                aerial_chain_dash_free = false,
                combo_stage = 0,
                combo_last_success_time = 0.0,
                combo_resume_at = 0.0,
                combo_expires_at = 0.0,
                current_dash_multiplier = 1.0,
                current_dash_combo_stage = 0,
                combo_dash_nonce = 0,
                melee_attack_serial = 0,
                melee_attack_started_at = 0.0,
                melee_swing_armed = true,
                melee_swing_token_serial = 0,
                melee_swing_active_token = 0,
                melee_window_started_token = 0,
                melee_speed_applied_token = 0,
                rock_melee_window_attack_id = 0,
                rock_melee_window_until = 0.0,
                rock_melee_next_scan_at = 0.0,
                rock_melee_scan_count = 0,
                rock_melee_processed = {},
                rock_melee_active = false,
                rock_melee_complete_logged = false,
                rock_melee_previous_origins = {},
                rock_melee_previous_velocities = {},
                rock_melee_first_seen_at = {},
                rock_melee_probe_logged = {},
                rock_melee_enum_logged = {},
                rock_melee_enum_seen_ids = {},
                rock_melee_next_probe_at = 0.0,
                rock_melee_previous_swing_start = null,
                rock_melee_previous_swing_end = null,
                rock_melee_entities_seen = 0,
                rock_melee_candidate_count = 0,
                rock_melee_intersection_count = 0,
                rock_melee_destroyed_count = 0,
                rock_entity_destroyed_count = 0,
                rock_parry_success_count = 0,
                rock_parry_player_failure_count = 0,
                rock_melee_confirmed_contact_count = 0,
                rock_melee_remove_failures = 0,
                rock_melee_pending_verify = 0,
                right_heavy_verify = {},
                right_heavy_safe_displacement_targets = {},
                right_line_rejection_logged = {},
                melee_special_hit_keys = {},
                dash_common_passthrough_count = 0,
                dash_common_passthrough_logged_nonce = 0,
                dash_passthrough_correction_logged_nonce = 0,
                common_aoe_pushed_targets = {},
                common_aoe_push_logged_nonce = 0,
                last_area_stun_scan_time = 0.0,
                area_stun_hit_targets = {},
                area_stun_target_count = 0,
                area_stun_special_count = 0,
                area_stun_common_count = 0,
                area_stun_logged_nonce = 0,
                last_world_trace_fraction = 1.0,
                last_world_trace_normal = null,
                last_weapon_category = "",
                last_weapon_entindex = -1,
                last_reset_reason = "",
                last_eligibility_reason = "",
                last_eligibility_log_time = 0.0,
                air_session_active = false,
                landed_event_consumed = true,
            };
            this.InitializeSkillCharges(this.PlayerState[index], true);
            this.Probe("player_state_created ent=" + index.tostring());
        }
        return this.EnsurePlayerStateSchema(this.PlayerState[index], player);
    },

    function SetState(player, state, nextState, reason)
    {
        if (state == null || state.state_name == nextState) { return; }
        local oldState = state.state_name;
        state.state_name = nextState;
        state.state_start_time = this.GetCurrentTime();
        this.Log("state_change from=" + oldState + " to=" + nextState + " reason=" + reason);
    },

    function ResetSkillCooldownState(state)
    {
        if (state == null) { return; }
        state.skill_cooldown_until = 0.0;
        state.skill_cooldown_active = false;
        state.skill_cooldown_ready_logged = false;
        state.skill_cooldown_block_logged = false;
        state.skill_cooldown_started_at = 0.0;
        state.skill_cooldown_duration_snapshot = 0.0;
        state.cooldown_requires_skill_release = false;
        state.skill_key_released_after_cooldown = true;
    },

    function GetSkillChargeMax()
    {
        local maxCharges = this.Settings.skill_charge_max.tointeger();
        if (maxCharges < 1) { maxCharges = 18; }
        return maxCharges;
    },

    function InitializeSkillCharges(state, force)
    {
        state = this.EnsurePlayerStateSchema(state, null);
        if (state == null || !this.Settings.skill_charge_system_enabled) { return; }
        if (state.skill_charge_initialized && !force) { return; }
        local maxCharges = this.GetSkillChargeMax();
        local initial = this.Settings.skill_charge_initial.tointeger();
        if (initial < 0) { initial = 0; }
        if (initial > maxCharges) { initial = maxCharges; }
        local now = this.GetCurrentTime();
        state.skill_charges = initial;
        state.skill_charge_next_at = 0.0;
        if (state.skill_charges < maxCharges)
        {
            state.skill_charge_next_at = now + this.Settings.skill_charge_recharge_seconds;
        }
        state.skill_charge_last_change_at = now;
        state.skill_charge_full_at = now;
        state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
        state.skill_charge_hud_last_text = "";
        state.skill_charge_hud_next_update_time = 0.0;
        state.skill_charge_hud_hidden = false;
        state.skill_charge_hud_last_seconds = -1;
        state.skill_charge_hud_last_visible = false;
        state.skill_charge_timer_repair_logged = false;
        state.skill_charge_initialized = true;
        state.skill_charge_block_empty_logged = false;
        state.charge_ready_feedback_armed = false;
        state.charge_ready_feedback_last_at = 0.0;
        state.tank_melee_combo = {};
        state.charge_reward_dedupe = {};
    },

    function CleanupChargeRewardDedupe(state, now)
    {
        if (state == null) { return; }
        local expired = [];
        foreach (key, untilTime in state.charge_reward_dedupe)
        {
            if (now >= untilTime) { expired.append(key); }
        }
        foreach (key in expired)
        {
            if (key in state.charge_reward_dedupe) { delete state.charge_reward_dedupe[key]; }
        }
    },

    function StartSkillChargeRechargeIfNeeded(state, now)
    {
        if (state == null || !this.Settings.skill_charge_system_enabled) { return; }
        local maxCharges = this.GetSkillChargeMax();
        if (state.skill_charges >= maxCharges)
        {
            state.skill_charge_next_at = 0.0;
            return;
        }
        if (state.skill_charge_next_at <= 0.0)
        {
            state.skill_charge_next_at = now + this.Settings.skill_charge_recharge_seconds;
            this.Log("[XNP GR CHARGE] schedule next_at=" + state.skill_charge_next_at.tostring() + " interval=" + this.Settings.skill_charge_recharge_seconds.tostring());
        }
    },

    function RollbackSkillCharge(player, state, beforeCharges, mode, reason)
    {
        state = this.EnsurePlayerStateSchema(state, player);
        if (state == null || !this.Settings.skill_charge_system_enabled) { return false; }
        local maxCharges = this.GetSkillChargeMax();
        local restored = beforeCharges;
        if (restored < 0) { restored = 0; }
        if (restored > maxCharges) { restored = maxCharges; }
        if (state.skill_charges < restored)
        {
            state.skill_charges = restored;
            state.skill_charge_last_change_at = this.GetCurrentTime();
            this.StartSkillChargeRechargeIfNeeded(state, this.GetCurrentTime());
            state.skill_charge_hud_visible_until = this.GetCurrentTime() + this.Settings.skill_charge_hud_full_hide_delay;
            state.skill_charge_hud_next_update_time = 0.0;
            this.Log("[XNP GR CHARGE] rollback ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " reason=" + reason);
            return true;
        }
        return false;
    },


    function TryConsumeSkillCharge(player, state, dashMode, nonce = 0)
    {
        state = this.EnsurePlayerStateSchema(state, player);
        if (state == null) { return false; }
        if (!this.Settings.skill_charge_system_enabled) { return true; }
        this.InitializeSkillCharges(state, false);
        if (nonce > 0 && state.skill_charge_consumed_nonce == nonce) { return true; }
        local cost = this.GetSkillChargeCost(dashMode);
        local before = state.skill_charges;
        if (before < cost)
        {
            if (!state.skill_charge_block_empty_logged)
            {
                state.skill_charge_block_empty_logged = true;
                printl("[XNP GR CHARGE] blocked_empty ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + dashMode);
            }
            return false;
        }
        local now = this.GetCurrentTime();
        state.skill_charges = before - cost;
        if (state.skill_charges < 0) { state.skill_charges = 0; }
        state.skill_charge_last_change_at = now;
        if (nonce > 0) { state.skill_charge_consumed_nonce = nonce; }
        state.skill_charge_block_empty_logged = false;
        state.skill_charge_timer_repair_logged = false;
        state.charge_ready_feedback_armed = true;
        this.StartSkillChargeRechargeIfNeeded(state, now);
        state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
        state.skill_charge_hud_next_update_time = 0.0;
        printl("[XNP GR CHARGE] consumed ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + dashMode + " before=" + before.tostring() + " after=" + state.skill_charges.tostring() + " next_at=" + state.skill_charge_next_at.tostring());
        return true;
    },

    function TryPlayChargeReadyFeedback(player, state, beforeCharges, now, source)
    {
        state = this.EnsurePlayerStateSchema(state, player);
        if (!this.Settings.XNP_GR_CHARGE_READY_FEEDBACK_ENABLE || state == null) { return false; }
        local maxCharges = this.GetSkillChargeMax();
        if (beforeCharges >= maxCharges || state.skill_charges < maxCharges) { return false; }
        if (!state.charge_ready_feedback_armed) { return false; }
        state.charge_ready_feedback_armed = false;
        state.charge_ready_feedback_last_at = now;
        state.skill_charge_hud_visible_until = now + this.Settings.XNP_GR_CHARGE_READY_FEEDBACK_HUD_SECONDS;
        state.skill_charge_hud_next_update_time = 0.0;
        if (this.IsHumanPlayer(player))
        {
            this.PrintCenter(player, this.Settings.XNP_GR_CHARGE_READY_FEEDBACK_TEXT);
            try { EmitSoundOn(this.Settings.XNP_GR_CHARGE_READY_FEEDBACK_SOUND, player); } catch (error) {}
        }
        this.Log("[XNP GR CHARGE] ready_feedback ent=" + this.GetEntityIndexSafe(player).tostring() + " source=" + source + " before=" + beforeCharges.tostring() + " after=" + state.skill_charges.tostring());
        return true;
    },
    function HasSkillChargeAvailable(player, state, dashMode)
    {
        if (state == null) { return false; }
        if (!this.Settings.skill_charge_system_enabled) { return true; }
        this.InitializeSkillCharges(state, false);
        local cost = this.GetSkillChargeCost(dashMode);
        if (state.skill_charges >= cost) { return true; }
        if (!state.skill_charge_block_empty_logged)
        {
            state.skill_charge_block_empty_logged = true;
            printl("[XNP GR CHARGE] blocked_empty ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + dashMode);
        }
        return false;
    },

    function GetSkillChargeCost(dashMode = "normal")
    {
        local cost = this.Settings.normal_dash_charge_cost.tointeger();
        if (dashMode == "ground_normal") { cost = this.Settings.ground_normal_dash_charge_cost.tointeger(); }
        else if (dashMode == "air_short_normal") { cost = this.Settings.air_short_normal_dash_charge_cost.tointeger(); }
        else if (dashMode == "attack") { cost = this.Settings.attack_dash_charge_cost.tointeger(); }
        else if (dashMode == "right_dash_push") { cost = this.Settings.right_dash_charge_cost.tointeger(); }
        if (cost < 1) { cost = 1; }
        return cost;
    },

    function HasSkillChargeQuiet(state, dashMode = "normal")
    {
        if (state == null) { return false; }
        if (!this.Settings.skill_charge_system_enabled) { return true; }
        this.InitializeSkillCharges(state, false);
        return state.skill_charges >= this.GetSkillChargeCost(dashMode);
    },

    function UpdateSkillChargeRecharge(player, state, now)
    {
        state = this.EnsurePlayerStateSchema(state, player);
        if (state == null || !this.Settings.skill_charge_system_enabled) { return; }
        this.InitializeSkillCharges(state, false);
        this.CleanupChargeRewardDedupe(state, now);
        local maxCharges = this.GetSkillChargeMax();
        if (state.skill_charges >= maxCharges)
        {
            state.skill_charge_next_at = 0.0;
            return;
        }
        this.StartSkillChargeRechargeIfNeeded(state, now);
        while (state.skill_charge_next_at > 0.0 && now >= state.skill_charge_next_at && state.skill_charges < maxCharges)
        {
            local before = state.skill_charges;
            state.skill_charges += 1;
            if (state.skill_charges > maxCharges) { state.skill_charges = maxCharges; }
            state.skill_charge_last_change_at = now;
            state.skill_charge_block_empty_logged = false;
            state.skill_charge_timer_repair_logged = false;
            printl("[XNP GR CHARGE] recharged ent=" + this.GetEntityIndexSafe(player).tostring() + " before=" + before.tostring() + " after=" + state.skill_charges.tostring() + " amount=1 interval=" + this.Settings.skill_charge_recharge_seconds.tostring());
            if (state.skill_charges >= maxCharges)
            {
                state.skill_charge_next_at = 0.0;
                state.skill_charge_full_at = now;
                state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
                printl("[XNP GR CHARGE] full ent=" + this.GetEntityIndexSafe(player).tostring()); this.TryPlayChargeReadyFeedback(player, state, before, now, "recharge");
            }
            else
            {
                state.skill_charge_next_at += this.Settings.skill_charge_recharge_seconds;
            }
            state.skill_charge_hud_next_update_time = 0.0;
        }
    },

    function GrantSkillChargesFromQualifiedHit(attacker, victim, targetType, sourceType, attackId)
    {
        if (!this.Settings.skill_charge_system_enabled) { return false; }
        if (sourceType != "melee" && sourceType != "attack_dash") { return false; }
        if (!this.IsEligibleSurvivor(attacker) || !this.IsQualifiedSpecialInfected(victim)) { return false; }
        local state = this.GetPlayerState(attacker);
        if (state == null || attackId <= 0) { return false; }
        local attackerIndex = this.GetEntityIndexSafe(attacker);
        local targetIndex = this.GetEntityIndexSafe(victim);
        if (attackerIndex < 0 || targetIndex < 0) { return false; }
        local key = sourceType + ":" + attackerIndex.tostring() + ":" + targetIndex.tostring() + ":" + attackId.tostring();
        if (key in state.charge_reward_dedupe) { return false; }
        local now = this.GetCurrentTime();
        state.charge_reward_dedupe[key] <- now + 1.0;
        local maxCharges = this.GetSkillChargeMax();
        local before = state.skill_charges;
        local requested = this.Settings.special_hit_charge_restore.tointeger();
        if (requested < 0) { requested = 0; }
        state.skill_charges += requested;
        if (state.skill_charges > maxCharges) { state.skill_charges = maxCharges; }
        local applied = state.skill_charges - before;
        state.skill_charge_last_change_at = now;
        state.skill_charge_block_empty_logged = false;
        state.skill_charge_timer_repair_logged = false;
        if (state.skill_charges >= maxCharges)
        {
            state.skill_charge_next_at = 0.0;
            state.skill_charge_full_at = now;
            state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
            this.TryPlayChargeReadyFeedback(attacker, state, before, now, "special_restore");
        }
        else if (state.skill_charge_next_at <= 0.0)
        {
            state.skill_charge_next_at = now + this.Settings.skill_charge_recharge_seconds;
        }
        state.skill_charge_hud_next_update_time = 0.0;
        printl("[XNP GR CHARGE] special_restore attacker=" + attackerIndex.tostring() + " target=" + targetIndex.tostring() + " type=" + targetType + " source=" + sourceType + " before=" + before.tostring() + " requested=" + requested.tostring() + " applied=" + applied.tostring() + " after=" + state.skill_charges.tostring());
        return true;
    },

    function GetCurrentTemporaryHealthBuffer(player)
    {
        local now = this.GetCurrentTime();
        local rawBuffer = this.ReadFloatProp(player, "m_healthBuffer", 0.0);
        local bufferTime = this.ReadFloatProp(player, "m_healthBufferTime", now);
        local elapsed = now - bufferTime;
        if (elapsed < 0.0) { elapsed = 0.0; }
        local currentBuffer = rawBuffer - elapsed * this.GetPainPillsDecayRate();
        if (currentBuffer < 0.0) { currentBuffer = 0.0; }
        return currentBuffer;
    },

    function SetCurrentTemporaryHealthBuffer(player, amount)
    {
        if (amount < 0.0) { amount = 0.0; }
        if (!this.SetFloatProp(player, "m_healthBuffer", amount)) { return false; }
        if (!this.SetFloatProp(player, "m_healthBufferTime", this.GetCurrentTime())) { return false; }
        return true;
    },

    function ApplySkillHealthResourceCost(player, amount, mode)
    {
        local hpBefore = this.GetHealthSafe(player);
        local bufferBefore = this.GetCurrentTemporaryHealthBuffer(player);
        local effectiveBefore = hpBefore.tofloat() + bufferBefore;
        if (amount <= 0.0)
        {
            return { source = "none", amount = 0.0, hp_before = hpBefore, hp_after = hpBefore, hp_spent = 0, buffer_before = bufferBefore, buffer_after = bufferBefore, temp_spent = 0.0 };
        }
        if (effectiveBefore <= amount)
        {
            printl("[XNP GR COST] blocked ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " hp=" + hpBefore.tostring() + " buffer=" + bufferBefore.tostring() + " effective=" + effectiveBefore.tostring() + " reason=effective_health_floor");
            return null;
        }
        local hpSpent = 0;
        local tempSpent = amount;
        if (bufferBefore < amount)
        {
            local remaining = amount - bufferBefore;
            hpSpent = remaining.tointeger();
            if (remaining > hpSpent.tofloat()) { hpSpent += 1; }
            tempSpent = amount - hpSpent.tofloat();
            if (tempSpent < 0.0) { tempSpent = 0.0; }
        }
        local hpAfter = hpBefore - hpSpent;
        if (hpAfter < 1)
        {
            printl("[XNP GR COST] blocked ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " hp=" + hpBefore.tostring() + " buffer=" + bufferBefore.tostring() + " requested=" + amount.tostring() + " reason=permanent_health_floor");
            return null;
        }
        if (hpSpent > 0)
        {
            if (!this.SetHealthSafe(player, hpAfter)) { return null; }
        }
        local bufferAfter = bufferBefore - tempSpent;
        if (!this.SetCurrentTemporaryHealthBuffer(player, bufferAfter))
        {
            this.SetFloatProp(player, "m_healthBuffer", bufferBefore);
            this.SetFloatProp(player, "m_healthBufferTime", this.GetCurrentTime());
            if (hpSpent > 0) { this.SetHealthSafe(player, hpBefore); }
            return null;
        }
        printl("[XNP GR COST] applied requested=" + amount.tostring() + " temp_spent=" + tempSpent.tostring() + " hp_spent=" + hpSpent.tostring() + " ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode);
        local snapshot = { source = "mixed", amount = amount, hp_before = hpBefore, hp_after = hpAfter, hp_spent = hpSpent, buffer_before = bufferBefore, buffer_after = bufferAfter, temp_spent = tempSpent };
        this.RecordPostContactSkillCost(player, snapshot);
        return snapshot;
    },

    function RollbackSkillHealthResourceCost(player, snapshot, mode, reason)
    {
        if (snapshot == null || typeof snapshot != "table") { return false; }
        if (!this.SetHealthSafe(player, snapshot.hp_before)) { return false; }
        if (!this.SetCurrentTemporaryHealthBuffer(player, snapshot.buffer_before)) { return false; }
        local restoredTemp = snapshot.buffer_before - snapshot.buffer_after;
        if ("temp_spent" in snapshot) { restoredTemp = snapshot.temp_spent; }
        local restoredHp = 0;
        if ("hp_spent" in snapshot) { restoredHp = snapshot.hp_spent; }
        printl("[XNP GR COST] rollback restored_temp=" + restoredTemp.tostring() + " restored_hp=" + restoredHp.tostring() + " ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " reason=" + reason);
        return true;
    },

    function GRTraceBlockedByWorldStrict(startPos, endPos, ignoreEntity, targetEntity)
    {
        local currentStart = startPos;
        local currentIgnore = ignoreEntity;
        for (local step = 0; step < 16; step += 1)
        {
            local trace =
            {
                start = currentStart,
                end = endPos,
                ignore = currentIgnore,
            };
            try
            {
                TraceLine(trace);
            }
            catch (error)
            {
                if (!this.TraceTableFailureLogged)
                {
                    this.TraceTableFailureLogged = true;
                    this.Log("BLOCKER strict_trace_table_call_failed error=" + error);
                }
                return true;
            }
            if ("startsolid" in trace && trace.startsolid) { return true; }
            if (!("hit" in trace) || !trace.hit) { return false; }
            if (!("enthit" in trace)) { return true; }
            local hitEntity = trace.enthit;
            local hitIndex = this.GetEntityIndexSafe(hitEntity);
            local targetIndex = this.GetEntityIndexSafe(targetEntity);
            if (hitIndex >= 0 && hitIndex == targetIndex) { return false; }
            local hitType = this.GetDashAreaTargetType(hitEntity);
            if (hitType == "invalid") { return true; }
            if (!("fraction" in trace)) { return true; }
            local segment = endPos - currentStart;
            local fraction = trace.fraction;
            if (fraction < 0.0 || fraction >= 1.0) { return true; }
            currentStart = currentStart + Vector(segment.x * fraction, segment.y * fraction, segment.z * fraction);
            currentIgnore = hitEntity;
        }
        return true;
    },

    function ApplyImmediateSkillHealthCost(player, mode)
    {
        return this.ApplySkillHealthResourceCost(player, this.GetDashCostForMode(mode), mode);
    },

    function RollbackImmediateSkillHealthCost(player, mode, snapshot, reason)
    {
        return this.RollbackSkillHealthResourceCost(player, snapshot, mode, reason);
    },

    function ConsumeManualTongueEscapeCharge(player, state)
    {
        if (state == null) { return false; }
        if (!this.Settings.skill_charge_system_enabled) { return true; }
        this.InitializeSkillCharges(state, false);
        local cost = this.Settings.tongue_manual_escape_charge_cost.tointeger();
        if (cost < 1) { cost = 1; }
        local before = state.skill_charges;
        if (before < cost)
        {
            this.LogTongueEscapeRejectOnce(player, state, "no_charge");
            return false;
        }
        local now = this.GetCurrentTime();
        state.skill_charges = before - cost;
        if (state.skill_charges < 0) { state.skill_charges = 0; }
        state.skill_charge_last_change_at = now;
        state.skill_charge_block_empty_logged = false;
        state.skill_charge_timer_repair_logged = false;
        state.charge_ready_feedback_armed = true;
        this.StartSkillChargeRechargeIfNeeded(state, now);
        state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
        state.skill_charge_hud_next_update_time = 0.0;
        this.Log("[XNP ATS ESCAPE] charge_consumed victim=" + this.GetEntityIndexSafe(player).tostring() + " before=" + before.tostring() + " after=" + state.skill_charges.tostring());
        return true;
    },

    function RefundManualTongueEscapeCharge(player, state, reason)
    {
        if (state == null || !this.Settings.skill_charge_system_enabled) { return; }
        local cost = this.Settings.tongue_manual_escape_charge_cost.tointeger();
        if (cost < 1) { cost = 1; }
        local maxCharges = this.GetSkillChargeMax();
        state.skill_charges += cost;
        if (state.skill_charges > maxCharges) { state.skill_charges = maxCharges; }
        state.skill_charge_last_change_at = this.GetCurrentTime();
        if (state.skill_charges >= maxCharges) { state.skill_charge_next_at = 0.0; }
        else { this.StartSkillChargeRechargeIfNeeded(state, this.GetCurrentTime()); }
        state.skill_charge_hud_visible_until = this.GetCurrentTime() + this.Settings.skill_charge_hud_full_hide_delay;
        state.skill_charge_hud_next_update_time = 0.0;
        this.Log("[XNP ATS ESCAPE] charge_refunded reason=" + reason);
    },

    function ClearSkillAdrenalineState(state)
    {
        if (state == null) { return; }
        state.skill_adrenaline_active = false;
        state.skill_adrenaline_until = 0.0;
        state.skill_adrenaline_next_refresh = 0.0;
        state.skill_adrenaline_skill = "";
        state.skill_adrenaline_expired_logged = true;
    },

    function ApplySkillAdrenalineNow(player, state, skillName, logTag)
    {
        if (!this.Settings.XNP_GR_SKILL_ADRENALINE_ENABLED || state == null || !this.IsEligibleSurvivor(player)) { return false; }
        try
        {
            player.UseAdrenaline(this.Settings.XNP_GR_SKILL_ADRENALINE_POST_SECONDS);
            if (logTag != "")
            {
                this.Log("[XNP GR ADRENALINE] " + logTag + " ent=" + this.GetEntityIndexSafe(player).tostring() + " skill=" + skillName + " until=" + state.skill_adrenaline_until.tostring());
            }
            return true;
        }
        catch (error)
        {
            this.Log("[XNP GR ADRENALINE] apply_failed ent=" + this.GetEntityIndexSafe(player).tostring() + " skill=" + skillName + " error=" + error);
        }
        return false;
    },

    function StartSkillAdrenaline(player, state, skillName, now)
    {
        if (!this.Settings.XNP_GR_SKILL_ADRENALINE_ENABLED || state == null) { return false; }
        local untilTime = now + this.Settings.XNP_GR_SKILL_ADRENALINE_POST_SECONDS;
        if (untilTime > state.skill_adrenaline_until) { state.skill_adrenaline_until = untilTime; }
        state.skill_adrenaline_active = true;
        state.skill_adrenaline_skill = skillName;
        state.skill_adrenaline_next_refresh = now;
        state.skill_adrenaline_expired_logged = false;
        return this.ApplySkillAdrenalineNow(player, state, skillName, "skill_started");
    },

    function ExtendSkillAdrenalinePost(player, state, skillName, now)
    {
        if (!this.Settings.XNP_GR_SKILL_ADRENALINE_ENABLED || state == null || !state.skill_adrenaline_active) { return false; }
        local untilTime = now + this.Settings.XNP_GR_SKILL_ADRENALINE_POST_SECONDS;
        if (untilTime > state.skill_adrenaline_until) { state.skill_adrenaline_until = untilTime; }
        state.skill_adrenaline_skill = skillName;
        state.skill_adrenaline_next_refresh = now;
        return this.ApplySkillAdrenalineNow(player, state, skillName, "post_skill_extended");
    },

    function MaintainSkillAdrenaline(player, state, now)
    {
        if (state == null || !state.skill_adrenaline_active) { return; }
        if (!this.IsEligibleSurvivor(player))
        {
            this.ClearSkillAdrenalineState(state);
            return;
        }
        if (now > state.skill_adrenaline_until)
        {
            if (!state.skill_adrenaline_expired_logged)
            {
                this.Log("[XNP GR ADRENALINE] expired ent=" + this.GetEntityIndexSafe(player).tostring());
            }
            this.ClearSkillAdrenalineState(state);
            return;
        }
        if (now >= state.skill_adrenaline_next_refresh)
        {
            state.skill_adrenaline_next_refresh = now + this.Settings.XNP_GR_SKILL_ADRENALINE_REFRESH_INTERVAL;
            this.ApplySkillAdrenalineNow(player, state, state.skill_adrenaline_skill, "skill_active_refresh");
        }
    },
    function StartSkillCooldown(player, state, nonce, mode)
    {
        return;
    },

    function UpdateSkillCooldown(player, state, now, skillDown, skillReleased)
    {
        if (state == null) { return; }
        if (skillReleased || !skillDown)
        {
            state.skill_key_released_after_cooldown = true;
            state.cooldown_requires_skill_release = false;
        }
    },

    function IsSkillCooldownBlocking(player, state, now)
    {
        return false;
    },

    function UpdateAuthoritativeAirborneState(player, state, now)
    {
        if (state == null) { return false; }
        local grounded = this.IsOnGround(player);
        local clearance = this.MeasureGroundClearance(player);
        state.last_ground_trace_distance = clearance;
        local origin = this.GetOriginSafe(player);
        if (grounded)
        {
            local wasAirborne = !state.is_authoritatively_grounded;
            if (wasAirborne && state.air_session_active && !state.landed_event_consumed)
            {
                this.ResetAirSessionOnLanding(player, state);
            }
            else if (wasAirborne && (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN))
            {
                this.CancelAirHoldOnGroundContact(player, state);
            }
            state.is_authoritatively_grounded = true;
            state.is_on_ground = true;
            state.airborne_candidate_since = 0.0;
            state.airborne_consecutive_ticks = 0;
            state.airborne_confirmed_at = 0.0;
            state.last_confirmed_ground_time = now;
            state.last_confirmed_ground_origin = origin;
            return false;
        }

        state.is_authoritatively_grounded = false;
        state.is_on_ground = false;
        if (state.airborne_candidate_since <= 0.0)
        {
            state.airborne_candidate_since = now;
            state.airborne_consecutive_ticks = 1;
        }
        else
        {
            state.airborne_consecutive_ticks += 1;
        }

        if (state.airborne_confirmed_at <= 0.0 && this.IsSkillAirborneConfirmed(player, state, now))
        {
            state.airborne_confirmed_at = now;
            this.AirSessionSerial += 1;
            state.air_session_id = this.AirSessionSerial;
            state.air_session_nonce = state.air_session_id;
            state.air_session_attack_count = 0;
            state.held_air_activation_consumed = false;
            state.held_air_activation_session_id = state.air_session_id;
            state.held_air_activation_entered_at = 0.0;
            state.air_action_spent = false;
            state.air_session_active = true;
            state.landed_event_consumed = false;
            state.ground_press_rejected_logged = false;
            this.Log("[XNP GR GATE] airborne_confirmed ent=" + this.GetEntityIndexSafe(player).tostring() + " air_session=" + state.air_session_id.tostring() + " ground_clearance=" + clearance.tostring());
        }
        return state.airborne_confirmed_at > 0.0;
    },

    function IsSkillAirborneConfirmed(player, state, now)
    {
        if (state == null || !this.IsEligibleSurvivor(player)) { return false; }
        if (!this.Settings.skill_requires_confirmed_airborne) { return !this.IsOnGround(player); }
        if (state.is_authoritatively_grounded) { return false; }
        if (state.airborne_candidate_since <= 0.0) { return false; }
        if (state.airborne_consecutive_ticks < this.Settings.skill_airborne_confirm_ticks.tointeger()) { return false; }
        if ((now - state.airborne_candidate_since) < this.Settings.skill_airborne_confirm_seconds) { return false; }
        if (state.last_ground_trace_distance > this.Settings.skill_airborne_min_ground_clearance) { return true; }
        local origin = this.GetOriginSafe(player);
        if (origin != null && state.last_confirmed_ground_origin != null)
        {
            if (this.VectorLength(origin - state.last_confirmed_ground_origin) > this.Settings.skill_airborne_min_ground_clearance) { return true; }
        }
        return false;
    },

    function RegisterSkillKeyPress(player, state, now, walkPressed)
    {
        if (state == null || !walkPressed) { return; }
        state.skill_key_press_serial += 1;
        state.skill_key_press_time = now;
        state.tongue_escape_last_skill_press_at = now;
        state.skill_key_press_was_airborne = this.IsSkillAirborneConfirmed(player, state, now);
        if (!state.skill_key_press_was_airborne && this.Settings.skill_ground_press_requires_airborne_repress)
        {
            this.ClearPendingJumpSkillPress(state);
            if (this.Settings.ground_dash_enabled) { return; }
            this.RejectGroundSkillPress(player, state);
        }
    },

    function RejectGroundSkillPress(player, state)
    {
        if (state == null) { return; }
        state.ground_press_blocked_until_release = true;
        state.pending_jump_skill_press = false;
        if (!state.ground_press_rejected_logged)
        {
            state.ground_press_rejected_logged = true;
            this.Log("[XNP GR GATE] skill_press_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=ground");
        }
    },

    function TryBufferJumpSkillPress(player, state, now)
    {
        if (state == null || !this.Settings.skill_jump_input_buffer_enabled) { return false; }
        if (!state.is_authoritatively_grounded) { return false; }
        if (!this.IsEligibleForAirSkill(player)) { return false; }
        if (!this.HasSkillChargeQuiet(state)) { return false; }
        local vz = this.ReadFloatProp(player, "m_vecVelocity[2]", 0.0);
        if (this.Settings.skill_jump_input_buffer_require_upward_motion && vz < this.Settings.skill_jump_input_buffer_min_upward_velocity) { return false; }
        local origin = this.GetOriginSafe(player);
        state.pending_jump_skill_press = true;
        state.pending_jump_skill_press_at = now;
        state.pending_jump_skill_press_serial = state.skill_key_press_serial;
        state.pending_jump_skill_upward_velocity = vz;
        if (origin != null) { state.pending_jump_skill_origin_z = origin.z; }
        else { state.pending_jump_skill_origin_z = 0.0; }
        state.ground_press_blocked_until_release = false;
        state.ground_press_rejected_logged = false;
        this.Log("[XNP GR GATE] jump_press_buffered ent=" + this.GetEntityIndexSafe(player).tostring() + " serial=" + state.pending_jump_skill_press_serial.tostring() + " vz=" + vz.tostring());
        return true;
    },

    function ClearPendingJumpSkillPress(state)
    {
        if (state == null) { return; }
        state.pending_jump_skill_press = false;
        state.pending_jump_skill_press_at = 0.0;
        state.pending_jump_skill_press_serial = 0;
        state.pending_jump_skill_origin_z = 0.0;
        state.pending_jump_skill_upward_velocity = 0.0;
    },

    function ResolvePendingJumpSkillPress(player, state, now)
    {
        if (state == null || !state.pending_jump_skill_press) { return false; }
        local age = now - state.pending_jump_skill_press_at;
        if (this.Settings.skill_jump_input_buffer_require_key_still_held && !state.skill_key_down)
        {
            this.Log("[XNP GR GATE] jump_buffer_cancelled ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=key_released");
            this.ClearPendingJumpSkillPress(state);
            return false;
        }
        if (age > this.Settings.skill_jump_input_buffer_seconds)
        {
            this.Log("[XNP GR GATE] jump_buffer_expired ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=no_airborne");
            this.ClearPendingJumpSkillPress(state);
            this.RejectGroundSkillPress(player, state);
            return false;
        }
        if (state.pending_jump_skill_press_serial != state.skill_key_press_serial)
        {
            this.ClearPendingJumpSkillPress(state);
            return false;
        }
        if (!this.IsSkillAirborneConfirmed(player, state, now)) { return false; }
        if (!this.IsEligibleForAirSkill(player))
        {
            this.ClearPendingJumpSkillPress(state);
            return false;
        }
        if (!this.HasSkillChargeAvailable(player, state, "normal"))
        {
            this.ClearPendingJumpSkillPress(state);
            return false;
        }
        this.ClearPendingJumpSkillPress(state);
        this.EnterAirHold(player, state, now, false);
        this.Log("[XNP GR GATE] jump_buffer_resolved ent=" + this.GetEntityIndexSafe(player).tostring() + " air_session=" + state.air_session_id.tostring() + " age=" + age.tostring());
        return true;
    },

    function TryEnterAirHoldFromFreshAirbornePress(player, state, now, skillPressed)
    {
        if (state == null || !skillPressed) { return false; }
        if (!this.IsEligibleForAirSkill(player)) { return false; }
        if (state.ground_press_blocked_until_release) { return false; }
        if (!this.IsSkillAirborneConfirmed(player, state, now)) { return false; }
        if (state.skill_key_press_time < state.airborne_confirmed_at) { return false; }
        if (state.state_name == this.STATE_AIR_DASH || state.state_name == this.STATE_AIR_SPENT) { return false; }
        if (state.air_session_id <= 0) { return false; }
        if (!this.HasSkillChargeAvailable(player, state, "normal"))
        {
            this.ProbeEligibility(player, state, "charge_empty");
            return false;
        }
        this.EnterAirHold(player, state, now, false);
        this.Log("[XNP GR GATE] air_hold_entered ent=" + this.GetEntityIndexSafe(player).tostring() + " press_serial=" + state.skill_key_press_serial.tostring() + " airborne_age=" + (now - state.airborne_confirmed_at).tostring());
        return true;
    },

    function LogHeldAirActivationBlocked(player, reason)
    {
        if (!this.Settings.airborne_gate_debug) { return; }
        this.Log("[XNP GR GATE] held_air_activation_blocked ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
    },

    function TryEnterAirHoldFromHeldAirborneKey(player, state, now)
    {
        if (!this.Settings.skill_held_air_activation_enabled) { return false; }
        if (state == null || !state.skill_key_down)
        {
            this.LogHeldAirActivationBlocked(player, "empty");
            return false;
        }
        if (state.state_name == this.STATE_AIR_DASH || state.state_name == this.STATE_AIR_SPENT)
        {
            this.LogHeldAirActivationBlocked(player, "state");
            return false;
        }
        if (state.state_name != this.STATE_GROUND_IDLE && state.state_name != this.STATE_GROUND_HOLD)
        {
            this.LogHeldAirActivationBlocked(player, "state");
            return false;
        }
        if (this.Settings.skill_held_air_activation_once_per_air_session && state.held_air_activation_consumed && state.held_air_activation_session_id == state.air_session_id)
        {
            this.LogHeldAirActivationBlocked(player, "consumed");
            return false;
        }
        if (!this.IsSkillAirborneConfirmed(player, state, now) || state.air_session_id <= 0)
        {
            this.LogHeldAirActivationBlocked(player, "airborne");
            return false;
        }
        if (!this.IsEligibleSurvivor(player))
        {
            this.LogHeldAirActivationBlocked(player, "invalid");
            return false;
        }
        if (this.Settings.skill_held_air_activation_requires_melee && !this.IsEligibleForAirSkill(player))
        {
            this.LogHeldAirActivationBlocked(player, "weapon");
            return false;
        }
        if (this.Settings.skill_held_air_activation_requires_charge && !this.HasSkillChargeAvailable(player, state, "normal"))
        {
            this.LogHeldAirActivationBlocked(player, "charge");
            return false;
        }

        state.held_air_activation_consumed = true;
        state.held_air_activation_session_id = state.air_session_id;
        state.held_air_activation_entered_at = now;
        local promotedFromGroundHold = state.state_name == this.STATE_GROUND_HOLD;
        this.EnterAirHold(player, state, now, false);
        this.Log("[XNP GR GATE] held_air_activation ent=" + this.GetEntityIndexSafe(player).tostring() + " air_session=" + state.air_session_id.tostring() + " airborne_age=" + (now - state.airborne_confirmed_at).tostring());
        if (promotedFromGroundHold) { this.Log("[XNP GR GROUND] ground_hold_promoted_to_air_hold ent=" + this.GetEntityIndexSafe(player).tostring() + " air_session=" + state.air_session_id.tostring()); }
        return true;
    },

    function CanStartDashFromConfirmedAirborne(player, state, now, mode)
    {
        if (state == null) { return false; }
        if (state.airborne_confirmed_at <= 0.0 || state.air_session_id <= 0) { return false; }
        if (!this.IsSkillAirborneConfirmed(player, state, now)) { return false; }
        if (state.is_authoritatively_grounded) { return false; }
        if (mode == "attack" && state.air_session_attack_count >= this.Settings.skill_air_session_max_attack_dashes.tointeger()) { return false; }
        return true;
    },

    function IsValidGroundDashStartContext(player, state, now, mode)
    {
        if (!this.Settings.ground_dash_enabled || state == null) { return false; }
        if (state.state_name != this.STATE_GROUND_HOLD && state.state_name != this.STATE_GROUND_IDLE) { return false; }
        if (!state.is_authoritatively_grounded || !this.IsOnGround(player)) { return false; }
        if (!this.IsEligibleSurvivor(player) || this.IsOnLadder(player)) { return false; }
        if (this.Settings.ground_dash_requires_melee && !this.IsEligibleForAirSkill(player)) { return false; }
        local resourceMode = (mode == "normal" ? "ground_normal" : mode);
        if (this.Settings.ground_dash_requires_charge && !this.HasSkillChargeAvailable(player, state, resourceMode)) { return false; }
        if (state.state_name == this.STATE_AIR_DASH) { return false; }
        if (this.Settings.ground_dash_once_per_skill_hold && state.ground_activation_consumed) { return false; }
        if (!state.skill_key_down && mode == "attack") { return false; }
        if (mode == "right_dash_push") { return false; }
        if (mode == "attack" && !this.Settings.ground_attack_dash_enabled) { return false; }
        if (mode != "attack" && !this.Settings.ground_normal_dash_enabled) { return false; }
        return true;
    },

    function IsValidDashStartContext(player, state, now, mode)
    {
        if (this.CanStartDashFromConfirmedAirborne(player, state, now, mode)) { return true; }
        return this.IsValidGroundDashStartContext(player, state, now, mode);
    },

    function TryEnterGroundHold(player, state, now)
    {
        if (!this.Settings.ground_dash_enabled || state == null) { return false; }
        if (state.state_name != this.STATE_GROUND_IDLE) { return false; }
        if (!state.skill_key_down) { return false; }
        if (!state.is_authoritatively_grounded || !this.IsOnGround(player)) { return false; }
        if (!this.IsEligibleSurvivor(player) || this.IsOnLadder(player)) { return false; }
        if (this.Settings.ground_dash_requires_melee && !this.IsEligibleForAirSkill(player)) { return false; }
        if (this.Settings.ground_dash_requires_charge && !this.HasSkillChargeAvailable(player, state, "ground_normal")) { return false; }
        if (this.Settings.ground_dash_once_per_skill_hold && state.ground_activation_consumed) { return false; }
        state.ground_activation_press_serial = state.skill_key_press_serial;
        state.dash_started_from_ground = false;
        this.SetState(player, state, this.STATE_GROUND_HOLD, "ground_hold_entered");
        this.Log("[XNP GR GROUND] ground_hold_entered ent=" + this.GetEntityIndexSafe(player).tostring());
        return true;
    },

    function LeaveGroundHold(player, state, reason)
    {
        if (state == null || state.state_name != this.STATE_GROUND_HOLD) { return; }
        this.SetState(player, state, this.STATE_GROUND_IDLE, reason);
    },

    function StartGroundDash(player, state, mode)
    {
        if (state == null) { return false; }
        local now = this.GetCurrentTime();
        if (!this.IsValidGroundDashStartContext(player, state, now, mode)) { return false; }
        if (!this.StartGRDashStrike(player, state, mode))
        {
            state.dash_started_from_ground = false;
            return false;
        }
        state.ground_activation_consumed = true;
        state.normal_consumed_press_serial = state.normal_press_serial;
        if (mode == "attack") { this.Log("[XNP GR GROUND] ground_attack_dash_started ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring()); }
        else { this.Log("[XNP GR GROUND] ground_normal_dash_started ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring()); }
        return true;
    },

    function CancelAirHoldOnGroundContact(player, state)
    {
        if (state == null) { return; }
        if (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN)
        {
            this.DisableSlowFall(player, state, "ground_contact");
            this.HideOverlay(player, state);
            this.ClearCenter(player);
            this.SetState(player, state, this.STATE_GROUND_IDLE, "air_hold_cancelled_ground_contact");
            this.Log("[XNP GR GATE] air_hold_cancelled ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=ground_contact");
        }
        state.air_session_attack_count = 0;
        state.slash_qualified_this_dash = false;
        state.aerial_chain_available = false;
        state.aerial_chain_charges = 0;
        state.aerial_chain_dash_free = false;
    },

    function CanStartSkill(player, state, now, skillPressed)
    {
        return this.TryEnterAirHoldFromHeldAirborneKey(player, state, now);
    },

    function GetMaxHealthSafe(player)
    {
        local maxHealth = this.ReadIntProp(player, "m_iMaxHealth", 0);
        if (maxHealth <= 0) { maxHealth = 100; }
        return maxHealth;
    },

    function GetPainPillsDecayRate()
    {
        try
        {
            return Convars.GetFloat("pain_pills_decay_rate");
        }
        catch (error)
        {
        }
        return 0.27;
    },

    function GetTempHealthRewardAmount(targetType)
    {
        if (targetType == "tank") { return this.Settings.tank_hit_temp_health_amount.tointeger(); }
        if (targetType == "witch") { return this.Settings.witch_hit_temp_health_amount.tointeger(); }
        return this.Settings.special_hit_temp_health_amount.tointeger();
    },

    function ApplyTemporaryHealthReward(player, victim, requestedAmount, sourceType, targetType)
    {
        if (!this.Settings.special_hit_temp_health_enabled) { return 0; }
        if (!this.IsEligibleSurvivor(player)) { return 0; }
        local permanentHealth = this.GetHealthSafe(player);
        local maxHealth = this.GetMaxHealthSafe(player);
        if (maxHealth <= 0) { maxHealth = 100; }
        local capacity = maxHealth - permanentHealth;
        if (capacity < 0.0) { capacity = 0.0; }
        local now = this.GetCurrentTime();
        local rawBuffer = this.ReadFloatProp(player, "m_healthBuffer", 0.0);
        local bufferTime = this.ReadFloatProp(player, "m_healthBufferTime", now);
        local decayRate = this.GetPainPillsDecayRate();
        local elapsed = now - bufferTime;
        if (elapsed < 0.0) { elapsed = 0.0; }
        local currentBuffer = rawBuffer - elapsed * decayRate;
        if (currentBuffer < 0.0) { currentBuffer = 0.0; }
        local newBuffer = currentBuffer + requestedAmount;
        if (newBuffer > capacity) { newBuffer = capacity; }
        local applied = newBuffer - currentBuffer;
        if (applied < 0.0) { applied = 0.0; }
        if (applied > 0.0)
        {
            this.SetFloatProp(player, "m_healthBuffer", newBuffer);
            this.SetFloatProp(player, "m_healthBufferTime", now);
            this.RecordPostContactTemporaryReward(player, applied, sourceType, targetType);
        }
        this.Log("temp_health_reward attacker=" + this.GetEntityIndexSafe(player).tostring() + " target=" + this.GetEntityIndexSafe(victim).tostring() + " type=" + targetType + " source=" + sourceType + " requested=" + requestedAmount.tostring() + " applied=" + applied.tostring() + " buffer_before=" + currentBuffer.tostring() + " buffer_after=" + newBuffer.tostring());
        return applied.tointeger();
    },

    function ResetCooldownForSpecialHit(attacker, victim, state, sourceType, specialType)
    {
        return false;
    },

    function MarkSpecialHitHudFlash(state, tempGain)
    {
        if (state == null) { return; }
        state.skill_charge_hud_next_update_time = 0.0;
    },

    function ApplySpecialImpact(attacker, victim, state, sourceType, specialType)
    {
        if (!this.IsUsableEntity(victim)) { return false; }
        if (specialType == "tank")
        {
            if (sourceType == "melee")
            {
                this.Log("[XNP GR TANK COMBO] ordinary_melee_no_stagger target=" + this.GetEntityIndexSafe(victim).tostring());
                return true;
            }
            return true;
        }
        if (specialType == "witch") { return false; }
        local direction = null;
        local attackerOrigin = this.GetOriginSafe(attacker);
        local victimOrigin = this.GetOriginSafe(victim);
        if (attackerOrigin != null && victimOrigin != null)
        {
            direction = this.NormalizeVector(Vector(victimOrigin.x - attackerOrigin.x, victimOrigin.y - attackerOrigin.y, 0.0));
        }
        if (direction == null) { direction = Vector(1.0, 0.0, 0.0); }
        local horizontal = this.Settings.special_melee_knockback_horizontal;
        local vertical = this.Settings.special_melee_knockback_vertical;
        if (sourceType == "attack_dash")
        {
            horizontal = this.Settings.special_dash_knockback_horizontal;
            vertical = this.Settings.special_dash_knockback_vertical;
        }
        this.ApplyVelocity(victim, Vector(direction.x * horizontal, direction.y * horizontal, vertical));
        if (sourceType == "attack_dash" && this.Settings.special_dash_impact_stagger_enabled)
        {
            try
            {
                victim.Stagger(attacker);
            }
            catch (error)
            {
            }
        }
        return true;
    },

    function GetTankMeleeComboKey(attacker, tank)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(tank).tostring();
    },

    function GetTankMeleeComboMultiplier(stage)
    {
        if (stage <= 1) { return this.Settings.XNP_GR_TANK_MELEE_COMBO_MULTIPLIER_1; }
        if (stage == 2) { return this.Settings.XNP_GR_TANK_MELEE_COMBO_MULTIPLIER_2; }
        return this.Settings.XNP_GR_TANK_MELEE_COMBO_MULTIPLIER_3;
    },

    function GetTankMeleeAttackKey(attacker, tank, attackId)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(tank).tostring() + ":" + attackId.tostring();
    },

    function IsTankComboExtraDamageGuarded(attacker, tank)
    {
        local key = this.GetTankMeleeComboKey(attacker, tank);
        if (!(key in this.TankComboExtraDamageGuard)) { return false; }
        if (this.GetCurrentTime() > this.TankComboExtraDamageGuard[key])
        {
            delete this.TankComboExtraDamageGuard[key];
            return false;
        }
        return true;
    },

    function MarkTankComboExtraDamageGuard(attacker, tank)
    {
        this.TankComboExtraDamageGuard[this.GetTankMeleeComboKey(attacker, tank)] <- this.GetCurrentTime() + 0.35;
    },

    function LogTankComboRejectOnce(attacker, tank, attackId, reason, detail)
    {
        local key = this.GetTankMeleeAttackKey(attacker, tank, attackId) + ":" + reason;
        local now = this.GetCurrentTime();
        if (key in this.TankComboRejectLogDedup && now < this.TankComboRejectLogDedup[key]) { return; }
        this.TankComboRejectLogDedup[key] <- now + this.Settings.XNP_GR_TANK_MELEE_PROCESSED_TTL;
        local suffix = detail;
        if (suffix != "") { suffix = " " + suffix; }
        this.Log("[XNP GR TANK COMBO] callback_rejected reason=" + reason + " attack_id=" + attackId.tostring() + suffix);
    },

    function CleanupTankMeleeRuntimeGuards(now)
    {
        foreach (tableRef in [this.TankComboExtraDamageGuard, this.ProcessedTankMeleeAttackIds, this.TankX2SparkDedup, this.SkillAttackTankSparkDedup, this.TankComboRejectLogDedup])
        {
            local expired = [];
            foreach (key, untilTime in tableRef)
            {
                if (now >= untilTime) { expired.append(key); }
            }
            foreach (key in expired)
            {
                if (key in tableRef) { delete tableRef[key]; }
            }
        }
    },

    function HandleTankOrdinaryMeleeCombo(attacker, tank, state, attackId, damageAmount)
    {
        if (state == null || attackId <= 0 || damageAmount <= 0.0) { return false; }
        if (!this.IsTankTarget(tank)) { return false; }
        if (this.IsTankComboExtraDamageGuarded(attacker, tank))
        {
            this.LogTankComboRejectOnce(attacker, tank, attackId, "extra_damage_guard", "");
            return false;
        }
        if (damageAmount <= this.Settings.XNP_GR_TANK_MELEE_IMPLAUSIBLE_BASE_MAX)
        {
            this.LogTankComboRejectOnce(attacker, tank, attackId, "implausible_base_damage", "base=" + damageAmount.tostring());
            return false;
        }
        local attackKey = this.GetTankMeleeAttackKey(attacker, tank, attackId);
        local now = this.GetCurrentTime();
        if (attackKey in this.ProcessedTankMeleeAttackIds && now < this.ProcessedTankMeleeAttackIds[attackKey])
        {
            this.LogTankComboRejectOnce(attacker, tank, attackId, "duplicate_attack_id", "");
            return false;
        }
        this.ProcessedTankMeleeAttackIds[attackKey] <- now + this.Settings.XNP_GR_TANK_MELEE_PROCESSED_TTL;
        local key = this.GetTankMeleeComboKey(attacker, tank);
        local stage = 1;
        if (key in state.tank_melee_combo)
        {
            local data = state.tank_melee_combo[key];
            if (data != null && now <= data.expires && data.attack_id != attackId)
            {
                stage = data.stage + 1;
                if (stage > 3) { stage = 3; }
            }
        }
        state.tank_melee_combo[key] <- { stage = stage, attack_id = attackId, expires = now + this.Settings.XNP_GR_TANK_MELEE_COMBO_RESET_SECONDS };
        local multiplier = this.GetTankMeleeComboMultiplier(stage);
        local extraDamage = damageAmount * (multiplier - 1.0);
        local applied = false;
        if (extraDamage > 0.0)
        {
            this.MarkTankComboExtraDamageGuard(attacker, tank);
            this.MarkInternalDamage(attacker, tank);
            applied = this.ApplyDamageToTarget(tank, attacker, extraDamage);
        }
        this.HandleX2OrdinaryMeleeHit(attacker, tank, state, attackId, damageAmount, multiplier);
        this.PlayMeleeImpactFX(attacker, tank, "tank", attackId, "melee");
        if (multiplier >= 2.0 && extraDamage > 0.0 && applied)
        {
            this.Log("[XNP GR TANK COMBO] x2_confirmed attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + this.GetEntityIndexSafe(tank).tostring() + " attack_id=" + attackId.tostring() + " base=" + damageAmount.tostring() + " extra=" + extraDamage.tostring());
            this.PlayPrimaryMeleeSparkOnce(attacker, tank, "tank", attackId);
        }
        else
        {
            this.Log("[XNP GR FX] x2_spark_skipped target=" + this.GetEntityIndexSafe(tank).tostring() + " attack_id=" + attackId.tostring() + " multiplier=" + multiplier.tostring());
        }
        this.Log("[XNP GR TANK COMBO] melee_hit attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + this.GetEntityIndexSafe(tank).tostring() + " attack_id=" + attackId.tostring() + " stage=" + stage.tostring() + " multiplier=" + multiplier.tostring() + " base=" + damageAmount.tostring() + " extra=" + extraDamage.tostring() + " applied=" + applied.tostring() + " no_stagger=true");
        if (multiplier >= 2.0)
        {
            this.ApplyTemporaryHealthReward(attacker, tank, this.Settings.tank_hit_temp_health_amount.tointeger(), "tank_combo_x2", "tank");
        }
        return true;
    },

    function GetTeammateComboKey(attacker, teammate)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(teammate).tostring();
    },

    function GetTeammateComboAttackKey(attacker, teammate, attackId)
    {
        return this.GetTeammateComboKey(attacker, teammate) + ":" + attackId.tostring();
    },

    function GetTeammateComboMultiplier(stage)
    {
        if (stage <= 1) { return this.Settings.XNP_GR_TEAMMATE_COMBO_MULTIPLIER_1; }
        if (stage == 2) { return this.Settings.XNP_GR_TEAMMATE_COMBO_MULTIPLIER_2; }
        return this.Settings.XNP_GR_TEAMMATE_COMBO_MULTIPLIER_3;
    },

    function IsTeammateComboExtraDamageGuarded(attacker, teammate)
    {
        local key = this.GetTeammateComboKey(attacker, teammate);
        if (!(key in this.TeammateComboExtraDamageGuard)) { return false; }
        if (this.GetCurrentTime() > this.TeammateComboExtraDamageGuard[key])
        {
            delete this.TeammateComboExtraDamageGuard[key];
            return false;
        }
        return true;
    },

    function ApplyGuardedTeammateComboExtraDamage(attacker, teammate, damage)
    {
        if (!this.IsValidTeammateTarget(attacker, teammate) || damage <= 0.0) { return false; }
        local key = this.GetTeammateComboKey(attacker, teammate);
        this.TeammateComboExtraDamageGuard[key] <- this.GetCurrentTime() + 0.35;
        this.MarkInternalDamage(attacker, teammate);
        local weapon = this.GetActiveWeapon(attacker);
        try
        {
            teammate.TakeDamageEx(weapon, attacker, weapon, Vector(0.0, 0.0, 0.0), this.GetOriginSafe(teammate), damage, 128);
            return true;
        }
        catch (error)
        {
        }
        try
        {
            teammate.TakeDamage(damage, 128, attacker);
            return true;
        }
        catch (error2)
        {
        }
        return false;
    },

    function HandleTeammateMeleeCombo(attacker, teammate, state, attackId, damageAmount, sourceType)
    {
        if (state == null || attackId <= 0 || damageAmount <= 0.0) { return false; }
        if (!this.IsValidTeammateTarget(attacker, teammate)) { return false; }
        if (this.IsTeammateComboExtraDamageGuarded(attacker, teammate)) { return false; }
        local attackKey = this.GetTeammateComboAttackKey(attacker, teammate, attackId);
        local now = this.GetCurrentTime();
        if (attackKey in this.ProcessedTeammateMeleeAttackIds && now < this.ProcessedTeammateMeleeAttackIds[attackKey]) { return false; }
        this.ProcessedTeammateMeleeAttackIds[attackKey] <- now + this.Settings.XNP_GR_TEAMMATE_COMBO_PROCESSED_TTL;
        local pairKey = this.GetTeammateComboKey(attacker, teammate);
        local stage = 1;
        if (pairKey in this.TeammateComboState)
        {
            local previous = this.TeammateComboState[pairKey];
            if (previous != null && now <= previous.expires_at && previous.attack_id != attackId)
            {
                stage = previous.stage + 1;
                if (stage > 3) { stage = 3; }
            }
        }
        local multiplier = this.GetTeammateComboMultiplier(stage);
        this.TeammateComboState[pairKey] <-
        {
            attacker = attacker,
            victim = teammate,
            stage = stage,
            attack_id = attackId,
            expires_at = now + this.Settings.XNP_GR_TEAMMATE_COMBO_RESET_SECONDS,
        };
        local extraDamage = damageAmount * (multiplier - 1.0);
        local applied = false;
        if (extraDamage > 0.0)
        {
            applied = this.ApplyGuardedTeammateComboExtraDamage(attacker, teammate, extraDamage);
        }
        if (multiplier >= 2.0)
        {
            this.ApplyTemporaryHealthReward(attacker, teammate, this.Settings.tank_hit_temp_health_amount.tointeger(), "teammate_combo_x2", "teammate");
        }
        this.Log("[XNP GR TEAM COMBO] hit attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " victim=" + this.GetEntityIndexSafe(teammate).tostring() + " source=" + sourceType + " attack_id=" + attackId.tostring() + " stage=" + stage.tostring() + " multiplier=" + multiplier.tostring() + " real_ff_base=" + damageAmount.tostring() + " extra=" + extraDamage.tostring() + " applied=" + applied.tostring());
        return true;
    },

    function CleanupTeammateComboRuntime(now)
    {
        foreach (tableRef in [this.TeammateComboExtraDamageGuard, this.ProcessedTeammateMeleeAttackIds, this.TeammateComboRejectLogDedup, this.MeleePrimarySparkDedup])
        {
            local expired = [];
            foreach (key, untilTime in tableRef)
            {
                if (now >= untilTime) { expired.append(key); }
            }
            foreach (key in expired)
            {
                if (key in tableRef) { delete tableRef[key]; }
            }
        }
        local stalePairs = [];
        foreach (key, data in this.TeammateComboState)
        {
            if (data == null || now > data.expires_at || !this.IsUsableEntity(data.attacker) || !this.IsUsableEntity(data.victim))
            {
                stalePairs.append(key);
            }
        }
        foreach (key in stalePairs)
        {
            if (key in this.TeammateComboState) { delete this.TeammateComboState[key]; }
        }
    },

    function ClearTeammateComboForPlayer(player)
    {
        local playerIndex = this.GetEntityIndexSafe(player);
        if (playerIndex < 0) { return; }
        local stalePairs = [];
        foreach (key, data in this.TeammateComboState)
        {
            if (data == null || this.GetEntityIndexSafe(data.attacker) == playerIndex || this.GetEntityIndexSafe(data.victim) == playerIndex)
            {
                stalePairs.append(key);
            }
        }
        foreach (key in stalePairs)
        {
            if (key in this.TeammateComboState) { delete this.TeammateComboState[key]; }
        }
    },

    function HandleQualifiedSpecialHit(attacker, victim, sourceType, attackId, damageAmount)
    {
        if (attackId <= 0 || damageAmount <= 0.0) { return false; }
        if (!this.IsEligibleSurvivor(attacker)) { return false; }
        if (!this.IsQualifiedSpecialInfected(victim)) { return false; }
        local state = this.GetPlayerState(attacker);
        if (state == null) { return false; }
        local specialType = this.GetSpecialInfectedType(victim);
        local key = this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(victim).tostring() + ":" + sourceType + ":" + attackId.tostring();
        if (key in this.SpecialHitDedup) { return false; }
        this.SpecialHitDedup[key] <- this.GetCurrentTime() + 1.0;
        local requestedTemp = this.GetTempHealthRewardAmount(specialType);
        if (specialType == "tank" && sourceType == "melee")
        {
            requestedTemp = 0;
        }
        local tempApplied = this.ApplyTemporaryHealthReward(attacker, victim, requestedTemp, sourceType, specialType);
        this.GrantSkillChargesFromQualifiedHit(attacker, victim, specialType, sourceType, attackId);
        this.MarkSpecialHitHudFlash(state, tempApplied);
        this.ApplySpecialImpact(attacker, victim, state, sourceType, specialType);
        if (!(specialType == "tank" && sourceType == "melee"))
        {
            this.PlayMeleeImpactFX(attacker, victim, specialType, attackId, sourceType);
        }
        if (sourceType == "attack_dash")
        {
            this.PlaySkillTargetDoubleSpark(attacker, victim, specialType, attackId, sourceType);
        }
        this.PlayExplosionSoundOnce(attacker, victim, specialType, attackId, sourceType);
        this.Log("special_hit_qualified attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + this.GetEntityIndexSafe(victim).tostring() + " type=" + specialType + " source=" + sourceType + " attack_id=" + attackId.tostring());
        this.TryGrantAerialChain(attacker, victim, state, sourceType, specialType);
        return true;
    },

    function GetOrdinaryMeleeTargetType(victim)
    {
        local className = this.GetClassname(victim);
        if (className == "infected") { return "common"; }
        if (className == "witch") { return "witch"; }
        return this.GetSpecialType(victim);
    },

    function GetQualifiedOrdinaryMeleeAttackId(attacker, state)
    {
        if (state == null || !this.IsEligibleSurvivor(attacker)) { return 0; }
        if (!this.IsMeleeWeapon(this.GetActiveWeapon(attacker))) { return 0; }
        local attackId = state.melee_swing_active_token;
        if (attackId <= 0) { return 0; }
        local age = this.GetCurrentTime() - state.melee_attack_started_at;
        if (age < 0.0 || age > this.Settings.XNP_GR_WITCH_MELEE_EVENT_WINDOW) { return 0; }
        return attackId;
    },

    function GetDamageGuardKey(attacker, victim)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(victim).tostring();
    },

    function IsWitchComboDamageGuarded(attacker, victim)
    {
        return this.GetDamageGuardKey(attacker, victim) in this.WitchComboDamageGuard;
    },

    function IsX2ExtraDamageGuarded(attacker, victim)
    {
        return this.GetDamageGuardKey(attacker, victim) in this.X2ExtraDamageGuard;
    },

    function ApplyGuardedWitchComboDamage(attacker, witch, damage, lethal)
    {
        if (!this.IsUsableEntity(attacker) || !this.IsUsableEntity(witch) || damage <= 0.0) { return false; }
        local key = this.GetDamageGuardKey(attacker, witch);
        this.WitchComboDamageGuard[key] <- true;
        local applied = false;
        try
        {
            witch.TakeDamage(damage, 4, attacker);
            applied = true;
        }
        catch (error)
        {
            try
            {
                witch.TakeDamageEx(attacker, attacker, null, Vector(0, 0, 0), this.GetOriginSafe(witch), damage, 4);
                applied = true;
            }
            catch (error2)
            {
                this.Log("[XNP GR WITCH COMBO] controlled_damage_failed witch=" + this.GetEntityIndexSafe(witch).tostring() + " lethal=" + lethal.tostring() + " error=" + error2);
            }
        }
        if (key in this.WitchComboDamageGuard) { delete this.WitchComboDamageGuard[key]; }
        return applied;
    },

    function ApplyGuardedX2ExtraDamage(attacker, victim, damage)
    {
        if (!this.IsUsableEntity(attacker) || !this.IsUsableEntity(victim) || damage <= 0.0) { return false; }
        local key = this.GetDamageGuardKey(attacker, victim);
        this.X2ExtraDamageGuard[key] <- true;
        local applied = false;
        try
        {
            victim.TakeDamage(damage, 4, attacker);
            applied = true;
        }
        catch (error)
        {
            try
            {
                victim.TakeDamageEx(attacker, attacker, null, Vector(0, 0, 0), this.GetOriginSafe(victim), damage, 4);
                applied = true;
            }
            catch (error2)
            {
                this.Log("[XNP GR X2] extra_damage_failed attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + this.GetEntityIndexSafe(victim).tostring() + " error=" + error2);
            }
        }
        if (key in this.X2ExtraDamageGuard) { delete this.X2ExtraDamageGuard[key]; }
        return applied;
    },

    function GetWitchComboStageMultiplier(stage)
    {
        if (stage <= 1) { return this.Settings.XNP_GR_WITCH_MELEE_STAGE_1_MULTIPLIER; }
        if (stage == 2) { return this.Settings.XNP_GR_WITCH_MELEE_STAGE_2_MULTIPLIER; }
        return this.Settings.XNP_GR_WITCH_MELEE_STAGE_3_MULTIPLIER;
    },

    function GetX2OverdriveForPlayer(player)
    {
        local playerIndex = this.GetEntityIndexSafe(player);
        local key = playerIndex.tostring();
        if (playerIndex < 0 || !(key in this.X2MeleeOverdrive)) { return null; }
        local data = this.X2MeleeOverdrive[key];
        if (data == null || !data.active || data.owner != player) { return null; }
        if (this.GetCurrentTime() >= data.expires_at) { return null; }
        return data;
    },

    function IsX2MeleeOverdriveActiveForPlayer(player)
    {
        return this.GetX2OverdriveForPlayer(player) != null;
    },

    function SpawnX2MeleeLightFlash(attacker, target, effectId)
    {
        if (!this.IsUsableEntity(target) || !this.Settings.dash_skill_fx_use_light_flash) { return false; }
        local origin = this.GetTargetCenter(target);
        if (origin == null) { origin = this.GetOriginSafe(target); }
        if (origin == null) { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        local name = this.MakeUniqueFxName("xnp_gr_x2_melee_light", targetIndex, effectId, "flash");
        local light = null;
        try
        {
            light = SpawnEntityFromTable("light_dynamic",
            {
                targetname = name,
                origin = origin,
                _light = "255 220 96 255",
                brightness = "4",
                distance = "160",
                style = "0",
            });
        }
        catch (error)
        {
            light = null;
        }
        if (!this.IsUsableEntity(light)) { return false; }
        try { DoEntFire(name, "TurnOn", "", 0.0, attacker, attacker); } catch (error2) {}
        try { DoEntFire(name, "Kill", "", 0.16, null, null); } catch (error3) {}
        return true;
    },

    function PlayX2MeleeSparkFeedback(attacker, target, targetType, attackId, overdrive)
    {
        if (overdrive == null || attackId <= 0 || !this.IsUsableEntity(target)) { return false; }
        local effectId = (overdrive.activation_id * 100000) + attackId;
        local sparked = false;
        sparked = this.PlayPrimaryMeleeSparkOnce(attacker, target, targetType, attackId);
        local flashed = this.SpawnX2MeleeLightFlash(attacker, target, effectId);
        this.Log("[XNP GR X2] melee_spark attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + this.GetEntityIndexSafe(target).tostring() + " type=" + targetType + " swing=" + attackId.tostring() + " bundles=2");
        return sparked || flashed;
    },

    function RefreshX2OverdriveAdrenaline(player, overdrive, now, reason)
    {
        if (overdrive == null || !overdrive.active || !this.IsEligibleSurvivor(player)) { return false; }
        local remaining = overdrive.expires_at - now;
        if (remaining <= 0.0) { return false; }
        try
        {
            player.UseAdrenaline(remaining);
            overdrive.adrenaline_last_refresh = now;
            overdrive.adrenaline_next_refresh = now + this.Settings.XNP_GR_X2_ADRENALINE_REFRESH_INTERVAL;
            this.Log("[XNP GR X2] adrenaline_refresh attacker=" + this.GetEntityIndexSafe(player).tostring() + " expires_at=" + overdrive.expires_at.tostring() + " reason=" + reason);
            return true;
        }
        catch (error)
        {
            this.Log("[XNP GR X2] adrenaline_refresh_failed attacker=" + this.GetEntityIndexSafe(player).tostring() + " error=" + error);
        }
        return false;
    },

    function MaintainX2OverdriveIcon(player, state, overdrive, now)
    {
        if (overdrive == null || !overdrive.active || state == null || now < overdrive.icon_next_refresh) { return; }
        local shown = this.ShowOverlay(player, state);
        if (shown)
        {
            if (!overdrive.icon_visible)
            {
                this.Log("[XNP GR X2 ICON] shown attacker=" + this.GetEntityIndexSafe(player).tostring() + " until=" + overdrive.expires_at.tostring());
            }
            else
            {
                this.Log("[XNP GR X2 ICON] maintained attacker=" + this.GetEntityIndexSafe(player).tostring());
            }
            overdrive.icon_visible = true;
        }
        overdrive.icon_next_refresh = now + this.Settings.XNP_GR_X2_ICON_REFRESH_INTERVAL;
    },

    function StartX2MeleeOverdrive(player, sourceWitch, attackId)
    {
        if (!this.Settings.XNP_GR_X2_OVERDRIVE_ENABLED || !this.IsEligibleSurvivor(player)) { return false; }
        local playerIndex = this.GetEntityIndexSafe(player);
        if (playerIndex < 0) { return false; }
        local now = this.GetCurrentTime();
        this.X2OverdriveSerial += 1;
        local data =
        {
            active = true,
            owner = player,
            started_at = now,
            expires_at = now + this.Settings.XNP_GR_X2_OVERDRIVE_DURATION,
            source_witch = this.GetEntityIndexSafe(sourceWitch),
            activation_attack_id = attackId,
            activation_id = this.X2OverdriveSerial,
            icon_visible = false,
            icon_next_refresh = now,
            adrenaline_last_refresh = 0.0,
            adrenaline_next_refresh = now,
            processed_hits = {},
        };
        this.X2MeleeOverdrive[playerIndex.tostring()] <- data;
        local state = this.GetPlayerState(player);
        this.MaintainX2OverdriveIcon(player, state, data, now);
        this.RefreshX2OverdriveAdrenaline(player, data, now, "started");
        this.Log("[XNP GR X2] started attacker=" + playerIndex.tostring() + " witch=" + data.source_witch.tostring() + " expires_at=" + data.expires_at.tostring());
        return true;
    },

    function ExpireX2MeleeOverdrive(key, overdrive, reason)
    {
        if (overdrive == null) { return; }
        local player = overdrive.owner;
        overdrive.active = false;
        overdrive.processed_hits = {};
        if (this.IsUsableEntity(player))
        {
            local state = this.GetPlayerState(player);
            if (state != null && state.state_name != this.STATE_AIR_HOLD && state.state_name != this.STATE_AIR_HOLD_CHAIN)
            {
                this.ForceHideOverlay(player, state);
            }
            this.Log("[XNP GR X2 ICON] hidden attacker=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
            this.Log("[XNP GR X2] expired attacker=" + this.GetEntityIndexSafe(player).tostring() + " duration=" + this.Settings.XNP_GR_X2_OVERDRIVE_DURATION.tostring());
        }
        if (key in this.X2MeleeOverdrive) { delete this.X2MeleeOverdrive[key]; }
    },

    function ClearX2MeleeOverdriveForPlayer(player, reason)
    {
        local key = this.GetEntityIndexSafe(player).tostring();
        if (!(key in this.X2MeleeOverdrive)) { return; }
        this.ExpireX2MeleeOverdrive(key, this.X2MeleeOverdrive[key], reason);
    },

    function ClearAllX2MeleeOverdrives(reason)
    {
        local keys = [];
        foreach (key, data in this.X2MeleeOverdrive) { keys.append(key); }
        foreach (key in keys)
        {
            if (key in this.X2MeleeOverdrive) { this.ExpireX2MeleeOverdrive(key, this.X2MeleeOverdrive[key], reason); }
        }
        this.X2MeleeOverdrive = {};
    },

    function MaintainX2MeleeOverdrives(now)
    {
        local expired = [];
        foreach (key, data in this.X2MeleeOverdrive)
        {
            if (data == null || !data.active || !this.IsEligibleSurvivor(data.owner) || now >= data.expires_at)
            {
                expired.append(key);
                continue;
            }
            local state = this.GetPlayerState(data.owner);
            this.MaintainX2OverdriveIcon(data.owner, state, data, now);
            if (now >= data.adrenaline_next_refresh)
            {
                this.RefreshX2OverdriveAdrenaline(data.owner, data, now, "maintain");
            }
        }
        foreach (key in expired)
        {
            if (key in this.X2MeleeOverdrive) { this.ExpireX2MeleeOverdrive(key, this.X2MeleeOverdrive[key], "expired"); }
        }
    },

    function HandleX2OrdinaryMeleeHit(attacker, victim, state, attackId, damageAmount, existingMultiplier)
    {
        local overdrive = this.GetX2OverdriveForPlayer(attacker);
        if (overdrive == null || state == null || attackId <= 0 || damageAmount <= 0.0) { return false; }
        local targetIndex = this.GetEntityIndexSafe(victim);
        if (targetIndex < 0) { return false; }
        local hitKey = attackId.tostring() + ":" + targetIndex.tostring();
        if (hitKey in overdrive.processed_hits) { return true; }
        overdrive.processed_hits[hitKey] <- true;
        local targetType = this.GetOrdinaryMeleeTargetType(victim);
        if (targetType == "") { return false; }
        this.PlayX2MeleeSparkFeedback(attacker, victim, targetType, attackId, overdrive);
        this.RefreshX2OverdriveAdrenaline(attacker, overdrive, this.GetCurrentTime(), "melee_hit");
        if (targetType == "witch") { return true; }
        local extraMultiplier = this.Settings.XNP_GR_X2_OVERDRIVE_MELEE_MULTIPLIER - existingMultiplier;
        if (extraMultiplier <= 0.0 || this.GetHealthSafe(victim) <= 0) { return true; }
        local extraDamage = damageAmount * extraMultiplier;
        local applied = this.ApplyGuardedX2ExtraDamage(attacker, victim, extraDamage);
        this.Log("[XNP GR X2] extra_damage attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + targetIndex.tostring() + " base=" + damageAmount.tostring() + " existing_multiplier=" + existingMultiplier.tostring() + " extra=" + extraDamage.tostring() + " applied=" + applied.tostring());
        return true;
    },

    function GetOrCreateWitchMeleeCombo(witch)
    {
        local witchIndex = this.GetEntityIndexSafe(witch);
        if (witchIndex < 0) { return null; }
        local key = witchIndex.tostring();
        if (key in this.WitchMeleeCombo)
        {
            local current = this.WitchMeleeCombo[key];
            if (current != null && current.witch == witch && !current.processed) { return current; }
        }
        this.WitchComboSerial += 1;
        local data =
        {
            witch = witch,
            witch_index = witchIndex,
            qualified_hit_count = 0,
            last_swing_token = 0,
            last_attacker = -1,
            last_hit_time = 0.0,
            stage = 0,
            processed = false,
            serial = this.WitchComboSerial,
            processed_hits = {},
        };
        this.WitchMeleeCombo[key] <- data;
        return data;
    },

    function CleanupWitchMeleeCombos()
    {
        local expired = [];
        foreach (key, data in this.WitchMeleeCombo)
        {
            if (data == null || !this.IsUsableEntity(data.witch) || this.GetHealthSafe(data.witch) <= 0 || data.processed)
            {
                expired.append(key);
            }
        }
        foreach (key in expired)
        {
            if (key in this.WitchMeleeCombo) { delete this.WitchMeleeCombo[key]; }
        }
    },

    function TryHandleWitchOrdinaryMeleeDamage(data)
    {
        if (!this.Settings.XNP_GR_WITCH_MELEE_COMBO_ENABLED || data == null || typeof data != "table") { return null; }
        local witch = this.GetDamageTableValue(data, "Victim", null);
        if (this.GetClassname(witch) != "witch" || this.GetHealthSafe(witch) <= 0) { return null; }
        local attacker = this.GetDamageTableValue(data, "Attacker", null);
        if (!this.IsEligibleSurvivor(attacker)) { return null; }
        if (this.IsWitchComboDamageGuarded(attacker, witch) || this.IsX2ExtraDamageGuarded(attacker, witch)) { return true; }
        if (this.IsMarkedInternalDamage(attacker, witch) || this.IsDamageFromActiveDashContext(attacker, witch)) { return null; }
        local state = this.GetPlayerState(attacker);
        if (state == null || state.state_name == this.STATE_AIR_DASH) { return null; }
        local rawDamage = this.GetDamageTableValue(data, "DamageDone", 0.0).tofloat();
        local damageType = this.GetDamageTableValue(data, "DamageType", -1).tointeger();
        if (rawDamage <= 0.0 || (damageType >= 0 && (damageType & 4) == 0)) { return null; }
        local attackId = this.GetQualifiedOrdinaryMeleeAttackId(attacker, state);
        if (attackId <= 0) { return null; }
        if (this.IsNativeMeleeEventFromAttackDashContext(attacker, witch, state, rawDamage)) { return null; }

        local combo = this.GetOrCreateWitchMeleeCombo(witch);
        if (combo == null) { return null; }
        local attackerIndex = this.GetEntityIndexSafe(attacker);
        local hitKey = attackerIndex.tostring() + ":" + attackId.tostring();
        if (hitKey in combo.processed_hits) { return false; }
        combo.processed_hits[hitKey] <- true;
        combo.last_swing_token = attackId;
        combo.last_attacker = attackerIndex;
        combo.last_hit_time = this.GetCurrentTime();
        combo.qualified_hit_count += 1;
        local required = this.Settings.XNP_GR_WITCH_MELEE_HITS_REQUIRED.tointeger();
        if (combo.qualified_hit_count > required) { combo.qualified_hit_count = required; }
        combo.stage = combo.qualified_hit_count;
        local stageMultiplier = this.GetWitchComboStageMultiplier(combo.stage);
        local effectiveMultiplier = stageMultiplier;
        if (this.IsX2MeleeOverdriveActiveForPlayer(attacker) && effectiveMultiplier < this.Settings.XNP_GR_X2_OVERDRIVE_MELEE_MULTIPLIER)
        {
            effectiveMultiplier = this.Settings.XNP_GR_X2_OVERDRIVE_MELEE_MULTIPLIER;
        }
        local lethal = combo.stage >= required;
        local currentHealth = this.GetHealthSafe(witch);
        local requestedDamage = rawDamage * effectiveMultiplier;
        local appliedDamage = requestedDamage;
        if (!lethal && appliedDamage >= currentHealth) { appliedDamage = currentHealth - 1; }
        if (appliedDamage < 0.0) { appliedDamage = 0.0; }

        local x2AlreadyActive = this.IsX2MeleeOverdriveActiveForPlayer(attacker);
        this.HandleQualifiedSpecialHit(attacker, witch, "melee", attackId, rawDamage);
        this.HandleX2OrdinaryMeleeHit(attacker, witch, state, attackId, rawDamage, effectiveMultiplier);
        if (lethal)
        {
            if (!x2AlreadyActive)
            {
                this.PlaySkillTargetDoubleSpark(attacker, witch, "witch", (combo.serial * 100000) + attackId, "witch_combo_lethal");
            }
            local lethalDamage = 99999.0;
            local lethalApplied = this.ApplyGuardedWitchComboDamage(attacker, witch, lethalDamage, true);
            local killed = lethalApplied && (!this.IsUsableEntity(witch) || this.GetHealthSafe(witch) <= 0);
            combo.processed = true;
            this.Log("[XNP GR WITCH COMBO] hit witch=" + combo.witch_index.tostring() + " attacker=" + attackerIndex.tostring() + " hit=3 stage=3 multiplier=2 lethal=true killed=" + killed.tostring());
            if (killed) { this.StartX2MeleeOverdrive(attacker, witch, attackId); }
            else { this.Log("[XNP GR WITCH COMBO] lethal_damage_failed witch=" + combo.witch_index.tostring() + " attacker=" + attackerIndex.tostring()); }
            local comboKey = combo.witch_index.tostring();
            if (comboKey in this.WitchMeleeCombo) { delete this.WitchMeleeCombo[comboKey]; }
            return false;
        }

        local applied = true;
        if (appliedDamage > 0.0)
        {
            applied = this.ApplyGuardedWitchComboDamage(attacker, witch, appliedDamage, false);
        }
        this.Log("[XNP GR WITCH COMBO] hit witch=" + combo.witch_index.tostring() + " attacker=" + attackerIndex.tostring() + " hit=" + combo.stage.tostring() + " stage=" + combo.stage.tostring() + " multiplier=" + stageMultiplier.tostring() + " raw=" + rawDamage.tostring() + " applied=" + appliedDamage.tostring() + " nonlethal=true success=" + applied.tostring());
        return false;
    },

    function MarkSlashQualifiedHit(player, state, target, targetType)
    {
        if (state == null) { return false; }
        if (!this.Settings.skill_chain_requires_qualified_special_hit) { return false; }
        if (state.dash_mode != "attack" || state.state_name != this.STATE_AIR_DASH) { return false; }
        if (state.dash_started_from_ground) { return false; }
        if (!this.IsSpecialHealTargetType(targetType)) { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        if (targetIndex < 0) { return false; }
        state.slash_qualified_this_dash = true;
        state.slash_qualified_target = targetIndex;
        state.slash_qualified_type = targetType;
        this.Log("[XNP GR CHAIN] slash_qualified ent=" + this.GetEntityIndexSafe(player).tostring() + " air_session=" + state.air_session_id.tostring() + " slash=" + state.current_slash_index.tostring() + " target=" + targetIndex.tostring() + " type=" + targetType);
        return true;
    },

    function TryGrantAerialChain(attacker, victim, state, sourceType, specialType)
    {
        if (state != null)
        {
            if (state.dash_started_from_ground) { return false; }
            state.aerial_chain_available = false;
            state.aerial_chain_charges = 0;
            state.aerial_chain_dash_free = false;
        }
        return true;
    },

    function ConsumeAerialChainForHold(player, state, now)
    {
        if (state != null)
        {
            state.aerial_chain_available = false;
            state.aerial_chain_charges = 0;
            state.aerial_chain_dash_free = false;
        }
        return false;
    },

    function CleanupSpecialHitDedup(now)
    {
        local expired = [];
        foreach (key, untilTime in this.SpecialHitDedup)
        {
            if (now > untilTime) { expired.append(key); }
        }
        foreach (key in expired)
        {
            delete this.SpecialHitDedup[key];
        }
    },

    function MakeDashDamageContextKey(attacker, victim)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(victim).tostring();
    },

    function RegisterDashDamageContext(attacker, victim, nonce)
    {
        if (nonce <= 0 || !this.IsUsableEntity(attacker) || !this.IsUsableEntity(victim)) { return; }
        local key = this.MakeDashDamageContextKey(attacker, victim);
        this.DashDamageContext[key] <- {
            attacker = this.GetEntityIndexSafe(attacker),
            victim = this.GetEntityIndexSafe(victim),
            nonce = nonce,
            source = "attack_dash",
            expires = this.GetCurrentTime() + 0.30,
            logged = false,
        };
    },

    function IsDamageFromActiveDashContext(attacker, victim)
    {
        local key = this.MakeDashDamageContextKey(attacker, victim);
        if (!(key in this.DashDamageContext)) { return false; }
        local ctx = this.DashDamageContext[key];
        if (this.GetCurrentTime() > ctx.expires)
        {
            delete this.DashDamageContext[key];
            return false;
        }
        if (!ctx.logged)
        {
            ctx.logged = true;
            this.Log("melee_event_suppressed_by_dash_context attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + this.GetEntityIndexSafe(victim).tostring() + " nonce=" + ctx.nonce.tostring());
        }
        return true;
    },

    function CleanupDashDamageContext(now)
    {
        local expired = [];
        foreach (key, ctx in this.DashDamageContext)
        {
            if (now > ctx.expires) { expired.append(key); }
        }
        foreach (key in expired)
        {
            delete this.DashDamageContext[key];
        }
    },

    function GetUserIDParam(params, key)
    {
        if (params == null || typeof params != "table" || !(key in params)) { return 0; }
        try { return params[key].tointeger(); } catch (error) {}
        return 0;
    },

    function GetPlayerFromEventUserID(userid)
    {
        if (userid <= 0) { return null; }
        try { return GetPlayerFromUserID(userid); } catch (error) {}
        return null;
    },

    function PrintCenter(player, text)
    {
        if (!this.Settings.center_text_enabled) { return; }
        try { ClientPrint(player, 4, text); } catch (error) {}
    },

    function ClearCenter(player)
    {
        try { ClientPrint(player, 4, ""); } catch (error) {}
    },

    function FormatOneDecimal(value)
    {
        if (value < 0.0) { value = 0.0; }
        local scaled = (value * 10.0 + 0.5).tointeger();
        local whole = scaled / 10;
        local frac = scaled - (whole * 10);
        return whole.tostring() + "." + frac.tostring();
    },

    function GetSkillChargeNextSeconds(state, now)
    {
        if (state == null) { return -1; }
        local maxCharges = this.GetSkillChargeMax();
        if (state.skill_charges >= maxCharges) { return -1; }
        local remaining = state.skill_charge_next_at - now;
        if (remaining < 0.0) { remaining = 0.0; }
        local seconds = remaining.tointeger();
        if (remaining > seconds.tofloat()) { seconds += 1; }
        if (seconds < 1) { seconds = 1; }
        local maxSeconds = this.Settings.skill_charge_recharge_seconds.tointeger();
        if (maxSeconds < 1) { maxSeconds = 8; }
        if (seconds > maxSeconds) { seconds = maxSeconds; }
        return seconds;
    },

    function RepairSkillChargeTimerIfNeeded(player, state, now)
    {
        if (state == null || !this.Settings.skill_charge_system_enabled) { return; }
        local maxCharges = this.GetSkillChargeMax();
        if (state.skill_charges >= maxCharges) { return; }
        if (state.skill_charge_next_at <= 0.0)
        {
            state.skill_charge_next_at = now + this.Settings.skill_charge_recharge_seconds;
            state.skill_charge_hud_next_update_time = 0.0;
            if (!state.skill_charge_timer_repair_logged)
            {
                state.skill_charge_timer_repair_logged = true;
                this.Log("[XNP GR HUD] charge_timer_repaired ent=" + this.GetEntityIndexSafe(player).tostring() + " next_at=" + state.skill_charge_next_at.tostring());
            }
        }
    },

    function BuildSkillChargeHUDText(state, now)
    {
        local maxCharges = this.GetSkillChargeMax();
        local charges = state.skill_charges;
        if (charges < 0) { charges = 0; }
        if (charges > maxCharges) { charges = maxCharges; }
        local bar = "";
        for (local i = 0; i < maxCharges; i += 1)
        {
            if (i < charges) { bar += this.Settings.skill_charge_hud_full_symbol; }
            else { bar += this.Settings.skill_charge_hud_empty_symbol; }
        }
        local text = this.Settings.skill_charge_hud_label + " [" + bar + "]";
        if (this.Settings.skill_charge_hud_show_next_seconds && charges < maxCharges)
        {
            local seconds = this.GetSkillChargeNextSeconds(state, now);
            if (seconds > 0)
            {
                text += " " + this.Settings.skill_charge_hud_next_label + " " + seconds.tostring() + this.Settings.skill_charge_hud_seconds_suffix;
            }
        }
        return text;
    },

    function ShouldShowSkillChargeHUD(player, state, now)
    {
        if (!this.Settings.skill_charge_hud_enabled || state == null || !this.IsHumanPlayer(player)) { return false; }
        if (!this.IsEligibleSurvivor(player)) { return false; }
        local weapon = this.GetActiveWeapon(player);
        local melee = this.IsMeleeWeapon(weapon);
        local wasMelee = state.skill_charge_last_weapon_is_melee;
        if (wasMelee && !melee && state.skill_charges >= this.GetSkillChargeMax())
        {
            state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
            state.skill_charge_hud_next_update_time = 0.0;
        }
        state.skill_charge_last_weapon_is_melee = melee;
        if (melee && this.Settings.skill_charge_hud_show_when_melee) { return true; }
        if (state.skill_charges < this.GetSkillChargeMax() && this.Settings.skill_charge_hud_show_when_incomplete) { return true; }
        return now < state.skill_charge_hud_visible_until;
    },

    function UpdateSkillChargeHUD(player, state, now)
    {
        if (state == null) { return; }
        this.UpdateSkillChargeRecharge(player, state, now);
        this.RepairSkillChargeTimerIfNeeded(player, state, now);
        if (!this.ShouldShowSkillChargeHUD(player, state, now))
        {
            this.HideSkillHUD(player, state);
            return;
        }
        if (now < state.skill_charge_hud_next_update_time) { return; }
        state.skill_charge_hud_next_update_time = now + this.Settings.skill_charge_hud_update_interval;
        local text = this.BuildSkillChargeHUDText(state, now);
        local seconds = this.GetSkillChargeNextSeconds(state, now);
        if (text == state.skill_charge_hud_last_text && seconds == state.skill_charge_hud_last_seconds && state.skill_charge_hud_last_visible && !state.skill_charge_hud_hidden) { return; }
        state.skill_charge_hud_last_text = text;
        state.skill_charge_hud_last_seconds = seconds;
        state.skill_charge_hud_last_visible = true;
        state.skill_charge_hud_hidden = false;
        try
        {
            ClientPrint(player, 4, text);
            this.Log("[XNP GR HUD] charge_visible ent=" + this.GetEntityIndexSafe(player).tostring() + " text=" + text);
        }
        catch (error)
        {
        }
    },

    function UpdateSkillHUD(player, state, now)
    {
        this.UpdateSkillChargeHUD(player, state, now);
    },

    function HideSkillHUD(player, state)
    {
        if (state == null || state.skill_charge_hud_hidden) { return; }
        state.skill_charge_hud_hidden = true;
        state.skill_charge_hud_last_text = "";
        state.skill_charge_hud_last_seconds = -1;
        state.skill_charge_hud_last_visible = false;
        try
        {
            ClientPrint(player, 4, "");
            this.Log("[XNP GR HUD] charge_hidden ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=hidden");
        }
        catch (error)
        {
        }
    },

    function GetOverlayTargetName(player)
    {
        return "xnp_gr_air_overlay_" + this.GetEntityIndexSafe(player).tostring();
    },

    function EnsureOverlay(player, state)
    {
        if (!this.Settings.overlay_enabled || state == null) { return null; }
        if (this.IsUsableEntity(state.overlay_entity)) { return state.overlay_entity; }
        state.overlay_targetname = this.GetOverlayTargetName(player);
        try
        {
            state.overlay_entity = SpawnEntityFromTable("env_screenoverlay",
            {
                targetname = state.overlay_targetname,
                OverlayName1 = this.OverlayMaterial,
                OverlayTime1 = this.Settings.overlay_time.tostring(),
            });
        }
        catch (error)
        {
            state.overlay_entity = null;
        }
        return state.overlay_entity;
    },

    function ShowOverlay(player, state)
    {
        local overlay = this.EnsureOverlay(player, state);
        if (!this.IsUsableEntity(overlay)) { return false; }
        try
        {
            DoEntFire(state.overlay_targetname, "StartOverlays", "", 0.0, player, player);
            return true;
        }
        catch (error) {}
        return false;
    },

    function HideOverlay(player, state)
    {
        if (this.IsX2MeleeOverdriveActiveForPlayer(player)) { return; }
        this.ForceHideOverlay(player, state);
    },

    function ForceHideOverlay(player, state)
    {
        if (state == null || state.overlay_targetname == "") { return; }
        try { DoEntFire(state.overlay_targetname, "StopOverlays", "", 0.0, player, player); } catch (error) {}
        try { DoEntFire(state.overlay_targetname, "Kill", "", 0.05, null, null); } catch (error2) {}
        state.overlay_entity = null;
        state.overlay_targetname = "";
    },

    function EnableSlowFall(player, state, reason)
    {
        if (state == null) { return; }
        if (!state.slow_fall_active)
        {
            this.Log("slow_fall_enabled ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
        }
        state.slow_fall_active = true;
    },

    function DisableSlowFall(player, state, reason)
    {
        if (state == null || !state.slow_fall_active) { return; }
        state.slow_fall_active = false;
        this.Log("slow_fall_disabled ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
    },

    function ApplySlowFall(player, state)
    {
        if (state == null || !state.slow_fall_active || state.state_name != this.STATE_AIR_HOLD) { return; }
        local vx = this.ReadFloatProp(player, "m_vecVelocity[0]", 0.0);
        local vy = this.ReadFloatProp(player, "m_vecVelocity[1]", 0.0);
        local vz = this.ReadFloatProp(player, "m_vecVelocity[2]", 0.0);
        if (vz < this.Settings.slow_fall_max_down_speed)
        {
            this.ApplyVelocity(player, Vector(vx, vy, this.Settings.slow_fall_max_down_speed));
        }
    },

    function ArmFallProtection(player, state, source)
    {
        if ((!this.Settings.skill_fall_protection_enabled && !this.Settings.skill_fall_guard_enabled) || state == null) { return; }
        local now = this.GetCurrentTime();
        state.fall_protection_active = true;
        state.fall_damage_guard_active = true;
        state.fall_protection_air_until = now + this.Settings.skill_fall_protection_air_grace;
        state.fall_protection_until = state.fall_protection_air_until;
        state.fall_guard_active = true;
        state.fall_guard_session = state.air_session_nonce;
        state.fall_guard_until = now + this.Settings.skill_fall_guard_max_session_seconds;
        state.fall_guard_ground_until = 0.0;
        state.fall_guard_landed = false;
        state.fall_guard_prelanding_reset_done = false;
        state.fall_guard_cushion_used = false;
        state.fall_guard_hook_seen = false;
        state.fall_guard_last_damage_type = -1;
        state.fall_guard_last_damage_amount = 0.0;
        state.fall_guard_health_before = this.GetHealthSafe(player);
        state.fall_guard_health_after = state.fall_guard_health_before;
        state.fall_protection_ground_contact_time = 0.0;
        state.fall_protection_ground_until = 0.0;
        state.fall_protection_pending_finish = false;
        state.fall_protection_source = source;
        state.fall_protection_session = state.air_session_nonce;
        state.fall_protection_consumed_logged = false;
        state.fall_protection_block_logged = false;
        state.fall_protection_failure_logged = false;
        this.ClearFallRuntimeRescueState(state);

        this.Log("[XNP GR FALL90] guard_armed ent=" + this.GetEntityIndexSafe(player).tostring() + " session=" + state.fall_protection_session.tostring() + " until=" + state.fall_guard_until.tostring() + " reason=" + source);
        if (!state.fall_protection_armed_logged)
        {
            state.fall_protection_armed_logged = true;
            this.Log("fall_guard_armed ent=" + this.GetEntityIndexSafe(player).tostring() + " session=" + state.fall_protection_session.tostring() + " until=" + state.fall_guard_until.tostring() + " source=" + source);
        }
    },

    function BeginFallProtectionGroundGrace(player, state)
    {
        if ((!this.Settings.skill_fall_protection_enabled && !this.Settings.skill_fall_guard_enabled) || state == null || !state.fall_damage_guard_active) { return; }
        local now = this.GetCurrentTime();
        state.fall_protection_ground_contact_time = now;
        state.fall_protection_ground_until = now + this.Settings.skill_fall_guard_ground_grace;
        state.fall_protection_until = state.fall_protection_ground_until;
        state.fall_guard_ground_until = state.fall_protection_ground_until;
        state.fall_guard_landed = true;
        state.fall_protection_pending_finish = true;
        this.ResetFallVelocityFields(player, state);
        this.Log("fall_guard_ground_grace ent=" + this.GetEntityIndexSafe(player).tostring() + " until=" + state.fall_protection_ground_until.tostring());
    },

    function MaintainFallProtection(player, state)
    {
        if ((!this.Settings.skill_fall_protection_enabled && !this.Settings.skill_fall_guard_enabled) || state == null || !state.fall_damage_guard_active) { return; }
        local now = this.GetCurrentTime();
        if (state.fall_guard_active)
        {
            this.ResetFallVelocityFields(player, state);
            this.TryFallGuardPhysicalCushion(player, state);
            this.TryPrelandingFallVelocityReset(player, state);
        }
        if (now > state.fall_protection_until || now > state.fall_guard_until)
        {
            this.ConsumeFallProtection(player, state);
            return;
        }
    },

    function ConsumeFallProtection(player, state)
    {
        if (state == null || !state.fall_protection_active) { return; }
        state.fall_protection_active = false;
        state.fall_damage_guard_active = false;
        state.fall_guard_active = false;
        state.fall_protection_pending_finish = false;
        this.ClearFallRuntimeRescueState(state);

        this.Log("[XNP GR FALL90] guard_released ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=consume");
        if (!state.fall_protection_consumed_logged)
        {
            state.fall_protection_consumed_logged = true;
            this.Log("fall_guard_released ent=" + this.GetEntityIndexSafe(player).tostring() + " session=" + state.fall_protection_session.tostring());
        }
        state.fall_protection_armed_logged = false;
    },

    function ResetFallVelocityFields(player, state)
    {
        if (state == null || !state.fall_guard_active) { return; }
        this.ClampFallVelocityProp(player, state, "m_flFallVelocity");
        this.ClampFallVelocityProp(player, state, "m_Local.m_flFallVelocity");
    },

    function TryPrelandingFallVelocityReset(player, state)
    {
        if (state == null || state.fall_guard_prelanding_reset_done || this.IsOnGround(player)) { return; }
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return; }
        local endPos = origin + Vector(0, 0, -this.Settings.skill_fall_guard_prelanding_distance);
        if (this.GRTraceBlockedByWorld(origin, endPos, player, null))
        {
            state.fall_guard_prelanding_reset_done = true;
            this.ResetFallVelocityFields(player, state);
            this.Log("fall_velocity_prelanding_reset ent=" + this.GetEntityIndexSafe(player).tostring() + " session=" + state.fall_protection_session.tostring());
        }
    },

    function GetGroundTraceDistance(player, distance)
    {
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return null; }
        local trace =
        {
            start = origin,
            end = origin + Vector(0, 0, -distance),
            ignore = player,
        };
        try
        {
            TraceLine(trace);
        }
        catch (error)
        {
            return null;
        }
        if (!("hit" in trace) || !trace.hit) { return null; }
        if (!("fraction" in trace)) { return distance; }
        return distance * trace.fraction;
    },

    function TryFallGuardPhysicalCushion(player, state)
    {
        if (!this.Settings.skill_fall_guard_physical_cushion_enabled || state == null || state.fall_guard_cushion_used) { return false; }
        if (this.IsOnGround(player)) { return false; }
        local vz = this.ReadFloatProp(player, "m_vecVelocity[2]", 0.0);
        if (vz > -this.Settings.skill_fall_guard_cushion_trigger_speed) { return false; }
        local groundDistance = this.GetGroundTraceDistance(player, this.Settings.skill_fall_guard_cushion_trace_distance);
        if (groundDistance == null || groundDistance > this.Settings.skill_fall_guard_cushion_trace_distance) { return false; }
        local vx = this.ReadFloatProp(player, "m_vecVelocity[0]", 0.0);
        local vy = this.ReadFloatProp(player, "m_vecVelocity[1]", 0.0);
        local newZ = -this.Settings.skill_fall_guard_cushion_max_down_speed;
        if (vz > newZ) { return false; }
        state.fall_guard_cushion_used = true;
        this.ApplyVelocity(player, Vector(vx, vy, newZ));
        this.Log("fall_guard_physical_cushion ent=" + this.GetEntityIndexSafe(player).tostring() + " session=" + state.fall_protection_session.tostring() + " before_z=" + vz.tostring() + " after_z=" + newZ.tostring() + " ground_distance=" + groundDistance.tostring());
        return true;
    },

    function ClampFallVelocityProp(player, state, propName)
    {
        local before = this.ReadFloatProp(player, propName, null);
        if (before == null) { return false; }
        if (before <= this.Settings.skill_fall_protection_max_velocity) { return false; }
        if (!this.SetFloatProp(player, propName, this.Settings.skill_fall_protection_max_velocity)) { return false; }
        if (state.fall_velocity_clamp_count < 2)
        {
            state.fall_velocity_clamp_count += 1;
            this.Log("fall_velocity_clamped ent=" + this.GetEntityIndexSafe(player).tostring() + " session=" + state.fall_protection_session.tostring() + " prop=" + propName + " before=" + before.tostring() + " after=" + this.Settings.skill_fall_protection_max_velocity.tostring());
        }
        return true;
    },

    function IsFallProtectionWindowActive(state)
    {
        if (state == null || !state.fall_protection_active) { return false; }
        return this.GetCurrentTime() <= state.fall_protection_until;
    },

    function GetDamageTableValue(data, key, fallback)
    {
        if (data != null && typeof data == "table" && key in data) { return data[key]; }
        return fallback;
    },

    function GetParryTransactionList(playerIndex, createIfMissing)
    {
        if (playerIndex < 0) { return null; }
        local key = playerIndex.tostring();
        if (!(key in this.ParryDamageTransactions))
        {
            if (!createIfMissing) { return null; }
            this.ParryDamageTransactions[key] <- [];
        }
        return this.ParryDamageTransactions[key];
    },

    function ArmParryDamageTransaction(player, rock, rockIndex, attackId, method, origin, previousOrigin, velocity, model)
    {
        if (!this.Settings.XNP_GR_PARRY_DAMAGE_GUARD_ENABLED) { return null; }
        local playerIndex = this.GetEntityIndexSafe(player);
        if (playerIndex < 0 || rockIndex < 0) { return null; }
        local transactions = this.GetParryTransactionList(playerIndex, true);
        local maxTransactions = this.Settings.XNP_GR_PARRY_MAX_TRANSACTIONS_PER_PLAYER.tointeger();
        if (maxTransactions < 1) { maxTransactions = 1; }
        while (transactions.len() >= maxTransactions)
        {
            transactions.remove(0);
        }
        local now = this.GetCurrentTime();
        this.ParryDamageTransactionSerial += 1;
        local transaction =
        {
            id = this.ParryDamageTransactionSerial,
            player_handle = player,
            player_index = playerIndex,
            rock_handle = rock,
            rock_index = rockIndex,
            rock_class = "tank_rock",
            rock_model = model,
            rock_origin = origin,
            rock_previous_origin = previousOrigin,
            rock_velocity = velocity,
            attack_id = attackId,
            intercept_method = method,
            armed_at = now,
            expires_at = now + this.Settings.XNP_GR_PARRY_TRANSACTION_SECONDS,
            strict_expires_at = now + this.Settings.XNP_GR_PARRY_WORLD_FALLBACK_SECONDS,
            hp_snapshot = this.GetHealthSafe(player),
            buffer_snapshot = this.GetCurrentTemporaryHealthBuffer(player),
            contact_confirmed = true,
            contact_point = origin,
            player_incapacitated_before = this.ReadIntProp(player, "m_isIncapacitated", 0) != 0,
            rock_damage_blocked_count = 0,
            unattributed_damage_events = 0,
            rock_damage_handled = false,
            post_hurt_corrected = false,
            post_contact_skill_cost_hp = 0,
            post_contact_skill_cost_temp = 0.0,
            post_contact_reward_events = [],
            reward_masking_detected = false,
            destroy_verified = false,
            committed = true,
        };
        transactions.append(transaction);
        this.Log("[XNP GR PARRY GUARD] armed player=" + playerIndex.tostring() + " rock=" + rockIndex.tostring() + " attack_id=" + attackId.tostring() + " hp=" + transaction.hp_snapshot.tostring() + " buffer=" + transaction.buffer_snapshot.tostring());
        return transaction;
    },

    function MarkParryTransactionDestroyVerified(playerIndex, rockIndex, attackId)
    {
        local transactions = this.GetParryTransactionList(playerIndex, false);
        if (transactions == null) { return false; }
        local matched = false;
        for (local i = transactions.len() - 1; i >= 0; i -= 1)
        {
            local transaction = transactions[i];
            if (transaction.rock_index != rockIndex || transaction.attack_id != attackId) { continue; }
            transaction.destroy_verified = true;
            matched = true;
            break;
        }
        return matched;
    },

    function GetParryTransactionForRock(playerIndex, rockIndex, attackId)
    {
        local transactions = this.GetParryTransactionList(playerIndex, false);
        if (transactions == null) { return null; }
        for (local i = transactions.len() - 1; i >= 0; i -= 1)
        {
            local transaction = transactions[i];
            if (transaction.rock_index == rockIndex && transaction.attack_id == attackId) { return transaction; }
        }
        return null;
    },

    function RefreshParryTransactionDestroyState(transaction)
    {
        if (transaction == null || typeof transaction != "table") { return false; }
        if (transaction.destroy_verified) { return true; }
        if (transaction.committed && !this.IsUsableEntity(transaction.rock_handle))
        {
            transaction.destroy_verified = true;
        }
        return transaction.destroy_verified;
    },

    function IsParryResidualDamageTypeExcluded(damageType)
    {
        if (damageType == null) { return false; }
        local value = -1;
        try { value = damageType.tointeger(); } catch (error) { return false; }
        if (value < 0) { return false; }
        if ((value & 32) != 0) { return true; }
        if ((value & 8) != 0) { return true; }
        if ((value & 64) != 0) { return true; }
        if ((value & 1048576) != 0) { return true; }
        if ((value & 2097152) != 0) { return true; }
        return false;
    },

    function IsParryTransactionNearPlayer(transaction, player)
    {
        if (transaction == null || !this.IsUsableEntity(player)) { return false; }
        local playerCenter = this.GetTargetCenter(player);
        if (playerCenter == null) { playerCenter = this.GetOriginSafe(player); }
        if (playerCenter == null || transaction.rock_origin == null) { return false; }
        local startPos = transaction.rock_previous_origin;
        if (startPos == null) { startPos = transaction.rock_origin; }
        local endPos = transaction.rock_origin;
        if (transaction.rock_velocity != null)
        {
            endPos = transaction.rock_origin + Vector(
                transaction.rock_velocity.x * this.Settings.XNP_GR_ROCK_PREDICTION_SECONDS,
                transaction.rock_velocity.y * this.Settings.XNP_GR_ROCK_PREDICTION_SECONDS,
                transaction.rock_velocity.z * this.Settings.XNP_GR_ROCK_PREDICTION_SECONDS
            );
        }
        return this.DistancePointToSegment(playerCenter, startPos, endPos) <= this.Settings.XNP_GR_PARRY_TRAJECTORY_MATCH_RADIUS;
    },

    function IsStrongParryRockDamageSource(transaction, attacker, inflictor)
    {
        if (transaction == null) { return false; }
        if (attacker == transaction.rock_handle || inflictor == transaction.rock_handle) { return true; }
        foreach (source in [attacker, inflictor])
        {
            if (!this.IsUsableEntity(source)) { continue; }
            if (this.GetClassname(source) != "tank_rock") { continue; }
            if (this.GetEntityIndexSafe(source) == transaction.rock_index) { return true; }
        }
        return false;
    },

    function FindParryResidualDamageMatch(data, victim, now)
    {
        if (!this.Settings.XNP_GR_PARRY_DAMAGE_GUARD_ENABLED) { return null; }
        local playerIndex = this.GetEntityIndexSafe(victim);
        local transactions = this.GetParryTransactionList(playerIndex, false);
        if (transactions == null) { return null; }
        local attacker = this.GetDamageTableValue(data, "Attacker", null);
        local inflictor = this.GetDamageTableValue(data, "Inflictor", null);
        local damageType = this.GetDamageTableValue(data, "DamageType", -1);
        if (this.IsParryResidualDamageTypeExcluded(damageType)) { return null; }
        for (local i = transactions.len() - 1; i >= 0; i -= 1)
        {
            local transaction = transactions[i];
            if (!transaction.committed || transaction.rock_damage_handled || now > transaction.expires_at) { continue; }
            this.RefreshParryTransactionDestroyState(transaction);
            if (this.IsStrongParryRockDamageSource(transaction, attacker, inflictor))
            {
                return { transaction = transaction, match_type = "rock_source" };
            }
            if (!transaction.contact_confirmed || now > transaction.strict_expires_at) { continue; }
            if (this.IsUsableEntity(attacker) || this.IsUsableEntity(inflictor)) { continue; }
            if (!this.IsParryTransactionNearPlayer(transaction, victim)) { continue; }
            return { transaction = transaction, match_type = "world_unknown_strict" };
        }
        return null;
    },

    function RecordPostContactSkillCost(player, costSnapshot)
    {
        if (!this.IsEligibleSurvivor(player) || costSnapshot == null || typeof costSnapshot != "table") { return; }
        local transactions = this.GetParryTransactionList(this.GetEntityIndexSafe(player), false);
        if (transactions == null) { return; }
        local now = this.GetCurrentTime();
        local hpSpent = "hp_spent" in costSnapshot ? costSnapshot.hp_spent : 0;
        local tempSpent = "temp_spent" in costSnapshot ? costSnapshot.temp_spent : 0.0;
        foreach (transaction in transactions)
        {
            if (!transaction.committed || now > transaction.expires_at || !transaction.contact_confirmed) { continue; }
            transaction.post_contact_skill_cost_hp += hpSpent;
            transaction.post_contact_skill_cost_temp += tempSpent;
            transaction.post_contact_reward_events.append({ type = "skill_cost", at = now, hp = hpSpent, temp = tempSpent });
            this.Log("[XNP GR PARRY LEDGER] post_contact_cost player=" + transaction.player_index.tostring() + " rock=" + transaction.rock_index.tostring() + " attack_id=" + transaction.attack_id.tostring() + " hp=" + hpSpent.tostring() + " temp=" + tempSpent.tostring());
        }
    },

    function RecordPostContactTemporaryReward(player, appliedAmount, sourceType, targetType)
    {
        if (!this.IsEligibleSurvivor(player) || appliedAmount <= 0) { return; }
        local transactions = this.GetParryTransactionList(this.GetEntityIndexSafe(player), false);
        if (transactions == null) { return; }
        local now = this.GetCurrentTime();
        foreach (transaction in transactions)
        {
            if (!transaction.committed || now > transaction.expires_at || !transaction.contact_confirmed) { continue; }
            transaction.post_contact_reward_events.append({ type = "temp_reward", at = now, amount = appliedAmount, source = sourceType, target = targetType });
            this.Log("[XNP GR PARRY LEDGER] post_contact_reward player=" + transaction.player_index.tostring() + " rock=" + transaction.rock_index.tostring() + " attack_id=" + transaction.attack_id.tostring() + " amount=" + appliedAmount.tostring() + " source=" + sourceType + " target=" + targetType);
        }
    },

    function GetParryLedgerRewardSurviving(transaction, now)
    {
        if (transaction == null || !("post_contact_reward_events" in transaction)) { return 0.0; }
        local total = 0.0;
        local decayRate = this.GetPainPillsDecayRate();
        foreach (entry in transaction.post_contact_reward_events)
        {
            if (entry.type != "temp_reward") { continue; }
            local age = now - entry.at;
            if (age < 0.0) { age = 0.0; }
            local surviving = entry.amount - age * decayRate;
            if (surviving > 0.0) { total += surviving; }
        }
        return total;
    },

    function GetParryLedgerExpectedHealth(transaction)
    {
        if (transaction == null) { return 0; }
        local expected = transaction.hp_snapshot - transaction.post_contact_skill_cost_hp;
        if (expected < 1) { expected = 1; }
        return expected;
    },

    function GetParryLedgerExpectedTemp(transaction, now)
    {
        if (transaction == null) { return 0.0; }
        local age = now - transaction.armed_at;
        if (age < 0.0) { age = 0.0; }
        local expected = transaction.buffer_snapshot - (age * this.GetPainPillsDecayRate()) - transaction.post_contact_skill_cost_temp + this.GetParryLedgerRewardSurviving(transaction, now);
        if (expected < 0.0) { expected = 0.0; }
        return expected;
    },

    function CleanupParryDamageTransactions(now)
    {
        local emptyKeys = [];
        foreach (playerKey, transactions in this.ParryDamageTransactions)
        {
            for (local i = transactions.len() - 1; i >= 0; i -= 1)
            {
                if (now > transactions[i].expires_at)
                {
                    transactions.remove(i);
                }
            }
            if (transactions.len() <= 0) { emptyKeys.append(playerKey); }
        }
        foreach (playerKey in emptyKeys)
        {
            if (playerKey in this.ParryDamageTransactions) { delete this.ParryDamageTransactions[playerKey]; }
        }
    },

    function ClearParryDamageTransactions(reason)
    {
        this.ParryDamageTransactions = {};
        this.ParryDamageTransactionSerial = 0;
        this.Log("[XNP GR PARRY GUARD] cleared reason=" + reason);
    },

    function IsPostHurtWorldUnknown(params, attacker)
    {
        if (this.IsUsableEntity(attacker)) { return false; }
        if ("type" in params && this.IsParryResidualDamageTypeExcluded(params.type)) { return false; }
        if (!("weapon" in params)) { return true; }
        if (params.weapon == null) { return true; }
        local weapon = params.weapon.tostring();
        return weapon == "" || weapon == "world" || weapon == "worldspawn" || weapon == "tank_rock";
    },

    function FindPostHurtParryTransaction(params, victim, attacker, now)
    {
        if (!this.IsPostHurtWorldUnknown(params, attacker)) { return null; }
        local transactions = this.GetParryTransactionList(this.GetEntityIndexSafe(victim), false);
        if (transactions == null) { return null; }
        for (local i = transactions.len() - 1; i >= 0; i -= 1)
        {
            local transaction = transactions[i];
            if (!transaction.committed || transaction.rock_damage_handled || now > transaction.strict_expires_at) { continue; }
            if (!this.RefreshParryTransactionDestroyState(transaction)) { continue; }
            if (!this.IsParryTransactionNearPlayer(transaction, victim)) { continue; }
            return transaction;
        }
        return null;
    },

    function TryCorrectParryResidualPostHurt(params, victim, attacker)
    {
        if (!this.IsSurvivorPlayer(victim) || params == null || typeof params != "table") { return false; }
        local transaction = this.FindPostHurtParryTransaction(params, victim, attacker, this.GetCurrentTime());
        if (transaction == null) { return false; }
        local damage = this.GetDamageAmountFromParams(params);
        if (damage <= 0.0) { return false; }
        if (this.IsPlayerDead(victim) || this.ReadIntProp(victim, "m_isIncapacitated", 0) != 0) { return false; }
        local now = this.GetCurrentTime();
        local expectedHealth = this.GetParryLedgerExpectedHealth(transaction);
        local expectedBuffer = this.GetParryLedgerExpectedTemp(transaction, now);
        local currentHealth = this.GetHealthSafe(victim);
        local currentBuffer = this.GetCurrentTemporaryHealthBuffer(victim);
        transaction.rock_damage_handled = true;
        local restoreHealth = currentHealth;
        local restoreBuffer = currentBuffer;
        if (currentHealth < expectedHealth) { restoreHealth = expectedHealth; }
        if (currentBuffer + 0.01 < expectedBuffer) { restoreBuffer = expectedBuffer; }
        if (restoreHealth == currentHealth && restoreBuffer == currentBuffer)
        {
            this.Log("[XNP GR PARRY GUARD] post_hurt_exact_restore_not_needed player=" + transaction.player_index.tostring() + " rock=" + transaction.rock_index.tostring() + " attack_id=" + transaction.attack_id.tostring() + " original=" + damage.tostring());
            return true;
        }
        transaction.post_hurt_corrected = true;
        if (restoreHealth != currentHealth) { this.SetHealthSafe(victim, restoreHealth); }
        if (restoreBuffer != currentBuffer) { this.SetCurrentTemporaryHealthBuffer(victim, restoreBuffer); }
        this.Log("[XNP GR PARRY GUARD] post_hurt_corrected player=" + transaction.player_index.tostring() + " rock=" + transaction.rock_index.tostring() + " attack_id=" + transaction.attack_id.tostring() + " original=" + damage.tostring() + " hp_before_fix=" + currentHealth.tostring() + " hp_after=" + restoreHealth.tostring() + " buffer_before_fix=" + currentBuffer.tostring() + " buffer_after=" + restoreBuffer.tostring() + " exact_restore=true");
        return true;
    },

    function ClearFall98State(state)
    {
        if (state == null) { return; }
        state.fall98_active = false;
        state.fall98_until = 0.0;
        state.fall_guard_until = 0.0;
        state.fall98_skill_nonce = 0;
        state.fall98_skill_name = "";
        state.fall98_expired_logged = true;
        state.fall98_residual_reapply_active = false;
    },

    function StartFall98Window(player, state, skillName, nonce, now)
    {
        if (state == null || nonce <= 0) { return false; }
        state.fall98_active = true;
        state.fall98_until = now + this.Settings.XNP_GR_FALL98_WINDOW_SECONDS;
        state.fall_guard_until = state.fall98_until;
        state.fall98_skill_nonce = nonce;
        state.fall98_skill_name = skillName;
        state.fall98_expired_logged = false;
        this.Log("[XNP GR FALL98] window_started ent=" + this.GetEntityIndexSafe(player).tostring() + " skill=" + skillName + " nonce=" + nonce.tostring() + " until=" + state.fall98_until.tostring());
        return true;
    },

    function IsFall98WindowActive(state, now)
    {
        if (state == null || !state.fall98_active) { return false; }
        return now <= state.fall98_until;
    },

    function MaintainFall98Window(player, state, now)
    {
        if (state == null || !state.fall98_active) { return; }
        if (now <= state.fall98_until) { return; }
        if (!state.fall98_expired_logged)
        {
            this.Log("[XNP GR FALL98] window_expired ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.fall98_skill_nonce.tostring());
        }
        this.ClearFall98State(state);
    },

    function ScaleFall98ResidualDamage(rawDamage)
    {
        local ratio = this.Settings.XNP_GR_FALL98_REMAINING_RATIO;
        if (ratio < 0.0) { ratio = 0.0; }
        if (ratio > 1.0) { ratio = 1.0; }
        local residual = (rawDamage * ratio).tointeger();
        local minDamage = this.Settings.XNP_GR_FALL98_MIN_DAMAGE.tointeger();
        if (residual < minDamage) { residual = minDamage; }
        return residual;
    },

    function ApplyFall98ResidualDamage(victim, state, rawDamage, residual)
    {
        if (state == null || !this.IsUsableEntity(victim)) { return false; }
        state.fall98_residual_reapply_active = true;
        local applied = false;
        this.MarkInternalDamage(victim, victim);
        try
        {
            victim.TakeDamage(residual.tofloat(), 32, victim);
            applied = true;
        }
        catch (error) {}
        if (!applied)
        {
            try
            {
                victim.TakeDamageEx(victim, victim, null, Vector(0, 0, 0), this.GetOriginSafe(victim), residual.tofloat(), 32);
                applied = true;
            }
            catch (error2) {}
        }
        state.fall98_residual_reapply_active = false;
        if (applied)
        {
            this.Log("[XNP GR FALL98] residual_applied ent=" + this.GetEntityIndexSafe(victim).tostring() + " original=" + rawDamage.tostring() + " residual=" + residual.tostring() + " ratio=0.02 method=block_and_reapply");
        }
        else
        {
            this.Log("[XNP GR FALL98] residual_failed ent=" + this.GetEntityIndexSafe(victim).tostring() + " raw=" + rawDamage.tostring() + " residual=" + residual.tostring());
        }
        return applied;
    },
    function IsFallDamageTable(data, victim)
    {
        local attacker = this.GetDamageTableValue(data, "Attacker", null);
        local inflictor = this.GetDamageTableValue(data, "Inflictor", null);
        if (attacker == victim) { return false; }
        if (this.IsUsableEntity(attacker) || this.IsUsableEntity(inflictor)) { return false; }
        local damageType = this.GetDamageTableValue(data, "DamageType", -1);
        if (damageType == null || damageType < 0 || (damageType & 32) == 0) { return false; }
        return true;
    },

    function GetSkillFallImmunityKey(player)
    {
        return this.GetEntityIndexSafe(player).tostring();
    },

    function GetSkillFallImmunity(player)
    {
        local key = this.GetSkillFallImmunityKey(player);
        if (key == "-1" || !(key in this.SkillFallImmunity)) { return null; }
        return this.SkillFallImmunity[key];
    },

    function ArmSkillFallImmunity(player, state, mode, nonce, now)
    {
        if (!this.Settings.skill_fall_immunity_enabled || !this.IsEligibleSurvivor(player) || state == null || nonce <= 0) { return false; }
        local playerIndex = this.GetEntityIndexSafe(player);
        if (playerIndex < 0) { return false; }
        this.SkillFallImmunitySerial += 1;
        local immunity =
        {
            active = true,
            player_handle = player,
            player_index = playerIndex,
            activation_token = this.SkillFallImmunitySerial,
            skill_nonce = nonce,
            mode = mode,
            armed_at = now,
            landing_detected_at = 0.0,
            grace_until = 0.0,
            grounded_ticks = 0,
            blocked_damage_count = 0,
        };
        this.SkillFallImmunity[playerIndex.tostring()] <- immunity;
        this.Log("[XNP GR FALL IMMUNITY] armed ent=" + playerIndex.tostring() + " mode=" + mode + " nonce=" + nonce.tostring() + " token=" + immunity.activation_token.tostring());
        return true;
    },

    function ClearSkillFallImmunity(player, reason)
    {
        local key = this.GetSkillFallImmunityKey(player);
        if (!(key in this.SkillFallImmunity)) { return; }
        local immunity = this.SkillFallImmunity[key];
        delete this.SkillFallImmunity[key];
        this.Log("[XNP GR FALL IMMUNITY] cleared ent=" + immunity.player_index.tostring() + " nonce=" + immunity.skill_nonce.tostring() + " reason=" + reason);
    },

    function MaintainSkillFallImmunity(player, state, now, onGround)
    {
        local immunity = this.GetSkillFallImmunity(player);
        if (immunity == null || !immunity.active) { return; }
        if (!this.IsEligibleSurvivor(player) || this.IsPlayerDead(player) || this.ReadIntProp(player, "m_isIncapacitated", 0) != 0)
        {
            this.ClearSkillFallImmunity(player, "player_invalid");
            return;
        }
        if (state != null && state.skill_busy)
        {
            immunity.grounded_ticks = 0;
            return;
        }
        if (!onGround)
        {
            if (immunity.landing_detected_at <= 0.0) { immunity.grounded_ticks = 0; }
            return;
        }
        immunity.grounded_ticks += 1;
        local requiredTicks = this.Settings.skill_fall_immunity_required_ground_ticks.tointeger();
        if (requiredTicks < 2) { requiredTicks = 2; }
        if (immunity.landing_detected_at <= 0.0 && immunity.grounded_ticks >= requiredTicks)
        {
            immunity.landing_detected_at = now;
            immunity.grace_until = now + this.Settings.skill_fall_immunity_landing_grace_seconds;
            this.Log("[XNP GR FALL IMMUNITY] landing_grace ent=" + immunity.player_index.tostring() + " nonce=" + immunity.skill_nonce.tostring() + " until=" + immunity.grace_until.tostring());
        }
        if (immunity.grace_until > 0.0 && now > immunity.grace_until)
        {
            this.ClearSkillFallImmunity(player, "landing_grace_expired");
        }
    },

    function TryBlockSkillFallDamage(data, victim, state, amount, now)
    {
        if (!this.Settings.skill_fall_immunity_enabled || state == null || !this.IsFallDamageTable(data, victim)) { return false; }
        local immunity = this.GetSkillFallImmunity(victim);
        if (immunity == null || !immunity.active) { return false; }
        if (immunity.grace_until > 0.0 && now > immunity.grace_until)
        {
            this.ClearSkillFallImmunity(victim, "stale_damage_hook");
            return false;
        }
        immunity.blocked_damage_count += 1;
        this.Log("[XNP GR FALL IMMUNITY] fall_damage_blocked ent=" + immunity.player_index.tostring() + " mode=" + immunity.mode + " nonce=" + immunity.skill_nonce.tostring() + " original=" + amount.tostring());
        return true;
    },

    function GetSkillSelfImpactGuardKey(player)
    {
        return this.GetEntityIndexSafe(player).tostring();
    },

    function GetSkillSelfImpactGuard(player)
    {
        local key = this.GetSkillSelfImpactGuardKey(player);
        if (key == "-1" || !(key in this.SkillSelfImpactGuard)) { return null; }
        return this.SkillSelfImpactGuard[key];
    },

    function ArmSkillSelfImpactGuard(player, state, mode, nonce, now)
    {
        if (!this.Settings.skill_self_impact_guard_enabled || !this.IsEligibleSurvivor(player) || state == null || nonce <= 0) { return false; }
        local playerIndex = this.GetEntityIndexSafe(player);
        if (playerIndex < 0) { return false; }
        this.SkillSelfImpactGuardSerial += 1;
        local origin = this.GetOriginSafe(player);
        local velocity = this.ReadVelocityVector(player);
        local guard =
        {
            active = true,
            player_handle = player,
            player_index = playerIndex,
            activation_token = this.SkillSelfImpactGuardSerial,
            skill_nonce = nonce,
            mode = mode,
            armed_at = now,
            last_origin = origin,
            last_velocity = velocity,
            last_downward_velocity = velocity.z,
            world_blocked_at = 0.0,
            ground_impact_signal_at = 0.0,
            prelanding_signal_at = 0.0,
            ground_contact_expected_until = 0.0,
            landing_detected_at = 0.0,
            landing_grace_until = 0.0,
            grounded_ticks = 0,
            last_ground_distance = -1.0,
            blocked_damage_count = 0,
        };
        this.SkillSelfImpactGuard[playerIndex.tostring()] <- guard;
        this.Log("[XNP GR SELF IMPACT GUARD] armed ent=" + playerIndex.tostring() + " mode=" + mode + " nonce=" + nonce.tostring() + " token=" + guard.activation_token.tostring());
        return true;
    },

    function ClearSkillSelfImpactGuard(player, reason)
    {
        local key = this.GetSkillSelfImpactGuardKey(player);
        if (!(key in this.SkillSelfImpactGuard)) { return; }
        local guard = this.SkillSelfImpactGuard[key];
        delete this.SkillSelfImpactGuard[key];
        this.Log("[XNP GR SELF IMPACT GUARD] cleared ent=" + guard.player_index.tostring() + " nonce=" + guard.skill_nonce.tostring() + " reason=" + reason);
    },

    function IsSkillSelfImpactGroundApproach(player, state, guard)
    {
        if (state == null || guard == null) { return false; }
        local velocity = guard.last_velocity;
        if (velocity == null) { velocity = this.ReadVelocityVector(player); }
        local downwardByVelocity = velocity.z <= -this.Settings.skill_self_impact_min_downward_velocity;
        local downwardByDirection = state.dash_direction != null && state.dash_direction.z <= -0.20;
        if (!downwardByVelocity && !downwardByDirection) { return false; }
        local distance = this.GetGroundTraceDistance(player, this.Settings.skill_self_impact_prelanding_distance);
        if (distance == null) { return false; }
        guard.last_ground_distance = distance;
        return distance <= this.Settings.skill_self_impact_prelanding_distance;
    },

    function UpdateSkillSelfImpactGuardSnapshot(player, state, now)
    {
        local guard = this.GetSkillSelfImpactGuard(player);
        if (guard == null || !guard.active || !this.IsEligibleSurvivor(player)) { return; }
        guard.last_origin = this.GetOriginSafe(player);
        guard.last_velocity = this.ReadVelocityVector(player);
        guard.last_downward_velocity = guard.last_velocity.z;
        if (state != null && state.skill_busy && this.IsSkillSelfImpactGroundApproach(player, state, guard))
        {
            guard.prelanding_signal_at = now;
            guard.ground_impact_signal_at = now;
            guard.ground_contact_expected_until = now + this.Settings.skill_self_impact_ground_contact_expected_seconds;
        }
    },

    function MarkSkillSelfImpactWorldBlocked(player, state, now, origin, next)
    {
        local guard = this.GetSkillSelfImpactGuard(player);
        if (guard == null || !guard.active) { return; }
        guard.world_blocked_at = now;
        guard.last_origin = origin;
        guard.last_velocity = this.ReadVelocityVector(player);
        guard.last_downward_velocity = guard.last_velocity.z;
        if (!this.IsSkillSelfImpactGroundApproach(player, state, guard)) { return; }
        guard.ground_impact_signal_at = now;
        guard.ground_contact_expected_until = now + this.Settings.skill_self_impact_ground_contact_expected_seconds;
        this.Log("[XNP GR SELF IMPACT GUARD] ground_contact_expected ent=" + guard.player_index.tostring() + " nonce=" + guard.skill_nonce.tostring() + " world_blocked_at=" + guard.world_blocked_at.tostring() + " until=" + guard.ground_contact_expected_until.tostring());
    },

    function MaintainSkillSelfImpactGuard(player, state, now, onGround)
    {
        local guard = this.GetSkillSelfImpactGuard(player);
        if (guard == null || !guard.active) { return; }
        if (!this.IsEligibleSurvivor(player) || this.IsPlayerDead(player) || this.ReadIntProp(player, "m_isIncapacitated", 0) != 0)
        {
            this.ClearSkillSelfImpactGuard(player, "player_invalid");
            return;
        }
        this.UpdateSkillSelfImpactGuardSnapshot(player, state, now);
        if (now > guard.armed_at + this.Settings.skill_self_impact_guard_max_seconds)
        {
            this.ClearSkillSelfImpactGuard(player, "max_duration");
            return;
        }
        if (state != null && state.skill_busy)
        {
            guard.grounded_ticks = 0;
            return;
        }
        if (!onGround)
        {
            if (guard.landing_detected_at <= 0.0) { guard.grounded_ticks = 0; }
            return;
        }
        guard.grounded_ticks += 1;
        local requiredTicks = this.Settings.skill_self_impact_required_ground_ticks.tointeger();
        if (requiredTicks < 2) { requiredTicks = 2; }
        if (guard.landing_detected_at <= 0.0 && guard.grounded_ticks >= requiredTicks)
        {
            guard.landing_detected_at = now;
            guard.landing_grace_until = now + this.Settings.skill_self_impact_landing_grace_seconds;
            this.Log("[XNP GR SELF IMPACT GUARD] landing_grace ent=" + guard.player_index.tostring() + " nonce=" + guard.skill_nonce.tostring() + " until=" + guard.landing_grace_until.tostring());
        }
        if (guard.landing_grace_until > 0.0 && now > guard.landing_grace_until && now > guard.ground_contact_expected_until)
        {
            this.ClearSkillSelfImpactGuard(player, "landing_grace_expired");
        }
    },

    function IsSkillResourceCostDamage(data, victim, amount, damageType)
    {
        if (damageType != 4 || (amount != 1 && amount != 3 && amount != 5)) { return false; }
        return this.GetDamageTableValue(data, "Attacker", null) == victim;
    },

    function IsSkillSelfImpactWorldSource(data, victim)
    {
        local attacker = this.GetDamageTableValue(data, "Attacker", null);
        local inflictor = this.GetDamageTableValue(data, "Inflictor", null);
        if (this.IsUsableEntity(attacker) && attacker != victim && this.GetClassname(attacker) != "worldspawn") { return false; }
        if (this.IsUsableEntity(inflictor) && this.GetClassname(inflictor) != "worldspawn") { return false; }
        return true;
    },

    function IsSkillSelfImpactDamagePositionNear(data, guard)
    {
        local damagePosition = this.GetDamageTableValue(data, "DamagePosition", null);
        if (damagePosition == null) { return true; }
        if (guard == null || guard.last_origin == null) { return false; }
        try
        {
            return this.VectorLength(damagePosition - guard.last_origin) <= this.Settings.skill_self_impact_damage_position_radius;
        }
        catch (error)
        {
            return false;
        }
    },

    function TryBlockSkillSelfImpactDamage(data, victim, state, amount, now)
    {
        if (!this.Settings.skill_self_impact_guard_enabled || state == null || this.IsFallDamageTable(data, victim)) { return false; }
        if (this.IsSkillResourceCostDamage(data, victim, amount, this.GetDamageTableValue(data, "DamageType", -1))) { return false; }
        local guard = this.GetSkillSelfImpactGuard(victim);
        if (guard == null || !guard.active || now < guard.armed_at) { return false; }
        if (!this.IsSkillSelfImpactWorldSource(data, victim)) { return false; }
        if (!this.IsSkillSelfImpactDamagePositionNear(data, guard)) { return false; }
        local expected = guard.ground_contact_expected_until > now;
        local landing = guard.landing_grace_until > now && guard.ground_impact_signal_at > 0.0;
        if (!expected && !landing) { return false; }
        guard.blocked_damage_count += 1;
        local reason = expected ? "ground_contact_expected" : "landing_grace";
        local damageType = this.GetDamageTableValue(data, "DamageType", -1);
        this.Log("[XNP GR SELF IMPACT GUARD] self_impact_damage_blocked ent=" + guard.player_index.tostring() + " mode=" + guard.mode + " nonce=" + guard.skill_nonce.tostring() + " original=" + amount.tostring() + " type=" + damageType.tostring() + " reason=" + reason + " count=" + guard.blocked_damage_count.tostring());
        return true;
    },

    function IsLikelyFallDamageTable(data, victim, state)
    {
        if (!this.IsFallProtectionWindowActive(state)) { return false; }
        local attacker = this.GetDamageTableValue(data, "Attacker", null);
        local inflictor = this.GetDamageTableValue(data, "Inflictor", null);
        if (attacker == victim) { return false; }
        if (this.IsUsableEntity(attacker) || this.IsUsableEntity(inflictor)) { return false; }
        local damageType = this.GetDamageTableValue(data, "DamageType", -1);
        if (damageType == null || damageType < 0 || (damageType & 32) == 0) { return false; }
        local fallVelocity = this.ReadFloatProp(victim, "m_flFallVelocity", 0.0);
        if (fallVelocity > 0.0) { return true; }
        if (state.fall_protection_pending_finish) { return true; }
        return this.IsOnGround(victim) && state.fall_protection_ground_until > 0.0;
    },

    function ClearFallRuntimeRescueState(state)
    {
        if (state == null) { return; }
        state.fall_guard_runtime_rescue_pending = false;
        state.fall_guard_runtime_rescue_until = 0.0;
        state.fall_guard_runtime_rescue_session = 0;
        state.fall_guard_runtime_rescue_old_health = 0;
        state.fall_guard_runtime_rescue_raw_damage = 0.0;
        state.fall_guard_runtime_rescue_scaled_damage = 0;
        state.fall_guard_runtime_rescue_final_health = 0;
        state.fall_guard_runtime_rescue_pre_health = 0;
    },

    function ScaleFallDamageAmount(rawDamage)
    {
        local scale = this.Settings.fall_damage_reduction_90_scale;
        if (scale < 0.0) { scale = 0.0; }
        if (scale > 1.0) { scale = 1.0; }
        local scaled = ceil(rawDamage * scale).tointeger();
        local minDamage = this.Settings.fall_damage_reduction_90_min_damage.tointeger();
        if (rawDamage > 0.0 && scaled < minDamage) { scaled = minDamage; }

        return scaled;
    },

    function ArmFallRuntimeRescue(player, state, rawDamage, scaledDamage)
    {
        if (!this.Settings.fall_guard_runtime_rescue_enabled || state == null) { return false; }
        local oldHealth = this.GetHealthSafe(player);
        if (oldHealth <= 0) { return false; }
        local finalHealth = oldHealth - scaledDamage;
        if (finalHealth < 1)
        {
            this.ClearFallRuntimeRescueState(state);

            return false;
        }
        local preHealth = ceil(rawDamage).tointeger() + finalHealth + this.Settings.fall_guard_runtime_rescue_extra_health.tointeger();
        if (preHealth < oldHealth) { preHealth = oldHealth; }
        state.fall_guard_runtime_rescue_pending = true;
        state.fall_guard_runtime_rescue_until = this.GetCurrentTime() + this.Settings.fall_guard_runtime_rescue_seconds;
        state.fall_guard_runtime_rescue_session = state.fall_protection_session;
        state.fall_guard_runtime_rescue_old_health = oldHealth;
        state.fall_guard_runtime_rescue_raw_damage = rawDamage;
        state.fall_guard_runtime_rescue_scaled_damage = scaledDamage;
        state.fall_guard_runtime_rescue_final_health = finalHealth;
        state.fall_guard_runtime_rescue_pre_health = preHealth;
        local wrote = this.SetHealthSafe(player, preHealth);
        this.Log("[XNP GR FALL90] pre_rescue_armed ent=" + this.GetEntityIndexSafe(player).tostring() + " health_before=" + oldHealth.tostring() + " cushion=" + preHealth.tostring() + " raw=" + rawDamage.tostring() + " scaled=" + scaledDamage.tostring() + " wrote=" + wrote.tostring());
        return wrote;
    },

    function ProcessFallRuntimeRescue(player, state, now)
    {
        if (state == null || !state.fall_guard_runtime_rescue_pending) { return; }
        if (now > state.fall_guard_runtime_rescue_until)
        {
            this.Log("[XNP GR FALL90] guard_released ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=rescue_timeout");
            this.ClearFallRuntimeRescueState(state);

            return;
        }
        if (!this.IsUsableEntity(player)) { return; }
        if (this.IsPlayerDead(player)) { return; }
        local oldHealth = state.fall_guard_runtime_rescue_old_health;
        local finalHealth = state.fall_guard_runtime_rescue_final_health;
        local scaledDamage = state.fall_guard_runtime_rescue_scaled_damage;
        local rawDamage = state.fall_guard_runtime_rescue_raw_damage;
        local currentHealth = this.GetHealthSafe(player);
        if (currentHealth != finalHealth)
        {
            this.SetHealthSafe(player, finalHealth);
        }
        this.Log("[XNP GR FALL90] health_corrected ent=" + this.GetEntityIndexSafe(player).tostring() + " old=" + oldHealth.tostring() + " final=" + finalHealth.tostring() + " scaled=" + scaledDamage.tostring() + " current_before=" + currentHealth.tostring());
        if (rawDamage >= oldHealth && finalHealth > 0)
        {
            this.Log("[XNP GR FALL90] fatal_prevented ent=" + this.GetEntityIndexSafe(player).tostring() + " raw=" + rawDamage.tostring() + " scaled=" + scaledDamage.tostring());
        }
        this.ClearFallRuntimeRescueState(state);

    },

    function AllowTakeDamage(data)
    {
        if (data == null || typeof data != "table") { return true; }
        local witchMeleeDecision = this.TryHandleWitchOrdinaryMeleeDamage(data);
        if (witchMeleeDecision != null) { return witchMeleeDecision; }
        local victim = this.GetDamageTableValue(data, "Victim", null);
        if (!this.IsEligibleSurvivor(victim)) { return true; }
        local state = this.GetPlayerState(victim);

        local amount = this.GetDamageTableValue(data, "DamageDone", 0.0);
        local damageType = this.GetDamageTableValue(data, "DamageType", -1);
        if (state != null && state.fall98_residual_reapply_active)
        {
            return true;
        }
        if (this.IsSkillResourceCostDamage(data, victim, amount, damageType))
        {
            this.Log("[XNP GR SELF IMPACT GUARD] skill_cost_preserved ent=" + this.GetEntityIndexSafe(victim).tostring() + " type=" + damageType.tostring() + " amount=" + amount.tostring());
            return true;
        }
        local now = this.GetCurrentTime();
        local parryMatch = this.FindParryResidualDamageMatch(data, victim, now);
        if (parryMatch != null)
        {
            local transaction = parryMatch.transaction;
            transaction.rock_damage_blocked_count += 1;
            if (parryMatch.match_type == "world_unknown_strict") { transaction.unattributed_damage_events += 1; }
            this.Log("[XNP GR PARRY GUARD] residual_blocked player=" + transaction.player_index.tostring() + " rock=" + transaction.rock_index.tostring() + " attack_id=" + transaction.attack_id.tostring() + " match=" + parryMatch.match_type + " original=" + amount.tostring() + " type=" + damageType.tostring() + " exact_block=true");
            return false;
        }
        if (this.TryBlockSkillFallDamage(data, victim, state, amount, now))
        {
            return false;
        }
        if (this.TryBlockSkillSelfImpactDamage(data, victim, state, amount, now))
        {
            return false;
        }

        local isFallDamage = this.IsFallDamageTable(data, victim);
        if (!isFallDamage)
        {
            return true;
        }

        if (state == null || !this.IsFall98WindowActive(state, now))
        {
            this.Log("[XNP GR FALL98] bypass_outside_window ent=" + this.GetEntityIndexSafe(victim).tostring() + " amount=" + amount.tostring() + " type=" + damageType.tostring());
            return true;
        }

        local residual = this.ScaleFall98ResidualDamage(amount);
        state.fall_guard_hook_seen = true;
        state.fall_guard_last_damage_type = damageType;
        state.fall_guard_last_damage_amount = amount;
        state.fall_guard_health_before = this.GetHealthSafe(victim);
        this.Log("[XNP GR FALL98] original_blocked ent=" + this.GetEntityIndexSafe(victim).tostring() + " original=" + amount.tostring() + " residual=" + residual.tostring() + " active_until=" + state.fall98_until.tostring());
        this.ApplyFall98ResidualDamage(victim, state, amount, residual);
        return false;
    },
    function ApplyVelocity(entity, velocity)
    {
        if (!this.IsUsableEntity(entity) || velocity == null) { return false; }
        try { entity.SetVelocity(velocity); return true; } catch (error) {}
        try { entity.ApplyAbsVelocityImpulse(velocity); return true; } catch (error2) {}
        try { NetProps.SetPropVector(entity, "m_vecBaseVelocity", velocity); return true; } catch (error3) {}
        return false;
    },

    function ReadVelocityVector(entity)
    {
        if (!this.IsUsableEntity(entity)) { return Vector(0.0, 0.0, 0.0); }
        return Vector(this.ReadFloatProp(entity, "m_vecVelocity[0]", 0.0), this.ReadFloatProp(entity, "m_vecVelocity[1]", 0.0), this.ReadFloatProp(entity, "m_vecVelocity[2]", 0.0));
    },

    function VectorToLog(vec)
    {
        if (vec == null) { return "null"; }
        return vec.x.tostring() + "," + vec.y.tostring() + "," + vec.z.tostring();
    },

    function ApplyTankAreaVelocity(tank, velocity)
    {
        if (!this.IsUsableEntity(tank) || velocity == null) { return false; }
        try { tank.ApplyAbsVelocityImpulse(velocity); return true; } catch (error) {}
        try { NetProps.SetPropVector(tank, "m_vecBaseVelocity", velocity); return true; } catch (error2) {}
        try { tank.SetVelocity(velocity); return true; } catch (error3) {}
        return false;
    },

    function GetTankAreaKnockbackKey(tank, nonce)
    {
        return nonce.tostring() + ":" + this.GetEntityIndexSafe(tank).tostring();
    },

    function GetTankAreaKnockbackDirection(attacker, tank, state)
    {
        local attackerOrigin = this.GetOriginSafe(attacker);
        local tankOrigin = this.GetOriginSafe(tank);
        local direction = null;
        if (attackerOrigin != null && tankOrigin != null)
        {
            direction = this.NormalizeVector(Vector(tankOrigin.x - attackerOrigin.x, tankOrigin.y - attackerOrigin.y, 0.0));
        }
        if (direction == null && state != null && state.dash_direction != null)
        {
            direction = this.NormalizeVector(Vector(state.dash_direction.x, state.dash_direction.y, 0.0));
        }
        return direction;
    },

    function ApplyTankAreaKnockback(attacker, tank, state, nonce, dashMode)
    {
        if (!this.Settings.tank_area_knockback_enabled) { return false; }
        if (state == null || nonce <= 0 || !this.IsTankTarget(tank)) { return false; }
        if (this.IsTankControlSuppressedForDash(state, nonce)) { return false; }
        local key = this.GetTankAreaKnockbackKey(tank, nonce);
        if (key in state.tank_area_knockback_targets) { return false; }
        state.tank_area_knockback_targets[key] <- true;
        local direction = this.GetTankAreaKnockbackDirection(attacker, tank, state);
        if (direction == null)
        {
            this.Log("[XNP GR KNOCKBACK] TANK_KNOCKBACK_VERIFY_FAILURE target=" + this.GetEntityIndexSafe(tank).tostring() + " nonce=" + nonce.tostring() + " displacement=0 reason=no_direction");
            return false;
        }
        local horizontal = this.Settings.normal_dash_tank_knockback_horizontal;
        local vertical = this.Settings.normal_dash_tank_knockback_vertical;
        local minDisplacement = this.Settings.tank_area_knockback_normal_min_displacement;
        if (dashMode == "attack")
        {
            horizontal = this.Settings.attack_dash_tank_knockback_horizontal;
            vertical = this.Settings.attack_dash_tank_knockback_vertical;
            minDisplacement = this.Settings.tank_area_knockback_attack_min_displacement;
        }
        local originBefore = this.GetOriginSafe(tank);
        local velocityBefore = this.ReadVelocityVector(tank);
        local impulse = Vector(direction.x * horizontal, direction.y * horizontal, vertical);
        local applied = this.ApplyTankAreaVelocity(tank, impulse);
        if (!applied)
        {
            this.Log("[XNP GR KNOCKBACK] TANK_KNOCKBACK_VERIFY_FAILURE target=" + this.GetEntityIndexSafe(tank).tostring() + " nonce=" + nonce.tostring() + " displacement=0 reason=velocity_interface_failed");
            return false;
        }
        local velocityAfter = this.ReadVelocityVector(tank);
        state.tank_knockback_velocity_grace_until = this.GetCurrentTime() + this.Settings.tank_knockback_stun_velocity_grace;
        state.tank_knockback_grace_nonce = nonce;
        state.tank_area_knockback_verify[key] <-
        {
            target = tank,
            target_index = this.GetEntityIndexSafe(tank),
            nonce = nonce,
            mode = dashMode,
            origin_before = originBefore,
            velocity_before = velocityBefore,
            direction = direction,
            horizontal = horizontal,
            vertical = vertical,
            min_displacement = minDisplacement,
            verify_at = this.GetCurrentTime() + this.Settings.tank_area_knockback_verify_delay,
            retry_done = false,
        };
        this.Log("[XNP GR KNOCKBACK] velocity_written target=" + this.GetEntityIndexSafe(tank).tostring() + " before=" + this.VectorToLog(velocityBefore) + " after=" + this.VectorToLog(velocityAfter));
        this.Log("[XNP GR KNOCKBACK] tank_applied target=" + this.GetEntityIndexSafe(tank).tostring() + " nonce=" + nonce.tostring() + " mode=" + dashMode + " horizontal=" + horizontal.tostring() + " vertical=" + vertical.tostring());
        return true;
    },

    function RefundRightTankSurcharge(player, state, data, reason)
    {
        if (state == null || data == null || data.target_type != "tank") { return false; }
        if (!("surcharge_spent" in data) || !data.surcharge_spent) { return false; }
        if (("surcharge_refunded" in data) && data.surcharge_refunded) { return false; }
        if (("push_confirmed" in data) && data.push_confirmed) { return false; }
        local amount = (("surcharge_amount" in data) ? data.surcharge_amount.tointeger() : this.Settings.right_dash_tank_surcharge_charge_cost.tointeger());
        if (amount < 1) { amount = 2; }
        local before = state.skill_charges;
        local maxCharges = this.GetSkillChargeMax();
        state.skill_charges += amount;
        if (state.skill_charges > maxCharges) { state.skill_charges = maxCharges; }
        local now = this.GetCurrentTime();
        state.skill_charge_last_change_at = now;
        state.skill_charge_block_empty_logged = false;
        state.skill_charge_timer_repair_logged = false;
        state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
        state.skill_charge_hud_next_update_time = 0.0;
        if (state.skill_charges >= maxCharges)
        {
            state.skill_charge_next_at = 0.0;
            state.skill_charge_full_at = now;
        }
        else if (state.skill_charge_next_at <= 0.0)
        {
            state.skill_charge_next_at = now + this.Settings.skill_charge_recharge_seconds;
        }
        data.surcharge_refunded = true;
        data.surcharge_spent = false;
        state.right_tank_surcharge_spent = false;
        state.right_tank_push_applied = false;
        this.Log("[XNP GR RIGHT] right_tank_surcharge_refunded target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " reason=" + reason + " amount=" + amount.tostring() + " before=" + before.tostring() + " after=" + state.skill_charges.tostring());
        return true;
    },

    function ConfirmRightTankPush(player, state, data, route, displacement)
    {
        if (state == null || data == null || data.target_type != "tank") { return false; }
        if (("terminal_settled" in data) && data.terminal_settled) { return false; }
        data.push_confirmed = true;
        data.terminal_settled = true;
        state.right_tank_push_applied = true;
        this.Log("[XNP GR RIGHT] right_tank_verify target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " displacement=" + displacement.tostring() + " route=" + route);
        this.Log("[XNP GR RIGHT] right_tank_push_confirmed target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " route=" + route + " total_charge=" + (this.Settings.right_dash_charge_cost + data.surcharge_amount).tostring());
        return true;
    },

    function FinalizeRightTankPushFailure(player, state, data, reason)
    {
        if (state == null || data == null || data.target_type != "tank") { return false; }
        if (("terminal_settled" in data) && data.terminal_settled) { return false; }
        local refunded = this.RefundRightTankSurcharge(player, state, data, reason);
        data.terminal_settled = true;
        this.Log("[XNP GR RIGHT] right_tank_push_failed target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " reason=" + reason + " surcharge_refunded=" + refunded.tostring() + " final_charge_cost=" + this.Settings.right_dash_charge_cost.tostring());
        return true;
    },

    function AbortPendingRightHeavyTransactions(player, state, reason)
    {
        if (state == null || state.right_heavy_verify.len() <= 0) { return 0; }
        local settled = 0;
        foreach (key, data in state.right_heavy_verify)
        {
            if (data != null && data.target_type == "tank" && this.FinalizeRightTankPushFailure(player, state, data, reason)) { settled += 1; }
        }
        this.Log("[XNP GR RIGHT] pending_heavy_abort_cleanup reason=" + reason + " count=" + state.right_heavy_verify.len().tostring() + " tank_settled=" + settled.tostring());
        return settled;
    },

    function TryApplyRightTankPushWithSurcharge(player, state, tank, targetIndex)
    {
        if (state == null || state.action_nonce <= 0 || !this.IsTankTarget(tank)) { return false; }
        if (state.right_tank_push_attempted)
        {
            this.Log("[XNP GR RIGHT] tank_push_skipped_duplicate nonce=" + state.action_nonce.tostring() + " target=" + targetIndex.tostring());
            return false;
        }

        state.right_tank_push_attempted = true;
        state.right_tank_target_entindex = targetIndex;
        this.InitializeSkillCharges(state, false);
        local surcharge = this.Settings.right_dash_tank_surcharge_charge_cost.tointeger();
        if (surcharge < 1) { surcharge = 2; }
        if (state.skill_charges < surcharge)
        {
            this.Log("[XNP GR RIGHT] tank_push_skipped_insufficient_surcharge nonce=" + state.action_nonce.tostring() + " target=" + targetIndex.tostring() + " charges=" + state.skill_charges.tostring() + " surcharge=" + surcharge.tostring());
            return false;
        }

        local direction = this.GetTankAreaKnockbackDirection(player, tank, state);
        if (direction == null)
        {
            this.Log("[XNP GR RIGHT] tank_push_failed nonce=" + state.action_nonce.tostring() + " target=" + targetIndex.tostring() + " reason=no_direction");
            return false;
        }

        local originBefore = this.GetOriginSafe(tank);
        if (originBefore == null)
        {
            this.Log("[XNP GR RIGHT] tank_push_failed nonce=" + state.action_nonce.tostring() + " target=" + targetIndex.tostring() + " reason=origin_unavailable");
            return false;
        }
        local velocityBefore = this.ReadVelocityVector(tank);
        local velocity = Vector(direction.x * this.Settings.XNP_GR_RIGHT_TANK_PUSH_HORIZONTAL, direction.y * this.Settings.XNP_GR_RIGHT_TANK_PUSH_HORIZONTAL, this.Settings.XNP_GR_RIGHT_TANK_PUSH_VERTICAL);
        if (!this.ApplyTankAreaVelocity(tank, velocity))
        {
            this.Log("[XNP GR RIGHT] tank_push_failed nonce=" + state.action_nonce.tostring() + " target=" + targetIndex.tostring() + " reason=velocity_interface_failed");
            return false;
        }

        local now = this.GetCurrentTime();
        state.tank_knockback_velocity_grace_until = now + this.Settings.tank_knockback_stun_velocity_grace;
        state.tank_knockback_grace_nonce = state.action_nonce;
        this.Log("[XNP GR RIGHT TANK] stun_knockback_grace_armed nonce=" + state.action_nonce.tostring() + " until=" + state.tank_knockback_velocity_grace_until.tostring() + " reason=primary");
        local verifyKey = this.GetDashAreaDedupKey(state.action_nonce, targetIndex);
        state.right_heavy_verify[verifyKey] <- { target = tank, target_index = targetIndex, target_type = "tank", nonce = state.action_nonce, origin_before = originBefore, velocity_before = velocityBefore, direction = direction, verify_at = now + this.Settings.XNP_GR_RIGHT_TANK_VERIFY_DELAY, verify_min_distance = this.Settings.XNP_GR_RIGHT_TANK_VERIFY_MIN_DISTANCE, safe_displacement = this.Settings.XNP_GR_RIGHT_TANK_SAFE_DISPLACEMENT, displacement_steps = [72.0, 64.0, 56.0, 48.0, 40.0, 32.0, 28.0, 24.0], surcharge_amount = surcharge, surcharge_spent = true, surcharge_refunded = false, push_confirmed = false, terminal_settled = false };
        this.Log("[XNP GR RIGHT] right_tank_primary_push target=" + targetIndex.tostring() + " nonce=" + state.action_nonce.tostring() + " origin_before=" + this.VectorToLog(originBefore) + " velocity_before=" + this.VectorToLog(velocityBefore));
        state.right_tank_push_applied = true;
        state.right_tank_surcharge_spent = true;
        state.skill_charges -= surcharge;
        if (state.skill_charges < 0) { state.skill_charges = 0; }
        state.skill_charge_last_change_at = now;
        state.skill_charge_hud_visible_until = now + this.Settings.skill_charge_hud_full_hide_delay;
        state.skill_charge_hud_next_update_time = 0.0;
        state.charge_ready_feedback_armed = true;
        this.StartSkillChargeRechargeIfNeeded(state, now);
        this.Log("[XNP GR RIGHT] tank_push_applied nonce=" + state.action_nonce.tostring() + " target=" + targetIndex.tostring() + " base_charge=" + this.Settings.right_dash_charge_cost.tostring() + " surcharge=" + surcharge.tostring() + " total_charge=" + (this.Settings.right_dash_charge_cost + surcharge).tostring() + " remaining=" + state.skill_charges.tostring() + " damage=0 retry=0");
        return true;
    },

    function ProcessTankAreaKnockbackVerify(player, state, now)
    {
        if (state == null) { return; }
        local finished = [];
        foreach (key, data in state.tank_area_knockback_verify)
        {
            if (data == null || now < data.verify_at) { continue; }
            local tank = data.target;
            if (!this.IsUsableEntity(tank))
            {
                finished.append(key);
                continue;
            }
            this.Log("[XNP GR KNOCKBACK] velocity_at_verify target=" + data.target_index.tostring() + " velocity=" + this.VectorToLog(this.ReadVelocityVector(tank)));
            local current = this.GetOriginSafe(tank);
            local displacement = 0.0;
            if (current != null && data.origin_before != null)
            {
                displacement = this.VectorLength(Vector(current.x - data.origin_before.x, current.y - data.origin_before.y, 0.0));
            }
            if (displacement >= data.min_displacement)
            {
                this.Log("[XNP GR KNOCKBACK] tank_verified target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " displacement=" + displacement.tostring());
                finished.append(key);
                continue;
            }
            if (this.Settings.tank_area_knockback_retry_enabled && !data.retry_done)
            {
                data.retry_done = true;
                data.origin_before = current;
                data.verify_at = now + this.Settings.tank_area_knockback_verify_delay;
                local scale = this.Settings.tank_area_knockback_retry_scale;
                local retryVelocity = Vector(data.direction.x * data.horizontal * scale, data.direction.y * data.horizontal * scale, data.vertical * scale);
                this.ApplyTankAreaVelocity(tank, retryVelocity);
                state.tank_knockback_velocity_grace_until = now + this.Settings.tank_knockback_stun_velocity_grace;
                state.tank_knockback_grace_nonce = data.nonce;
                this.Log("[XNP GR KNOCKBACK] tank_retry target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring());
                continue;
            }
            this.Log("[XNP GR KNOCKBACK] TANK_KNOCKBACK_VERIFY_FAILURE target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " displacement=" + displacement.tostring());
            finished.append(key);
        }
        foreach (key in finished)
        {
            if (key in state.tank_area_knockback_verify) { delete state.tank_area_knockback_verify[key]; }
        }
    },

    function StopPlayerVelocity(player)
    {
        this.ApplyVelocity(player, Vector(0.0, 0.0, 0.0));
    },

    function ApplyPostDashBrake(player, state, reason)
    {
        if (!this.Settings.post_dash_brake_enabled || state == null || state.action_nonce <= 0) { return false; }
        if (state.post_dash_brake_nonce == state.action_nonce) { return false; }
        local vx = this.ReadFloatProp(player, "m_vecVelocity[0]", 0.0);
        local vy = this.ReadFloatProp(player, "m_vecVelocity[1]", 0.0);
        local vz = this.ReadFloatProp(player, "m_vecVelocity[2]", 0.0);
        local beforeXY = sqrt((vx * vx) + (vy * vy));
        local afterX = vx * this.Settings.post_dash_horizontal_scale;
        local afterY = vy * this.Settings.post_dash_horizontal_scale;
        local afterXY = sqrt((afterX * afterX) + (afterY * afterY));
        if (afterXY > this.Settings.post_dash_max_horizontal_speed && afterXY > 0.01)
        {
            local scale = this.Settings.post_dash_max_horizontal_speed / afterXY;
            afterX = afterX * scale;
            afterY = afterY * scale;
            afterXY = this.Settings.post_dash_max_horizontal_speed;
        }
        local afterZ = vz;
        if (afterZ > 0.0) { afterZ = 0.0; }
        if (this.IsOnGround(player) && afterZ > -10.0) { afterZ = 0.0; }
        state.post_dash_brake_nonce = state.action_nonce;
        this.ApplyVelocity(player, Vector(afterX, afterY, afterZ));
        this.Log("post_dash_brake ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring() + " before_xy=" + beforeXY.tostring() + " after_xy=" + afterXY.tostring() + " reason=" + reason);
        return true;
    },

    function ApplyPostDashOverlapEscape(player, state, reason)
    {
        if (!this.Settings.post_dash_overlap_escape_enabled || state == null || state.action_nonce <= 0) { return false; }
        if (state.dash_common_passthrough_count <= 0 || state.dash_direction == null) { return false; }
        local impulse = this.Settings.post_dash_overlap_escape_impulse;
        this.ApplyVelocity(player, Vector(state.dash_direction.x * impulse, state.dash_direction.y * impulse, this.Settings.post_dash_overlap_escape_vertical));
        this.Log("post_dash_overlap_escape ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring() + " reason=" + reason + " impulse=" + impulse.tostring());
        return true;
    },

    function ProcessCommonAOEPushForStep(player, state)
    {
        if (!this.Settings.common_aoe_push_enabled || state == null || state.action_nonce <= 0) { return 0; }
        if (!this.IsDashAttackMode(state)) { return 0; }
        if (state.dash_previous_origin == null || state.dash_current_origin == null) { return 0; }
        local mid = state.dash_current_origin;
        local targets = this.GetAllDamageTargetsNear(mid, this.Settings.common_aoe_push_radius + this.VectorLength(state.dash_current_origin - state.dash_previous_origin) + 32.0);
        local pushed = 0;
        foreach (target in targets)
        {
            if (pushed >= this.Settings.common_aoe_push_max_targets_per_step) { break; }
            if (this.GetTargetType(target) != "common") { continue; }
            local idx = this.GetEntityIndexSafe(target);
            if (idx < 0) { continue; }
            local key = state.action_nonce.tostring() + ":" + idx.tostring();
            if (this.Settings.common_aoe_push_once_per_nonce && key in state.common_aoe_pushed_targets) { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null) { continue; }
            local dist = this.DistancePointToSegment(center, state.dash_previous_origin, state.dash_current_origin);
            if (dist > this.Settings.common_aoe_push_radius) { continue; }
            local away = this.NormalizeVector(Vector(center.x - state.dash_current_origin.x, center.y - state.dash_current_origin.y, 0.0));
            if (away == null && state.dash_direction != null) { away = Vector(state.dash_direction.x, state.dash_direction.y, 0.0); }
            if (away == null) { continue; }
            local horizontal = this.Settings.normal_dash_common_aoe_horizontal;
            local vertical = this.Settings.normal_dash_common_aoe_vertical;
            local mode = "normal";
            if (this.IsDashAttackMode(state))
            {
                horizontal = this.Settings.attack_dash_common_aoe_horizontal;
                vertical = this.Settings.attack_dash_common_aoe_vertical;
                mode = "attack";
            }
            this.ApplyVelocity(target, Vector(away.x * horizontal, away.y * horizontal, vertical));
            state.common_aoe_pushed_targets[key] <- true;
            pushed += 1;
        }
        if (pushed > 0 && state.common_aoe_push_logged_nonce != state.action_nonce)
        {
            state.common_aoe_push_logged_nonce = state.action_nonce;
            local modeText = "normal";
            if (this.IsDashAttackMode(state)) { modeText = "attack"; }
            this.Log("common_aoe_push nonce=" + state.action_nonce.tostring() + " mode=" + modeText + " targets=" + pushed.tostring() + " radius=" + this.Settings.common_aoe_push_radius.tostring());
        }
        return pushed;
    },

    function GetDashAreaStunDuration(targetType)
    {
        if (targetType == "common") { return this.Settings.dash_area_stun_common_duration; }
        if (targetType == "tank") { return this.Settings.dash_area_stun_tank_duration; }
        if (targetType == "witch") { return this.Settings.dash_area_stun_witch_duration; }
        return this.Settings.dash_area_stun_special_duration;
    },

    function GetDashAreaStunScale(targetType)
    {
        if (targetType == "common") { return this.Settings.dash_area_stun_common_movement_scale; }
        if (targetType == "tank") { return this.Settings.dash_area_stun_tank_movement_scale; }
        if (targetType == "witch") { return this.Settings.dash_area_stun_witch_movement_scale; }
        return this.Settings.dash_area_stun_special_movement_scale;
    },

    function GetDashAreaDedupKey(nonce, targetIndex)
    {
        return nonce.tostring() + ":" + targetIndex.tostring();
    },

    function IsTankControlSuppressedForDash(state, nonce)
    {
        return state != null && nonce > 0 && state.tank_control_suppressed_nonce == nonce;
    },

    function SuppressAreaTargetVelocity(target, targetType)
    {
        if (!this.IsUsableEntity(target)) { return false; }
        local vx = this.ReadFloatProp(target, "m_vecVelocity[0]", 0.0);
        local vy = this.ReadFloatProp(target, "m_vecVelocity[1]", 0.0);
        local vz = this.ReadFloatProp(target, "m_vecVelocity[2]", 0.0);
        local scale = this.GetDashAreaStunScale(targetType);
        if (targetType == "tank" && this.Settings.tank_area_stun_zero_horizontal_velocity)
        {
            scale = 0.0;
        }
        return this.ApplyVelocity(target, Vector(vx * scale, vy * scale, vz));
    },

    function TryAreaStagger(attacker, target, targetType)
    {
        if (!this.IsUsableEntity(target)) { return false; }
        if (targetType == "witch") { return false; }
        try
        {
            target.Stagger(attacker);
            return true;
        }
        catch (error) {}
        return false;
    },

    function TryPlayTankStaggerAnimation(tank, sourcePlayer, token, now)
    {
        if (!this.Settings.tank_stagger_animation_enabled || !this.IsUsableEntity(tank)) { return false; }
        local targetIndex = this.GetEntityIndexSafe(tank);
        if (targetIndex < 0) { return false; }
        local key = targetIndex.tostring();
        local previous = null;
        if (key in this.TankStaggerAnimationState) { previous = this.TankStaggerAnimationState[key]; }
        if (previous != null)
        {
            if (this.Settings.tank_stagger_animation_once_per_token && previous.token == token && previous.attempted) { return false; }
            if ((now - previous.last_at) < this.Settings.tank_stagger_animation_min_interval) { return false; }
        }

        local sourceIndex = this.GetEntityIndexSafe(sourcePlayer);
        local sourceOrigin = this.GetOriginSafe(sourcePlayer);
        if (sourceOrigin == null)
        {
            this.Log("[XNP GR STUN] tank_stagger_unavailable target=" + targetIndex.tostring() + " token=" + token.tostring());
            return false;
        }

        this.TankStaggerAnimationState[key] <-
        {
            token = token,
            last_at = now,
            attempted = true,
        };

        try
        {
            tank.Stagger(sourceOrigin);
            this.Log("[XNP GR STUN] tank_stagger_called target=" + targetIndex.tostring() + " token=" + token.tostring() + " source=" + sourceIndex.tostring());
            return true;
        }
        catch (error)
        {
            this.Log("[XNP GR STUN] tank_stagger_unavailable target=" + targetIndex.tostring() + " token=" + token.tostring());
        }
        return false;
    },

    function ApplyTankStunAttackLock(tank, stunUntil, token)
    {
        if (!this.Settings.tank_area_stun_attack_lock_enabled || !this.IsUsableEntity(tank)) { return false; }
        local playerProp = this.HasPropSafe(tank, "m_flNextAttack");
        local weapon = this.GetActiveWeapon(tank);
        local weaponPrimary = this.IsUsableEntity(weapon) && this.HasPropSafe(weapon, "m_flNextPrimaryAttack");
        local weaponSecondary = this.IsUsableEntity(weapon) && this.HasPropSafe(weapon, "m_flNextSecondaryAttack");
        local playerNext = 0.0;
        local weaponNext = 0.0;
        local applied = false;
        if (playerProp)
        {
            playerNext = this.ReadFloatProp(tank, "m_flNextAttack", 0.0);
            if (playerNext < stunUntil)
            {
                this.SetFloatProp(tank, "m_flNextAttack", stunUntil);
                playerNext = stunUntil;
                applied = true;
            }
        }
        if (weaponPrimary)
        {
            weaponNext = this.ReadFloatProp(weapon, "m_flNextPrimaryAttack", 0.0);
            if (weaponNext < stunUntil)
            {
                this.SetFloatProp(weapon, "m_flNextPrimaryAttack", stunUntil);
                weaponNext = stunUntil;
                applied = true;
            }
        }
        if (weaponSecondary)
        {
            local secondary = this.ReadFloatProp(weapon, "m_flNextSecondaryAttack", 0.0);
            if (secondary < stunUntil)
            {
                this.SetFloatProp(weapon, "m_flNextSecondaryAttack", stunUntil);
                secondary = stunUntil;
                applied = true;
            }
            if (secondary > weaponNext) { weaponNext = secondary; }
        }
        if (applied)
        {
            this.Log("[XNP GR STUN] tank_attack_lock_applied target=" + this.GetEntityIndexSafe(tank).tostring() + " token=" + token.tostring() + " player_next=" + playerNext.tostring() + " weapon_next=" + weaponNext.tostring());
        }
        else if (!playerProp && !weaponPrimary && !weaponSecondary)
        {
            this.Log("[XNP GR STUN] tank_attack_lock_unavailable target=" + this.GetEntityIndexSafe(tank).tostring() + " player_prop=false weapon_prop=false");
        }
        return applied;
    },

    function VerifyTankStunAttackLock(tank, stunUntil, token)
    {
        if (!this.Settings.tank_area_stun_attack_lock_verify || !this.IsUsableEntity(tank)) { return false; }
        local now = this.GetCurrentTime();
        local playerLocked = false;
        local weaponLocked = false;
        if (this.HasPropSafe(tank, "m_flNextAttack"))
        {
            playerLocked = this.ReadFloatProp(tank, "m_flNextAttack", 0.0) + 0.01 >= stunUntil;
        }
        local weapon = this.GetActiveWeapon(tank);
        if (this.IsUsableEntity(weapon))
        {
            if (this.HasPropSafe(weapon, "m_flNextPrimaryAttack")) { weaponLocked = weaponLocked || (this.ReadFloatProp(weapon, "m_flNextPrimaryAttack", 0.0) + 0.01 >= stunUntil); }
            if (this.HasPropSafe(weapon, "m_flNextSecondaryAttack")) { weaponLocked = weaponLocked || (this.ReadFloatProp(weapon, "m_flNextSecondaryAttack", 0.0) + 0.01 >= stunUntil); }
        }
        local locked = playerLocked || weaponLocked;
        if (locked)
        {
            this.Log("[XNP GR STUN] tank_attack_lock_verified target=" + this.GetEntityIndexSafe(tank).tostring() + " token=" + token.tostring() + " remaining=" + (stunUntil - now).tostring());
        }
        return locked;
    },

    function VerifyTankAreaStunEffect(controller, now)
    {
        if (controller == null || controller.target_type != "tank" || controller.verify_done) { return; }
        if (now < controller.verify_at) { return; }
        controller.verify_done = true;
        local target = controller.target;
        if (!this.IsUsableEntity(target)) { return; }
        local origin = this.GetOriginSafe(target);
        local displacement = 0.0;
        if (origin != null && controller.origin_at_start != null) { displacement = this.VectorLength(origin - controller.origin_at_start); }
        local vx = this.ReadFloatProp(target, "m_vecVelocity[0]", 0.0);
        local vy = this.ReadFloatProp(target, "m_vecVelocity[1]", 0.0);
        local horizontal = this.VectorLength(Vector(vx, vy, 0.0));
        local movementScale = this.ReadFloatProp(target, "m_flLaggedMovementValue", 1.0);
        local attackLock = this.VerifyTankStunAttackLock(target, controller.until, controller.token);
        local movementLow = controller.can_scale && movementScale <= (controller.written_scale + 0.02);
        if (movementLow && attackLock)
        {
            this.Log("[XNP GR STUN] tank_effect_verified target=" + controller.entindex.tostring() + " token=" + controller.token.tostring() + " movement_scale=" + movementScale.tostring() + " attack_lock=true displacement=" + displacement.tostring() + " horizontal_velocity=" + horizontal.tostring());
        }
        else
        {
            this.Log("[XNP GR STUN] TANK_STUN_EFFECT_FAILURE target=" + controller.entindex.tostring() + " token=" + controller.token.tostring() + " movement_scale=" + movementScale.tostring() + " attack_lock=" + attackLock.tostring());
        }
    },

    function StartAreaStunController(attacker, target, targetType, nonce, dashMode, tutorialPushApplied)
    {
        local index = this.GetEntityIndexSafe(target);
        if (index < 0) { return false; }
        local now = this.GetCurrentTime();
        local key = index.tostring();
        local duration = this.GetDashAreaStunDuration(targetType);
        local scale = this.GetDashAreaStunScale(targetType);
        local hadController = key in this.AreaStunControllers;
        local originalScale = 1.0;
        local canScale = this.HasPropSafe(target, "m_flLaggedMovementValue");
        if (hadController)
        {
            originalScale = this.AreaStunControllers[key].original_scale;
            canScale = this.AreaStunControllers[key].can_scale;
        }
        else if (canScale)
        {
            originalScale = this.ReadFloatProp(target, "m_flLaggedMovementValue", 1.0);
            if (originalScale <= 0.0) { originalScale = 1.0; }
        }
        local token = nonce;
        this.AreaStunControllers[key] <-
        {
            target = target,
            entindex = index,
            target_type = targetType,
            until = now + duration,
            token = token,
            original_scale = originalScale,
            written_scale = scale,
            can_scale = canScale,
            next_enforce = now,
            next_stagger = now,
            next_log = now,
            spark_next = now,
            spark_bursts = 0,
            stagger_animation_token = 0,
            stagger_animation_last_at = 0.0,
            stagger_animation_attempted = false,
            attacker = attacker,
            dash_mode = dashMode,
            tutorial_push_applied = tutorialPushApplied,
            origin_at_start = this.GetOriginSafe(target),
            verify_at = now + 0.35,
            verify_done = false,
            attack_lock_applied = false,
        };
        if (canScale)
        {
            this.SetFloatProp(target, "m_flLaggedMovementValue", scale);
        }
        else if (targetType == "tank")
        {
            this.Log("[XNP GR STUN] tank_scale_unavailable target=" + index.tostring());
        }
        if (targetType == "tank")
        {
            this.AreaStunControllers[key].attack_lock_applied = this.ApplyTankStunAttackLock(target, now + duration, token);
            local staggerPlayed = tutorialPushApplied;
            if (!tutorialPushApplied)
            {
                staggerPlayed = this.TryPlayTankStaggerAnimation(target, attacker, token, now);
            }
            this.AreaStunControllers[key].stagger_animation_token = token;
            this.AreaStunControllers[key].stagger_animation_last_at = now;
            this.AreaStunControllers[key].stagger_animation_attempted = staggerPlayed;
            if (hadController) { this.Log("[XNP GR STUN] tank_refreshed target=" + index.tostring() + " nonce=" + nonce.tostring() + " until=" + (now + duration).tostring()); }
            else { this.Log("[XNP GR STUN] tank_started target=" + index.tostring() + " nonce=" + nonce.tostring() + " duration=" + duration.tostring()); }
        }
        else if (targetType == "witch")
        {
            this.Log("[XNP GR STUN] witch_applied target=" + index.tostring() + " nonce=" + nonce.tostring() + " duration=" + duration.tostring());
        }
        else if (targetType == "common")
        {
            this.Log("[XNP GR STUN] common_applied target=" + index.tostring() + " nonce=" + nonce.tostring());
        }
        else
        {
            this.Log("[XNP GR STUN] special_applied target=" + index.tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " duration=" + duration.tostring());
        }
        return true;
    },

    function StartRightTankVerifiedStun(attacker, tank, nonce, sourceMode)
    {
        if (sourceMode != "right_dash_push" || nonce <= 0 || !this.IsTankTarget(tank)) { return false; }
        local started = this.StartAreaStunController(attacker, tank, "tank", nonce, sourceMode, false);
        this.Log("[XNP GR RIGHT TANK STUN] start target=" + this.GetEntityIndexSafe(tank).tostring() + " nonce=" + nonce.tostring() + " stagger_route=true attack_lock_route=true movement_scale_route=true started=" + started.tostring() + " runtime_status=NOT_TESTED");
        return started;
    },

    function RestoreAreaStunController(key, controller)
    {
        if (controller == null) { return; }
        local target = controller.target;
        if (this.IsUsableEntity(target) && controller.can_scale && this.HasPropSafe(target, "m_flLaggedMovementValue"))
        {
            local currentScale = this.ReadFloatProp(target, "m_flLaggedMovementValue", controller.original_scale);
            local low = controller.written_scale - 0.02;
            local high = controller.written_scale + 0.02;
            if (currentScale >= low && currentScale <= high)
            {
                this.SetFloatProp(target, "m_flLaggedMovementValue", controller.original_scale);
            }
        }
        if (controller.target_type == "tank")
        {
            this.Log("[XNP GR STUN] tank_restored target=" + controller.entindex.tostring() + " token=" + controller.token.tostring());
        }
        if (key in this.AreaStunControllers) { delete this.AreaStunControllers[key]; }
    },

    function SpawnTankStunSparkTrail(controller, now)
    {
        if (!this.Settings.tank_stun_spark_trail_enabled || controller == null || controller.target_type != "tank") { return false; }
        if (controller.spark_bursts >= this.Settings.tank_stun_spark_trail_max_bursts) { return false; }
        if (now < controller.spark_next) { return false; }
        local origin = this.GetTargetCenter(controller.target);
        if (origin == null) { return false; }
        local count = this.Settings.tank_stun_spark_trail_sparks_per_burst.tointeger();
        if (count < 1) { count = 1; }
        for (local i = 0; i < count; i += 1)
        {
            local name = this.MakeUniqueFxName("xnp_gr_tank_stun_spark", controller.entindex, controller.token, controller.spark_bursts.tostring() + "_" + i.tostring());
            local spark = null;
            try
            {
                spark = SpawnEntityFromTable("env_spark",
                {
                    targetname = name,
                    origin = origin + Vector((i * 6.0) - 3.0, 0.0, 10.0 + (i * 4.0)),
                    MaxDelay = "0",
                    Magnitude = "1",
                    TrailLength = "1",
                });
            }
            catch (error)
            {
                spark = null;
            }
            if (this.IsUsableEntity(spark))
            {
                try { DoEntFire(name, "SparkOnce", "", 0.0, controller.target, controller.target); } catch (error2) {}
                try { DoEntFire(name, "Kill", "", 0.12, null, null); } catch (error3) {}
            }
        }
        controller.spark_bursts += 1;
        controller.spark_next = now + this.Settings.tank_stun_spark_trail_interval;
        return true;
    },

    function EnforceAreaStunController(controller, now)
    {
        if (controller == null || !this.IsUsableEntity(controller.target)) { return; }
        local targetType = controller.target_type;
        local suppressVelocity = true;
        if (targetType == "tank")
        {
            local attackerState = this.GetPlayerState(controller.attacker);
            if (attackerState != null && attackerState.tank_knockback_grace_nonce == controller.token && now < attackerState.tank_knockback_velocity_grace_until)
            {
                suppressVelocity = false;
                if (!("grace_logged" in controller) || !controller.grace_logged)
                {
                    controller.grace_logged <- true;
                    local remaining = attackerState.tank_knockback_velocity_grace_until - now;
                    this.Log("[XNP GR KNOCKBACK] stun_zero_suppressed target=" + controller.entindex.tostring() + " nonce=" + controller.token.tostring() + " grace_remaining=" + remaining.tostring());
                }
            }
        }
        if (suppressVelocity)
        {
            this.SuppressAreaTargetVelocity(controller.target, targetType);
        }
        if (controller.can_scale && this.HasPropSafe(controller.target, "m_flLaggedMovementValue"))
        {
            this.SetFloatProp(controller.target, "m_flLaggedMovementValue", controller.written_scale);
        }
        if (targetType == "tank")
        {
            this.ApplyTankStunAttackLock(controller.target, controller.until, controller.token);
            this.VerifyTankAreaStunEffect(controller, now);
        }
        if (targetType == "tank") { this.SpawnTankStunSparkTrail(controller, now); }
        if (targetType != "tank" && !controller.tutorial_push_applied)
        {
            this.TryAreaStagger(controller.attacker, controller.target, targetType);
        }
        if (targetType == "tank" && now >= controller.next_log)
        {
            this.Log("[XNP GR STUN] tank_enforced target=" + controller.entindex.tostring() + " token=" + controller.token.tostring() + " tick=" + now.tostring());
            controller.next_log = now + 0.40;
        }
        controller.next_enforce = now + this.Settings.tank_area_stun_enforcement_interval;
    },

    function MaintainAreaStunControllers(now)
    {
        local expired = [];
        foreach (key, controller in this.AreaStunControllers)
        {
            if (controller == null || !this.IsUsableEntity(controller.target))
            {
                expired.append(key);
                continue;
            }
            if (now >= controller.until)
            {
                expired.append(key);
                continue;
            }
            if (now >= controller.next_enforce)
            {
                this.EnforceAreaStunController(controller, now);
            }
        }
        foreach (key in expired)
        {
            if (key in this.AreaStunControllers)
            {
                this.RestoreAreaStunController(key, this.AreaStunControllers[key]);
            }
        }
    },

    function ClearAreaStunControllers(reason)
    {
        local keys = [];
        foreach (key, controller in this.AreaStunControllers) { keys.append(key); }
        foreach (key in keys)
        {
            if (key in this.AreaStunControllers)
            {
                this.RestoreAreaStunController(key, this.AreaStunControllers[key]);
            }
        }
        this.AreaStunControllers = {};
        this.TankStaggerAnimationState = {};
    },

    function IsHeavyDashControlTarget(targetType)
    {
        return targetType == "charger" || targetType == "tank";
    },

    function IsHeavyDashControlAllowedForMode(dashMode, targetType)
    {
        if (!this.IsHeavyDashControlTarget(targetType)) { return true; }
        return dashMode == "right_dash_push";
    },

    function ApplyDashAreaStun(attacker, target, targetType, nonce, dashMode)
    {
        if (!this.IsUsableEntity(attacker) || !this.IsUsableEntity(target)) { return false; }
        if (targetType == "invalid") { return false; }
        if (!this.IsHeavyDashControlAllowedForMode(dashMode, targetType)) { return false; }
        local attackerState = this.GetPlayerState(attacker);
        if (targetType == "tank" && this.IsTankControlSuppressedForDash(attackerState, nonce)) { return false; }
        this.SuppressAreaTargetVelocity(target, targetType);
        this.StartAreaStunController(attacker, target, targetType, nonce, dashMode, true);
        return true;
    },

    function IsValidTeammateTarget(attacker, target)
    {
        if (!this.IsEligibleSurvivor(attacker) || !this.IsEligibleSurvivor(target)) { return false; }
        return this.GetEntityIndexSafe(attacker) != this.GetEntityIndexSafe(target);
    },

    function GetTutorialPushSourcePosition(target, dashDirection)
    {
        local origin = this.GetOriginSafe(target);
        local direction = this.NormalizeVector(Vector(dashDirection.x, dashDirection.y, 0.0));
        if (origin == null || direction == null) { return null; }
        return origin - Vector(direction.x * 96.0, direction.y * 96.0, 0.0);
    },

    function ApplyTutorialInfectedRangePush(target, dashDirection)
    {
        if (!this.IsUsableEntity(target) || dashDirection == null) { return false; }
        local targetType = this.GetTargetType(target);
        if (targetType == "witch" || targetType == "tank") { return false; }
        local sourcePosition = this.GetTutorialPushSourcePosition(target, dashDirection);
        if (sourcePosition == null) { return false; }
        try
        {
            target.Stagger(sourcePosition);
            return true;
        }
        catch (error)
        {
            this.Log("[XNP GR TUTORIAL PUSH] stagger_failed target=" + this.GetEntityIndexSafe(target).tostring() + " error=" + error.tostring());
        }
        return false;
    },

    function ApplyTutorialTeammateRangePush(attacker, teammate, mode, dashDirection)
    {
        if (!this.IsValidTeammateTarget(attacker, teammate) || dashDirection == null) { return false; }
        local direction = this.NormalizeVector(Vector(dashDirection.x, dashDirection.y, 0.0));
        if (direction == null) { return false; }
        local horizontal = this.Settings.XNP_GR_RIGHT_TEAMMATE_PUSH_HORIZONTAL;
        local vertical = this.Settings.XNP_GR_RIGHT_TEAMMATE_PUSH_VERTICAL;
        if (mode == "attack")
        {
            horizontal = this.Settings.XNP_GR_LEFT_TEAMMATE_LAUNCH_HORIZONTAL;
            vertical = this.Settings.XNP_GR_LEFT_TEAMMATE_LAUNCH_VERTICAL;
        }
        return this.ApplyVelocity(teammate, Vector(direction.x * horizontal, direction.y * horizontal, vertical));
    },

    function CollectTutorialDashRangeTargets(origin, radius)
    {
        local targets = [];
        local seen = {};
        local entity = null;
        while ((entity = Entities.FindInSphere(entity, origin, radius)) != null)
        {
            if (!this.IsUsableEntity(entity)) { continue; }
            local index = this.GetEntityIndexSafe(entity);
            if (index < 0 || index in seen) { continue; }
            local targetType = this.GetDashAreaTargetType(entity);
            if (targetType == "invalid" && !this.IsSurvivorPlayer(entity)) { continue; }
            seen[index] <- true;
            targets.append(entity);
        }
        return targets;
    },

    function ApplyTutorialDashRangePush(attacker, mode, nonce, origin, dashDirection)
    {
        if (!this.Settings.XNP_GR_TUTORIAL_DASH_RANGE_PUSH_ENABLED) { return 0; }
        if (mode != "attack" && mode != "right_dash_push") { return 0; }
        if (!this.IsEligibleSurvivor(attacker) || nonce <= 0 || origin == null || dashDirection == null) { return 0; }
        local state = this.GetPlayerState(attacker);
        if (state == null) { return 0; }
        local now = this.GetCurrentTime();
        if (state.tutorial_range_push_last_scan_time > 0.0 && (now - state.tutorial_range_push_last_scan_time) < this.Settings.XNP_GR_TUTORIAL_DASH_RANGE_PUSH_INTERVAL) { return 0; }
        state.tutorial_range_push_last_scan_time = now;
        local previous = state.dash_previous_origin;
        if (previous == null) { previous = origin; }
        local radius = this.Settings.XNP_GR_TUTORIAL_DASH_RANGE_PUSH_RADIUS;
        local stepLength = this.VectorLength(origin - previous);
        local targets = this.CollectTutorialDashRangeTargets(origin, radius + stepLength);
        local affected = 0;
        foreach (target in targets)
        {
            local targetIndex = this.GetEntityIndexSafe(target);
            if (targetIndex < 0 || targetIndex == this.GetEntityIndexSafe(attacker)) { continue; }
            local key = this.GetDashAreaDedupKey(nonce, targetIndex);
            if (this.Settings.XNP_GR_TUTORIAL_DASH_RANGE_PUSH_ONCE_PER_TARGET_NONCE && key in state.tutorial_range_push_targets) { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null || this.DistancePointToSegment(center, previous, origin) > radius) { continue; }
            if (this.GRTraceBlockedByStaticWorld(origin + Vector(0.0, 0.0, 32.0), center, attacker, target)) { continue; }

            if (this.IsValidTeammateTarget(attacker, target))
            {
                if (!this.ApplyTutorialTeammateRangePush(attacker, target, mode, dashDirection)) { continue; }
                state.tutorial_range_push_targets[key] <- true;
                if (mode == "attack")
                {
                    state.left_dash_teammate_contacts[targetIndex.tostring()] <-
                    {
                        nonce = nonce,
                        expires_at = now + 0.75,
                    };
                    this.Log("[XNP GR TEAM] left_dash_contact target=" + targetIndex.tostring() + " nonce=" + nonce.tostring() + " damage_source=native_friendly_melee_event");
                }
                else
                {
                    this.Log("[XNP GR TEAM] right_push target=" + targetIndex.tostring() + " nonce=" + nonce.tostring() + " damage=0 combo=0");
                }
                affected += 1;
                continue;
            }

            local targetType = this.GetDashAreaTargetType(target);
            if (targetType == "invalid") { continue; }
            if (this.IsHeavyDashControlTarget(targetType))
            {
                // Attack control for Charger/Tank is intentionally disabled; right mode uses confirmed line-hit transactions.
                if (mode == "attack")
                {
                    this.PlayDashSkillImpactFX(attacker, target, targetType, nonce, mode);
                    this.RegisterPrimarySkillSparkCandidate(attacker, target, targetType, nonce, mode + "_area", previous, origin);
                }
                continue;
            }
            if (targetType == "common")
            {
                local settled = false;
                if (mode == "attack")
                {
                    settled = this.KillAttackDashCommonTarget(attacker, state, target, targetIndex, "tutorial_range_push");
                }
                else
                {
                    settled = this.ProcessRightDashPushHit(attacker, state, target, targetType, targetIndex, "tutorial_range_push");
                }
                if (!settled) { continue; }
                state.tutorial_range_push_targets[key] <- true;
                affected += 1;
                continue;
            }

            local pushed = this.ApplyTutorialInfectedRangePush(target, dashDirection);
            local stunned = this.ApplyDashAreaStun(attacker, target, targetType, nonce, mode);
            state.tutorial_range_push_targets[key] <- true;
            this.PlayDashSkillImpactFX(attacker, target, targetType, nonce, mode);
            this.RegisterPrimarySkillSparkCandidate(attacker, target, targetType, nonce, mode + "_area", previous, origin);
            this.Log("[XNP GR TUTORIAL PUSH] target=" + targetIndex.tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " mode=" + mode + " stagger=" + pushed.tostring() + " stun=" + stunned.tostring());
            affected += 1;
        }
        return affected;
    },

    function GetDashSkillFxSparkCount(targetType, dashMode)
    {
        if (targetType == "tank") { return this.Settings.tank_fx_spark_count.tointeger(); }
        if (targetType == "witch") { return this.Settings.witch_fx_spark_count.tointeger(); }
        if (dashMode == "attack") { return this.Settings.attack_dash_fx_spark_count.tointeger(); }
        return this.Settings.normal_dash_fx_spark_count.tointeger();
    },

    function GetDashSkillFxScale(targetType, dashMode)
    {
        if (targetType == "tank") { return this.Settings.tank_dash_skill_fx_scale; }
        if (targetType == "witch") { return this.Settings.witch_dash_skill_fx_scale; }
        if (dashMode == "attack") { return this.Settings.attack_dash_skill_fx_scale; }
        return this.Settings.normal_dash_skill_fx_scale;
    },

    function MakeUniqueFxName(prefix, targetIndex, nonce, suffix)
    {
        return prefix + "_" + nonce.tostring() + "_" + targetIndex.tostring() + "_" + suffix + "_" + (this.GetCurrentTime() * 1000.0).tointeger().tostring();
    },

    function MakeExplosionSoundKey(attacker, target, nonce)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(target).tostring() + ":" + nonce.tostring();
    },

    function PlayExplosionSoundOnce(attacker, target, targetType, nonce, mode)
    {
        if (!this.Settings.dash_skill_fx_use_sound || !this.IsUsableEntity(target) || nonce <= 0) { return false; }
        // Attack Dash owns its single hit-feedback sound through the confirmed-contact path below.
        if (mode == "attack") { return false; }
        local state = this.GetPlayerState(attacker);
        if (targetType == "common")
        {
            this.Log("[XNP GR FX] common_skill_sound_suppressed nonce=" + nonce.tostring() + " mode=" + mode + " sound=" + this.Settings.XNP_GR_EXPLOSION_SOUND_NAME);
            return false;
        }
        if (targetType != "smoker" && targetType != "boomer" && targetType != "hunter" && targetType != "spitter" && targetType != "jockey" && targetType != "charger" && targetType != "witch" && targetType != "tank") { return false; }
        local key = this.MakeExplosionSoundKey(attacker, target, nonce);
        if (targetType == "common")
        {
            key = this.GetEntityIndexSafe(attacker).tostring() + ":common:" + nonce.tostring();
        }
        if (key in this.ExplosionSoundDedup) { return true; }
        this.ExplosionSoundDedup[key] <- this.GetCurrentTime() + 1.0;
        local targetIndex = this.GetEntityIndexSafe(target);
        try
        {
            EmitSoundOn(this.Settings.XNP_GR_EXPLOSION_SOUND_NAME, target);
            this.Log("[XNP GR FX] explosion_sound_played target=" + targetIndex.tostring() + " type=" + targetType + " mode=" + mode + " sound=" + this.Settings.XNP_GR_EXPLOSION_SOUND_NAME);
            return true;
        }
        catch (error)
        {
            this.Log("[XNP GR FX] explosion_sound_failed target=" + targetIndex.tostring() + " type=" + targetType + " mode=" + mode + " error=" + error.tostring());
        }
        return false;
    },

    function PlayAttackDashConfirmedHitExplosionSound(player, state, target, targetType, nonce)
    {
        if (state == null || nonce <= 0 || !this.IsUsableEntity(player) || !this.IsUsableEntity(target) || target == player) { return false; }
        if (state.dash_mode != "attack") { return false; }
        if (targetType != "common" && targetType != "smoker" && targetType != "boomer" && targetType != "hunter" && targetType != "spitter" && targetType != "jockey" && targetType != "charger" && targetType != "tank" && targetType != "witch" && targetType != "teammate") { return false; }
        if (state.attack_hit_explosion_sound_nonce == nonce || state.attack_hit_explosion_sound_fired) { return true; }
        state.attack_hit_explosion_sound_fired = true;
        state.attack_hit_explosion_sound_nonce = nonce;
        try
        {
            EmitSoundOn(this.Settings.XNP_GR_EXPLOSION_SOUND_NAME, target);
            this.Log("[XNP GR FX] attack_confirmed_hit_explosion_sound nonce=" + nonce.tostring() + " target=" + this.GetEntityIndexSafe(target).tostring() + " type=" + targetType + " sound=" + this.Settings.XNP_GR_EXPLOSION_SOUND_NAME + " damage=0 particle=0 shake=0");
            return true;
        }
        catch (error)
        {
            state.attack_hit_explosion_sound_fired = false;
            state.attack_hit_explosion_sound_nonce = 0;
            this.Log("[XNP GR FX] attack_confirmed_hit_explosion_sound_failed nonce=" + nonce.tostring() + " target=" + this.GetEntityIndexSafe(target).tostring() + " type=" + targetType + " error=" + error.tostring());
        }
        return false;
    },

    function CleanupExplosionSoundDedup(now)
    {
        local expired = [];
        foreach (key, untilTime in this.ExplosionSoundDedup)
        {
            if (now >= untilTime) { expired.append(key); }
        }
        foreach (key in expired)
        {
            if (key in this.ExplosionSoundDedup) { delete this.ExplosionSoundDedup[key]; }
        }
    },

    function SpawnTankDoubleSparkBundles(tank, effectId, namePrefix)
    {
        local targetIndex = this.GetEntityIndexSafe(tank);
        local origin = this.GetTargetCenter(tank);
        if (origin == null) { origin = this.GetOriginSafe(tank); }
        if (targetIndex < 0 || origin == null) { return false; }
        local sparkCount = this.Settings.tank_fx_spark_count.tointeger();
        local bundleCount = this.Settings.XNP_GR_DOUBLE_SPARK_BUNDLES.tointeger();
        if (bundleCount != 2) { bundleCount = 2; }
        local scale = this.Settings.tank_dash_skill_fx_scale;
        local offsets =
        [
            Vector(-10.0, 0.0, 12.0),
            Vector(10.0, 0.0, 15.0),
            Vector(0.0, -10.0, 18.0),
            Vector(0.0, 10.0, 21.0),
            Vector(-8.0, 8.0, 24.0),
            Vector(8.0, -8.0, 27.0),
            Vector(-12.0, -6.0, 30.0),
            Vector(12.0, 6.0, 33.0),
            Vector(-6.0, 12.0, 36.0),
            Vector(6.0, -12.0, 39.0)
        ];
        for (local bundle = 0; bundle < bundleCount; bundle += 1)
        {
            for (local i = 0; i < sparkCount; i += 1)
            {
                local name = this.MakeUniqueFxName(namePrefix, targetIndex, effectId, bundle.tostring() + "_" + i.tostring());
                local spark = null;
                local offset = offsets[(i + bundle) % offsets.len()];
                try
                {
                    spark = SpawnEntityFromTable("env_spark",
                    {
                        targetname = name,
                        origin = origin + Vector(offset.x * scale, offset.y * scale, offset.z),
                        MaxDelay = "0",
                        Magnitude = "2",
                        TrailLength = "2",
                    });
                }
                catch (error)
                {
                    spark = null;
                }
                if (!this.IsUsableEntity(spark)) { continue; }
                try { DoEntFire(name, "SparkOnce", "", 0.0, tank, tank); } catch (error2) {}
                try { DoEntFire(name, "Kill", "", 0.20, null, null); } catch (error3) {}
            }
        }
        return true;
    },

    function SpawnSkillTargetDoubleSparkBundles(target, targetType, effectId, namePrefix)
    {
        local targetIndex = this.GetEntityIndexSafe(target);
        local origin = this.GetTargetCenter(target);
        if (origin == null) { origin = this.GetOriginSafe(target); }
        if (targetIndex < 0 || origin == null) { return false; }
        local sparkCount = this.GetDashSkillFxSparkCount(targetType, "attack").tointeger();
        if (sparkCount < 1) { sparkCount = 1; }
        local scale = this.GetDashSkillFxScale(targetType, "attack");
        local offsets =
        [
            Vector(-10.0, 0.0, 12.0),
            Vector(10.0, 0.0, 15.0),
            Vector(0.0, -10.0, 18.0),
            Vector(0.0, 10.0, 21.0),
            Vector(-8.0, 8.0, 24.0),
            Vector(8.0, -8.0, 27.0)
        ];
        for (local bundle = 0; bundle < 2; bundle += 1)
        {
            for (local i = 0; i < sparkCount; i += 1)
            {
                local name = this.MakeUniqueFxName(namePrefix, targetIndex, effectId, bundle.tostring() + "_" + i.tostring());
                local offset = offsets[(i + bundle) % offsets.len()];
                local spark = null;
                try
                {
                    spark = SpawnEntityFromTable("env_spark",
                    {
                        targetname = name,
                        origin = origin + Vector(offset.x * scale, offset.y * scale, offset.z),
                        MaxDelay = "0",
                        Magnitude = "2",
                        TrailLength = "2",
                    });
                }
                catch (error)
                {
                    spark = null;
                }
                if (!this.IsUsableEntity(spark)) { continue; }
                try { DoEntFire(name, "SparkOnce", "", 0.0, target, target); } catch (error2) {}
                try { DoEntFire(name, "Kill", "", 0.20, null, null); } catch (error3) {}
            }
        }
        return true;
    },

    function PlaySkillTargetDoubleSpark(attacker, target, targetType, skillNonce, sourceType)
    {
        if (!this.Settings.dash_skill_fx_enabled || !this.Settings.dash_skill_fx_use_sparks) { return false; }
        if (!this.IsEligibleSurvivor(attacker) || !this.IsQualifiedSkillFxTarget(target) || skillNonce <= 0) { return false; }
        if (sourceType != "attack" && sourceType != "attack_dash" && sourceType != "right_dash_push") { return false; }
        local state = this.GetPlayerState(attacker);
        if (state == null) { return false; }
        local candidateSource = sourceType;
        if (candidateSource == "attack_dash") { candidateSource = "attack"; }
        return this.RegisterPrimarySkillSparkCandidate(attacker, target, targetType, skillNonce, candidateSource, state.dash_previous_origin, state.dash_current_origin);
    },

    function RegisterPrimarySkillSparkCandidate(attacker, target, targetType, skillNonce, sourceType, segmentStart, segmentEnd)
    {
        if (!this.Settings.XNP_GR_PRIMARY_SPARK_ONE_PER_SKILL_NONCE) { return false; }
        if (!this.Settings.dash_skill_fx_enabled || !this.Settings.dash_skill_fx_use_sparks) { return false; }
        if (!this.IsEligibleSurvivor(attacker) || !this.IsQualifiedSkillFxTarget(target) || skillNonce <= 0) { return false; }
        local state = this.GetPlayerState(attacker);
        if (state == null || state.action_nonce != skillNonce) { return false; }
        local targetCenter = this.GetTargetCenter(target);
        if (targetCenter == null) { targetCenter = this.GetOriginSafe(target); }
        local attackerOrigin = this.GetOriginSafe(attacker);
        if (targetCenter == null || attackerOrigin == null) { return false; }
        local priority = 0;
        if (sourceType.find("_area") != null) { priority = 1; }
        local centerlineDistance = 999999.0;
        if (segmentStart != null && segmentEnd != null)
        {
            centerlineDistance = this.DistancePointToSegment(targetCenter, segmentStart, segmentEnd);
        }
        local attackerDistance = this.VectorLength(targetCenter - attackerOrigin);
        local targetIndex = this.GetEntityIndexSafe(target);
        local candidate =
        {
            target = target,
            target_type = targetType,
            source_type = sourceType,
            priority = priority,
            centerline_distance = centerlineDistance,
            attacker_distance = attackerDistance,
            entindex = targetIndex,
        };
        local current = state.primary_spark_candidate;
        local replace = current == null;
        if (!replace && priority < current.priority) { replace = true; }
        else if (!replace && priority == current.priority && centerlineDistance < current.centerline_distance) { replace = true; }
        else if (!replace && priority == current.priority && centerlineDistance == current.centerline_distance && attackerDistance < current.attacker_distance) { replace = true; }
        else if (!replace && priority == current.priority && centerlineDistance == current.centerline_distance && attackerDistance == current.attacker_distance && targetIndex < current.entindex) { replace = true; }
        if (replace) { state.primary_spark_candidate = candidate; }
        return true;
    },

    function FlushPrimarySkillSpark(attacker, state, skillNonce)
    {
        if (state == null || skillNonce <= 0 || state.primary_spark_played_nonce == skillNonce) { return false; }
        local candidate = state.primary_spark_candidate;
        state.primary_spark_played_nonce = skillNonce;
        state.primary_spark_candidate = null;
        if (candidate == null || !this.IsUsableEntity(candidate.target)) { return false; }
        local attackerIndex = this.GetEntityIndexSafe(attacker);
        local targetIndex = candidate.entindex;
        local key = "primary:" + attackerIndex.tostring() + ":" + skillNonce.tostring();
        if (key in this.SkillImpactSparkDedup) { return false; }
        this.SkillImpactSparkDedup[key] <- this.GetCurrentTime() + this.Settings.XNP_GR_TANK_MELEE_PROCESSED_TTL;
        if (!this.SpawnSkillTargetDoubleSparkBundles(candidate.target, candidate.target_type, skillNonce, "xnp_gr_skill_primary_spark")) { return false; }
        this.Log("[XNP GR FX] primary_spark_target attacker=" + attackerIndex.tostring() + " target=" + targetIndex.tostring() + " type=" + candidate.target_type + " nonce=" + skillNonce.tostring() + " source=" + candidate.source_type + " priority=" + candidate.priority.tostring() + " centerline=" + candidate.centerline_distance.tostring());
        return true;
    },

    function PlayPrimaryMeleeSparkOnce(attacker, target, targetType, attackId)
    {
        if (!this.Settings.XNP_GR_PRIMARY_SPARK_ONE_PER_MELEE_SWING || attackId <= 0) { return false; }
        if (!this.IsEligibleSurvivor(attacker) || !this.IsUsableEntity(target)) { return false; }
        local key = this.GetEntityIndexSafe(attacker).tostring() + ":" + attackId.tostring();
        if (key in this.MeleePrimarySparkDedup) { return false; }
        this.MeleePrimarySparkDedup[key] <- this.GetCurrentTime() + this.Settings.XNP_GR_TEAMMATE_COMBO_PROCESSED_TTL;
        if (targetType == "tank") { return this.PlayTankMeleeX2DoubleSpark(attacker, target, attackId); }
        return this.SpawnSkillTargetDoubleSparkBundles(target, targetType, attackId, "xnp_gr_melee_primary_spark");
    },

    function PlayTankMeleeX2DoubleSpark(attacker, tank, attackId)
    {
        if (!this.Settings.dash_skill_fx_enabled || !this.Settings.dash_skill_fx_use_sparks) { return false; }
        if (!this.IsTankTarget(tank) || attackId <= 0) { return false; }
        local key = this.GetTankMeleeAttackKey(attacker, tank, attackId);
        if (key in this.TankX2SparkDedup) { return false; }
        this.TankX2SparkDedup[key] <- this.GetCurrentTime() + this.Settings.XNP_GR_TANK_MELEE_PROCESSED_TTL;
        if (!this.SpawnTankDoubleSparkBundles(tank, attackId, "xnp_gr_tank_x2_spark")) { return false; }
        local targetIndex = this.GetEntityIndexSafe(tank);
        this.Log("[XNP GR FX] x2_double_spark target=" + targetIndex.tostring() + " attack_id=" + attackId.tostring() + " bundles=2");
        return true;
    },

    function PlaySkillAttackTankDoubleSpark(attacker, tank, skillNonce)
    {
        return this.PlaySkillTargetDoubleSpark(attacker, tank, "tank", skillNonce, "attack");
    },

    function MakeImpactShakeKey(attacker, target, nonce)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(target).tostring() + ":" + nonce.tostring();
    },

    function PlayImpactScreenShakeOnce(attacker, target, targetType, nonce, sourceType)
    {
        if (!this.Settings.XNP_GR_IMPACT_SHAKE_ENABLED || !this.IsUsableEntity(target) || nonce <= 0 || sourceType == "melee") { return false; }
        local key = this.MakeImpactShakeKey(attacker, target, nonce);
        if (targetType == "common")
        {
            key = this.GetEntityIndexSafe(attacker).tostring() + ":common:" + nonce.tostring();
        }
        if (key in this.ImpactShakeDedup) { return false; }
        this.ImpactShakeDedup[key] <- this.GetCurrentTime() + 1.0;
        local origin = this.GetTargetCenter(target);
        if (origin == null) { origin = this.GetOriginSafe(target); }
        if (origin == null) { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        local name = this.MakeUniqueFxName("xnp_gr_impact_shake", targetIndex, nonce, sourceType);
        local shake = null;
        try
        {
            shake = SpawnEntityFromTable("env_shake",
            {
                targetname = name,
                origin = origin,
                amplitude = (2.0 * this.Settings.XNP_GR_IMPACT_SHAKE_SCALE).tostring(),
                radius = "320",
                duration = "0.18",
                frequency = "18",
                spawnflags = "4",
            });
        }
        catch (error)
        {
            shake = null;
        }
        if (!this.IsUsableEntity(shake)) { return false; }
        try { DoEntFire(name, "StartShake", "", 0.0, attacker, attacker); } catch (error2) {}
        try { DoEntFire(name, "Kill", "", 0.25, null, null); } catch (error3) {}
        this.Log("[XNP GR FX] impact_shake target=" + targetIndex.tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " source=" + sourceType);
        return true;
    },

    function CleanupImpactFeedbackDedup(now)
    {
        foreach (tableRef in [this.SkillImpactSparkDedup, this.SkillImpactFxDedup, this.ImpactShakeDedup])
        {
            local expired = [];
            foreach (key, untilTime in tableRef)
            {
                if (now >= untilTime) { expired.append(key); }
            }
            foreach (key in expired)
            {
                if (key in tableRef) { delete tableRef[key]; }
            }
        }
    },

    function PlayDashSkillImpactFX(attacker, target, targetType, nonce, dashMode)
    {
        if (!this.Settings.dash_skill_fx_enabled) { return false; }
        if (dashMode != "normal" && dashMode != "attack" && dashMode != "right_dash_push" && dashMode != "melee") { return false; }
        local state = this.GetPlayerState(attacker);
        if (dashMode == "attack" && state != null && (state.boomer_blast_triggered_nonce == nonce || state.boomer_blast_pending_nonce == nonce)) { return true; }
        if (targetType == "common") { return this.PlayVisualBlastOnly(attacker, target, targetType, nonce, dashMode); }
        if (!this.IsQualifiedSkillFxTarget(target)) { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        if (targetIndex < 0) { return false; }
        if (dashMode != "melee")
        {
            local fxKey = this.MakeExplosionSoundKey(attacker, target, nonce);
            if (fxKey in this.SkillImpactFxDedup) { return true; }
            this.SkillImpactFxDedup[fxKey] <- this.GetCurrentTime() + 1.0;
        }
        local origin = this.GetTargetCenter(target);
        if (origin == null) { origin = this.GetOriginSafe(target); }
        if (origin == null) { return false; }
        local scale = this.GetDashSkillFxScale(targetType, dashMode);
        if (this.Settings.dash_skill_fx_use_light_flash)
        {
            local lightName = this.MakeUniqueFxName("xnp_gr_skill_light", targetIndex, nonce, "flash");
            local light = null;
            try
            {
                light = SpawnEntityFromTable("light_dynamic",
                {
                    targetname = lightName,
                    origin = origin,
                    _light = "255 220 96 255",
                    brightness = "4",
                    distance = (160.0 * scale).tostring(),
                    style = "0",
                });
            }
            catch (error4)
            {
                light = null;
            }
            if (this.IsUsableEntity(light))
            {
                try { DoEntFire(lightName, "TurnOn", "", 0.0, target, target); } catch (error5) {}
                try { DoEntFire(lightName, "Kill", "", 0.16, null, null); } catch (error6) {}
                this.Log("[XNP GR FX] light_flash_created target=" + targetIndex.tostring());
            }
        }
        if (this.Settings.dash_skill_fx_use_particle_secondary)
        {
            this.Log("[XNP GR FX] visual_blast_particle_api_disabled target=" + targetIndex.tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " mode=" + dashMode);
        }
        this.PlayExplosionSoundOnce(attacker, target, targetType, nonce, dashMode);
        this.PlayImpactScreenShakeOnce(attacker, target, targetType, nonce, dashMode);
        local cleanupKey = nonce.tostring() + ":" + targetIndex.tostring();
        this.AreaFxCleanup[cleanupKey] <- { target = targetIndex, nonce = nonce, due = this.GetCurrentTime() + 0.30 };
        this.Log("[XNP GR FX] skill_impact target=" + targetIndex.tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " mode=" + dashMode);
        return true;
    },

    function PlayVisualBlastOnly(attacker, target, targetType, nonce, sourceType)
    {
        if (!this.Settings.dash_skill_fx_enabled) { return false; }
        if (!this.IsUsableEntity(target)) { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        if (targetIndex < 0) { return false; }
        if (sourceType != "melee")
        {
            local fxKey = this.MakeExplosionSoundKey(attacker, target, nonce);
            if (fxKey in this.SkillImpactFxDedup) { return true; }
            this.SkillImpactFxDedup[fxKey] <- this.GetCurrentTime() + 1.0;
        }
        local origin = this.GetTargetCenter(target);
        if (origin == null) { origin = this.GetOriginSafe(target); }
        if (origin == null) { return false; }
        if (this.Settings.dash_skill_fx_use_light_flash)
        {
            local lightName = this.MakeUniqueFxName("xnp_gr_visual_blast_light", targetIndex, nonce, sourceType);
            local light = null;
            try
            {
                light = SpawnEntityFromTable("light_dynamic",
                {
                    targetname = lightName,
                    origin = origin,
                    _light = "255 220 96 255",
                    brightness = "3",
                    distance = "130",
                    style = "0",
                });
            }
            catch (error)
            {
                light = null;
            }
            if (this.IsUsableEntity(light))
            {
                try { DoEntFire(lightName, "TurnOn", "", 0.0, target, target); } catch (error2) {}
                try { DoEntFire(lightName, "Kill", "", 0.14, null, null); } catch (error3) {}
            }
        }
        if (this.Settings.dash_skill_fx_use_particle_secondary)
        {
            this.Log("[XNP GR FX] visual_blast_particle_api_disabled nonce=" + nonce.tostring() + " source=" + sourceType);
        }
        if (this.Settings.dash_skill_fx_use_sound && sourceType == "melee")
        {
            try { EmitSoundOn("BaseGrenade.Explode", target); } catch (error5) {}
        }
        else if (this.Settings.dash_skill_fx_use_sound)
        {
            this.PlayExplosionSoundOnce(attacker, target, targetType, nonce, sourceType);
        }
        this.PlayImpactScreenShakeOnce(attacker, target, targetType, nonce, sourceType);
        this.Log("[XNP GR FX] visual_blast_only target=" + targetIndex.tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " source=" + sourceType + " damage=" + this.Settings.XNP_GR_VISUAL_BLAST_DAMAGE.tostring());
        return true;
    },

    function PlayMeleeImpactFX(attacker, target, targetType, nonce, sourceType)
    {
        if (targetType == "common")
        {
            return this.PlayVisualBlastOnly(attacker, target, targetType, nonce, sourceType);
        }
        if (targetType == "tank" && sourceType == "melee")
        {
            return this.PlayDashSkillImpactFX(attacker, target, targetType, nonce, "melee");
        }
        if (this.IsSpecialHealTargetType(targetType))
        {
            local fxMode = "melee";
            if (sourceType == "attack_dash") { fxMode = "attack"; }
            else if (sourceType == "right_dash_push") { fxMode = "right_dash_push"; }
            return this.PlayDashSkillImpactFX(attacker, target, targetType, nonce, fxMode);
        }
        return false;
    },

    function GetCommonBlastDamageGuardKey(attacker, target)
    {
        return this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(target).tostring();
    },

    function MarkCommonBlastDamageGuard(attacker, target)
    {
        this.CommonBlastDamageGuard[this.GetCommonBlastDamageGuardKey(attacker, target)] <- this.GetCurrentTime() + 0.35;
    },

    function IsCommonBlastDamageGuarded(attacker, target)
    {
        local key = this.GetCommonBlastDamageGuardKey(attacker, target);
        if (!(key in this.CommonBlastDamageGuard)) { return false; }
        if (this.GetCurrentTime() > this.CommonBlastDamageGuard[key])
        {
            delete this.CommonBlastDamageGuard[key];
            return false;
        }
        return true;
    },

    function CleanupCommonBlastDamageGuard(now)
    {
        local expired = [];
        foreach (key, untilTime in this.CommonBlastDamageGuard)
        {
            if (now >= untilTime) { expired.append(key); }
        }
        foreach (key in expired)
        {
            if (key in this.CommonBlastDamageGuard) { delete this.CommonBlastDamageGuard[key]; }
        }
    },

    function ApplyCommonBlastDamage(attacker, primaryTarget, state, nonce, sourceType, origin)
    {
        if (!this.Settings.XNP_GR_COMMON_BLAST_DAMAGE_ENABLED || state == null || nonce <= 0 || origin == null) { return 0; }
        if (!this.IsUsableEntity(attacker) || !this.IsUsableEntity(primaryTarget) || this.GetClassname(primaryTarget) != "infected") { return 0; }
        local attackerIndex = this.GetEntityIndexSafe(attacker);
        local primaryIndex = this.GetEntityIndexSafe(primaryTarget);
        if (attackerIndex < 0 || primaryIndex < 0) { return 0; }
        local triggerKey = attackerIndex.tostring() + ":" + nonce.tostring();
        if (triggerKey in state.common_blast_trigger_keys) { return 0; }
        state.common_blast_trigger_keys[triggerKey] <- true;
        local damage = this.Settings.XNP_GR_COMMON_BLAST_DAMAGE;
        local radius = this.Settings.XNP_GR_COMMON_BLAST_RADIUS;
        this.Log("[XNP GR COMMON BLAST] started attacker=" + attackerIndex.tostring() + " attack_id=" + nonce.tostring() + " origin=" + this.VectorToLog(origin) + " damage=" + damage.tostring() + " radius=" + radius.tostring());
        local targets = this.GetAllDamageTargetsNear(origin, radius);
        local affected = 0;
        foreach (target in targets)
        {
            if (affected >= this.Settings.XNP_GR_COMMON_BLAST_MAX_TARGETS.tointeger()) { break; }
            if (!this.IsUsableEntity(target) || this.GetClassname(target) != "infected" || this.GetHealthSafe(target) <= 0) { continue; }
            local targetIndex = this.GetEntityIndexSafe(target);
            if (targetIndex < 0) { continue; }
            local targetKey = nonce.tostring() + ":" + targetIndex.tostring();
            if (targetKey in state.common_blast_damage_targets) { continue; }
            state.common_blast_damage_targets[targetKey] <- true;
            this.MarkCommonBlastDamageGuard(attacker, target);
            if (this.ApplyDamageToTarget(target, attacker, damage))
            {
                affected += 1;
                this.Log("[XNP GR COMMON BLAST] damaged target=" + targetIndex.tostring() + " amount=" + damage.tostring());
            }
        }
        this.Log("[XNP GR COMMON BLAST] complete attack_id=" + nonce.tostring() + " affected=" + affected.tostring() + " source=" + sourceType);
        return affected;
    },

    function CaptureExistingCommonRagdolls()
    {
        local snapshot = {};
        foreach (className in ["prop_ragdoll", "infected"])
        {
            local entity = null;
            while ((entity = Entities.FindByClassname(entity, className)) != null)
            {
                if (className == "infected" && this.GetHealthSafe(entity) > 0) { continue; }
                local index = this.GetEntityIndexSafe(entity);
                if (index >= 0) { snapshot[index.tostring()] <- true; }
            }
        }
        return snapshot;
    },

    function ArmCommonRagdollLaunch(attacker, target, state, nonce, sourceType)
    {
        if (!this.Settings.XNP_GR_COMMON_RAGDOLL_SECONDARY_FORCE_ENABLED || state == null || nonce <= 0) { return false; }
        if (!this.IsUsableEntity(target) || this.GetClassname(target) != "infected") { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        local origin = this.GetOriginSafe(target);
        if (targetIndex < 0 || origin == null) { return false; }
        local key = this.GetEntityIndexSafe(attacker).tostring() + ":" + nonce.tostring() + ":" + targetIndex.tostring();
        if (key in this.CommonRagdollPending) { return true; }
        local direction = this.BuildDirectionalLaunchDirection(attacker, target, state);
        if (direction == null) { return false; }
        local horizontal = this.Settings.XNP_GR_COMMON_RAGDOLL_HORIZONTAL;
        local vertical = this.Settings.XNP_GR_COMMON_RAGDOLL_VERTICAL;
        if (sourceType == "right_dash_push")
        {
            horizontal = this.Settings.XNP_GR_RIGHT_RAGDOLL_HORIZONTAL;
            vertical = this.Settings.XNP_GR_RIGHT_RAGDOLL_VERTICAL;
        }
        local now = this.GetCurrentTime();
        this.CommonRagdollPending[key] <- {
            attacker = this.GetEntityIndexSafe(attacker),
            target = targetIndex,
            target_handle = target,
            state_ref = state,
            nonce = nonce,
            source = sourceType,
            origin = origin,
            model = this.GetModelNameSafe(target),
            direction = direction,
            horizontal = horizontal,
            vertical = vertical,
            existing = this.CaptureExistingCommonRagdolls(),
            kill_at = now + this.Settings.XNP_GR_COMMON_RAGDOLL_KILL_DELAY,
            kill_applied = false,
            retry_index = 0,
            retry_offsets = [0.0, 0.03, 0.08],
            search_after = now + this.Settings.XNP_GR_COMMON_RAGDOLL_KILL_DELAY,
            expires = now + this.Settings.XNP_GR_COMMON_RAGDOLL_SEARCH_TIMEOUT
        };
        this.Log("[XNP GR RAGDOLL] armed target=" + targetIndex.tostring() + " nonce=" + nonce.tostring() + " origin=" + this.VectorToLog(origin));
        return true;
    },

    function FindMatchingCommonRagdoll(data)
    {
        if (data == null || data.origin == null) { return null; }
        local best = null;
        local bestDistance = this.Settings.XNP_GR_COMMON_RAGDOLL_MATCH_RADIUS + 1.0;
        foreach (className in ["prop_ragdoll", "infected"])
        {
            local entity = null;
            while ((entity = Entities.FindByClassnameWithin(entity, className, data.origin, this.Settings.XNP_GR_COMMON_RAGDOLL_MATCH_RADIUS)) != null)
            {
                if (!this.IsUsableEntity(entity) || this.GetClassname(entity) == "player") { continue; }
                if (className == "infected" && this.GetHealthSafe(entity) > 0) { continue; }
                local index = this.GetEntityIndexSafe(entity);
                if (index < 0) { continue; }
                local indexKey = index.tostring();
                if (indexKey in data.existing) { continue; }
                local model = this.GetModelNameSafe(entity);
                if (data.model != "" && model != data.model) { continue; }
                if (data.model == "" && className != "infected") { continue; }
                local candidateOrigin = this.GetOriginSafe(entity);
                if (candidateOrigin == null) { continue; }
                local distance = this.VectorLength(candidateOrigin - data.origin);
                if (distance < bestDistance)
                {
                    best = entity;
                    bestDistance = distance;
                }
            }
        }
        if (best == null) { return null; }
        return { entity = best, distance = bestDistance };
    },

    function MaintainCommonRagdollLaunch(now)
    {
        local completed = [];
        foreach (key, data in this.CommonRagdollPending)
        {
            if (data == null)
            {
                completed.append(key);
                continue;
            }
            if (!data.kill_applied)
            {
                if (now < data.kill_at) { continue; }
                data.kill_applied = true;
                local attacker = this.GetEntityFromIndex(data.attacker);
                local target = data.target_handle;
                local killed = false;
                if (this.IsUsableEntity(attacker) && this.IsUsableEntity(target) && this.GetClassname(target) == "infected")
                {
                    if (data.source != "right_dash_push")
                    {
                        this.ApplyCommonBlastDamage(attacker, target, data.state_ref, data.nonce, data.source, data.origin);
                    }
                    killed = this.GetHealthSafe(target) <= 0;
                    if (!killed)
                    {
                        this.RegisterDashDamageContext(attacker, target, data.nonce);
                        killed = this.ApplyDamageToTarget(target, attacker, this.Settings.XNP_GR_ATTACK_COMMON_KILL_DAMAGE);
                    }
                }
                this.Log("[XNP GR RAGDOLL] delayed_kill target=" + data.target.tostring() + " nonce=" + data.nonce.tostring() + " success=" + killed.tostring());
                data.search_after = now;
            }
            if (now < data.search_after) { continue; }
            local match = this.FindMatchingCommonRagdoll(data);
            if (match != null && this.IsUsableEntity(match.entity))
            {
                local velocity = Vector(data.direction.x * data.horizontal, data.direction.y * data.horizontal, data.vertical);
                local applied = this.ApplyVelocity(match.entity, velocity);
                this.Log("[XNP GR RAGDOLL] corpse_matched target=" + data.target.tostring() + " corpse=" + this.GetEntityIndexSafe(match.entity).tostring() + " nonce=" + data.nonce.tostring() + " distance=" + match.distance.tostring() + " retry=" + data.retry_index.tostring());
                this.Log("[XNP GR RAGDOLL] corpse_impulse_applied corpse=" + this.GetEntityIndexSafe(match.entity).tostring() + " nonce=" + data.nonce.tostring() + " velocity=" + this.VectorToLog(velocity) + " applied=" + applied.tostring());
                completed.append(key);
                continue;
            }
            data.retry_index += 1;
            if (data.retry_index >= data.retry_offsets.len() || now >= data.expires)
            {
                this.Log("[XNP GR RAGDOLL] failed nonce=" + data.nonce.tostring() + " reason=no_matching_ragdoll");
                completed.append(key);
                continue;
            }
            data.search_after = data.kill_at + data.retry_offsets[data.retry_index];
        }
        foreach (key in completed)
        {
            if (key in this.CommonRagdollPending) { delete this.CommonRagdollPending[key]; }
        }
    },

    function HandleCommonMeleeImpact(attacker, target, state, attackId)
    {
        if (state == null || !this.IsUsableEntity(target) || this.GetClassname(target) != "infected") { return false; }
        local origin = this.GetTargetCenter(target);
        if (origin == null) { origin = this.GetOriginSafe(target); }
        this.PlayMeleeImpactFX(attacker, target, "common", attackId, "melee");
        this.ApplyCommonBlastDamage(attacker, target, state, attackId, "melee", origin);
        return true;
    },
    function MaintainDashSkillFxCleanup(now)
    {
        local done = [];
        foreach (key, data in this.AreaFxCleanup)
        {
            if (data == null || now >= data.due)
            {
                done.append(key);
            }
        }
        foreach (key in done)
        {
            if (key in this.AreaFxCleanup)
            {
                local data = this.AreaFxCleanup[key];
                this.Log("[XNP GR FX] cleanup_complete target=" + data.target.tostring() + " nonce=" + data.nonce.tostring());
                delete this.AreaFxCleanup[key];
            }
        }
    },

    function ProcessDashAreaPulse(player, state, nonce, dashMode)
    {
        if (state == null || state.state_name != this.STATE_AIR_DASH || nonce <= 0) { return 0; }
        local current = state.dash_current_origin;
        if (current == null) { current = this.GetOriginSafe(player); }
        if (current == null) { return 0; }
        if (dashMode == "right_dash_push") { return 0; }
        local affected = this.ApplyTutorialDashRangePush(player, dashMode, nonce, current, state.dash_direction);
        if (affected > 0 && state.area_stun_logged_nonce != nonce)
        {
            state.area_stun_logged_nonce = nonce;
            this.Log("[XNP GR AREA] tutorial_pulse nonce=" + nonce.tostring() + " mode=" + dashMode + " affected=" + affected.tostring());
        }
        return affected;
    },

    function TryApplyDashWallSlide(player, state)
    {
        if (!this.Settings.dash_wall_slide_enabled || state == null || state.dash_direction == null || state.last_world_trace_normal == null) { return false; }
        local normal = state.last_world_trace_normal;
        if (normal.z > this.Settings.dash_wall_normal_z_threshold || normal.z < -this.Settings.dash_wall_normal_z_threshold) { return false; }
        local dot = this.DotProduct(state.dash_direction, normal);
        local tangent = Vector(state.dash_direction.x - normal.x * dot, state.dash_direction.y - normal.y * dot, state.dash_direction.z - normal.z * dot);
        tangent = this.NormalizeVector(tangent);
        if (tangent == null) { return false; }
        local speed = this.Settings.dash_speed * this.Settings.dash_wall_slide_tangent_scale;
        if (speed > this.Settings.dash_wall_slide_max_speed) { speed = this.Settings.dash_wall_slide_max_speed; }
        this.ApplyVelocity(player, Vector(tangent.x * speed, tangent.y * speed, tangent.z * speed));
        this.Log("dash_wall_slide nonce=" + state.action_nonce.tostring() + " speed=" + speed.tostring() + " normal_z=" + normal.z.tostring());
        return true;
    },

    function ApplyDamageToTarget(target, attacker, damage)
    {
        if (!this.IsAllowedDamageTarget(target) || damage <= 0.0) { return false; }
        this.MarkInternalDamage(attacker, target);
        try { target.TakeDamage(damage, 4, attacker); return true; } catch (error) {}
        try { target.TakeDamageEx(attacker, attacker, null, Vector(0, 0, 0), this.GetOriginSafe(target), damage, 4); return true; } catch (error2) {}
        return false;
    },

    function MarkInternalDamage(attacker, target)
    {
        local key = this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(target).tostring();
        this.InternalDamageIgnore[key] <- this.GetCurrentTime() + 0.35;
    },

    function IsMarkedInternalDamage(attacker, target)
    {
        local key = this.GetEntityIndexSafe(attacker).tostring() + ":" + this.GetEntityIndexSafe(target).tostring();
        if (!(key in this.InternalDamageIgnore)) { return false; }
        if (this.GetCurrentTime() > this.InternalDamageIgnore[key])
        {
            delete this.InternalDamageIgnore[key];
            return false;
        }
        return true;
    },

    function ApplyKnockback(target, direction)
    {
        local t = this.GetTargetType(target);
        if (t == "tank")
        {
            return false;
        }
        if (t == "witch")
        {
            return false;
        }
        if (direction == null) { return false; }
        local velocity = Vector(direction.x * this.Settings.knockback_force, direction.y * this.Settings.knockback_force, 180.0);
        return this.ApplyVelocity(target, velocity);
    },

    function GetAttackKnockbackProfile(targetType)
    {
        local force = this.Settings.XNP_GR_ATTACK_KNOCKBACK_SPECIAL_FORCE;
        local vertical = this.Settings.XNP_GR_ATTACK_KNOCKBACK_VERTICAL_LIFT;
        local method = "velocity";
        if (targetType == "common")
        {
            force = this.Settings.XNP_GR_ATTACK_KNOCKBACK_COMMON_FORCE;
            vertical = this.Settings.XNP_GR_ATTACK_KNOCKBACK_COMMON_VERTICAL_LIFT;
        }
        else if (targetType == "witch")
        {
            force = this.Settings.XNP_GR_ATTACK_KNOCKBACK_WITCH_FORCE;
            vertical = this.Settings.XNP_GR_ATTACK_KNOCKBACK_WITCH_VERTICAL_LIFT;
            method = "velocity_safe_witch";
        }
        else if (targetType == "tank")
        {
            force = this.Settings.XNP_GR_ATTACK_KNOCKBACK_TANK_FORCE;
            vertical = this.Settings.XNP_GR_ATTACK_KNOCKBACK_TANK_VERTICAL_LIFT;
            method = "velocity_stagger_suppression_limited";
        }
        return { force = force, vertical = vertical, method = method };
    },

    function BuildAttackKnockbackDirection(attacker, target, state)
    {
        local attackerOrigin = this.GetOriginSafe(attacker);
        local targetOrigin = this.GetOriginSafe(target);
        if (attackerOrigin != null && targetOrigin != null)
        {
            local direction = this.NormalizeVector(Vector(targetOrigin.x - attackerOrigin.x, targetOrigin.y - attackerOrigin.y, 0.0));
            if (direction != null) { return direction; }
        }
        if (state != null && state.dash_direction != null)
        {
            return this.NormalizeVector(Vector(state.dash_direction.x, state.dash_direction.y, 0.0));
        }
        return null;
    },

    function GetDirectionalLaunchProfile(targetType)
    {
        local h = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_SPECIAL_HORIZONTAL;
        local u = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_SPECIAL_VERTICAL;
        if (targetType == "common")
        {
            h = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_COMMON_HORIZONTAL;
            u = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_COMMON_VERTICAL;
        }
        else if (targetType == "charger")
        {
            h = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_CHARGER_HORIZONTAL;
            u = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_CHARGER_VERTICAL;
        }
        else if (targetType == "witch")
        {
            h = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_WITCH_HORIZONTAL;
            u = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_WITCH_VERTICAL;
        }
        else if (targetType == "tank")
        {
            h = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_TANK_HORIZONTAL;
            u = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_TANK_VERTICAL;
        }
        return { horizontal = h, vertical = u };
    },

    function BuildDirectionalLaunchDirection(attacker, target, state)
    {
        local attackerOrigin = this.GetOriginSafe(attacker);
        local targetOrigin = this.GetTargetCenter(target);
        if (targetOrigin == null) { targetOrigin = this.GetOriginSafe(target); }
        if (attackerOrigin != null && targetOrigin != null)
        {
            local direction = this.NormalizeVector(Vector(targetOrigin.x - attackerOrigin.x, targetOrigin.y - attackerOrigin.y, 0.0));
            if (direction != null) { return direction; }
        }
        local forward = this.GetViewForward(attacker);
        if (forward != null)
        {
            local fallback = this.NormalizeVector(Vector(forward.x, forward.y, 0.0));
            if (fallback != null) { return fallback; }
        }
        if (state != null && state.dash_direction != null)
        {
            local dashFallback = this.NormalizeVector(Vector(state.dash_direction.x, state.dash_direction.y, 0.0));
            if (dashFallback != null) { return dashFallback; }
        }
        return Vector(1.0, 0.0, 0.0);
    },

    function ApplyDirectionalLaunch(attacker, target, targetType, source, nonce, state)
    {
        if (!this.IsUsableEntity(attacker) || !this.IsUsableEntity(target) || target == attacker) { return false; }
        local direction = this.BuildDirectionalLaunchDirection(attacker, target, state);
        if (direction == null) { return false; }
        local profile = this.GetDirectionalLaunchProfile(targetType);
        local velocity = Vector(direction.x * profile.horizontal, direction.y * profile.horizontal, profile.vertical);
        local applied = false;
        if (targetType == "tank") { applied = this.ApplyTankAreaVelocity(target, velocity); }
        else { applied = this.ApplyVelocity(target, velocity); }
        this.Log("[XNP GR LAUNCH] directional_applied source=" + source + " target=" + this.GetEntityIndexSafe(target).tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " hforce=" + profile.horizontal.tostring() + " uforce=" + profile.vertical.tostring() + " applied=" + applied.tostring());
        return applied;
    },

    function GetNaturalLivePushProfile(targetType)
    {
        if (targetType == "common")
        {
            return { horizontal = this.Settings.XNP_GR_COMMON_LIVE_PUSH_HORIZONTAL, vertical = this.Settings.XNP_GR_COMMON_LIVE_PUSH_VERTICAL };
        }
        if (targetType == "charger")
        {
            return { horizontal = this.Settings.XNP_GR_CHARGER_LIVE_PUSH_HORIZONTAL, vertical = this.Settings.XNP_GR_CHARGER_LIVE_PUSH_VERTICAL };
        }
        if (targetType == "witch")
        {
            return { horizontal = this.Settings.XNP_GR_WITCH_LIVE_PUSH_HORIZONTAL, vertical = this.Settings.XNP_GR_WITCH_LIVE_PUSH_VERTICAL };
        }
        if (targetType == "tank")
        {
            return { horizontal = this.Settings.XNP_GR_TANK_LIVE_PUSH_HORIZONTAL, vertical = this.Settings.XNP_GR_TANK_LIVE_PUSH_VERTICAL };
        }
        return { horizontal = this.Settings.XNP_GR_SPECIAL_LIVE_PUSH_HORIZONTAL, vertical = this.Settings.XNP_GR_SPECIAL_LIVE_PUSH_VERTICAL };
    },

    function ApplyNaturalLivePush(attacker, target, targetType, state, nonce, source)
    {
        if (state == null || nonce <= 0 || !this.IsUsableEntity(attacker) || !this.IsUsableEntity(target)) { return false; }
        if (!this.IsHeavyDashControlAllowedForMode(state.dash_mode, targetType)) { return false; }
        if (targetType == "tank" && this.IsTankControlSuppressedForDash(state, nonce)) { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        if (targetIndex < 0) { return false; }
        local key = this.GetDashAreaDedupKey(nonce, targetIndex);
        if (key in state.natural_push_targets) { return false; }
        local direction = this.BuildDirectionalLaunchDirection(attacker, target, state);
        if (direction == null) { return false; }
        local profile = this.GetNaturalLivePushProfile(targetType);
        local currentVelocity = this.ReadVelocityVector(target);
        local vertical = profile.vertical;
        if (!this.IsOnGround(target))
        {
            vertical = currentVelocity.z;
        }
        local velocity = Vector(direction.x * profile.horizontal, direction.y * profile.horizontal, vertical);
        local applied = this.ApplyNaturalVelocityOverwrite(target, velocity);
        if (!applied) { return false; }
        state.natural_push_targets[key] <- true;
        if (targetType == "tank")
        {
            state.tank_knockback_velocity_grace_until = this.GetCurrentTime() + 0.22;
            state.tank_knockback_grace_nonce = nonce;
        }
        this.Log("[XNP GR PUSH] natural_applied target=" + targetIndex.tostring() + " type=" + targetType + " nonce=" + nonce.tostring() + " horizontal=" + profile.horizontal.tostring() + " vertical=" + vertical.tostring() + " source=" + source);
        return true;
    },

    function ApplyNaturalVelocityOverwrite(target, velocity)
    {
        if (!this.IsUsableEntity(target) || velocity == null) { return false; }
        try
        {
            target.SetVelocity(velocity);
            return true;
        }
        catch (error) {}
        this.Log("[XNP GR PUSH] natural_overwrite_failed target=" + this.GetEntityIndexSafe(target).tostring());
        return false;
    },

    function ApplyShortDashControl(attacker, target, targetType, state, nonce, source)
    {
        if (!this.IsUsableEntity(target) || targetType == "invalid") { return false; }
        if (!this.IsHeavyDashControlAllowedForMode(state.dash_mode, targetType)) { return false; }
        if (targetType == "tank" && this.IsTankControlSuppressedForDash(state, nonce)) { return false; }
        if (targetType == "tank")
        {
            return this.StartAreaStunController(attacker, target, targetType, nonce, source, false);
        }
        if (targetType == "common") { return this.TryAreaStagger(attacker, target, targetType); }
        local staggered = this.TryAreaStagger(attacker, target, targetType);
        local controlled = this.StartAreaStunController(attacker, target, targetType, nonce, source, false);
        return staggered || controlled;
    },

    function GetVerifiedControlVictimProps(targetType)
    {
        if (targetType == "smoker") { return ["m_tongueVictim"]; }
        if (targetType == "hunter") { return ["m_pounceVictim"]; }
        if (targetType == "jockey") { return ["m_jockeyVictim"]; }
        if (targetType == "charger") { return ["m_carryVictim", "m_pummelVictim"]; }
        return [];
    },

    function ReadVerifiedControlAbilityState(target, targetType)
    {
        local active = [];
        foreach (propName in this.GetVerifiedControlVictimProps(targetType))
        {
            if (!this.HasPropSafe(target, propName)) { continue; }
            local victim = this.ReadEntityPropSafe(target, propName);
            if (this.IsUsableEntity(victim))
            {
                active.append(propName + "=" + this.GetEntityIndexSafe(victim).tostring());
            }
        }
        local charging = false;
        if (targetType == "charger" && this.HasPropSafe(target, "m_isCharging"))
        {
            charging = this.ReadIntProp(target, "m_isCharging", 0) != 0;
            if (charging) { active.append("m_isCharging=1"); }
        }
        local text = "none";
        if (active.len() > 0)
        {
            text = "";
            foreach (entry in active)
            {
                if (text != "") { text += ","; }
                text += entry;
            }
        }
        return { active_count = active.len(), charging = charging, text = text };
    },

    function TryVerifiedSpecialStagger(attacker, target)
    {
        if (!this.IsUsableEntity(target)) { return false; }
        if (this.GetTargetType(target) == "witch") { return false; }
        local sourceOrigin = this.GetOriginSafe(attacker);
        if (sourceOrigin == null) { sourceOrigin = this.GetOriginSafe(target); }
        if (sourceOrigin == null) { return false; }
        try
        {
            target.Stagger(sourceOrigin);
            return true;
        }
        catch (error) {}
        return false;
    },

    function BeginVerifiedSpecialControl(attacker, target, targetType, nonce, sourceMode, controlUntil)
    {
        local before = this.ReadVerifiedControlAbilityState(target, targetType);
        local staggerRequested = this.TryVerifiedSpecialStagger(attacker, target);
        local after = this.ReadVerifiedControlAbilityState(target, targetType);
        local actionCancelVerified = before.active_count <= 0 || after.active_count <= 0;
        if (before.charging && after.charging) { actionCancelVerified = false; }

        local canScale = this.HasPropSafe(target, "m_flLaggedMovementValue");
        local originalScale = 1.0;
        local writtenScale = this.Settings.XNP_GR_VERIFIED_CONTROL_MOVEMENT_SCALE;
        local scaleVerified = false;
        if (canScale)
        {
            originalScale = this.ReadFloatProp(target, "m_flLaggedMovementValue", 1.0);
            if (originalScale <= 0.0) { originalScale = 1.0; }
            this.SetFloatProp(target, "m_flLaggedMovementValue", writtenScale);
            scaleVerified = this.ReadFloatProp(target, "m_flLaggedMovementValue", originalScale) <= (writtenScale + 0.02);
        }

        local canLockAttack = this.HasPropSafe(target, "m_flNextAttack");
        local originalNextAttack = 0.0;
        local attackLockVerified = false;
        if (canLockAttack)
        {
            originalNextAttack = this.ReadFloatProp(target, "m_flNextAttack", 0.0);
            this.SetFloatProp(target, "m_flNextAttack", controlUntil);
            attackLockVerified = this.ReadFloatProp(target, "m_flNextAttack", 0.0) + 0.01 >= controlUntil;
        }

        local controlVerified = actionCancelVerified && (scaleVerified || attackLockVerified);
        this.Log("[XNP GR VERIFIED CONTROL] action_cancel target=" + this.GetEntityIndexSafe(target).tostring() + " type=" + targetType + " states=" + before.text + " result=" + actionCancelVerified.tostring());
        this.Log("[XNP GR VERIFIED CONTROL] control_requested target=" + this.GetEntityIndexSafe(target).tostring() + " type=" + targetType + " source=" + sourceMode + " nonce=" + nonce.tostring() + " stagger_requested=" + staggerRequested.tostring());
        this.Log("[XNP GR VERIFIED CONTROL] control_readback target=" + this.GetEntityIndexSafe(target).tostring() + " type=" + targetType + " source=" + sourceMode + " nonce=" + nonce.tostring() + " action_cancelled=" + actionCancelVerified.tostring() + " movement_scale=" + scaleVerified.tostring() + " attack_lock=" + attackLockVerified.tostring() + " control_verified=" + controlVerified.tostring());
        return {
            before_ability = before,
            action_cancel_verified = actionCancelVerified,
            control_verified_at_start = controlVerified,
            can_scale = canScale,
            original_scale = originalScale,
            written_scale = writtenScale,
            can_lock_attack = canLockAttack,
            original_next_attack = originalNextAttack,
            written_next_attack = controlUntil,
        };
    },

    function GetVerifiedSpecialLaunchProfile(targetType, sourceMode)
    {
        if (targetType == "charger")
        {
            if (sourceMode == "attack")
            {
                return {
                    horizontal = this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_CHARGER_HORIZONTAL,
                    vertical = this.Settings.XNP_GR_RIGHT_CHARGER_PUSH_VERTICAL,
                    desired_distance = this.Settings.XNP_GR_VERIFIED_LEFT_CHARGER_DESIRED_DISTANCE,
                    min_distance = this.Settings.XNP_GR_VERIFIED_LEFT_CHARGER_MIN_DISTANCE,
                    control_seconds = this.Settings.XNP_GR_VERIFIED_CHARGER_CONTROL_SECONDS,
                };
            }
            return {
                horizontal = this.Settings.XNP_GR_RIGHT_CHARGER_PUSH_HORIZONTAL,
                vertical = this.Settings.XNP_GR_RIGHT_CHARGER_PUSH_VERTICAL,
                desired_distance = this.Settings.XNP_GR_VERIFIED_RIGHT_CHARGER_DESIRED_DISTANCE,
                min_distance = this.Settings.XNP_GR_VERIFIED_RIGHT_CHARGER_MIN_DISTANCE,
                control_seconds = this.Settings.XNP_GR_VERIFIED_CHARGER_CONTROL_SECONDS,
            };
        }
        return {
            horizontal = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_PUSH_HORIZONTAL,
            vertical = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_PUSH_VERTICAL,
            desired_distance = this.Settings.XNP_GR_VERIFIED_SMALL_DESIRED_DISTANCE,
            min_distance = this.Settings.XNP_GR_VERIFIED_SMALL_MIN_DISTANCE,
            control_seconds = this.Settings.XNP_GR_VERIFIED_SMALL_CONTROL_SECONDS,
        };
    },

    function StartVerifiedSpecialControlLaunch(attacker, target, targetType, sourceMode, nonce, launchDirection)
    {
        if (!this.Settings.XNP_GR_VERIFIED_SPECIAL_CONTROL_ENABLED) { return false; }
        if (!this.IsUsableEntity(attacker) || !this.IsUsableEntity(target) || nonce <= 0) { return false; }
        local smallSpecial = targetType == "smoker" || targetType == "boomer" || targetType == "hunter" || targetType == "spitter" || targetType == "jockey";
        if (!smallSpecial && targetType != "charger") { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        if (targetIndex < 0) { return false; }
        local key = this.GetDashAreaDedupKey(nonce, targetIndex);
        if (key in this.ActiveSpecialLaunches) { return true; }
        local direction = launchDirection;
        if (direction == null) { direction = this.BuildDirectionalLaunchDirection(attacker, target, null); }
        direction = this.NormalizeVector(Vector(direction.x, direction.y, 0.0));
        local startOrigin = this.GetOriginSafe(target);
        if (direction == null || startOrigin == null) { return false; }

        local now = this.GetCurrentTime();
        local profile = this.GetVerifiedSpecialLaunchProfile(targetType, sourceMode);
        local controlUntil = now + profile.control_seconds;
        local control = this.BeginVerifiedSpecialControl(attacker, target, targetType, nonce, sourceMode, controlUntil);
        local requestedVelocity = Vector(direction.x * profile.horizontal, direction.y * profile.horizontal, profile.vertical);
        local velocityRequested = this.ApplyNaturalVelocityOverwrite(target, requestedVelocity);
        this.Log("[XNP GR VERIFIED CONTROL] velocity_requested target=" + targetIndex.tostring() + " type=" + targetType + " source=" + sourceMode + " nonce=" + nonce.tostring() + " result=" + velocityRequested.tostring());

        this.ActiveSpecialLaunches[key] <-
        {
            key = key,
            attacker = attacker,
            target = target,
            target_index = targetIndex,
            target_type = targetType,
            source_mode = sourceMode,
            nonce = nonce,
            start_origin = startOrigin,
            last_origin = startOrigin,
            direction = direction,
            desired_distance = profile.desired_distance,
            min_distance = profile.min_distance,
            horizontal = profile.horizontal,
            vertical = profile.vertical,
            started_at = now,
            launch_until = now + this.Settings.XNP_GR_VERIFIED_LAUNCH_DURATION,
            control_until = controlUntil,
            next_step_at = now,
            first_readback_at = now + 0.10,
            final_readback_at = now + this.Settings.XNP_GR_VERIFIED_LAUNCH_DURATION,
            first_readback_done = false,
            final_readback_done = false,
            result_logged = false,
            blocked_steps = 0,
            control = control,
        };
        return true;
    },

    function FindVerifiedSpecialLaunchStep(controller, currentOrigin, remaining)
    {
        local requestedStep = this.Settings.XNP_GR_VERIFIED_LAUNCH_STEP;
        if (requestedStep > remaining) { requestedStep = remaining; }
        local stepSizes = [requestedStep, 10.0, 6.0];
        local yawOffsets = [0.0, 12.0, -12.0, 24.0, -24.0];
        foreach (yaw in yawOffsets)
        {
            local candidateDirection = this.RotateRightLaunchDirection(controller.direction, yaw);
            if (candidateDirection == null) { continue; }
            foreach (stepSize in stepSizes)
            {
                if (stepSize <= 0.0 || stepSize > remaining + 0.01) { continue; }
                local desired = currentOrigin + Vector(candidateDirection.x * stepSize, candidateDirection.y * stepSize, 0.0);
                if (!this.IsRightForcedDisplacementSafe(controller.target, controller.target_type, currentOrigin, desired, candidateDirection)) { continue; }
                return { origin = desired, direction = candidateDirection, distance = stepSize, yaw = yaw };
            }
        }
        return null;
    },

    function VerifySpecialControlReadback(controller)
    {
        if (controller == null || !this.IsUsableEntity(controller.target)) { return false; }
        local control = controller.control;
        local abilityAfter = this.ReadVerifiedControlAbilityState(controller.target, controller.target_type);
        local actionCancelVerified = control.before_ability.active_count <= 0 || abilityAfter.active_count <= 0;
        if (control.before_ability.charging && abilityAfter.charging) { actionCancelVerified = false; }
        local scaleVerified = false;
        if (control.can_scale)
        {
            scaleVerified = this.ReadFloatProp(controller.target, "m_flLaggedMovementValue", control.original_scale) <= (control.written_scale + 0.02);
        }
        local attackLockVerified = false;
        if (control.can_lock_attack)
        {
            attackLockVerified = this.ReadFloatProp(controller.target, "m_flNextAttack", 0.0) + 0.01 >= controller.control_until;
        }
        return actionCancelVerified && (scaleVerified || attackLockVerified);
    },

    function RestoreVerifiedSpecialControl(controller, reason)
    {
        if (controller == null || !this.IsUsableEntity(controller.target)) { return; }
        local control = controller.control;
        if (control.can_scale && this.HasPropSafe(controller.target, "m_flLaggedMovementValue"))
        {
            local currentScale = this.ReadFloatProp(controller.target, "m_flLaggedMovementValue", control.original_scale);
            if (currentScale >= control.written_scale - 0.02 && currentScale <= control.written_scale + 0.02)
            {
                this.SetFloatProp(controller.target, "m_flLaggedMovementValue", control.original_scale);
            }
        }
        if (control.can_lock_attack && this.HasPropSafe(controller.target, "m_flNextAttack"))
        {
            local currentNextAttack = this.ReadFloatProp(controller.target, "m_flNextAttack", control.original_next_attack);
            if (currentNextAttack >= control.written_next_attack - 0.02 && currentNextAttack <= control.written_next_attack + 0.25)
            {
                this.SetFloatProp(controller.target, "m_flNextAttack", control.original_next_attack);
            }
        }
        this.Log("[XNP GR VERIFIED CONTROL] control_restored target=" + controller.target_index.tostring() + " type=" + controller.target_type + " source=" + controller.source_mode + " nonce=" + controller.nonce.tostring() + " reason=" + reason);
    },

    function MaintainVerifiedSpecialLaunches(now)
    {
        local completed = [];
        foreach (key, controller in this.ActiveSpecialLaunches)
        {
            if (controller == null || !this.IsUsableEntity(controller.target))
            {
                completed.append(key);
                continue;
            }
            local currentOrigin = this.GetOriginSafe(controller.target);
            if (currentOrigin == null)
            {
                completed.append(key);
                continue;
            }
            local actualDistance = this.VectorLength(currentOrigin - controller.start_origin);
            if (now <= controller.launch_until && now >= controller.next_step_at && actualDistance < controller.desired_distance)
            {
                local remaining = controller.desired_distance - actualDistance;
                local step = this.FindVerifiedSpecialLaunchStep(controller, currentOrigin, remaining);
                if (step != null)
                {
                    try { controller.target.SetOrigin(step.origin); } catch (error) {}
                    this.ApplyNaturalVelocityOverwrite(controller.target, Vector(step.direction.x * controller.horizontal, step.direction.y * controller.horizontal, controller.vertical));
                    controller.last_origin = this.GetOriginSafe(controller.target);
                }
                else
                {
                    controller.blocked_steps += 1;
                }
                controller.next_step_at = now + this.Settings.XNP_GR_VERIFIED_LAUNCH_INTERVAL;
            }
            else if (now > controller.launch_until)
            {
                if (controller.control.can_scale) { this.SetFloatProp(controller.target, "m_flLaggedMovementValue", controller.control.written_scale); }
                if (controller.control.can_lock_attack) { this.SetFloatProp(controller.target, "m_flNextAttack", controller.control_until); }
            }

            if (!controller.first_readback_done && now >= controller.first_readback_at)
            {
                controller.first_readback_done = true;
                currentOrigin = this.GetOriginSafe(controller.target);
                actualDistance = 0.0;
                if (currentOrigin != null) { actualDistance = this.VectorLength(currentOrigin - controller.start_origin); }
                this.Log("[XNP GR VERIFIED CONTROL] displacement_readback target=" + controller.target_index.tostring() + " type=" + controller.target_type + " source=" + controller.source_mode + " phase=0.10 actual=" + actualDistance.tostring());
            }

            if (!controller.final_readback_done && now >= controller.final_readback_at)
            {
                controller.final_readback_done = true;
                currentOrigin = this.GetOriginSafe(controller.target);
                actualDistance = 0.0;
                if (currentOrigin != null) { actualDistance = this.VectorLength(currentOrigin - controller.start_origin); }
                local controlVerified = this.VerifySpecialControlReadback(controller);
                local knockbackVerified = actualDistance >= controller.min_distance;
                this.Log("[XNP GR VERIFIED CONTROL] displacement_readback target=" + controller.target_index.tostring() + " type=" + controller.target_type + " source=" + controller.source_mode + " phase=0.22 actual=" + actualDistance.tostring());
                if (!knockbackVerified)
                {
                    this.Log("[XNP GR VERIFIED CONTROL] failed target=" + controller.target_index.tostring() + " type=" + controller.target_type + " source=" + controller.source_mode + " nonce=" + controller.nonce.tostring() + " reason=actual_displacement_below_min actual=" + actualDistance.tostring() + " min=" + controller.min_distance.tostring() + " blocked_steps=" + controller.blocked_steps.tostring());
                }
                this.Log("[XNP GR VERIFIED CONTROL] result target=" + controller.target_index.tostring() + " type=" + controller.target_type + " source=" + controller.source_mode + " control_verified=" + controlVerified.tostring() + " knockback_verified=" + knockbackVerified.tostring() + " actual_distance=" + actualDistance.tostring());
                controller.result_logged = true;
            }

            if (now >= controller.control_until)
            {
                this.RestoreVerifiedSpecialControl(controller, "expired");
                completed.append(key);
            }
        }
        foreach (key in completed)
        {
            if (key in this.ActiveSpecialLaunches) { delete this.ActiveSpecialLaunches[key]; }
        }
    },

    function ClearVerifiedSpecialLaunches(reason)
    {
        local keys = [];
        foreach (key, controller in this.ActiveSpecialLaunches)
        {
            this.RestoreVerifiedSpecialControl(controller, reason);
            keys.append(key);
        }
        foreach (key in keys)
        {
            if (key in this.ActiveSpecialLaunches) { delete this.ActiveSpecialLaunches[key]; }
        }
        this.ActiveSpecialLaunches = {};
    },

    function ProcessNormalDashStartControlPulse(player, state)
    {
        if (state == null || state.action_nonce <= 0 || state.dash_mode != "normal") { return 0; }
        if (state.normal_start_control_pulse_nonce == state.action_nonce) { return 0; }
        local origin = state.dash_start_origin;
        if (origin == null) { return 0; }
        state.normal_start_control_pulse_nonce = state.action_nonce;
        local targets = this.GetAllDamageTargetsNear(origin, this.Settings.XNP_GR_NORMAL_START_CONTROL_RADIUS);
        local affected = 0;
        foreach (target in targets)
        {
            local targetType = this.GetDashAreaTargetType(target);
            if (targetType == "invalid") { continue; }
            if (this.IsHeavyDashControlTarget(targetType)) { continue; }
            local targetIndex = this.GetEntityIndexSafe(target);
            if (targetIndex < 0) { continue; }
            local key = this.GetDashAreaDedupKey(state.action_nonce, targetIndex);
            if (key in state.normal_start_control_targets) { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null) { continue; }
            if (this.VectorLength(center - origin) > this.Settings.XNP_GR_NORMAL_START_CONTROL_RADIUS) { continue; }
            if (this.GRTraceBlockedByWorldStrict(origin + Vector(0.0, 0.0, 32.0), center, player, target)) { continue; }
            state.normal_start_control_targets[key] <- true;
            this.ApplyShortDashControl(player, target, targetType, state, state.action_nonce, "normal_start_control");
            this.ApplyNaturalLivePush(player, target, targetType, state, state.action_nonce, "normal_start_control");
            affected += 1;
        }
        this.Log("[XNP GR NORMAL] start_control_pulse nonce=" + state.action_nonce.tostring() + " origin=" + this.VectorToLog(origin) + " radius=" + this.Settings.XNP_GR_NORMAL_START_CONTROL_RADIUS.tostring() + " affected=" + affected.tostring());
        return affected;
    },

    function GetTargetHullExtents(target, targetType)
    {
        local horizontal = 24.0;
        local vertical = 36.0;
        if (targetType == "charger") { horizontal = 42.0; vertical = 48.0; }
        else if (targetType == "tank") { horizontal = 58.0; vertical = 72.0; }
        else if (targetType == "witch") { horizontal = 28.0; vertical = 46.0; }
        try
        {
            local mins = target.GetBoundingMins();
            local maxs = target.GetBoundingMaxs();
            local maxX = mins.x;
            if (maxX < 0.0) { maxX = 0.0 - maxX; }
            local value = maxs.x;
            if (value < 0.0) { value = 0.0 - value; }
            if (value > maxX) { maxX = value; }
            local maxY = mins.y;
            if (maxY < 0.0) { maxY = 0.0 - maxY; }
            value = maxs.y;
            if (value < 0.0) { value = 0.0 - value; }
            if (value > maxY) { maxY = value; }
            local maxZ = mins.z;
            if (maxZ < 0.0) { maxZ = 0.0 - maxZ; }
            value = maxs.z;
            if (value < 0.0) { value = 0.0 - value; }
            if (value > maxZ) { maxZ = value; }
            horizontal = sqrt((maxX * maxX) + (maxY * maxY));
            vertical = maxZ;
        }
        catch (error) {}
        return { horizontal = horizontal, vertical = vertical };
    },

    function GetRightDashLineProfile(targetType)
    {
        if (targetType == "charger")
        {
            return { width = this.Settings.XNP_GR_RIGHT_CHARGER_LINE_WIDTH, height = this.Settings.XNP_GR_RIGHT_CHARGER_LINE_HEIGHT_TOLERANCE };
        }
        if (targetType == "tank")
        {
            return { width = this.Settings.XNP_GR_RIGHT_TANK_LINE_WIDTH, height = this.Settings.XNP_GR_RIGHT_TANK_LINE_HEIGHT_TOLERANCE };
        }
        if (targetType == "smoker" || targetType == "boomer" || targetType == "hunter" || targetType == "spitter" || targetType == "jockey")
        {
            return { width = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_WIDTH, height = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_HEIGHT };
        }
        return { width = this.Settings.XNP_GR_RIGHT_LINE_WIDTH, height = this.Settings.XNP_GR_RIGHT_LINE_HEIGHT_TOLERANCE };
    },

    function GetRightDashLineHitInfo(target, targetType, center, startOrigin, endOrigin)
    {
        if (center == null || startOrigin == null || endOrigin == null)
        {
            return { matched = false, hull_distance = 99999.0, vertical_gap = 99999.0 };
        }
        local abX = endOrigin.x - startOrigin.x;
        local abY = endOrigin.y - startOrigin.y;
        local lenSq = (abX * abX) + (abY * abY);
        local t = 0.0;
        if (lenSq > 0.01)
        {
            t = (((center.x - startOrigin.x) * abX) + ((center.y - startOrigin.y) * abY)) / lenSq;
        }
        if (t < 0.0 || t > 1.0)
        {
            return { matched = false, hull_distance = 99999.0, vertical_gap = 99999.0 };
        }
        local closestX = startOrigin.x + (abX * t);
        local closestY = startOrigin.y + (abY * t);
        local closestZ = startOrigin.z + ((endOrigin.z - startOrigin.z) * t);
        local dx = center.x - closestX;
        local dy = center.y - closestY;
        local horizontalDistance = sqrt((dx * dx) + (dy * dy));
        local verticalDistance = center.z - closestZ;
        if (verticalDistance < 0.0) { verticalDistance = 0.0 - verticalDistance; }
        local extents = this.GetTargetHullExtents(target, targetType);
        local hullDistance = horizontalDistance - extents.horizontal;
        if (hullDistance < 0.0) { hullDistance = 0.0; }
        local verticalGap = verticalDistance - extents.vertical;
        if (verticalGap < 0.0) { verticalGap = 0.0; }
        local profile = this.GetRightDashLineProfile(targetType);
        return { matched = hullDistance <= profile.width && verticalGap <= profile.height, hull_distance = hullDistance, vertical_gap = verticalGap };
    },

    function RecordRightDashPathPoint(state, point)
    {
        if (state == null || point == null) { return; }
        if (state.right_dash_path_points.len() <= 0)
        {
            state.right_dash_path_points.append(point);
            return;
        }
        local previous = state.right_dash_path_points[state.right_dash_path_points.len() - 1];
        if (this.VectorLength(point - previous) >= 1.0)
        {
            state.right_dash_path_points.append(point);
        }
    },

    function IsRightDashSmallSpecialType(targetType)
    {
        return targetType == "smoker" || targetType == "boomer" || targetType == "hunter" || targetType == "spitter" || targetType == "jockey";
    },

    function GetRightDashBestHitInfo(target, targetType, center, previousCenter, startOrigin, endOrigin)
    {
        local best = this.GetRightDashLineHitInfo(target, targetType, center, startOrigin, endOrigin);
        if (previousCenter != null)
        {
            local previousHit = this.GetRightDashLineHitInfo(target, targetType, previousCenter, startOrigin, endOrigin);
            if (previousHit.matched || previousHit.hull_distance < best.hull_distance) { best = previousHit; }
        }
        return best;
    },

    function IsRightDashOverlapCatch(player, target, targetType, center)
    {
        local playerOrigin = this.GetOriginSafe(player);
        if (playerOrigin == null || center == null) { return false; }
        local extents = this.GetTargetHullExtents(target, targetType);
        local horizontal = this.VectorLength(Vector(center.x - playerOrigin.x, center.y - playerOrigin.y, 0.0));
        local vertical = center.z - playerOrigin.z;
        if (vertical < 0.0) { vertical = 0.0 - vertical; }
        return horizontal <= (extents.horizontal + 48.0) && vertical <= (extents.vertical + 72.0);
    },

    function GetCappedRightDashEnd(state)
    {
        if (state == null || state.dash_start_origin == null || state.dash_direction == null) { return null; }
        local cap = state.right_dash_cap_snapshot;
        if (cap <= 0.0) { cap = this.GetAttackDashMaxDistance(); }
        return state.dash_start_origin + Vector(state.dash_direction.x * cap, state.dash_direction.y * cap, state.dash_direction.z * cap);
    },

    function IsTargetInsideCappedRightSweep(target, dashStart, cappedEnd, sweepWidth, player)
    {
        if (!this.IsUsableEntity(target) || dashStart == null || cappedEnd == null || sweepWidth <= 0.0) { return false; }
        local center = this.GetTargetCenter(target);
        if (center == null) { return false; }
        local segment = cappedEnd - dashStart;
        local segmentLengthSq = this.DotProduct(segment, segment);
        if (segmentLengthSq <= 0.001) { return false; }
        local toTarget = center - dashStart;
        local t = this.DotProduct(toTarget, segment) / segmentLengthSq;
        if (t < 0.0 || t > 1.0) { return false; }
        local closestPoint = dashStart + Vector(segment.x * t, segment.y * t, segment.z * t);
        if (this.VectorLength(center - closestPoint) > sweepWidth) { return false; }
        if (this.GRTraceBlockedByWorldStrict(dashStart + Vector(0.0, 0.0, 32.0), closestPoint + Vector(0.0, 0.0, 32.0), player, target)) { return false; }
        return true;
    },
    function ProcessRightDashFinalPathCatch(player, state)
    {
        if (state == null || !this.IsRightDashPushMode(state) || state.action_nonce <= 0) { return 0; }
        if (state.right_final_path_catch_nonce == state.action_nonce) { return 0; }
        state.right_final_path_catch_nonce = state.action_nonce;
        if (state.right_dash_path_points.len() < 2) { return 0; }
        local endPoint = state.right_dash_path_points[state.right_dash_path_points.len() - 1];
        local startPoint = state.right_dash_path_points[0];
        local pathLength = 0.0;
        for (local p = 1; p < state.right_dash_path_points.len(); p += 1)
        {
            pathLength += this.VectorLength(state.right_dash_path_points[p] - state.right_dash_path_points[p - 1]);
        }
        local targets = this.CollectRightDashTargets(endPoint, pathLength + this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_WIDTH + 96.0, state.action_nonce);
        local caught = 0;
        foreach (target in targets)
        {
            local targetType = this.GetDashAreaTargetType(target);
            if (!this.IsRightDashSmallSpecialType(targetType)) { continue; }
            local targetIndex = this.GetEntityIndexSafe(target);
            if (targetIndex < 0) { continue; }
            local key = this.GetDashAreaDedupKey(state.action_nonce, targetIndex);
            if (key in state.right_line_sweep_targets || key in this.ActiveSpecialLaunches) { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null) { continue; }
            local previousCenter = null;
            local previousKey = targetIndex.tostring();
            if (previousKey in state.right_target_previous_origins) { previousCenter = state.right_target_previous_origins[previousKey]; }
            local matched = false;
            for (local i = 1; i < state.right_dash_path_points.len(); i += 1)
            {
                local hitInfo = this.GetRightDashBestHitInfo(target, targetType, center, previousCenter, state.right_dash_path_points[i - 1], state.right_dash_path_points[i]);
                if (hitInfo.matched)
                {
                    matched = true;
                    break;
                }
            }
            local cappedEnd = this.GetCappedRightDashEnd(state);
            if (!this.IsTargetInsideCappedRightSweep(target, startPoint, cappedEnd, this.Settings.XNP_GR_RIGHT_LINE_WIDTH, player)) { this.LogRightDashResolutionOnce(state, targetIndex, targetType, "outside_capped_path"); continue; }
            if (!matched && !this.IsRightDashOverlapCatch(player, target, targetType, center)) { continue; }
            if (this.GRTraceBlockedByWorldStrict(startPoint + Vector(0.0, 0.0, 32.0), center, player, target)) { continue; }
            if (this.ProcessRightDashPushHit(player, state, target, targetType, targetIndex, "final_path"))
            {
                state.right_line_sweep_targets[key] <- true;
                caught += 1;
            }
        }
        this.Log("[XNP GR RIGHT] final_path_catch nonce=" + state.action_nonce.tostring() + " samples=" + state.right_dash_path_points.len().tostring() + " caught=" + caught.tostring());
        return caught;
    },

    function CollectRightDashTargets(center, radius, nonce)
    {
        local result = [];
        local seen = {};
        local counts = { common = 0, special = 0, charger = 0, tank = 0, witch = 0 };
        foreach (className in ["infected", "player", "witch"])
        {
            local entity = null;
            while ((entity = Entities.FindByClassname(entity, className)) != null)
            {
                if (!this.IsAllowedDamageTarget(entity)) { continue; }
                local origin = this.GetTargetCenter(entity);
                if (origin == null || this.VectorLength(origin - center) > radius) { continue; }
                local index = this.GetEntityIndexSafe(entity);
                if (index < 0 || index in seen) { continue; }
                local targetType = this.GetDashAreaTargetType(entity);
                if (targetType == "invalid") { continue; }
                seen[index] <- true;
                result.append(entity);
                if (targetType == "common") { counts.common += 1; }
                else if (targetType == "charger") { counts.charger += 1; counts.special += 1; }
                else if (targetType == "tank") { counts.tank += 1; }
                else if (targetType == "witch") { counts.witch += 1; }
                else { counts.special += 1; }
            }
        }
        this.Log("[XNP GR RIGHT ENUM] nonce=" + nonce.tostring() + " common=" + counts.common.tostring() + " special=" + counts.special.tostring() + " charger=" + counts.charger.tostring() + " tank=" + counts.tank.tostring() + " witch=" + counts.witch.tostring());
        return result;
    },

    function LogRightDashResolutionOnce(state, targetIndex, targetType, reason)
    {
        local key = state.action_nonce.tostring() + ":" + targetIndex.tostring() + ":" + reason;
        if (key in state.right_line_rejection_logged) { return; }
        state.right_line_rejection_logged[key] <- true;
        this.Log("[XNP GR RIGHT] rejected target=" + targetIndex.tostring() + " type=" + targetType + " reason=" + reason + " nonce=" + state.action_nonce.tostring());
    },

    function ProcessRightDashLineSweep(player, state)
    {
        if (state == null || !this.IsRightDashPushMode(state) || state.action_nonce <= 0) { return 0; }
        local startOrigin = state.dash_start_origin;
        local endOrigin = state.dash_current_origin;
        if (startOrigin == null || endOrigin == null) { return 0; }
        this.RecordRightDashPathPoint(state, startOrigin);
        this.RecordRightDashPathPoint(state, endOrigin);
        local lineLength = this.VectorLength(endOrigin - startOrigin);
        if (lineLength > 1.0 && state.right_line_sweep_logged_nonce != state.action_nonce)
        {
            state.right_line_sweep_logged_nonce = state.action_nonce;
            printl("[XNP GR RIGHT] line_sweep from=" + this.VectorToLog(startOrigin) + " to=" + this.VectorToLog(endOrigin) + " width=" + this.Settings.XNP_GR_RIGHT_LINE_WIDTH.tostring() + " nonce=" + state.action_nonce.tostring());
        }
        local searchWidth = this.Settings.XNP_GR_RIGHT_LINE_WIDTH;
        if (this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_WIDTH > searchWidth) { searchWidth = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_WIDTH; }
        if (this.Settings.XNP_GR_RIGHT_CHARGER_LINE_WIDTH > searchWidth) { searchWidth = this.Settings.XNP_GR_RIGHT_CHARGER_LINE_WIDTH; }
        if (this.Settings.XNP_GR_RIGHT_TANK_LINE_WIDTH > searchWidth) { searchWidth = this.Settings.XNP_GR_RIGHT_TANK_LINE_WIDTH; }
        local searchRadius = lineLength + searchWidth + 64.0;
        local targets = this.CollectRightDashTargets(endOrigin, searchRadius, state.action_nonce);
        local hitCount = 0;
        foreach (target in targets)
        {
            local targetType = this.GetDashAreaTargetType(target);
            if (targetType == "invalid") { continue; }
            local targetIndex = this.GetEntityIndexSafe(target);
            if (targetIndex < 0) { continue; }
            local key = this.GetDashAreaDedupKey(state.action_nonce, targetIndex);
            if (key in state.right_line_sweep_targets) { continue; }
            if (key in state.right_heavy_verify || key in state.right_heavy_safe_displacement_targets || key in this.ActiveSpecialLaunches) { continue; }
            local center = this.GetTargetCenter(target);
            local previousCenter = null;
            local previousKey = targetIndex.tostring();
            if (previousKey in state.right_target_previous_origins) { previousCenter = state.right_target_previous_origins[previousKey]; }
            local cappedEnd = this.GetCappedRightDashEnd(state);
            if (!this.IsTargetInsideCappedRightSweep(target, startOrigin, cappedEnd, searchWidth, player)) { this.LogRightDashResolutionOnce(state, targetIndex, targetType, "outside_capped_path"); continue; }
            local hitInfo = this.GetRightDashBestHitInfo(target, targetType, center, previousCenter, startOrigin, endOrigin);
            local overlapCatch = this.IsRightDashOverlapCatch(player, target, targetType, center);
            state.right_target_previous_origins[previousKey] <- center;
            if (!hitInfo.matched && !overlapCatch)
            {
                this.LogRightDashResolutionOnce(state, targetIndex, targetType, "hull_miss");
                continue;
            }
            if (this.GRTraceBlockedByWorldStrict(startOrigin + Vector(0.0, 0.0, 32.0), center, player, target))
            {
                this.LogRightDashResolutionOnce(state, targetIndex, targetType, "world_blocked");
                continue;
            }
            local loggedHullDistance = 99999.0;
            local loggedVerticalGap = 99999.0;
            if ("hull_distance" in hitInfo) { loggedHullDistance = hitInfo.hull_distance; }
            if ("vertical_gap" in hitInfo) { loggedVerticalGap = hitInfo.vertical_gap; }
            this.Log("[XNP GR RIGHT] candidate target=" + targetIndex.tostring() + " type=" + targetType + " hull_distance=" + loggedHullDistance.tostring() + " vertical_gap=" + loggedVerticalGap.tostring() + " nonce=" + state.action_nonce.tostring());
            if (this.ProcessRightDashPushHit(player, state, target, targetType, targetIndex, "line"))
            {
                state.right_line_sweep_targets[key] <- true;
                hitCount += 1;
            }
        }
        return hitCount;
    },
    function CleanupAttackKnockbackCooldowns(state, now)
    {
        if (state == null) { return; }
        local expired = [];
        foreach (key, untilTime in state.attack_knockback_target_cooldown)
        {
            if (now >= untilTime) { expired.append(key); }
        }
        foreach (key in expired)
        {
            if (key in state.attack_knockback_target_cooldown) { delete state.attack_knockback_target_cooldown[key]; }
        }
    },

    function ApplyAttackDashImpactKnockback(attacker, target, targetType, state, source)
    {
        if (!this.Settings.XNP_GR_ATTACK_KNOCKBACK_ENABLED) { return false; }
        if (state == null || state.action_nonce <= 0) { return false; }
        if (targetType == "invalid" || targetType == "") { return false; }
        if (targetType == "charger" || targetType == "tank") { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        local attackerIndex = this.GetEntityIndexSafe(attacker);
        if (targetIndex < 0 || attackerIndex < 0) { return false; }
        local now = this.GetCurrentTime();
        this.CleanupAttackKnockbackCooldowns(state, now);
        local key = attackerIndex.tostring() + ":" + targetIndex.tostring();
        if (key in state.attack_knockback_target_cooldown && now < state.attack_knockback_target_cooldown[key])
        {
            this.Log("[XNP GR KNOCKBACK] attack_knockback_skipped attacker=" + attackerIndex.tostring() + " target=" + targetIndex.tostring() + " type=" + targetType + " reason=cooldown");
            return false;
        }
        local direction = this.BuildAttackKnockbackDirection(attacker, target, state);
        if (direction == null)
        {
            this.Log("[XNP GR KNOCKBACK] attack_knockback_skipped attacker=" + attackerIndex.tostring() + " target=" + targetIndex.tostring() + " type=" + targetType + " reason=direction");
            return false;
        }
        local profile = this.GetAttackKnockbackProfile(targetType);
        this.Log("[XNP GR KNOCKBACK] attack_knockback_attempt attacker=" + attackerIndex.tostring() + " target=" + targetIndex.tostring() + " type=" + targetType + " method=" + profile.method + " force=" + profile.force.tostring() + " source=" + source);
        local applied = this.ApplyDirectionalLaunch(attacker, target, targetType, "attack_dash_" + source, state.action_nonce, state);
        if (targetType == "tank")
        {
            try { target.Stagger(attacker); } catch (error) {}
        }
        state.attack_knockback_target_cooldown[key] <- now + this.Settings.XNP_GR_ATTACK_KNOCKBACK_TARGET_COOLDOWN;
        this.Log("[XNP GR KNOCKBACK] attack_knockback_applied attacker=" + attackerIndex.tostring() + " target=" + targetIndex.tostring() + " type=" + targetType + " method=" + profile.method + " force=" + profile.force.tostring() + " applied=" + applied.tostring() + " tank_far_knockback_promised=false");
        return applied;
    },

    function LogTankKnockbackFailure(state, reason)
    {
        local nonce = 0;
        if (state != null)
        {
            nonce = state.action_nonce;
            local key = nonce.tostring() + ":" + reason;
            if (key in state.tank_knockback_failed_reasons) { return; }
            state.tank_knockback_failed_reasons[key] <- true;
        }
        this.Log("tank_knockback_failed nonce=" + nonce.tostring() + " reason=" + reason + " engine_limited=true tank_far_knockback_promised=false");
    },

    function ClearTankImpactState(state)
    {
        if (state == null) { return; }
        state.tank_impact_target = null;
        state.tank_impact_target_entindex = -1;
        state.tank_impact_nonce = 0;
        state.tank_impact_until = 0.0;
        state.tank_impact_direction = null;
        state.tank_impact_origin = null;
        state.tank_impact_verify_time = 0.0;
        state.tank_impact_verified = false;
        state.tank_impact_stun_attempted = false;
        state.tank_impact_failure_logged = false;
    },

    function TryTankStunFallback(target, player)
    {
        if (!this.Settings.tank_stun_fallback_enabled || !this.IsUsableEntity(target)) { return false; }
        local origin = this.GetOriginSafe(player);
        if (origin == null) { origin = this.GetOriginSafe(target); }
        try
        {
            if ("Stagger" in target)
            {
                target.Stagger(origin);
                return true;
            }
        }
        catch (error) {}
        try
        {
            if ("Stagger" in target && player != null)
            {
                target.Stagger(player);
                return true;
            }
        }
        catch (error2) {}
        return false;
    },

    function ApplyTankKnockbackOnce(target, player, state)
    {
        if (!this.Settings.tank_knockback_enabled) { return false; }
        if (this.GetTargetType(target) != "tank") { return false; }
        if (state == null || state.action_nonce <= 0) { return false; }
        if (this.IsTankControlSuppressedForDash(state, state.action_nonce)) { return false; }
        if (state.dash_trigger_source != "attack") { return false; }
        if (this.Settings.tank_knockback_once_per_dash && state.tank_knockback_nonce == state.action_nonce) { return false; }
        local direction = null;
        local playerOrigin = this.GetOriginSafe(player);
        local targetOrigin = this.GetOriginSafe(target);
        if (playerOrigin != null && targetOrigin != null)
        {
            direction = this.NormalizeVector(Vector(targetOrigin.x - playerOrigin.x, targetOrigin.y - playerOrigin.y, 0.0));
        }
        if (direction == null)
        {
            direction = state.dash_direction;
        }
        if (direction == null)
        {
            this.LogTankKnockbackFailure(state, "invalid_direction");
            return false;
        }
        local velocity = Vector(direction.x * this.Settings.tank_knockback_horizontal, direction.y * this.Settings.tank_knockback_horizontal, this.Settings.tank_knockback_vertical);
        if (!this.ApplyVelocity(target, velocity))
        {
            this.LogTankKnockbackFailure(state, "velocity_interface_failed");
            return false;
        }
        state.tank_knockback_nonce = state.action_nonce;
        state.tank_impact_target = target;
        state.tank_impact_target_entindex = this.GetEntityIndexSafe(target);
        state.tank_impact_nonce = state.action_nonce;
        state.tank_impact_until = this.GetCurrentTime() + this.Settings.tank_impact_duration;
        state.tank_impact_direction = direction;
        state.tank_impact_origin = this.GetOriginSafe(target);
        state.tank_impact_verify_time = this.GetCurrentTime() + this.Settings.tank_knockback_verify_delay;
        state.tank_impact_verified = false;
        state.tank_impact_verify_retry_done = false;
        state.tank_impact_stun_attempted = false;
        state.tank_impact_failure_logged = false;
        this.Log("tank_knockback_attempted target=" + this.GetEntityIndexSafe(target).tostring() + " nonce=" + state.action_nonce.tostring() + " horizontal=" + this.Settings.tank_knockback_horizontal.tostring() + " vertical=" + this.Settings.tank_knockback_vertical.tostring() + " verify_delay=" + this.Settings.tank_knockback_verify_delay.tostring());
        return true;
    },

    function ApplyTankStun(target, player, state)
    {
        if (!this.Settings.tank_stun_enabled || this.GetTargetType(target) != "tank") { return false; }
        if (state == null) { return false; }
        if (this.IsTankControlSuppressedForDash(state, state.action_nonce)) { return false; }
        local currentScale = this.ReadFloatProp(target, "m_flLaggedMovementValue", 1.0);
        if (currentScale <= 0.0) { currentScale = 1.0; }
        state.tank_stun_target = target;
        state.tank_stun_target_entindex = this.GetEntityIndexSafe(target);
        state.tank_stun_until = this.GetCurrentTime() + this.Settings.tank_stun_duration;
        state.tank_stun_token += 1;
        state.tank_stun_verify_time = this.GetCurrentTime() + 0.05;
        state.tank_stun_verified = false;
        if (state.tank_stun_original_speed <= 0.0 || this.Settings.tank_stun_refresh_on_hit)
        {
            state.tank_stun_original_speed = currentScale;
        }
        state.tank_stun_restore_logged = false;
        this.SetFloatProp(target, "m_flLaggedMovementValue", this.Settings.tank_stun_movement_scale);
        try { target.Stagger(player); } catch (error) {}
        this.Log("tank_stun_started target=" + state.tank_stun_target_entindex.tostring() + " nonce=" + state.action_nonce.tostring() + " duration=" + this.Settings.tank_stun_duration.tostring());
        return true;
    },

    function MaintainTankStun(state)
    {
        if (state == null || state.tank_stun_target_entindex < 0 || state.tank_stun_until <= 0.0) { return; }
        local now = this.GetCurrentTime();
        local target = state.tank_stun_target;
        if (!state.tank_stun_verified && now >= state.tank_stun_verify_time && this.IsUsableEntity(target))
        {
            state.tank_stun_verified = true;
            local speed = this.ReadFloatProp(target, "m_flLaggedMovementValue", 1.0);
            if (speed <= (this.Settings.tank_stun_movement_scale + 0.01))
            {
                this.Log("tank_stun_verified target=" + state.tank_stun_target_entindex.tostring() + " nonce=" + state.tank_impact_nonce.tostring() + " speed=" + speed.tostring());
            }
            else
            {
                this.Log("TANK_STUN_VERIFY_FAILURE target=" + state.tank_stun_target_entindex.tostring() + " nonce=" + state.tank_impact_nonce.tostring() + " speed=" + speed.tostring());
            }
        }
        if (now < state.tank_stun_until) { return; }
        if (this.IsUsableEntity(target) && this.GetEntityIndexSafe(target) == state.tank_stun_target_entindex)
        {
            this.SetFloatProp(target, "m_flLaggedMovementValue", state.tank_stun_original_speed);
        }
        if (!state.tank_stun_restore_logged)
        {
            state.tank_stun_restore_logged = true;
            this.Log("tank_stun_restored target=" + state.tank_stun_target_entindex.tostring() + " token=" + state.tank_stun_token.tostring());
        }
        state.tank_stun_target = null;
        state.tank_stun_target_entindex = -1;
        state.tank_stun_until = 0.0;
        state.tank_stun_original_speed = 1.0;
    },

    function ApplyTankPlayerRecoil(player, tank, state)
    {
        if (!this.Settings.tank_player_recoil_enabled || state == null || state.action_nonce <= 0) { return false; }
        if (state.tank_recoil_nonce == state.action_nonce) { return false; }
        local playerOrigin = this.GetOriginSafe(player);
        local tankOrigin = this.GetOriginSafe(tank);
        if (playerOrigin == null || tankOrigin == null) { return false; }
        local direction = this.NormalizeVector(Vector(playerOrigin.x - tankOrigin.x, playerOrigin.y - tankOrigin.y, 0.0));
        if (direction == null && state.dash_direction != null)
        {
            direction = Vector(-state.dash_direction.x, -state.dash_direction.y, 0.0);
        }
        if (direction == null) { direction = Vector(-1.0, 0.0, 0.0); }
        local horizontal = this.Settings.tank_player_recoil_horizontal;
        if (horizontal > this.Settings.tank_player_recoil_max_speed) { horizontal = this.Settings.tank_player_recoil_max_speed; }
        state.tank_recoil_nonce = state.action_nonce;
        this.ApplyVelocity(player, Vector(direction.x * horizontal, direction.y * horizontal, this.Settings.tank_player_recoil_vertical));
        state.tank_player_recoil_verify_nonce = state.action_nonce;
        state.tank_player_recoil_verify_time = this.GetCurrentTime() + this.Settings.tank_player_recoil_verify_delay;
        state.tank_player_recoil_verify_origin = playerOrigin;
        state.tank_player_recoil_direction = direction;
        state.tank_player_recoil_verify_target_entindex = this.GetEntityIndexSafe(tank);
        state.tank_player_recoil_verify_logged = false;
        state.tank_player_recoil_retry_done = false;
        local distance = 0.0;
        if (playerOrigin != null && tankOrigin != null) { distance = this.VectorLength(Vector(playerOrigin.x - tankOrigin.x, playerOrigin.y - tankOrigin.y, 0.0)); }
        this.Log("tank_player_recoil_applied attacker=" + this.GetEntityIndexSafe(player).tostring() + " target=" + this.GetEntityIndexSafe(tank).tostring() + " nonce=" + state.action_nonce.tostring() + " speed=" + horizontal.tostring() + " contact_distance=" + distance.tostring() + " vertical=" + this.Settings.tank_player_recoil_vertical.tostring());
        return true;
    },

    function ProcessTankPlayerRecoilVerify(player, state, now)
    {
        if (state == null || state.tank_player_recoil_verify_logged) { return; }
        if (state.tank_player_recoil_verify_nonce <= 0 || state.tank_player_recoil_verify_time <= 0.0) { return; }
        if (now < state.tank_player_recoil_verify_time) { return; }
        local origin = this.GetOriginSafe(player);
        local displacement = 0.0;
        if (origin != null && state.tank_player_recoil_verify_origin != null)
        {
            displacement = this.VectorLength(Vector(origin.x - state.tank_player_recoil_verify_origin.x, origin.y - state.tank_player_recoil_verify_origin.y, 0.0));
        }
        state.tank_player_recoil_verify_logged = true;
        if (displacement >= this.Settings.tank_player_recoil_min_displacement)
        {
            this.Log("tank_player_recoil_verified attacker=" + this.GetEntityIndexSafe(player).tostring() + " target=" + state.tank_player_recoil_verify_target_entindex.tostring() + " nonce=" + state.tank_player_recoil_verify_nonce.tostring() + " displacement=" + displacement.tostring());
            return;
        }
        if (!state.tank_player_recoil_retry_done && state.tank_player_recoil_direction != null)
        {
            state.tank_player_recoil_retry_done = true;
            state.tank_player_recoil_verify_logged = false;
            state.tank_player_recoil_verify_origin = origin;
            state.tank_player_recoil_verify_time = now + this.Settings.tank_player_recoil_verify_delay;
            local speed = this.Settings.tank_player_recoil_horizontal * 0.65;
            if (speed > this.Settings.tank_player_recoil_max_speed) { speed = this.Settings.tank_player_recoil_max_speed; }
            this.ApplyVelocity(player, Vector(state.tank_player_recoil_direction.x * speed, state.tank_player_recoil_direction.y * speed, this.Settings.tank_player_recoil_vertical * 0.65));
            this.Log("tank_player_recoil_retry attacker=" + this.GetEntityIndexSafe(player).tostring() + " target=" + state.tank_player_recoil_verify_target_entindex.tostring() + " nonce=" + state.tank_player_recoil_verify_nonce.tostring() + " displacement=" + displacement.tostring());
            return;
        }
        this.Log("TANK_PLAYER_RECOIL_VERIFY_FAILURE attacker=" + this.GetEntityIndexSafe(player).tostring() + " target=" + state.tank_player_recoil_verify_target_entindex.tostring() + " nonce=" + state.tank_player_recoil_verify_nonce.tostring() + " displacement=" + displacement.tostring());
    },

    function ClearPendingTankTarget(state)
    {
        if (state == null) { return; }
        state.pending_tank_target = null;
        state.pending_tank_entindex = -1;
        state.pending_tank_nonce = 0;
        state.pending_tank_detected_at = 0.0;
        state.pending_tank_initial_distance = 0.0;
        state.pending_tank_native_melee_hint = false;
        state.pending_tank_native_melee_entindex = -1;
        state.pending_tank_contact_method = "";
        state.pending_tank_contact_surface_gap = 99999.0;
    },

    function ArmAttackDashInputContext(player, state)
    {
        if (state == null || state.action_nonce <= 0 || !this.IsDashAttackMode(state)) { return; }
        local now = this.GetCurrentTime();
        state.attack_dash_input_context_active = true;
        state.attack_dash_input_context_nonce = state.action_nonce;
        state.attack_dash_input_context_started_at = now;
        state.attack_dash_input_context_expires_at = now + this.Settings.attack_dash_active_context_seconds;
        state.attack_dash_input_context_attack_serial = state.melee_attack_serial;
        state.attack_dash_context_attacker_entindex = this.GetEntityIndexSafe(player);
        state.attack_dash_context_dash_started_at = now;
        state.attack_dash_context_dash_ended_at = 0.0;
        state.attack_dash_context_recent_until = 0.0;
        state.attack_dash_context_dash_start_origin = state.dash_start_origin;
        state.attack_dash_context_dash_last_origin = state.dash_current_origin;
        state.attack_dash_context_dash_direction = state.dash_direction;
        state.attack_dash_context_dash_travelled = state.dash_travelled_distance;
        state.attack_dash_context_pending_tank = state.pending_tank_target;
        state.attack_dash_context_pending_tank_entindex = state.pending_tank_entindex;
        state.attack_dash_context_resolved_targets = {};
        state.attack_dash_input_context_logged_targets = {};
    },

    function PreserveRecentAttackDashContext(player, state, reason)
    {
        if (state == null || state.attack_dash_input_context_nonce <= 0) { return; }
        if (state.dash_trigger_source != "attack" && state.dash_mode != "attack") { return; }
        local now = this.GetCurrentTime();
        state.attack_dash_input_context_active = false;
        state.attack_dash_context_dash_ended_at = now;
        state.attack_dash_context_recent_until = now + this.Settings.attack_dash_post_end_context_seconds;
        state.attack_dash_context_dash_last_origin = state.dash_current_origin;
        state.attack_dash_context_dash_travelled = state.dash_travelled_distance;
        state.attack_dash_context_pending_tank = state.pending_tank_target;
        state.attack_dash_context_pending_tank_entindex = state.pending_tank_entindex;
        this.Log("attack_dash_recent_context_armed attacker=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.attack_dash_input_context_nonce.tostring() + " reason=" + reason + " recent_until=" + state.attack_dash_context_recent_until.tostring());
    },

    function ClearAttackDashInputContext(state)
    {
        if (state == null) { return; }
        state.attack_dash_input_context_active = false;
        state.attack_dash_input_context_nonce = 0;
        state.attack_dash_input_context_started_at = 0.0;
        state.attack_dash_input_context_expires_at = 0.0;
        state.attack_dash_input_context_attack_serial = 0;
        state.attack_dash_context_attacker_entindex = -1;
        state.attack_dash_context_dash_started_at = 0.0;
        state.attack_dash_context_dash_ended_at = 0.0;
        state.attack_dash_context_recent_until = 0.0;
        state.attack_dash_context_dash_start_origin = null;
        state.attack_dash_context_dash_last_origin = null;
        state.attack_dash_context_dash_direction = null;
        state.attack_dash_context_dash_travelled = 0.0;
        state.attack_dash_context_pending_tank = null;
        state.attack_dash_context_pending_tank_entindex = -1;
        state.attack_dash_context_resolved_targets = {};
        state.attack_dash_input_context_logged_targets = {};
    },

    function IsNativeMeleeEventFromAttackDashContext(attacker, victim, state, damageAmount)
    {
        if (state == null || state.attack_dash_input_context_nonce <= 0) { return false; }
        if (!this.IsEligibleSurvivor(attacker) || !this.IsUsableEntity(victim)) { return false; }
        local now = this.GetCurrentTime();
        local phase = "";
        if (state.attack_dash_input_context_active && now <= state.attack_dash_input_context_expires_at)
        {
            phase = "active";
        }
        else if (!state.attack_dash_input_context_active && now <= state.attack_dash_context_recent_until)
        {
            phase = "recent";
        }
        else
        {
            this.ClearAttackDashInputContext(state);
            return false;
        }
        if (state.attack_dash_context_attacker_entindex != this.GetEntityIndexSafe(attacker)) { return false; }
        if (state.attack_dash_input_context_attack_serial > 0 && state.melee_attack_serial > 0 && state.melee_attack_serial > (state.attack_dash_input_context_attack_serial + 1)) { return false; }
        local victimIndex = this.GetEntityIndexSafe(victim);
        local resolvedKey = state.attack_dash_input_context_nonce.tostring() + ":" + victimIndex.tostring();
        if (resolvedKey in state.attack_dash_context_resolved_targets) { return true; }
        local logKey = state.attack_dash_input_context_nonce.tostring() + ":" + victimIndex.tostring();
        local timeDelta = now - state.attack_dash_input_context_started_at;
        if (!(logKey in state.attack_dash_input_context_logged_targets))
        {
            state.attack_dash_input_context_logged_targets[logKey] <- true;
            this.Log("native_melee_event_routed_to_attack_dash attacker=" + this.GetEntityIndexSafe(attacker).tostring() + " target=" + victimIndex.tostring() + " nonce=" + state.attack_dash_input_context_nonce.tostring() + " phase=" + phase + " time_delta=" + timeDelta.tostring());
        }
        if (this.GetTargetType(victim) == "tank")
        {
            state.pending_tank_native_melee_hint = true;
            state.pending_tank_native_melee_entindex = victimIndex;
            this.RegisterTankCandidate(attacker, victim, state, phase + "_melee_hint");
            if (phase == "active") { this.TryConfirmPendingTankContact(attacker, state); }
            else { this.HandleLateConfirmedTankDashImpact(attacker, victim, state, state.attack_dash_input_context_nonce, damageAmount); }
        }
        if (!(resolvedKey in state.attack_dash_context_resolved_targets))
        {
            state.attack_dash_context_resolved_targets[resolvedKey] <- true;
        }
        return true;
    },

    function GetActiveOrRecentDashNonce(state)
    {
        if (state == null) { return 0; }
        if (state.action_nonce > 0) { return state.action_nonce; }
        return state.attack_dash_input_context_nonce;
    },

    function RegisterTankCandidate(player, tank, state, method)
    {
        local nonce = this.GetActiveOrRecentDashNonce(state);
        if (state == null || nonce <= 0 || !this.IsUsableEntity(tank) || this.GetTargetType(tank) != "tank") { return false; }
        if (!this.IsDashAttackMode(state) && state.attack_dash_input_context_nonce != nonce) { return false; }
        local playerOrigin = this.GetOriginSafe(player);
        local tankOrigin = this.GetOriginSafe(tank);
        if (playerOrigin == null || tankOrigin == null) { return false; }
        if (this.Settings.tank_attack_contact_requires_line_of_sight && !this.GRTraceVisible(playerOrigin + Vector(0, 0, 32), tankOrigin + Vector(0, 0, 32), player)) { return false; }
        local candidateDirection = state.dash_direction;
        if (candidateDirection == null) { candidateDirection = state.attack_dash_context_dash_direction; }
        if (this.Settings.tank_attack_contact_requires_forward_cone && candidateDirection != null)
        {
            local toTank = this.NormalizeVector(Vector(tankOrigin.x - playerOrigin.x, tankOrigin.y - playerOrigin.y, 0.0));
            if (toTank == null) { return false; }
            if (this.DotProduct(candidateDirection, toTank) < this.Settings.tank_attack_contact_forward_dot) { return false; }
        }
        local idx = this.GetEntityIndexSafe(tank);
        local distance = this.VectorLength(Vector(playerOrigin.x - tankOrigin.x, playerOrigin.y - tankOrigin.y, 0.0));
        state.pending_tank_target = tank;
        state.pending_tank_entindex = idx;
        state.pending_tank_nonce = nonce;
        state.pending_tank_detected_at = this.GetCurrentTime();
        state.pending_tank_initial_distance = distance;
        if (state.pending_tank_candidate_log_nonce != nonce)
        {
            state.pending_tank_candidate_log_nonce = nonce;
            this.Log("tank_candidate_detected target=" + idx.tostring() + " nonce=" + nonce.tostring() + " method=" + method + " distance=" + distance.tostring());
        }
        return true;
    },

    function GetTankContactDistance(player, tank)
    {
        local playerOrigin = this.GetOriginSafe(player);
        local tankOrigin = this.GetOriginSafe(tank);
        if (playerOrigin == null || tankOrigin == null) { return 99999.0; }
        return this.VectorLength(Vector(playerOrigin.x - tankOrigin.x, playerOrigin.y - tankOrigin.y, 0.0));
    },

    function GetPointSegmentDistance2D(point, startPos, endPos)
    {
        if (point == null || startPos == null || endPos == null) { return 99999.0; }
        local sx = startPos.x;
        local sy = startPos.y;
        local ex = endPos.x;
        local ey = endPos.y;
        local dx = ex - sx;
        local dy = ey - sy;
        local lenSq = dx * dx + dy * dy;
        if (lenSq <= 0.01)
        {
            return this.VectorLength(Vector(point.x - sx, point.y - sy, 0.0));
        }
        local t = ((point.x - sx) * dx + (point.y - sy) * dy) / lenSq;
        if (t < 0.0) { t = 0.0; }
        if (t > 1.0) { t = 1.0; }
        local px = sx + dx * t;
        local py = sy + dy * t;
        return this.VectorLength(Vector(point.x - px, point.y - py, 0.0));
    },

    function GetTankContactInfo(player, tank, state)
    {
        local info = { ok = false, method = "none", center_distance = 99999.0, surface_gap = 99999.0, travelled = 0.0 };
        if (!this.Settings.tank_attack_contact_enabled)
        {
            info.ok = true;
            info.method = "disabled";
            return info;
        }
        local nonce = this.GetActiveOrRecentDashNonce(state);
        if (state == null || nonce <= 0 || state.pending_tank_nonce != nonce) { return info; }
        if ((!this.IsDashAttackMode(state) && state.attack_dash_input_context_nonce != nonce) || this.GetTargetType(tank) != "tank") { return info; }
        local distance = this.GetTankContactDistance(player, tank);
        info.center_distance = distance;
        info.travelled = state.dash_travelled_distance;
        if (info.travelled <= 0.0) { info.travelled = state.attack_dash_context_dash_travelled; }
        local recentPhase = (!state.attack_dash_input_context_active && state.attack_dash_input_context_nonce == nonce);
        if (recentPhase && distance > this.Settings.tank_contact_recent_event_max_distance) { return info; }
        local playerOrigin = this.GetOriginSafe(player);
        local tankOrigin = this.GetOriginSafe(tank);
        if (playerOrigin == null || tankOrigin == null) { return info; }
        local vertical = tankOrigin.z - playerOrigin.z;
        if (vertical < 0.0) { vertical = -vertical; }
        if (vertical > this.Settings.tank_contact_vertical_tolerance) { return info; }
        if (this.Settings.tank_contact_requires_dash_travel && info.travelled < this.Settings.tank_contact_min_dash_travel) { return info; }
        if (this.Settings.tank_attack_contact_requires_line_of_sight && !this.GRTraceVisible(playerOrigin + Vector(0, 0, 32), tankOrigin + Vector(0, 0, 32), player)) { return info; }
        local contactDirection = state.dash_direction;
        if (contactDirection == null) { contactDirection = state.attack_dash_context_dash_direction; }
        if (this.Settings.tank_attack_contact_requires_forward_cone && contactDirection != null)
        {
            local toTank = this.NormalizeVector(Vector(tankOrigin.x - playerOrigin.x, tankOrigin.y - playerOrigin.y, 0.0));
            if (toTank == null) { return info; }
            if (this.DotProduct(contactDirection, toTank) < this.Settings.tank_attack_contact_forward_dot) { return info; }
        }
        local fallbackDistance = this.Settings.tank_contact_center_fallback_distance;
        local gap = distance - fallbackDistance;
        if (gap < 0.0) { gap = 0.0; }
        info.surface_gap = gap;
        if (state.pending_tank_native_melee_hint && state.pending_tank_native_melee_entindex == this.GetEntityIndexSafe(tank) && distance <= fallbackDistance)
        {
            info.ok = true;
            if (state.attack_dash_input_context_active) { info.method = "active_melee_hint"; }
            else { info.method = "recent_melee_hint"; }
            return info;
        }
        local segmentDistance = this.GetPointSegmentDistance2D(tankOrigin, state.dash_previous_origin, state.dash_current_origin);
        if (segmentDistance > fallbackDistance && state.attack_dash_context_dash_start_origin != null && state.attack_dash_context_dash_last_origin != null)
        {
            segmentDistance = this.GetPointSegmentDistance2D(tankOrigin, state.attack_dash_context_dash_start_origin, state.attack_dash_context_dash_last_origin);
        }
        if (segmentDistance <= fallbackDistance)
        {
            info.ok = true;
            info.method = "swept_segment";
            info.surface_gap = segmentDistance - fallbackDistance;
            if (info.surface_gap < 0.0) { info.surface_gap = 0.0; }
            return info;
        }
        if (distance <= fallbackDistance)
        {
            info.ok = true;
            info.method = "fallback";
            return info;
        }
        return info;
    },

    function IsTankContactConfirmed(player, tank, state)
    {
        return this.GetTankContactInfo(player, tank, state).ok;
    },

    function HandleConfirmedTankDashImpact(player, tank, state, nonce)
    {
        if (state == null || nonce <= 0 || nonce != state.action_nonce) { return false; }
        if (!this.IsUsableEntity(tank) || this.GetTargetType(tank) != "tank") { return false; }
        local contactInfo = this.GetTankContactInfo(player, tank, state);
        if (!contactInfo.ok) { return false; }
        if (state.pending_tank_contact_nonce == nonce) { return false; }
        state.pending_tank_contact_nonce = nonce;
        state.pending_tank_contact_method = contactInfo.method;
        state.pending_tank_contact_surface_gap = contactInfo.surface_gap;
        state.target_hit_entindices[this.GetEntityIndexSafe(tank)] <- true;
        this.Log("tank_contact_confirmed target=" + this.GetEntityIndexSafe(tank).tostring() + " nonce=" + nonce.tostring() + " method=" + contactInfo.method + " center_distance=" + contactInfo.center_distance.tostring() + " surface_gap=" + contactInfo.surface_gap.tostring() + " travelled=" + contactInfo.travelled.tostring());
        this.RegisterDashDamageContext(player, tank, nonce);
        local before = this.GetHealthSafe(tank);
        local aliveBefore = before > 0;
        local damaged = this.ApplyDamageToTarget(tank, player, this.GetCurrentDashDamage(state));
        local after = this.GetHealthSafe(tank);
        local aliveAfter = after > 0;
        if (!damaged) { return false; }
        state.action_hit_count += 1;
        state.action_special_count += 1;
        this.HandleQualifiedSpecialHit(player, tank, "attack_dash", nonce, this.GetCurrentDashDamage(state));
        this.PlaySkillAttackTankDoubleSpark(player, tank, nonce);
        this.RequestDashFinish(state, "tank_contact_impact");
        this.ResolvePlayerTankOverlap(player, tank, state, nonce);
        this.FinishGRDashStrike(player, state, "tank_contact_impact");
        this.ApplyTankPlayerRecoil(player, tank, state);
        this.ClearPendingTankTarget(state);
        return aliveBefore || !aliveAfter;
    },

    function HandleLateConfirmedTankDashImpact(player, tank, state, nonce, nativeDamageAmount)
    {
        if (state == null || nonce <= 0 || nonce != state.attack_dash_input_context_nonce) { return false; }
        if (!this.IsUsableEntity(tank) || this.GetTargetType(tank) != "tank") { return false; }
        local targetIndex = this.GetEntityIndexSafe(tank);
        local resolvedKey = nonce.tostring() + ":" + targetIndex.tostring();
        if (resolvedKey in state.attack_dash_context_resolved_targets) { return true; }
        state.pending_tank_target = tank;
        state.pending_tank_entindex = targetIndex;
        state.pending_tank_nonce = nonce;
        state.pending_tank_native_melee_hint = true;
        state.pending_tank_native_melee_entindex = targetIndex;
        local contactInfo = this.GetTankContactInfo(player, tank, state);
        if (!contactInfo.ok) { return false; }
        local oldNonce = state.action_nonce;
        local oldTrigger = state.dash_trigger_source;
        local oldMode = state.dash_mode;
        local oldHitCount = state.action_hit_count;
        local oldSpecialCount = state.action_special_count;
        state.action_nonce = nonce;
        state.dash_trigger_source = "attack";
        state.dash_mode = "attack";
        state.action_hit_count = 1;
        state.action_special_count = 1;
        state.pending_tank_contact_nonce = nonce;
        state.pending_tank_contact_method = contactInfo.method;
        state.pending_tank_contact_surface_gap = contactInfo.surface_gap;
        this.Log("tank_contact_confirmed target=" + targetIndex.tostring() + " nonce=" + nonce.tostring() + " method=" + contactInfo.method + " distance=" + contactInfo.center_distance.tostring() + " travelled=" + contactInfo.travelled.tostring());
        local rewardDamage = nativeDamageAmount;
        if (rewardDamage <= 0.0) { rewardDamage = 1.0; }
        this.HandleQualifiedSpecialHit(player, tank, "attack_dash", nonce, rewardDamage);
        this.PlaySkillAttackTankDoubleSpark(player, tank, nonce);
        this.FinishDashCombo(player, state, "late_tank_contact");
        this.ResolvePlayerTankOverlap(player, tank, state, nonce);
        this.ApplyPostDashBrake(player, state, "late_tank_contact");
        this.ApplyTankPlayerRecoil(player, tank, state);
        state.attack_dash_context_resolved_targets[resolvedKey] <- true;
        this.ClearPendingTankTarget(state);
        state.action_nonce = oldNonce;
        state.dash_trigger_source = oldTrigger;
        state.dash_mode = oldMode;
        state.action_hit_count = oldHitCount;
        state.action_special_count = oldSpecialCount;
        return true;
    },

    function LogPendingTankNotReached(player, state, reason)
    {
        if (state == null || state.pending_tank_nonce != state.action_nonce || state.pending_tank_entindex < 0) { return; }
        if (state.pending_tank_not_reached_nonce == state.action_nonce) { return; }
        state.pending_tank_not_reached_nonce = state.action_nonce;
        local distance = 99999.0;
        if (this.IsUsableEntity(state.pending_tank_target))
        {
            distance = this.GetTankContactDistance(player, state.pending_tank_target);
        }
        this.Log("tank_contact_not_reached target=" + state.pending_tank_entindex.tostring() + " nonce=" + state.action_nonce.tostring() + " final_distance=" + distance.tostring() + " reason=" + reason);
        this.ClearPendingTankTarget(state);
    },

    function TryConfirmPendingTankContact(player, state)
    {
        if (state == null || state.pending_tank_nonce != state.action_nonce) { return false; }
        local tank = state.pending_tank_target;
        if (!this.IsUsableEntity(tank) || this.GetEntityIndexSafe(tank) != state.pending_tank_entindex)
        {
            this.ClearPendingTankTarget(state);
            return false;
        }
        if (!this.IsTankContactConfirmed(player, tank, state)) { return false; }
        return this.HandleConfirmedTankDashImpact(player, tank, state, state.action_nonce);
    },

    function ProcessTankImpact(player, state, now)
    {
        if (state == null || state.tank_impact_nonce <= 0 || state.tank_impact_target_entindex < 0) { return; }
        local target = state.tank_impact_target;
        if (!this.IsUsableEntity(target) || this.GetEntityIndexSafe(target) != state.tank_impact_target_entindex || this.GetTargetType(target) != "tank")
        {
            this.ClearTankImpactState(state);
            return;
        }
        if (!state.tank_impact_verified && now <= state.tank_impact_until && state.tank_impact_direction != null)
        {
            local velocity = Vector(state.tank_impact_direction.x * this.Settings.tank_knockback_horizontal, state.tank_impact_direction.y * this.Settings.tank_knockback_horizontal, this.Settings.tank_knockback_vertical);
            this.ApplyVelocity(target, velocity);
        }
        if (state.tank_impact_verified || now < state.tank_impact_verify_time) { return; }
        local origin = this.GetOriginSafe(target);
        local moved = 0.0;
        if (origin != null && state.tank_impact_origin != null)
        {
            moved = this.VectorLength(Vector(origin.x - state.tank_impact_origin.x, origin.y - state.tank_impact_origin.y, 0.0));
        }
        if (moved >= this.Settings.tank_knockback_min_verified_displacement)
        {
            state.tank_impact_verified = true;
            this.Log("tank_knockback_verified target=" + state.tank_impact_target_entindex.tostring() + " nonce=" + state.tank_impact_nonce.tostring() + " displacement=" + moved.tostring());
            return;
        }
        if (!state.tank_impact_verify_retry_done && state.tank_impact_direction != null)
        {
            state.tank_impact_verify_retry_done = true;
            local retryVelocity = Vector(state.tank_impact_direction.x * this.Settings.tank_knockback_horizontal * 0.65, state.tank_impact_direction.y * this.Settings.tank_knockback_horizontal * 0.65, this.Settings.tank_knockback_vertical * 0.65);
            this.ApplyVelocity(target, retryVelocity);
            state.tank_impact_verify_time = now + this.Settings.tank_knockback_verify_delay;
            this.Log("tank_knockback_retry target=" + state.tank_impact_target_entindex.tostring() + " nonce=" + state.tank_impact_nonce.tostring() + " displacement=" + moved.tostring());
            return;
        }
        if (!state.tank_impact_stun_attempted)
        {
            state.tank_impact_stun_attempted = true;
            if (this.TryTankStunFallback(target, player))
            {
                state.tank_impact_verified = true;
                this.Log("tank_stun_fallback_verified target=" + state.tank_impact_target_entindex.tostring() + " nonce=" + state.tank_impact_nonce.tostring() + " displacement=" + moved.tostring());
                return;
            }
        }
        if (!state.tank_impact_failure_logged)
        {
            state.tank_impact_failure_logged = true;
            this.Log("TANK_KNOCKBACK_VERIFY_FAILURE target=" + state.tank_impact_target_entindex.tostring() + " nonce=" + state.tank_impact_nonce.tostring() + " displacement=" + moved.tostring());
        }
    },

    function ApplySelfDamageOnce(player, state, nonce, action)
    {
        if (state.action_self_damage_nonce == nonce || this.Settings.skill_self_damage <= 0.0) { return false; }
        state.action_self_damage_nonce = nonce;
        this.MarkInternalDamage(player, player);
        try { player.TakeDamage(this.Settings.skill_self_damage, 4, player); } catch (error) {}
        this.Log("skill_self_damage amount=" + this.Settings.skill_self_damage.tostring() + " action=" + action);
        return true;
    },

    function GetDashCostForMode(mode)
    {
        if (mode == "tongue_escape") { return this.Settings.tongue_manual_escape_health_cost.tofloat(); }
        local amount = this.Settings.normal_dash_health_cost.tofloat();
        if (mode == "ground_normal") { amount = this.Settings.ground_normal_dash_health_cost.tofloat(); }
        else if (mode == "air_short_normal") { amount = this.Settings.air_short_normal_dash_health_cost.tofloat(); }
        else if (mode == "attack") { amount = this.Settings.attack_dash_health_cost.tofloat(); }
        else if (mode == "right_dash_push") { amount = this.Settings.right_dash_health_cost.tofloat(); }
        printl("[XNP GR COST] health_cost_selected mode=" + mode + " cost=" + amount.tostring());
        return amount;
    },

    function GetEffectiveHealthForCost(player)
    {
        return this.GetHealthSafe(player).tofloat() + this.GetCurrentTemporaryHealthBuffer(player);
    },

    function CanPayDashHealthCost(player, mode)
    {
        local amount = this.GetDashCostForMode(mode);
        if (amount <= 0.0) { return true; }
        local hp = this.GetHealthSafe(player);
        local buffer = this.GetCurrentTemporaryHealthBuffer(player);
        local effective = hp.tofloat() + buffer;
        if (effective > amount) { return true; }
        printl("[XNP GR COST] blocked ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " hp=" + hp.tostring() + " buffer=" + buffer.tostring() + " effective=" + effective.tostring() + " reason=effective_health_floor");
        return false;
    },

    function ClearDashCostTransaction(state)
    {
        if (state == null) { return; }
        state.dash_cost_applied = false;
        state.dash_cost_amount_applied = 0.0;
        state.dash_cost_health_before = 0;
        state.dash_cost_buffer_before = 0.0;
        state.dash_cost_buffer_after = 0.0;
        state.dash_cost_temp_spent = 0.0;
        state.dash_cost_hp_spent = 0;
        state.dash_cost_source = "";
        state.pending_cost_nonce = 0;
    },

    function ApplyDashCostOnce(player, state, nonce, mode)
    {
        if (state == null || state.dash_cost_applied || nonce <= 0) { return false; }
        local amount = this.GetDashCostForMode(mode);
        local snapshot = this.ApplySkillHealthResourceCost(player, amount, mode);
        if (snapshot == null) { return false; }
        state.dash_cost_applied = true;
        state.dash_cost_amount_applied = amount;
        state.dash_cost_health_before = snapshot.hp_before;
        state.dash_cost_buffer_before = snapshot.buffer_before;
        state.dash_cost_buffer_after = snapshot.buffer_after;
        state.dash_cost_temp_spent = snapshot.temp_spent;
        state.dash_cost_hp_spent = snapshot.hp_spent;
        state.dash_cost_source = snapshot.source;
        state.pending_cost_nonce = nonce;
        return true;
    },

    function RollbackDashCost(player, state, mode, reason)
    {
        if (state == null || !state.dash_cost_applied) { return false; }
        local snapshot =
        {
            source = state.dash_cost_source,
            amount = state.dash_cost_amount_applied,
            hp_before = state.dash_cost_health_before,
            buffer_before = state.dash_cost_buffer_before,
            buffer_after = state.dash_cost_buffer_after,
            temp_spent = state.dash_cost_temp_spent,
            hp_spent = state.dash_cost_hp_spent,
        };
        local rolledBack = this.RollbackSkillHealthResourceCost(player, snapshot, mode, reason);
        this.ClearDashCostTransaction(state);
        return rolledBack;
    },

    function CommitDashCostTransaction(state, nonce)
    {
        if (state == null || nonce <= 0 || state.pending_cost_nonce != nonce) { return false; }
        this.ClearDashCostTransaction(state);
        return true;
    },

    function IsDashAttackMode(state)
    {
        return state != null && state.dash_mode == "attack";
    },

    function IsRightDashPushMode(state)
    {
        return state != null && state.dash_mode == "right_dash_push";
    },

    function RequestDashFinish(state, reason)
    {
        if (state == null || state.dash_finish_requested) { return; }
        state.dash_finish_requested = true;
        state.dash_finish_reason = reason;
    },

    function IsLargeCollisionTargetType(t)
    {
        return t == "tank";
    },

    function IsSafeDashPosition(player, state, pos)
    {
        if (pos == null) { return false; }
        if (this.GRTraceBlockedByWorld(pos + Vector(0, 0, 32), pos + Vector(1, 0, 32), player, null)) { return false; }
        return true;
    },

    function IsOverlappingLargeTargetAtPosition(pos, target)
    {
        local targetOrigin = this.GetOriginSafe(target);
        if (pos == null || targetOrigin == null) { return false; }
        local distance = this.VectorLength(Vector(pos.x - targetOrigin.x, pos.y - targetOrigin.y, 0.0));
        return distance < this.Settings.tank_player_min_separation;
    },

    function UpdateLastSafeDashOrigin(player, state, origin)
    {
        if (state == null || origin == null) { return; }
        if (!this.IsSafeDashPosition(player, state, origin)) { return; }
        local blockedByLarge = false;
        foreach (className in ["player", "witch"])
        {
            local entity = null;
            while ((entity = Entities.FindByClassnameWithin(entity, className, origin, this.Settings.tank_player_min_separation)) != null)
            {
                local t = this.GetTargetType(entity);
                if (this.IsLargeCollisionTargetType(t) && this.IsOverlappingLargeTargetAtPosition(origin, entity))
                {
                    blockedByLarge = true;
                    break;
                }
            }
            if (blockedByLarge) { break; }
        }
        if (blockedByLarge) { return; }
        state.last_safe_dash_origin = origin;
        state.last_safe_dash_time = this.GetCurrentTime();
    },

    function ResolvePlayerTankOverlap(player, tank, state, nonce)
    {
        if (!this.Settings.tank_player_separation_enabled || state == null || nonce <= 0 || !this.IsUsableEntity(tank)) { return false; }
        local playerOrigin = this.GetOriginSafe(player);
        local tankOrigin = this.GetOriginSafe(tank);
        local targetIndex = this.GetEntityIndexSafe(tank);
        if (playerOrigin == null || tankOrigin == null) { return false; }
        local distance = this.VectorLength(Vector(playerOrigin.x - tankOrigin.x, playerOrigin.y - tankOrigin.y, 0.0));
        this.Log("tank_impact_snapshot target=" + targetIndex.tostring() + " nonce=" + nonce.tostring() + " player_distance=" + distance.tostring());
        if (distance >= this.Settings.tank_player_min_separation)
        {
            if (state.tank_overlap_checked_nonce != nonce)
            {
                state.tank_overlap_checked_nonce = nonce;
                this.Log("tank_overlap_clear target=" + targetIndex.tostring() + " nonce=" + nonce.tostring());
            }
            return true;
        }
        if (state.tank_overlap_checked_nonce != nonce)
        {
            state.tank_overlap_checked_nonce = nonce;
            this.Log("tank_overlap_detected target=" + targetIndex.tostring() + " nonce=" + nonce.tostring());
        }
        local candidates = [];
        if (state.last_safe_dash_origin != null) { candidates.append({ method = "last_safe", origin = state.last_safe_dash_origin }); }
        local away = null;
        if (state.dash_direction != null)
        {
            away = playerOrigin - Vector(state.dash_direction.x * this.Settings.tank_player_min_separation, state.dash_direction.y * this.Settings.tank_player_min_separation, 0.0);
            candidates.append({ method = "opposite_dash", origin = away });
        }
        if (state.dash_start_origin != null) { candidates.append({ method = "dash_start", origin = state.dash_start_origin }); }
        foreach (candidate in candidates)
        {
            local pos = candidate.origin;
            if (pos == null) { continue; }
            if (!this.IsSafeDashPosition(player, state, pos)) { continue; }
            if (this.IsOverlappingLargeTargetAtPosition(pos, tank)) { continue; }
            local displacement = this.VectorLength(pos - playerOrigin);
            if (displacement > 260.0) { continue; }
            try { player.SetOrigin(pos); } catch (error) { continue; }
            state.tank_overlap_resolved_nonce = nonce;
            this.Log("tank_overlap_resolved target=" + targetIndex.tostring() + " nonce=" + nonce.tostring() + " method=" + candidate.method + " displacement=" + displacement.tostring());
            return true;
        }
        if (state.tank_overlap_failed_nonce != nonce)
        {
            state.tank_overlap_failed_nonce = nonce;
            this.Log("TANK_OVERLAP_RESOLVE_FAILURE target=" + targetIndex.tostring() + " nonce=" + nonce.tostring());
        }
        return false;
    },

    function KillAttackDashCommonTarget(player, state, target, idx, source)
    {
        if (!this.Settings.XNP_GR_ATTACK_COMMON_INSTANT_KILL || state == null || state.action_nonce <= 0) { return false; }
        local key = state.action_nonce.tostring() + ":" + idx.tostring();
        if (key in state.attack_common_kill_targets)
        {
            this.Log("[XNP GR ATTACK] duplicate_target_skipped target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring());
            return true;
        }
        state.attack_common_kill_targets[key] <- true;
        state.target_hit_entindices[idx] <- true;
        state.action_hit_count += 1;
        this.Log("[XNP GR ATTACK] common_kill_armed attacker=" + this.GetEntityIndexSafe(player).tostring() + " target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring());
        local impactOrigin = this.GetTargetCenter(target);
        if (impactOrigin == null) { impactOrigin = this.GetOriginSafe(target); }
        this.ArmCommonRagdollLaunch(player, target, state, state.action_nonce, source);
        local knocked = this.ApplyDirectionalLaunch(player, target, "common", "attack_common_" + source, state.action_nonce, state);
        this.Log("[XNP GR RAGDOLL] prekill_impulse target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring() + " h=" + this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_COMMON_HORIZONTAL.tostring() + " v=" + this.Settings.XNP_GR_DIRECTIONAL_LAUNCH_COMMON_VERTICAL.tostring() + " applied=" + knocked.tostring());
        this.Log("[XNP GR RAGDOLL] kill_scheduled target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring() + " delay=" + this.Settings.XNP_GR_COMMON_RAGDOLL_KILL_DELAY.tostring());
        this.Log("[XNP GR ATTACK] common_execute_scheduled target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring() + " force_applied=" + knocked.tostring());
        this.RegisterDashDamageContext(player, target, state.action_nonce);
        this.PlayVisualBlastOnly(player, target, "common", state.action_nonce, source);
        return true;
    },

    function GetRightControlPushProfile(targetType)
    {
        if (targetType == "charger")
        {
            return {
                horizontal = this.Settings.XNP_GR_RIGHT_CHARGER_PUSH_HORIZONTAL,
                vertical = this.Settings.XNP_GR_RIGHT_CHARGER_PUSH_VERTICAL,
                verify_delay = this.Settings.XNP_GR_RIGHT_CHARGER_VERIFY_DELAY,
                verify_min_distance = this.Settings.XNP_GR_RIGHT_CHARGER_VERIFY_MIN_DISTANCE,
                safe_displacement = this.Settings.XNP_GR_RIGHT_CHARGER_DISPLACE,
                displacement_steps = [96.0, 80.0, 64.0, 48.0, 32.0],
            };
        }
        if (targetType == "tank")
        {
            return {
                horizontal = this.Settings.XNP_GR_RIGHT_TANK_PUSH_HORIZONTAL,
                vertical = this.Settings.XNP_GR_RIGHT_TANK_PUSH_VERTICAL,
                verify_delay = this.Settings.XNP_GR_RIGHT_TANK_VERIFY_DELAY,
                verify_min_distance = this.Settings.XNP_GR_RIGHT_TANK_VERIFY_MIN_DISTANCE,
                safe_displacement = this.Settings.XNP_GR_RIGHT_TANK_SAFE_DISPLACEMENT,
                displacement_steps = [72.0, 64.0, 56.0, 48.0, 40.0, 32.0, 28.0, 24.0],
            };
        }
        if (targetType == "witch")
        {
            return {
                horizontal = this.Settings.XNP_GR_RIGHT_WITCH_PUSH_HORIZONTAL,
                vertical = this.Settings.XNP_GR_RIGHT_WITCH_PUSH_VERTICAL,
                verify_delay = this.Settings.XNP_GR_RIGHT_CONTROL_VERIFY_DELAY,
                verify_min_distance = 24.0,
                safe_displacement = this.Settings.XNP_GR_RIGHT_WITCH_DISPLACE,
                displacement_steps = [this.Settings.XNP_GR_RIGHT_WITCH_DISPLACE, 36.0, 24.0],
            };
        }
        return {
            horizontal = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_PUSH_HORIZONTAL,
            vertical = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_PUSH_VERTICAL,
            verify_delay = this.Settings.XNP_GR_RIGHT_CONTROL_VERIFY_DELAY,
            verify_min_distance = 24.0,
            safe_displacement = this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_DISPLACE,
            displacement_steps = [this.Settings.XNP_GR_RIGHT_SMALL_SPECIAL_DISPLACE, 44.0, 32.0, 20.0],
        };
    },

    function RotateRightLaunchDirection(direction, yawDegrees)
    {
        local radians = yawDegrees * 0.0174532925199433;
        local rotated = Vector(
            (direction.x * cos(radians)) - (direction.y * sin(radians)),
            (direction.x * sin(radians)) + (direction.y * cos(radians)),
            0.0
        );
        return this.NormalizeVector(rotated);
    },

    function FindSafeChargerLaunchDestination(target, currentOrigin, direction)
    {
        if (!this.IsUsableEntity(target) || currentOrigin == null || direction == null) { return null; }
        local distances = [96.0, 80.0, 64.0, 48.0, 32.0];
        local yawOffsets = [0.0, 12.0, -12.0, 24.0, -24.0];
        foreach (yaw in yawOffsets)
        {
            local candidateDirection = this.RotateRightLaunchDirection(direction, yaw);
            if (candidateDirection == null) { continue; }
            foreach (distance in distances)
            {
                local desired = currentOrigin + Vector(candidateDirection.x * distance, candidateDirection.y * distance, 0.0);
                if (!this.IsRightForcedDisplacementSafe(target, "charger", currentOrigin, desired, candidateDirection)) { continue; }
                return {
                    origin = desired,
                    direction = candidateDirection,
                    distance = distance,
                    yaw = yaw,
                };
            }
        }
        return null;
    },

    function FindSafeTankLaunchDestination(target, currentOrigin, direction)
    {
        if (!this.IsUsableEntity(target) || currentOrigin == null || direction == null) { return null; }
        local distances = [72.0, 64.0, 56.0, 48.0, 40.0, 32.0, 28.0, 24.0];
        local yawOffsets = [0.0, 8.0, -8.0, 16.0, -16.0, 24.0, -24.0];
        foreach (yaw in yawOffsets)
        {
            local candidateDirection = this.RotateRightLaunchDirection(direction, yaw);
            if (candidateDirection == null) { continue; }
            foreach (distance in distances)
            {
                local desired = currentOrigin + Vector(candidateDirection.x * distance, candidateDirection.y * distance, 0.0);
                if (!this.IsRightForcedDisplacementSafe(target, "tank", currentOrigin, desired, candidateDirection)) { continue; }
                return {
                    origin = desired,
                    direction = candidateDirection,
                    distance = distance,
                    yaw = yaw,
                };
            }
        }
        return null;
    },

    function ApplyRightHeavyPush(player, state, target, targetType, idx)
    {
        if (targetType == "invalid" || targetType == "common") { return false; }
        if (targetType == "tank") { return false; }

        local key = this.GetDashAreaDedupKey(state.action_nonce, idx);
        if (key in state.right_heavy_verify || key in state.right_heavy_safe_displacement_targets) { return false; }
        local direction = this.BuildDirectionalLaunchDirection(player, target, state);
        if (direction == null) { return false; }
        if (targetType == "charger")
        {
            local verifiedStarted = this.StartVerifiedSpecialControlLaunch(player, target, targetType, "right_dash_push", state.action_nonce, direction);
            this.Log("[XNP GR RIGHT CHARGER] verified_control_started target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring() + " result=" + verifiedStarted.tostring() + " runtime_status=NOT_TESTED");
            if (!verifiedStarted) { return false; }
            this.PlayDashSkillImpactFX(player, target, targetType, state.action_nonce, "right_dash_push");
            this.PlaySkillTargetDoubleSpark(player, target, targetType, state.action_nonce, "right_dash_push");
            this.Log("[XNP GR RIGHT] target_push_requested target=" + idx.tostring() + " type=" + targetType + " nonce=" + state.action_nonce.tostring() + " damage=0 verified_control=true");
            return true;
        }
        local profile = this.GetRightControlPushProfile(targetType);
        local beforeOrigin = this.GetOriginSafe(target);
        if (beforeOrigin == null) { return false; }
        local velocity = Vector(direction.x * profile.horizontal, direction.y * profile.horizontal, profile.vertical);
        local controlApplied = this.ApplyShortDashControl(player, target, targetType, state, state.action_nonce, "right_dash_control");
        local velocityApplied = this.ApplyNaturalVelocityOverwrite(target, velocity);
        if (!controlApplied && !velocityApplied) { return false; }
        if (targetType == "tank")
        {
            state.tank_knockback_velocity_grace_until = this.GetCurrentTime() + 0.22;
            state.tank_knockback_grace_nonce = state.action_nonce;
        }
        state.right_heavy_verify[key] <-
        {
            target = target,
            target_index = idx,
            target_type = targetType,
            nonce = state.action_nonce,
            origin_before = beforeOrigin,
            direction = direction,
            verify_at = this.GetCurrentTime() + profile.verify_delay,
            verify_min_distance = profile.verify_min_distance,
            safe_displacement = profile.safe_displacement,
            displacement_steps = profile.displacement_steps,
        };
        this.PlayDashSkillImpactFX(player, target, targetType, state.action_nonce, "right_dash_push");
        this.PlaySkillTargetDoubleSpark(player, target, targetType, state.action_nonce, "right_dash_push");
        this.Log("[XNP GR RIGHT CONTROL] requested target=" + idx.tostring() + " type=" + targetType + " nonce=" + state.action_nonce.tostring() + " damage=0 control_requested=" + controlApplied.tostring() + " velocity_requested=" + velocityApplied.tostring());
        this.Log("[XNP GR RIGHT] target_push_requested target=" + idx.tostring() + " type=" + targetType + " nonce=" + state.action_nonce.tostring() + " damage=0");
        return true;
    },

    function MarkRightChargerSettlementSuccess(state, data)
    {
        if (state == null || data == null) { return; }
        local key = this.GetDashAreaDedupKey(data.nonce, data.target_index);
        state.right_line_sweep_targets[key] <- true;
        if (!(data.target_index in state.target_hit_entindices))
        {
            state.target_hit_entindices[data.target_index] <- true;
            state.action_hit_count += 1;
        }
    },

    function IsRightForcedDisplacementSafe(target, targetType, currentOrigin, desired, direction)
    {
        local side = Vector(0.0 - direction.y, direction.x, 0.0);
        local extents = this.GetTargetHullExtents(target, targetType);
        local sideExtent = extents.horizontal;
        local topExtent = extents.vertical;
        local offsets = [
            Vector(0.0, 0.0, 8.0),
            Vector(0.0, 0.0, topExtent),
            Vector(side.x * sideExtent, side.y * sideExtent, topExtent * 0.5),
            Vector(0.0 - side.x * sideExtent, 0.0 - side.y * sideExtent, topExtent * 0.5),
            Vector(direction.x * sideExtent, direction.y * sideExtent, topExtent * 0.5),
            Vector(0.0 - direction.x * sideExtent, 0.0 - direction.y * sideExtent, topExtent * 0.5)
        ];
        foreach (offset in offsets)
        {
            if (this.GRTraceBlockedByWorldStrict(currentOrigin + offset, desired + offset, target, null)) { return false; }
        }
        local groundTrace =
        {
            start = desired + Vector(0.0, 0.0, 32.0),
            end = desired - Vector(0.0, 0.0, 128.0),
            ignore = target,
        };
        try { TraceLine(groundTrace); } catch (error) { return false; }
        if ("startsolid" in groundTrace && groundTrace.startsolid) { return false; }
        if (!("hit" in groundTrace) || !groundTrace.hit) { return false; }
        if ("enthit" in groundTrace && this.GetDashAreaTargetType(groundTrace.enthit) != "invalid") { return false; }
        return true;
    },

    function ResolveRightHeavyPushTransaction(player, state, key, data, now, forceResolve, lifecycleReason)
    {
        if (state == null || data == null) { return true; }
        if (!forceResolve && now < data.verify_at) { return false; }
        local routePrefix = (forceResolve ? "lifecycle_" : "");
        local reasonPrefix = (forceResolve && lifecycleReason != "" ? lifecycleReason + "_" : "");
        if (forceResolve)
        {
            this.Log("[XNP GR RIGHT] lifecycle_force_resolve target=" + data.target_index.tostring() + " type=" + data.target_type + " nonce=" + data.nonce.tostring() + " reason=" + lifecycleReason);
        }

        local target = data.target;
        if (!this.IsUsableEntity(target))
        {
            if (data.target_type == "tank") { this.FinalizeRightTankPushFailure(player, state, data, reasonPrefix + "target_invalid"); }
            return true;
        }
        local currentOrigin = this.GetOriginSafe(target);
        if (currentOrigin == null || data.origin_before == null)
        {
            if (data.target_type == "tank") { this.FinalizeRightTankPushFailure(player, state, data, reasonPrefix + "origin_unavailable"); }
            return true;
        }
        local moved = this.VectorLength(currentOrigin - data.origin_before);
        if (moved >= data.verify_min_distance)
        {
            if (data.target_type == "tank") { this.ConfirmRightTankPush(player, state, data, routePrefix + "primary", moved); }
            this.Log("[XNP GR RIGHT DISPLACE] verified target=" + data.target_index.tostring() + " type=" + data.target_type + " nonce=" + data.nonce.tostring() + " distance=" + moved.tostring());
            if (data.target_type == "charger")
            {
                this.Log("[XNP GR RIGHT CHARGER] displacement_verified target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " total=" + moved.tostring());
                this.MarkRightChargerSettlementSuccess(state, data);
            }
            return true;
        }
        if (key in state.right_heavy_safe_displacement_targets)
        {
            if (data.target_type == "tank") { this.FinalizeRightTankPushFailure(player, state, data, reasonPrefix + "fallback_already_attempted"); }
            return true;
        }

        state.right_heavy_safe_displacement_targets[key] <- true;
        if (data.target_type == "tank") { this.Log("[XNP GR RIGHT] right_tank_fallback target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " route=" + routePrefix + "fallback"); }
        local displaced = false;
        local appliedDistance = 0.0;
        local appliedYaw = 0.0;
        local appliedDirection = data.direction;
        local fallbackVelocityApplied = false;
        if (data.target_type == "charger")
        {
            local chargerDestination = this.FindSafeChargerLaunchDestination(target, currentOrigin, data.direction);
            if (chargerDestination != null)
            {
                try
                {
                    target.SetOrigin(chargerDestination.origin);
                    displaced = true;
                    appliedDistance = chargerDestination.distance;
                    appliedYaw = chargerDestination.yaw;
                    appliedDirection = chargerDestination.direction;
                }
                catch (error) {}
                if (displaced)
                {
                    local chargerProfile = this.GetRightControlPushProfile("charger");
                    local chargerVelocity = Vector(appliedDirection.x * chargerProfile.horizontal, appliedDirection.y * chargerProfile.horizontal, chargerProfile.vertical);
                    fallbackVelocityApplied = this.ApplyNaturalVelocityOverwrite(target, chargerVelocity);
                    this.Log("[XNP GR RIGHT CHARGER] launch_velocity_applied target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " result=" + fallbackVelocityApplied.tostring());
                }
            }
        }
        else if (data.target_type == "tank")
        {
            local tankDestination = this.FindSafeTankLaunchDestination(target, currentOrigin, data.direction);
            if (tankDestination != null)
            {
                try
                {
                    target.SetOrigin(tankDestination.origin);
                    displaced = true;
                    appliedDistance = tankDestination.distance;
                    appliedYaw = tankDestination.yaw;
                    appliedDirection = tankDestination.direction;
                }
                catch (error2) {}
                if (displaced)
                {
                    this.Log("[XNP GR RIGHT TANK] safe_destination_found target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " distance=" + appliedDistance.tostring() + " yaw=" + appliedYaw.tostring());
                    local tankProfile = this.GetRightControlPushProfile("tank");
                    local tankVelocity = Vector(appliedDirection.x * tankProfile.horizontal, appliedDirection.y * tankProfile.horizontal, tankProfile.vertical);
                    fallbackVelocityApplied = this.ApplyTankAreaVelocity(target, tankVelocity);
                    if (fallbackVelocityApplied)
                    {
                        state.tank_knockback_velocity_grace_until = now + this.Settings.tank_knockback_stun_velocity_grace;
                        state.tank_knockback_grace_nonce = data.nonce;
                        this.Log("[XNP GR RIGHT TANK] stun_knockback_grace_armed nonce=" + data.nonce.tostring() + " until=" + state.tank_knockback_velocity_grace_until.tostring() + " reason=fallback");
                    }
                    this.Log("[XNP GR RIGHT TANK] launch_velocity_applied target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " result=" + fallbackVelocityApplied.tostring());
                }
            }
        }
        else
        {
            foreach (distance in data.displacement_steps)
            {
                local desired = currentOrigin + Vector(data.direction.x * distance, data.direction.y * distance, 0.0);
                if (!this.IsRightForcedDisplacementSafe(target, data.target_type, currentOrigin, desired, data.direction))
                {
                    this.Log("[XNP GR RIGHT DISPLACE] blocked target=" + data.target_index.tostring() + " type=" + data.target_type + " nonce=" + data.nonce.tostring() + " distance=" + distance.tostring());
                    continue;
                }
                try
                {
                    target.SetOrigin(desired);
                    displaced = true;
                    appliedDistance = distance;
                }
                catch (error) {}
                if (displaced) { break; }
            }
        }
        if (displaced)
        {
            local finalOrigin = this.GetOriginSafe(target);
            local finalMoved = moved;
            if (finalOrigin != null) { finalMoved = this.VectorLength(finalOrigin - data.origin_before); }
            if (data.target_type == "tank" && finalMoved < data.verify_min_distance)
            {
                this.FinalizeRightTankPushFailure(player, state, data, reasonPrefix + "fallback_below_threshold");
                return true;
            }
            this.Log("[XNP GR RIGHT DISPLACE] forced target=" + data.target_index.tostring() + " type=" + data.target_type + " nonce=" + data.nonce.tostring() + " distance=" + appliedDistance.tostring());
            this.Log("[XNP GR RIGHT DISPLACE] verified target=" + data.target_index.tostring() + " type=" + data.target_type + " nonce=" + data.nonce.tostring() + " distance=" + finalMoved.tostring());
            if (data.target_type == "tank")
            {
                this.Log("[XNP GR RIGHT TANK] visible_launch_verify target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " displacement=" + finalMoved.tostring() + " velocity_reapplied=" + fallbackVelocityApplied.tostring() + " runtime_status=NOT_TESTED");
                this.ConfirmRightTankPush(player, state, data, routePrefix + "fallback", finalMoved);
            }
            if (data.target_type == "charger")
            {
                this.Log("[XNP GR RIGHT CHARGER] forced_step target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " distance=" + appliedDistance.tostring() + " yaw=" + appliedYaw.tostring());
                this.Log("[XNP GR RIGHT CHARGER] displacement_verified target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " total=" + finalMoved.tostring());
                this.MarkRightChargerSettlementSuccess(state, data);
            }
            return true;
        }

        if (data.target_type == "tank") { this.FinalizeRightTankPushFailure(player, state, data, reasonPrefix + "fallback_no_safe_position"); }
        this.Log("[XNP GR RIGHT DISPLACE] failed target=" + data.target_index.tostring() + " type=" + data.target_type + " nonce=" + data.nonce.tostring() + " reason=no_safe_step");
        if (data.target_type == "charger")
        {
            this.Log("[XNP GR RIGHT CHARGER] fallback_failed target=" + data.target_index.tostring() + " nonce=" + data.nonce.tostring() + " reason=no_safe_position");
        }
        return true;
    },

    function ResolvePendingRightHeavyTransactions(player, state, now, lifecycleReason)
    {
        if (state == null || state.right_heavy_verify.len() <= 0) { return 0; }
        if (!this.IsUsableEntity(player))
        {
            this.AbortPendingRightHeavyTransactions(player, state, lifecycleReason + "_player_invalid");
            local invalidKeys = [];
            foreach (key, data in state.right_heavy_verify) { invalidKeys.append(key); }
            foreach (key in invalidKeys) { if (key in state.right_heavy_verify) { delete state.right_heavy_verify[key]; } }
            return invalidKeys.len();
        }
        local completed = [];
        foreach (key, data in state.right_heavy_verify)
        {
            if (this.ResolveRightHeavyPushTransaction(player, state, key, data, now, true, lifecycleReason)) { completed.append(key); }
        }
        foreach (key in completed)
        {
            if (key in state.right_heavy_verify) { delete state.right_heavy_verify[key]; }
        }
        this.Log("[XNP GR RIGHT] lifecycle_force_resolve_complete reason=" + lifecycleReason + " count=" + completed.len().tostring() + " remaining=" + state.right_heavy_verify.len().tostring());
        return completed.len();
    },

    function ProcessRightHeavyPushVerify(player, state, now)
    {
        if (state == null || state.right_heavy_verify.len() <= 0) { return; }
        local completed = [];
        foreach (key, data in state.right_heavy_verify)
        {
            if (this.ResolveRightHeavyPushTransaction(player, state, key, data, now, false, "scheduled")) { completed.append(key); }
        }
        foreach (key in completed)
        {
            if (key in state.right_heavy_verify) { delete state.right_heavy_verify[key]; }
        }
    },

    function ProcessRightDashPushHit(player, state, target, t, idx, source)
    {
        if (state == null || state.action_nonce <= 0) { return false; }
        local dedupKey = this.GetDashAreaDedupKey(state.action_nonce, idx);
        if (dedupKey in state.right_line_sweep_targets || idx in state.target_hit_entindices) { return false; }
        printl("[XNP GR RIGHT] sweep target=" + idx.tostring() + " type=" + t + " nonce=" + state.action_nonce.tostring());
        if (t == "common")
        {
            local killed = this.KillAttackDashCommonTarget(player, state, target, idx, "right_dash_push");
            if (!killed) { return false; }
            state.right_line_sweep_targets[dedupKey] <- true;
            state.tutorial_range_push_targets[dedupKey] <- true;
            this.Log("[XNP GR RIGHT] common_execute target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring() + " instant_kill=true corpse_launch=true");
            return true;
        }
        if (t == "tank")
        {
            local tankPushed = this.TryApplyRightTankPushWithSurcharge(player, state, target, idx);
            if (!tankPushed) { return false; }
            this.StartRightTankVerifiedStun(player, target, state.action_nonce, "right_dash_push");
            state.right_line_sweep_targets[dedupKey] <- true;
            state.target_hit_entindices[idx] <- true;
            state.tutorial_range_push_targets[dedupKey] <- true;
            state.action_hit_count += 1;
            this.PlayDashSkillImpactFX(player, target, t, state.action_nonce, "right_dash_push");
            this.RegisterPrimarySkillSparkCandidate(player, target, t, state.action_nonce, "right_dash_push", state.dash_previous_origin, state.dash_current_origin);
            return true;
        }
        if (t == "charger" || this.IsRightDashSmallSpecialType(t) || t == "witch")
        {
            local launched = this.ApplyRightHeavyPush(player, state, target, t, idx);
            if (!launched) { return false; }
            state.right_line_sweep_targets[dedupKey] <- true;
            state.target_hit_entindices[idx] <- true;
            state.tutorial_range_push_targets[dedupKey] <- true;
            state.action_hit_count += 1;
            this.Log("[XNP GR RIGHT] special_launch_requested target=" + idx.tostring() + " type=" + t + " nonce=" + state.action_nonce.tostring() + " damage=0");
            return true;
        }
        return false;
    },

    function ProcessAttackDashHit(player, state, target, t, idx)
    {
        local tutorialKey = this.GetDashAreaDedupKey(state.action_nonce, idx);
        if (tutorialKey in state.tutorial_range_push_targets) { return false; }
        this.PlayAttackDashConfirmedHitExplosionSound(player, state, target, t, state.action_nonce);
        this.TryTriggerBoomerBlastFromAttackContact(player, state, target, t);
        if (t == "common" && this.Settings.XNP_GR_ATTACK_COMMON_INSTANT_KILL)
        {
            local commonKilled = this.KillAttackDashCommonTarget(player, state, target, idx, "sweep_hit");
            if (commonKilled)
            {
                state.tutorial_range_push_targets[this.GetDashAreaDedupKey(state.action_nonce, idx)] <- true;
            }
            return commonKilled;
        }
        if (t == "charger")
        {
            // Heavy targets retain hit registration, FX, combo and charge rewards, but receive no attack control or displacement.
            state.target_hit_entindices[idx] <- true;
            state.tutorial_range_push_targets[this.GetDashAreaDedupKey(state.action_nonce, idx)] <- true;
            state.action_hit_count += 1;
            state.action_special_count += 1;
            this.MarkSlashQualifiedHit(player, state, target, t);
            this.GrantSkillChargesFromQualifiedHit(player, target, t, "attack_dash", state.action_nonce);
            this.PlayDashSkillImpactFX(player, target, t, state.action_nonce, "attack");
            this.RegisterPrimarySkillSparkCandidate(player, target, t, state.action_nonce, "attack", state.dash_previous_origin, state.dash_current_origin);
            this.Log("[XNP GR ATTACK] charger_control_skipped target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring() + " damage=0");
            return true;
        }
        if (t == "tank")
        {
            this.MarkSlashQualifiedHit(player, state, target, t);
            this.GrantSkillChargesFromQualifiedHit(player, target, t, "attack_dash", state.action_nonce);
            this.RegisterTankCandidate(player, target, state, "swept");
            this.RegisterPrimarySkillSparkCandidate(player, target, t, state.action_nonce, "attack", state.dash_previous_origin, state.dash_current_origin);
            state.tutorial_range_push_targets[this.GetDashAreaDedupKey(state.action_nonce, idx)] <- true;
            return false;
        }
        if (t == "witch")
        {
            state.target_hit_entindices[idx] <- true;
            state.action_hit_count += 1;
            state.action_special_count += 1;
            this.ApplyTutorialInfectedRangePush(target, state.dash_direction);
            this.ApplyDashAreaStun(player, target, t, state.action_nonce, "attack");
            this.HandleQualifiedSpecialHit(player, target, "attack_dash", state.action_nonce, 1.0);
            this.MarkSlashQualifiedHit(player, state, target, t);
            this.RegisterPrimarySkillSparkCandidate(player, target, t, state.action_nonce, "attack", state.dash_previous_origin, state.dash_current_origin);
            state.tutorial_range_push_targets[this.GetDashAreaDedupKey(state.action_nonce, idx)] <- true;
            this.Log("[XNP GR WITCH COMBO] skill_control_only target=" + idx.tostring() + " nonce=" + state.action_nonce.tostring() + " damage=0 kill=0");
            return true;
        }
        local before = this.GetHealthSafe(target);
        local aliveBefore = before > 0;
        this.RegisterDashDamageContext(player, target, state.action_nonce);
        local damaged = this.ApplyDamageToTarget(target, player, this.GetCurrentDashDamage(state));
        local after = this.GetHealthSafe(target);
        local aliveAfter = after > 0;
        state.target_hit_entindices[idx] <- true;
        if (damaged)
        {
            state.action_hit_count += 1;
            if (t != "common")
            {
                this.ApplyTutorialInfectedRangePush(target, state.dash_direction);
                this.ApplyDashAreaStun(player, target, t, state.action_nonce, "attack");
                this.RegisterPrimarySkillSparkCandidate(player, target, t, state.action_nonce, "attack", state.dash_previous_origin, state.dash_current_origin);
                state.tutorial_range_push_targets[this.GetDashAreaDedupKey(state.action_nonce, idx)] <- true;
            }
            if (this.IsSpecialHealTargetType(t) && (after < before || (aliveBefore && !aliveAfter)))
            {
                state.action_special_count += 1;
                this.HandleQualifiedSpecialHit(player, target, "attack_dash", state.action_nonce, this.GetCurrentDashDamage(state));
                this.MarkSlashQualifiedHit(player, state, target, t);
            }
        }
        return damaged;
    },

    function GetAllDamageTargetsNear(center, radius)
    {
        local list = [];
        foreach (className in ["infected", "player", "witch"])
        {
            local entity = null;
            while ((entity = Entities.FindByClassnameWithin(entity, className, center, radius)) != null)
            {
                if (this.IsAllowedDamageTarget(entity))
                {
                    list.append(entity);
                }
            }
        }
        return list;
    },

    function CleanupBoomerBlastTempEntities(state)
    {
        if (state == null || !("boomer_blast_temp_entity_names" in state)) { return; }
        foreach (name, unused in state.boomer_blast_temp_entity_names)
        {
            try { DoEntFire(name, "Kill", "", 0.0, null, null); } catch (error) {}
        }
        state.boomer_blast_temp_entity_names = {};
    },

    function GetBoomerBlastControlImpulse(targetType, direction)
    {
        local horizontal = 0.0;
        local vertical = 0.0;
        if (targetType == "charger")
        {
            horizontal = this.Settings.boomer_blast_charger_horizontal;
            vertical = this.Settings.boomer_blast_charger_vertical;
        }
        else if (targetType == "witch")
        {
            horizontal = this.Settings.boomer_blast_witch_horizontal;
            vertical = this.Settings.boomer_blast_witch_vertical;
        }
        else if (targetType == "tank")
        {
            horizontal = this.Settings.boomer_blast_tank_horizontal;
            vertical = this.Settings.boomer_blast_tank_vertical;
        }
        else
        {
            horizontal = this.Settings.boomer_blast_small_special_horizontal;
            vertical = this.Settings.boomer_blast_small_special_vertical;
        }
        return Vector(direction.x * horizontal, direction.y * horizontal, vertical);
    },

    function GetBoomerBlastContactCenter(state, primaryTarget)
    {
        local targetCenter = this.GetTargetCenter(primaryTarget);
        if (targetCenter == null) { targetCenter = this.GetOriginSafe(primaryTarget); }
        if (targetCenter == null) { return null; }
        if (state == null || state.dash_previous_origin == null || state.dash_current_origin == null) { return targetCenter; }
        local segment = state.dash_current_origin - state.dash_previous_origin;
        local segmentLengthSq = this.DotProduct(segment, segment);
        if (segmentLengthSq <= 0.01) { return targetCenter; }
        local targetOffset = targetCenter - state.dash_previous_origin;
        local fraction = this.DotProduct(targetOffset, segment) / segmentLengthSq;
        if (fraction < 0.0) { fraction = 0.0; }
        if (fraction > 1.0) { fraction = 1.0; }
        return Vector(
            state.dash_previous_origin.x + (segment.x * fraction),
            state.dash_previous_origin.y + (segment.y * fraction),
            state.dash_previous_origin.z + (segment.z * fraction)
        );
    },

    function GetBoomerBlastTargetsNear(player, center, radius)
    {
        local targets = [];
        local seen = {};
        foreach (className in ["infected", "player", "witch"])
        {
            local entity = null;
            while ((entity = Entities.FindByClassnameWithin(entity, className, center, radius)) != null)
            {
                local index = this.GetEntityIndexSafe(entity);
                if (index < 0 || index in seen) { continue; }
                if (this.GetDashAreaTargetType(entity) == "invalid" && !this.IsValidTeammateTarget(player, entity)) { continue; }
                seen[index] <- true;
                targets.append(entity);
            }
        }
        return targets;
    },

    function SpawnBoomerBlastParticle(player, state, center, nonce)
    {
        if (center == null || state == null) { return false; }
        this.BoomerBlastEntitySerial += 1;
        local name = "xnp_gr_boomer_blast_particle_" + this.GetEntityIndexSafe(player).tostring() + "_" + nonce.tostring() + "_" + this.BoomerBlastEntitySerial.tostring();
        local particle = null;
        try
        {
            particle = SpawnEntityFromTable("info_particle_system",
            {
                targetname = name,
                origin = center,
                effect_name = this.Settings.boomer_blast_particle,
                start_active = 0,
            });
        }
        catch (error)
        {
            this.Log("[XNP GR BOOMER BLAST] particle_entity_create_failed nonce=" + nonce.tostring() + " error=" + error.tostring());
            return false;
        }
        if (!this.IsUsableEntity(particle))
        {
            this.Log("[XNP GR BOOMER BLAST] particle_entity_create_failed nonce=" + nonce.tostring() + " error=invalid_entity");
            return false;
        }
        state.boomer_blast_temp_entity_names[name] <- true;
        try
        {
            DoEntFire(name, "Start", "", 0.0, player, player);
            this.Log("[XNP GR BOOMER BLAST] particle_entity_created=true particle_start_sent=true nonce=" + nonce.tostring() + " route=info_particle_system effect=" + this.Settings.boomer_blast_particle + " center=" + this.VectorToLog(center));
        }
        catch (error2)
        {
            this.Log("[XNP GR BOOMER BLAST] particle_start_failed nonce=" + nonce.tostring() + " error=" + error2.tostring());
            try { DoEntFire(name, "Kill", "", 0.0, null, null); } catch (error3) {}
            return false;
        }
        try
        {
            DoEntFire(name, "Stop", "", 0.45, null, null);
            DoEntFire(name, "Kill", "", 0.60, null, null);
        }
        catch (error4)
        {
            this.Log("[XNP GR BOOMER BLAST] particle_keyvalue_failed nonce=" + nonce.tostring() + " error=" + error4.tostring());
        }
        return true;
    },

    function PlayBoomerBlastFeedback(player, state, center, primaryTarget, nonce)
    {
        if (center == null || state == null) { return false; }
        local particleStarted = this.SpawnBoomerBlastParticle(player, state, center, nonce);
        this.BoomerBlastEntitySerial += 1;
        local name = "xnp_gr_boomer_blast_sound_" + this.GetEntityIndexSafe(player).tostring() + "_" + nonce.tostring() + "_" + this.BoomerBlastEntitySerial.tostring();
        local anchor = null;
        try { anchor = SpawnEntityFromTable("info_target", { targetname = name, origin = center }); } catch (error2) { anchor = null; }
        if (this.IsUsableEntity(anchor))
        {
            state.boomer_blast_temp_entity_names[name] <- true;
            try { EmitSoundOn(this.Settings.boomer_blast_sound, anchor); this.Log("[XNP GR BOOMER BLAST] sound_emit_requested nonce=" + nonce.tostring() + " sound_emit_request_succeeded=true"); } catch (error3) { this.Log("[XNP GR BOOMER BLAST] sound_emit_failed nonce=" + nonce.tostring() + " error=" + error3.tostring()); }
            try { DoEntFire(name, "Kill", "", 0.25, null, null); this.Log("[XNP GR BOOMER BLAST] sound_anchor_kill_scheduled nonce=" + nonce.tostring()); } catch (error4) {}
        }
        else if (this.IsUsableEntity(primaryTarget))
        {
            try { EmitSoundOn(this.Settings.boomer_blast_sound, primaryTarget); } catch (error5) { this.Log("[XNP GR BOOMER BLAST] sound_fallback_failed nonce=" + nonce.tostring() + " error=" + error5.tostring()); }
        }
        this.Log("[XNP GR BOOMER BLAST] feedback nonce=" + nonce.tostring() + " particle_route=info_particle_system unsupported_global_particle_api_used=false particle_started=" + particleStarted.tostring() + " sound=" + this.Settings.boomer_blast_sound + " center=" + this.VectorToLog(center));
        return true;
    },

    function ApplyBoomerBlastControl(player, state, center, nonce)
    {
        local affected = 0;
        local attackerIndex = this.GetEntityIndexSafe(player);
        foreach (target in this.GetBoomerBlastTargetsNear(player, center, this.Settings.boomer_blast_control_radius))
        {
            local targetIndex = this.GetEntityIndexSafe(target);
            if (targetIndex < 0 || targetIndex == attackerIndex) { continue; }
            local key = nonce.tostring() + ":" + targetIndex.tostring();
            if (key in state.boomer_blast_affected_targets) { continue; }
            local targetCenter = this.GetTargetCenter(target);
            if (targetCenter == null) { continue; }
            if (this.GRTraceBlockedByStaticWorld(center + Vector(0.0, 0.0, 24.0), targetCenter, player, target)) { continue; }
            local direction = this.NormalizeVector(Vector(targetCenter.x - center.x, targetCenter.y - center.y, 0.0));
            if (direction == null) { direction = this.NormalizeVector(this.GetViewForward(player)); }
            if (direction == null) { direction = Vector(1.0, 0.0, 0.0); }
            if (this.IsValidTeammateTarget(player, target))
            {
                if (this.ApplyVelocity(target, Vector(direction.x * this.Settings.boomer_blast_teammate_horizontal, direction.y * this.Settings.boomer_blast_teammate_horizontal, this.Settings.boomer_blast_teammate_vertical)))
                {
                    state.boomer_blast_affected_targets[key] <- true;
                    affected += 1;
                }
                continue;
            }
            local targetType = this.GetDashAreaTargetType(target);
            if (targetType == "common" || targetType == "invalid") { continue; }
            if (this.IsHeavyDashControlTarget(targetType) && state.dash_mode == "attack")
            {
                this.Log("[XNP GR BOOMER BLAST] charger_tank_control_skipped_attack_source nonce=" + nonce.tostring() + " target=" + targetIndex.tostring());
                continue;
            }
            local pushed = this.ApplyVelocity(target, this.GetBoomerBlastControlImpulse(targetType, direction));
            local controlled = this.ApplyDashAreaStun(player, target, targetType, nonce, "boomer_blast");
            if (pushed || controlled)
            {
                state.boomer_blast_affected_targets[key] <- true;
                affected += 1;
            }
        }
        return affected;
    },

    function TryTriggerBoomerBlastFromAttackContact(player, state, primaryTarget, targetType)
    {
        if (!this.Settings.boomer_blast_enabled || state == null || !this.IsEligibleSurvivor(player)) { return false; }
        if (state.dash_mode != "attack" || state.action_nonce <= 0 || state.boomer_blast_triggered_nonce == state.action_nonce) { return false; }
        if (!this.IsUsableEntity(primaryTarget) || targetType == "invalid") { return false; }
        local center = this.GetBoomerBlastContactCenter(state, primaryTarget);
        if (center == null) { return false; }
        state.boomer_blast_triggered_nonce = state.action_nonce;
        state.boomer_blast_pending_nonce = 0;
        state.boomer_blast_center = center;
        state.boomer_blast_primary_target = this.GetEntityIndexSafe(primaryTarget);
        state.boomer_blast_affected_targets = {};
        this.PlayBoomerBlastFeedback(player, state, center, primaryTarget, state.action_nonce);
        this.Log("[XNP GR FX] boomer_contact_sound nonce=" + state.action_nonce.tostring() + " sound=" + this.Settings.boomer_blast_sound);
        local affected = this.ApplyBoomerBlastControl(player, state, center, state.action_nonce);
        this.Log("[XNP GR BOOMER BLAST] triggered nonce=" + state.action_nonce.tostring() + " primary=" + state.boomer_blast_primary_target.tostring() + " type=" + targetType + " affected=" + affected.tostring());
        return true;
    },

    function LogTongueEscapeRejectOnce(player, state, reason)
    {
        if (state == null) { return; }
        if (reason in state.tongue_escape_reject_reasons) { return; }
        state.tongue_escape_reject_reasons[reason] <- true;
        this.Log("[XNP ATS ESCAPE] escape_rejected reason=" + reason);
    },

    function ClearTongueEscapeState(player, state, reason)
    {
        if (state == null) { return; }
        if (state.tongue_escape_armed && reason != "")
        {
            this.Log("[XNP ATS ESCAPE] tongue_control_cleared victim=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
        }
        state.tongue_escape_armed = false;
        state.tongue_escape_token = 0;
        state.tongue_escape_victim_userid = 0;
        state.tongue_escape_smoker_userid = 0;
        state.tongue_escape_smoker_entindex = -1;
        state.tongue_escape_grabbed_at = 0.0;
        state.tongue_escape_consumed = false;
        state.tongue_escape_waiting_for_fresh_press = false;
        state.tongue_escape_duplicate_logged = false;
        state.tongue_escape_reject_reasons = {};
    },

    function ClearTongueEscapeForSmoker(smoker, reason)
    {
        local smokerIndex = this.GetEntityIndexSafe(smoker);
        if (smokerIndex < 0) { return; }
        local player = null;
        while ((player = Entities.FindByClassname(player, "player")) != null)
        {
            local state = this.GetPlayerState(player);
            if (state == null || !state.tongue_escape_armed) { continue; }
            if (state.tongue_escape_smoker_entindex == smokerIndex)
            {
                this.ClearTongueEscapeState(player, state, reason);
            }
        }
    },

    function ArmTongueEscapeControl(victim, state, smoker, smokerUserID, victimUserID, now)
    {
        if (state == null || !this.IsSmokerPlayer(smoker) || !this.IsEligibleSurvivor(victim)) { return false; }
        this.ActionSerial += 1;
        state.tongue_escape_armed = true;
        state.tongue_escape_token = this.ActionSerial;
        state.tongue_escape_victim_userid = victimUserID;
        state.tongue_escape_smoker_userid = smokerUserID;
        state.tongue_escape_smoker_entindex = this.GetEntityIndexSafe(smoker);
        state.tongue_escape_grabbed_at = now;
        state.tongue_escape_consumed = false;
        state.tongue_escape_waiting_for_fresh_press = false;
        state.tongue_escape_duplicate_logged = false;
        state.tongue_escape_reject_reasons = {};
        this.Log("[XNP ATS ESCAPE] tongue_control_armed victim=" + this.GetEntityIndexSafe(victim).tostring() + " smoker=" + state.tongue_escape_smoker_entindex.tostring() + " token=" + state.tongue_escape_token.tostring());
        return true;
    },

    function ConsumeTongueEscapeToken(player, state)
    {
        if (state == null || !state.tongue_escape_armed) { return false; }
        if (state.tongue_escape_consumed)
        {
            if (!state.tongue_escape_duplicate_logged)
            {
                state.tongue_escape_duplicate_logged = true;
                this.Log("[XNP ATS ESCAPE] duplicate_input_ignored victim=" + this.GetEntityIndexSafe(player).tostring() + " token=" + state.tongue_escape_token.tostring());
            }
            return false;
        }
        state.tongue_escape_consumed = true;
        state.tongue_escape_armed = false;
        state.tongue_escape_waiting_for_fresh_press = false;
        return true;
    },

    function GetTongueEscapeSmoker(state)
    {
        if (state == null || state.tongue_escape_smoker_entindex < 0) { return null; }
        return this.GetEntityFromIndex(state.tongue_escape_smoker_entindex);
    },

    function StartExistingTongueBreakoutEffects(player, state, now)
    {
        if (state == null) { return false; }
        if (this.Settings.tongue_manual_escape_aftershock_enabled) { this.StartSmokerBreakoutAftershock(player, state, now); }
        if (this.Settings.tongue_manual_escape_regrab_protection_enabled)
        {
            state.smoker_breakout_protection_until = now + this.Settings.smoker_breakout_protection_seconds;
            state.smoker_breakout_protection_logged_end = false;
        }
        return true;
    },

    function TryManualTongueEscapeFromSkillInput(player, state, now)
    {
        if (!this.Settings.tongue_manual_escape_enabled || state == null || !state.tongue_escape_armed) { return false; }
        if (state.tongue_escape_consumed)
        {
            this.ConsumeTongueEscapeToken(player, state);
            return true;
        }
        if (!this.IsEligibleSurvivor(player))
        {
            this.ClearTongueEscapeState(player, state, "invalid_victim");
            return true;
        }
        if (this.Settings.tongue_manual_escape_requires_melee && !this.IsMeleeWeapon(this.GetActiveWeapon(player)))
        {
            this.LogTongueEscapeRejectOnce(player, state, "no_melee");
            return true;
        }
        local smoker = this.GetTongueEscapeSmoker(state);
        if (!this.IsSmokerPlayer(smoker) || this.IsPlayerDead(smoker))
        {
            this.LogTongueEscapeRejectOnce(player, state, "invalid_smoker");
            this.ClearTongueEscapeState(player, state, "invalid_smoker");
            return true;
        }
        if (!this.CanPayDashHealthCost(player, "tongue_escape"))
        {
            this.LogTongueEscapeRejectOnce(player, state, "health_floor");
            return true;
        }
        local healthCostSnapshot = this.ApplyImmediateSkillHealthCost(player, "tongue_escape");
        if (healthCostSnapshot == null)
        {
            this.LogTongueEscapeRejectOnce(player, state, "health_floor");
            return true;
        }
        local tongueChargeConsumed = false;
        if (this.Settings.tongue_manual_escape_requires_charge)
        {
            if (!this.ConsumeManualTongueEscapeCharge(player, state))
            {
                this.RollbackImmediateSkillHealthCost(player, "tongue_escape", healthCostSnapshot, "charge_unavailable");
                return true;
            }
            tongueChargeConsumed = true;
        }
        local token = state.tongue_escape_token;
        this.Log("[XNP ATS ESCAPE] manual_skill_press victim=" + this.GetEntityIndexSafe(player).tostring() + " smoker=" + this.GetEntityIndexSafe(smoker).tostring() + " token=" + token.tostring());
        local killed = this.KillSmokerForBreakout(smoker, player);
        if (!killed)
        {
            this.RollbackImmediateSkillHealthCost(player, "tongue_escape", healthCostSnapshot, "smoker_kill_failed");
            if (tongueChargeConsumed) { this.RefundManualTongueEscapeCharge(player, state, "smoker_kill_failed"); }
            this.LogTongueEscapeRejectOnce(player, state, "invalid_smoker");
            return true;
        }
        if (!this.ConsumeTongueEscapeToken(player, state)) { return true; }
        this.Log("[XNP ATS ESCAPE] controlling_smoker_killed victim=" + this.GetEntityIndexSafe(player).tostring() + " smoker=" + this.GetEntityIndexSafe(smoker).tostring() + " token=" + token.tostring());
        this.RegisterSmokerBreakoutPending(state.tongue_escape_smoker_userid, state.tongue_escape_victim_userid, smoker, player, now);
        this.StartExistingTongueBreakoutEffects(player, state, now);
        state.suppress_skill_until_release_after_tongue_escape = true;
        this.Log("[XNP ATS ESCAPE] manual_escape_completed victim=" + this.GetEntityIndexSafe(player).tostring() + " token=" + token.tostring());
        this.ClearTongueEscapeState(player, state, "");
        return true;
    },

    function TryRecentPressManualTongueEscape(player, state, now)
    {
        if (state == null || !state.tongue_escape_armed) { return false; }
        local age = now - state.skill_key_press_time;
        if (state.skill_key_press_time <= 0.0 || age < 0.0 || age > this.Settings.tongue_manual_escape_recent_press_buffer)
        {
            if (!state.tongue_escape_waiting_for_fresh_press)
            {
                state.tongue_escape_waiting_for_fresh_press = true;
                this.Log("[XNP ATS ESCAPE] waiting_for_fresh_press victim=" + this.GetEntityIndexSafe(player).tostring() + " token=" + state.tongue_escape_token.tostring());
            }
            return false;
        }
        this.Log("[XNP ATS ESCAPE] recent_press_buffer_accepted victim=" + this.GetEntityIndexSafe(player).tostring() + " age=" + age.tostring());
        return this.TryManualTongueEscapeFromSkillInput(player, state, now);
    },

    function RegisterSmokerBreakoutPending(smokerUserID, victimUserID, smoker, victim, now)
    {
        local key = this.MakeSmokerBreakoutKey(smokerUserID, victimUserID);
        if (key in this.SmokerBreakoutPending) { delete this.SmokerBreakoutPending[key]; }
        this.SmokerBreakoutPending[key] <- {
            smoker_userid = smokerUserID,
            victim_userid = victimUserID,
            victim_ent = this.GetEntityIndexSafe(victim),
            smoker_ent = this.GetEntityIndexSafe(smoker),
            handled_at = now,
            pending_release_until = now + this.Settings.smoker_breakout_release_verify_seconds,
            aftershock_started = true,
            confirmed = false,
        };
        return true;
    },

    function MakeSmokerBreakoutKey(smokerUserID, victimUserID)
    {
        return smokerUserID.tostring() + ":" + victimUserID.tostring();
    },

    function IsSmokerBreakoutProtectionActive(player, state, now)
    {
        if (!this.Settings.smoker_breakout_enabled || state == null) { return false; }
        if (!this.IsEligibleSurvivor(player)) { return false; }
        if (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN || state.state_name == this.STATE_AIR_DASH) { return true; }
        if (this.Settings.ground_dash_smoker_breakout_enabled && state.state_name == this.STATE_GROUND_HOLD) { return true; }
        return state.smoker_breakout_protection_until > now;
    },

    function KillSmokerForBreakout(smoker, victim)
    {
        if (!this.Settings.smoker_breakout_kill_smoker) { return false; }
        if (!this.IsSmokerPlayer(smoker) || !this.IsEligibleSurvivor(victim)) { return false; }
        this.MarkInternalDamage(victim, smoker);
        local killed = false;
        try { smoker.TakeDamage(99999.0, 4, victim); killed = true; } catch (error) {}
        if (!killed)
        {
            try { smoker.TakeDamageEx(victim, victim, null, Vector(0, 0, 0), this.GetOriginSafe(smoker), 99999.0, 4); killed = true; } catch (error2) {}
        }
        return killed;
    },

    function StartSmokerBreakoutAftershock(player, state, now)
    {
        if (state == null || !this.IsEligibleSurvivor(player)) { return false; }
        this.ActionSerial += 1;
        state.smoker_breakout_aftershock_nonce = this.ActionSerial;
        state.smoker_breakout_aftershock_active = true;
        state.smoker_breakout_aftershock_until = now + this.Settings.smoker_breakout_aftershock_duration;
        state.smoker_breakout_aftershock_next_at = now;
        state.smoker_breakout_aftershock_targets = {};
        this.ProcessSmokerBreakoutAftershock(player, state, now, true);
        return true;
    },

    function GetSmokerBreakoutPushForType(targetType)
    {
        if (targetType == "common") { return Vector(this.Settings.smoker_breakout_common_horizontal, 0.0, this.Settings.smoker_breakout_common_vertical); }
        if (targetType == "witch") { return Vector(this.Settings.smoker_breakout_witch_horizontal, 0.0, this.Settings.smoker_breakout_witch_vertical); }
        if (targetType == "tank") { return Vector(this.Settings.normal_dash_tank_knockback_horizontal, 0.0, this.Settings.normal_dash_tank_knockback_vertical); }
        return Vector(this.Settings.smoker_breakout_special_horizontal, 0.0, this.Settings.smoker_breakout_special_vertical);
    },

    function ApplySmokerBreakoutTargetPush(player, state, target, targetType, now)
    {
        if (!this.IsUsableEntity(target) || target == player) { return false; }
        if (targetType == "tank" && !this.Settings.smoker_breakout_include_tank) { return false; }
        local targetIndex = this.GetEntityIndexSafe(target);
        if (targetIndex < 0) { return false; }
        local key = targetIndex.tostring();
        if (key in state.smoker_breakout_aftershock_targets && now < state.smoker_breakout_aftershock_targets[key]) { return false; }
        if (key in state.smoker_breakout_aftershock_targets) { delete state.smoker_breakout_aftershock_targets[key]; }
        local playerOrigin = this.GetOriginSafe(player);
        local targetCenter = this.GetTargetCenter(target);
        if (playerOrigin == null || targetCenter == null) { return false; }
        if (this.GRTraceBlockedByStaticWorld(playerOrigin + Vector(0.0, 0.0, 32.0), targetCenter, player, target)) { return false; }
        local direction = this.NormalizeVector(Vector(targetCenter.x - playerOrigin.x, targetCenter.y - playerOrigin.y, 0.0));
        if (direction == null)
        {
            local forward = this.GetViewForward(player);
            if (forward != null) { direction = this.NormalizeVector(Vector(forward.x, forward.y, 0.0)); }
        }
        if (direction == null) { direction = Vector(1.0, 0.0, 0.0); }
        local push = this.GetSmokerBreakoutPushForType(targetType);
        local applied = false;
        if (targetType == "tank")
        {
            this.StartAreaStunController(player, target, targetType, state.smoker_breakout_aftershock_nonce, "normal", false);
            applied = this.ApplyTankAreaKnockback(player, target, state, state.smoker_breakout_aftershock_nonce, "normal");
        }
        else
        {
            applied = this.ApplyVelocity(target, Vector(direction.x * push.x, direction.y * push.x, push.z));
            this.TryAreaStagger(player, target, targetType);
        }
        state.smoker_breakout_aftershock_targets[key] <- now + this.Settings.smoker_breakout_target_repeat_cooldown;
        this.Log("[XNP GR BREAKOUT] aftershock_target target=" + targetIndex.tostring() + " type=" + targetType + " applied=" + applied.tostring());
        return true;
    },

    function ProcessSmokerBreakoutAftershock(player, state, now, immediate)
    {
        if (state == null || !state.smoker_breakout_aftershock_active) { return; }
        if (!this.IsEligibleSurvivor(player))
        {
            state.smoker_breakout_aftershock_active = false;
            return;
        }
        if (!immediate && now < state.smoker_breakout_aftershock_next_at) { return; }
        if (now > state.smoker_breakout_aftershock_until)
        {
            state.smoker_breakout_aftershock_active = false;
            return;
        }
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return; }
        local targets = this.GetAllDamageTargetsNear(origin, this.Settings.smoker_breakout_push_radius);
        foreach (target in targets)
        {
            local targetType = this.GetDashAreaTargetType(target);
            if (targetType == "invalid") { continue; }
            this.ApplySmokerBreakoutTargetPush(player, state, target, targetType, now);
        }
        state.smoker_breakout_aftershock_next_at = now + this.Settings.smoker_breakout_aftershock_interval;
    },

    function MaintainSmokerBreakoutState(player, state, now)
    {
        if (state == null) { return; }
        this.ProcessSmokerBreakoutAftershock(player, state, now, false);
        if (state.smoker_breakout_protection_until > 0.0 && now >= state.smoker_breakout_protection_until && !state.smoker_breakout_protection_logged_end)
        {
            state.smoker_breakout_protection_logged_end = true;
            this.Log("[XNP GR BREAKOUT] protection_ended ent=" + this.GetEntityIndexSafe(player).tostring());
        }
        local expired = [];
        foreach (key, untilTime in state.smoker_breakout_grab_dedupe)
        {
            if (now >= untilTime) { expired.append(key); }
        }
        foreach (key in expired)
        {
            if (key in state.smoker_breakout_grab_dedupe) { delete state.smoker_breakout_grab_dedupe[key]; }
        }
    },

    function MaintainSmokerBreakoutPending(now)
    {
        local expired = [];
        foreach (key, pending in this.SmokerBreakoutPending)
        {
            if (pending == null || pending.confirmed)
            {
                expired.append(key);
                continue;
            }
            if (now >= pending.pending_release_until)
            {
                this.Log("[XNP GR BREAKOUT] SMOKER_RELEASE_UNVERIFIED victim=" + pending.victim_ent.tostring() + " smoker_userid=" + pending.smoker_userid.tostring());
                pending.confirmed = true;
                expired.append(key);
            }
        }
        foreach (key in expired)
        {
            if (key in this.SmokerBreakoutPending) { delete this.SmokerBreakoutPending[key]; }
        }
    },

    function HandleSmokerBreakoutGrab(params, eventName)
    {
        local smokerUserID = this.GetUserIDParam(params, "userid");
        local victimUserID = this.GetUserIDParam(params, "victim");
        local smoker = this.GetPlayerFromEventUserID(smokerUserID);
        local victim = this.GetPlayerFromEventUserID(victimUserID);
        local now = this.GetCurrentTime();
        if (!this.IsSmokerPlayer(smoker) || !this.IsEligibleSurvivor(victim) || smoker == victim) { return false; }
        local state = this.GetPlayerState(victim);
        if (state == null) { return false; }
        local key = this.MakeSmokerBreakoutKey(smokerUserID, victimUserID);
        if (state != null && key in state.smoker_breakout_grab_dedupe && now < state.smoker_breakout_grab_dedupe[key]) { return false; }
        if (state != null && key in state.smoker_breakout_grab_dedupe) { delete state.smoker_breakout_grab_dedupe[key]; }
        local alreadyArmedSameGrab = state.tongue_escape_armed && state.tongue_escape_smoker_userid == smokerUserID;
        if (!alreadyArmedSameGrab)
        {
            this.ArmTongueEscapeControl(victim, state, smoker, smokerUserID, victimUserID, now);
        }
        if (!this.IsSmokerBreakoutProtectionActive(victim, state, now))
        {
            this.TryRecentPressManualTongueEscape(victim, state, now);
            return false;
        }
        if (!this.ConsumeTongueEscapeToken(victim, state)) { return false; }
        state.smoker_breakout_grab_dedupe[key] <- now + this.Settings.smoker_breakout_release_verify_seconds;
        local groundBreakout = this.Settings.ground_dash_smoker_breakout_enabled && (state.state_name == this.STATE_GROUND_HOLD || (state.state_name == this.STATE_AIR_DASH && state.dash_started_from_ground));
        if (groundBreakout) { this.Log("[XNP GR BREAKOUT] ground_smoker_grab_detected victim=" + this.GetEntityIndexSafe(victim).tostring() + " smoker=" + this.GetEntityIndexSafe(smoker).tostring() + " state=" + state.state_name); }
        else { this.Log("[XNP GR BREAKOUT] smoker_grab_detected victim=" + this.GetEntityIndexSafe(victim).tostring() + " smoker=" + this.GetEntityIndexSafe(smoker).tostring() + " state=" + state.state_name); }
        local killed = this.KillSmokerForBreakout(smoker, victim);
        if (killed && groundBreakout) { this.Log("[XNP GR BREAKOUT] ground_smoker_killed victim=" + this.GetEntityIndexSafe(victim).tostring() + " smoker=" + this.GetEntityIndexSafe(smoker).tostring()); }
        else if (killed) { this.Log("[XNP GR BREAKOUT] smoker_killed victim=" + this.GetEntityIndexSafe(victim).tostring() + " smoker=" + this.GetEntityIndexSafe(smoker).tostring()); }
        if (state != null)
        {
            this.RegisterSmokerBreakoutPending(smokerUserID, victimUserID, smoker, victim, now);
            this.StartSmokerBreakoutAftershock(victim, state, now);
            state.smoker_breakout_protection_until = now + this.Settings.smoker_breakout_protection_seconds;
            state.smoker_breakout_protection_logged_end = false;
            this.ClearTongueEscapeState(victim, state, "");
        }
        return killed;
    },

    function ConfirmSmokerBreakoutRelease(params, method)
    {
        local smokerUserID = this.GetUserIDParam(params, "userid");
        local victimUserID = this.GetUserIDParam(params, "victim");
        if (victimUserID <= 0) { return false; }
        local victim = this.GetPlayerFromEventUserID(victimUserID);
        local state = this.GetPlayerState(victim);
        local key = this.MakeSmokerBreakoutKey(smokerUserID, victimUserID);
        if (!(key in this.SmokerBreakoutPending))
        {
            if (state != null) { this.ClearTongueEscapeState(victim, state, "tongue_release"); }
            return false;
        }
        local pending = this.SmokerBreakoutPending[key];
        if (pending == null || pending.confirmed) { return false; }
        pending.confirmed = true;
        this.Log("[XNP GR BREAKOUT] tongue_released victim=" + pending.victim_ent.tostring() + " smoker=" + pending.smoker_ent.tostring() + " method=" + method);
        delete this.SmokerBreakoutPending[key];
        if (state != null) { this.ClearTongueEscapeState(victim, state, "tongue_release"); }
        return true;
    },

    function GetComboMultiplier(stage)
    {
        if (stage <= 0) { return this.Settings.combo_multiplier_1; }
        if (stage == 1) { return this.Settings.combo_multiplier_2; }
        return this.Settings.combo_multiplier_3;
    },

    function ResetComboState(player, state, reason)
    {
        if (state == null) { return; }
        if (state.combo_stage == 0 && state.combo_last_success_time == 0.0) { return; }
        state.combo_stage = 0;
        state.combo_last_success_time = 0.0;
        state.combo_resume_at = 0.0;
        state.combo_expires_at = 0.0;
        state.current_dash_multiplier = this.Settings.combo_multiplier_1;
        state.current_dash_combo_stage = 0;
        state.combo_dash_nonce = 0;
        this.Log("combo_reset ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
    },

    function PrepareDashCombo(player, state, triggerSource)
    {
        state.current_dash_multiplier = this.Settings.combo_multiplier_1;
        state.current_dash_combo_stage = 0;
        state.combo_dash_nonce = state.action_nonce;
        if (!this.Settings.combo_enabled || triggerSource != "attack") { return; }
        local now = this.GetCurrentTime();
        if (state.combo_expires_at > 0.0 && now > state.combo_expires_at)
        {
            this.ResetComboState(player, state, "timeout");
        }
        state.current_dash_combo_stage = state.combo_stage;
        state.current_dash_multiplier = this.GetComboMultiplier(state.combo_stage);
        this.Log("combo_dash_started ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring() + " stage=" + state.combo_stage.tostring() + " multiplier=" + state.current_dash_multiplier.tostring());
    },

    function FinishDashCombo(player, state, reason)
    {
        if (state == null || !this.Settings.combo_enabled) { return; }
        if (state.dash_trigger_source != "attack") { return; }
        if (state.action_special_count <= 0)
        {
            this.Log("combo_not_advanced reason=miss nonce=" + state.action_nonce.tostring());
            return;
        }
        local previousStage = state.combo_stage;
        if (state.combo_stage < 2) { state.combo_stage += 1; }
        local now = this.GetCurrentTime();
        state.combo_last_success_time = now;
        state.combo_resume_at = now;
        state.combo_expires_at = state.combo_resume_at + this.Settings.combo_timeout;
        this.Log("combo_advanced nonce=" + state.action_nonce.tostring() + " from_stage=" + previousStage.tostring() + " to_stage=" + state.combo_stage.tostring() + " reason=" + reason);
    },

    function GetCurrentDashDamage(state)
    {
        if (state == null) { return this.Settings.dash_damage; }
        return this.Settings.dash_damage * state.current_dash_multiplier;
    },

    function ProcessDashSweep(player, state)
    {
        if (state.dash_previous_origin == null || state.dash_current_origin == null) { return 0; }
        if (this.IsRightDashPushMode(state)) { return this.ProcessRightDashLineSweep(player, state); }
        if (!this.IsDashAttackMode(state)) { return 0; }
        local mid = state.dash_current_origin;
        local searchRadius = this.Settings.dash_sweep_radius + this.VectorLength(state.dash_current_origin - state.dash_previous_origin) + 80.0;
        local targets = this.GetAllDamageTargetsNear(mid, searchRadius);
        local hitCount = 0;
        foreach (target in targets)
        {
            local idx = this.GetEntityIndexSafe(target);
            if (idx in state.target_hit_entindices) { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null) { continue; }
            local dist = this.DistancePointToSegment(center, state.dash_previous_origin, state.dash_current_origin);
            if (dist > this.Settings.dash_sweep_radius) { continue; }
            local t = this.GetTargetType(target);
            if (this.ProcessAttackDashHit(player, state, target, t, idx))
            {
                hitCount += 1;
                this.Log("dash_sweep_hit target=" + idx.tostring() + " type=" + t + " nonce=" + state.action_nonce.tostring());
                if (state.dash_finish_requested) { return hitCount; }
            }
        }
        return hitCount;
    },

    function ApplyGRDashFrontAOE(player, state, forward)
    {
        if (!this.IsDashAttackMode(state)) { return 0; }
        local eye = this.GetEyePosition(player);
        local hitCount = 0;
        if (eye != null && forward != null)
        {
            local targets = this.GetAllDamageTargetsNear(eye, this.Settings.dash_front_range + 80.0);
            foreach (target in targets)
            {
                local idx = this.GetEntityIndexSafe(target);
                if (idx in state.target_hit_entindices) { continue; }
                local center = this.GetTargetCenter(target);
                if (center == null) { continue; }
                local delta = center - eye;
                local dist = this.VectorLength(delta);
                if (dist > this.Settings.dash_front_range) { continue; }
                local dir = this.NormalizeVector(delta);
                if (dir == null) { continue; }
                local dot = this.DotProduct(forward, dir);
                if (dot < -1.0) { dot = -1.0; }
                if (dot > 1.0) { dot = 1.0; }
                local angle = acos(dot) * 57.2957795;
                if (angle > this.Settings.dash_front_half_angle) { continue; }
                if (!this.GRTraceVisible(eye, center, player)) { continue; }
                local t = this.GetTargetType(target);
                if (t == "tank")
                {
                    this.RegisterTankCandidate(player, target, state, "front");
                    continue;
                }
                if (this.ProcessAttackDashHit(player, state, target, t, idx))
                {
                    hitCount += 1;
                    this.Log("dash_front_hit target=" + idx.tostring() + " type=" + t + " nonce=" + state.action_nonce.tostring());
                    if (state.dash_finish_requested) { return hitCount; }
                }
            }
        }
        this.Log("dash_front_complete hit_count=" + hitCount.tostring());
        return hitCount;
    },

    function EnsureTraceReady(player)
    {
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return false; }
        return this.GRTraceVisible(origin, origin + Vector(1, 0, 0), player);
    },

    function GetAirShoveForceProfile(targetType)
    {
        local force = this.Settings.XNP_GR_AIR_SHOVE_SPECIAL_FORCE;
        local vertical = this.Settings.XNP_GR_AIR_SHOVE_SPECIAL_VERTICAL;
        if (targetType == "common")
        {
            force = this.Settings.XNP_GR_AIR_SHOVE_COMMON_FORCE;
            vertical = this.Settings.XNP_GR_AIR_SHOVE_COMMON_VERTICAL;
        }
        else if (targetType == "charger")
        {
            force = this.Settings.XNP_GR_AIR_SHOVE_CHARGER_FORCE;
            vertical = this.Settings.XNP_GR_AIR_SHOVE_CHARGER_VERTICAL;
        }
        else if (targetType == "witch")
        {
            force = this.Settings.XNP_GR_AIR_SHOVE_WITCH_FORCE;
            vertical = this.Settings.XNP_GR_AIR_SHOVE_WITCH_VERTICAL;
        }
        else if (targetType == "tank")
        {
            force = this.Settings.XNP_GR_AIR_SHOVE_TANK_FORCE;
            vertical = this.Settings.XNP_GR_AIR_SHOVE_TANK_VERTICAL;
        }
        return { force = force, vertical = vertical };
    },

    function TryConsumeAirShoveCharge(player, state)
    {
        state = this.EnsurePlayerStateSchema(state, player);
        if (state == null) { return false; }
        if (!this.Settings.skill_charge_system_enabled) { return true; }
        this.InitializeSkillCharges(state, false);
        local cost = this.Settings.XNP_GR_AIR_SHOVE_CHARGE_COST.tointeger();
        if (cost < 1) { cost = 1; }
        local before = state.skill_charges;
        if (before < cost)
        {
            this.Log("[XNP GR AIRSHOVE] input_rejected reason=not_airborne_or_no_charge_or_wrong_weapon ent=" + this.GetEntityIndexSafe(player).tostring() + " detail=no_charge");
            return false;
        }
        state.skill_charges = before - cost;
        if (state.skill_charges < 0) { state.skill_charges = 0; }
        state.skill_charge_last_change_at = this.GetCurrentTime();
        state.skill_charge_block_empty_logged = false;
        state.skill_charge_timer_repair_logged = false;
        state.charge_ready_feedback_armed = true;
        this.StartSkillChargeRechargeIfNeeded(state, this.GetCurrentTime());
        state.skill_charge_hud_visible_until = this.GetCurrentTime() + this.Settings.skill_charge_hud_full_hide_delay;
        state.skill_charge_hud_next_update_time = 0.0;
        this.Log("[XNP GR AIRSHOVE] charge_consumed ent=" + this.GetEntityIndexSafe(player).tostring() + " before=" + before.tostring() + " after=" + state.skill_charges.tostring());
        return true;
    },

    function BuildAirShoveDirection(player, target, state)
    {
        local playerOrigin = this.GetOriginSafe(player);
        local targetOrigin = this.GetOriginSafe(target);
        if (playerOrigin != null && targetOrigin != null)
        {
            local direction = this.NormalizeVector(Vector(targetOrigin.x - playerOrigin.x, targetOrigin.y - playerOrigin.y, 0.0));
            if (direction != null) { return direction; }
        }
        if (state != null && state.dash_direction != null) { return this.NormalizeVector(Vector(state.dash_direction.x, state.dash_direction.y, 0.0)); }
        return this.NormalizeVector(this.GetViewForward(player));
    },

    function ApplyAirShoveTarget(player, state, target, targetType, nonce)
    {
        local idx = this.GetEntityIndexSafe(target);
        if (idx < 0) { return false; }
        local key = nonce.tostring() + ":" + idx.tostring();
        if (key in state.air_shove_hit_targets) { return false; }
        state.air_shove_hit_targets[key] <- true;
        local profile = this.GetDirectionalLaunchProfile(targetType);
        local applied = this.ApplyDirectionalLaunch(player, target, targetType, "air_shove", nonce, state);
        if (targetType == "tank") { this.TryPlayTankStaggerAnimation(target, player, nonce, this.GetCurrentTime()); }
        else if (targetType != "common") { this.TryAreaStagger(player, target, targetType); }
        this.Log("[XNP GR AIR_SHOVE] target_applied target=" + idx.tostring() + " type=" + targetType + " hforce=" + profile.horizontal.tostring() + " uforce=" + profile.vertical.tostring() + " damage=0 applied=" + applied.tostring());
        return applied;
    },

    function ProcessAirShovePulse(player, state, nonce)
    {
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return 0; }
        local radius = this.Settings.XNP_GR_AIR_SHOVE_RADIUS;
        this.Log("[XNP GR AIR_SHOVE] pulse_started ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + nonce.tostring() + " radius=" + radius.tostring());
        local targets = this.GetAllDamageTargetsNear(origin, radius);
        local scanned = 0;
        local affected = 0;
        foreach (target in targets)
        {
            if (affected >= this.Settings.XNP_GR_AIR_SHOVE_MAX_TARGETS.tointeger()) { break; }
            local targetType = this.GetDashAreaTargetType(target);
            if (targetType == "invalid") { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null) { continue; }
            local distance = this.VectorLength(center - origin);
            if (distance > radius) { continue; }
            scanned += 1;
            this.ApplyAirShoveTarget(player, state, target, targetType, nonce);
            affected += 1;
        }
        this.Log("[XNP GR AIR_SHOVE] complete nonce=" + nonce.tostring() + " affected=" + affected.tostring() + " scanned=" + scanned.tostring());
        return affected;
    },

    function TryStartRightDashPushInput(player, state, now, melee, walkDown, duckDown, attack2Down, attack2Pressed, buttons)
    {
        if (!attack2Pressed || state == null) { return false; }
        local airborne = this.IsSkillAirborneConfirmed(player, state, now);
        this.Log("[XNP GR RIGHT] input_seen ent=" + this.GetEntityIndexSafe(player).tostring() + " buttons=" + buttons.tostring() + " speed_down=" + walkDown.tostring() + " attack2_down=" + attack2Down.tostring() + " attack2_pressed=" + attack2Pressed.tostring() + " duck_down=" + duckDown.tostring() + " airborne=" + airborne.tostring());
        if (!this.Settings.XNP_GR_RIGHT_DASH_PUSH_ENABLED || !this.Settings.XNP_GR_AIR_SHOVE_ENABLED)
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=disabled");
            return false;
        }
        if (!airborne)
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=ground");
            return false;
        }
        if (!melee || !this.IsEligibleForAirSkill(player))
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=weapon");
            return false;
        }
        if (!walkDown)
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=speed_key");
            return false;
        }
        if (state.right_dash_latched || state.state_name == this.STATE_AIR_DASH || state.state_name == this.STATE_AIR_SPENT)
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=latched_or_state");
            return false;
        }
        if (!this.HasSkillChargeAvailable(player, state, "right_dash_push"))
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=charge");
            return false;
        }
        if (!this.CanPayDashHealthCost(player, "right_dash_push"))
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=effective_health_floor");
            return false;
        }
        if (state.state_name != this.STATE_AIR_HOLD && state.state_name != this.STATE_AIR_HOLD_CHAIN)
        {
            if (!this.TryEnterAirHoldFromHeldAirborneKey(player, state, now))
            {
                this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=air_hold");
                return false;
            }
        }
        return this.StartAirShove(player, state, now, attack2Pressed);
    },

    function StartAirShove(player, state, now, attack2Pressed)
    {
        if (!this.Settings.XNP_GR_RIGHT_DASH_PUSH_ENABLED || !this.Settings.XNP_GR_AIR_SHOVE_ENABLED || state == null || !attack2Pressed) { return false; }
        if (!state.skill_key_down || !this.IsEligibleForAirSkill(player) || !this.IsSkillAirborneConfirmed(player, state, now))
        {
            this.Log("[XNP GR RIGHT] input_rejected reason=not_airborne_or_no_charge_or_wrong_weapon ent=" + this.GetEntityIndexSafe(player).tostring());
            return false;
        }
        if (state.state_name != this.STATE_AIR_HOLD && state.state_name != this.STATE_AIR_HOLD_CHAIN)
        {
            this.Log("[XNP GR RIGHT] input_rejected reason=state ent=" + this.GetEntityIndexSafe(player).tostring());
            return false;
        }
        if (state.attack_input_consumed || state.dash_started_for_current_cycle)
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=consumed_latch");
            return false;
        }
        if (!this.StartGRDashStrike(player, state, "right_dash_push"))
        {
            this.Log("[XNP GR RIGHT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=start_failed");
            return false;
        }
        state.attack_input_consumed = true;
        state.right_dash_latched = true;
        state.right_dash_nonce = state.action_nonce;
        state.right_dash_until = now + this.GetRightDashSafetyTimeout();
        state.right_dash_last_trigger_time = now;
        this.Log("[XNP GR RIGHT] dash_started ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring() + " velocity=" + this.VectorToLog(this.ReadVelocityVector(player)));
        return true;
    },

    function BuildDashMovementVelocity(player, state)
    {
        if (state == null || state.dash_direction == null) { return null; }
        local speed = this.Settings.dash_speed;
        if (this.IsRightDashPushMode(state))
        {
            speed *= this.Settings.XNP_GR_RIGHT_DASH_SPEED_SCALE;
        }
        else if (state.dash_started_from_ground && state.dash_submode == "ground_normal" && state.dash_ground_speed_snapshot > 0.0)
        {
            speed = state.dash_ground_speed_snapshot;
        }
        local vertical = state.dash_direction.z * speed;
        if (state.dash_started_from_ground && state.dash_mode == "normal")
        {
            local current = this.ReadVelocityVector(player);
            if (current.z > vertical) { vertical = current.z; }
        }
        return Vector(state.dash_direction.x * speed, state.dash_direction.y * speed, vertical);
    },

    function ClearGroundAirborneLaunchPending(state)
    {
        if (state == null) { return; }
        state.ground_airborne_launch_pending = false;
        state.ground_airborne_launch_started_at = 0.0;
        state.ground_airborne_launch_deadline = 0.0;
        state.ground_airborne_launch_direction = Vector(0.0, 0.0, 0.0);
        state.ground_airborne_launch_speed = 0.0;
        state.ground_airborne_launch_press_serial = 0;
        state.ground_airborne_launch_hold_z = 0.0;
        state.ground_airborne_launch_right = Vector(0.0, 0.0, 0.0);
        state.ground_vertical_detach_applied = false;
        state.ground_vertical_detach_actual_rise = 0.0;
        state.ground_vertical_detach_origin = null;
        state.ground_vertical_detach_trace_count = 0;
        state.ground_detach_base_z = 0.0;
        state.ground_detach_target_offset = 0.0;
        state.ground_detach_started_at = 0.0;
        state.ground_detach_airborne_seen = false;
        state.ground_detach_acquired_z = 0.0;
        state.ground_detach_next_step_at = 0.0;
    },

    function IsGroundVerticalDetachPathSafe(player, origin, candidate)
    {
        if (!this.IsUsableEntity(player) || origin == null || candidate == null)
        {
            return { safe = false, traces = 0, reason = "invalid" };
        }
        local footprint = this.Settings.ground_vertical_detach_footprint_offset;
        local offsets =
        [
            Vector(0.0, 0.0, 0.0),
            Vector(footprint, 0.0, 0.0),
            Vector(-footprint, 0.0, 0.0),
            Vector(0.0, footprint, 0.0),
            Vector(0.0, -footprint, 0.0),
        ];
        local heights = [8.0, 36.0, 64.0];
        local traceCount = 0;
        foreach (footOffset in offsets)
        {
            foreach (height in heights)
            {
                traceCount += 1;
                local bodyOffset = footOffset + Vector(0.0, 0.0, height);
                if (this.GRTraceBlockedByWorldStrict(origin + bodyOffset, candidate + bodyOffset, player, null))
                {
                    return { safe = false, traces = traceCount, reason = "headroom_blocked" };
                }
            }
        }
        return { safe = true, traces = traceCount, reason = "clear" };
    },

    function TryApplyGroundVerticalDetach(player, state, now)
    {
        if (!this.IsUsableEntity(player) || state == null) { return false; }
        local pressSerial = state.normal_press_serial;
        local origin = this.GetOriginSafe(player);
        if (origin == null)
        {
            this.Log("[XNP GR GROUND DETACH] rejected press_serial=" + pressSerial.tostring() + " reason=setorigin_failed");
            return false;
        }
        local detachDistance = this.Settings.ground_fast_acquire_primary_offset;
        local candidate = origin + Vector(0.0, 0.0, detachDistance);
        this.Log("[XNP GR GROUND FAST ACQUIRE] started press_serial=" + pressSerial.tostring() + " base_z=" + origin.z.tostring() + " primary_offset=" + detachDistance.tostring());
        local pathResult = this.IsGroundVerticalDetachPathSafe(player, origin, candidate);
        if (pathResult == null || !pathResult.safe)
        {
            this.Log("[XNP GR GROUND FAST ACQUIRE] failed press_serial=" + pressSerial.tostring() + " offset=" + detachDistance.tostring() + " reason=unsafe");
            return false;
        }
        this.Log("[XNP GR GROUND DETACH] path_safe press_serial=" + pressSerial.tostring() + " rise=" + detachDistance.tostring() + " traces=" + pathResult.traces.tostring());
        local shifted = false;
        try
        {
            player.SetOrigin(candidate);
            shifted = true;
        }
        catch (error)
        {
            shifted = false;
        }
        if (!shifted)
        {
            this.Log("[XNP GR GROUND DETACH] rejected press_serial=" + pressSerial.tostring() + " reason=setorigin_failed");
            return false;
        }
        local after = this.GetOriginSafe(player);
        local actualRise = after == null ? 0.0 : after.z - origin.z;
        if (after == null || actualRise < this.Settings.ground_vertical_detach_actual_rise_min)
        {
            try { player.SetOrigin(origin); } catch (rollbackError) {}
            this.Log("[XNP GR GROUND DETACH] rejected press_serial=" + pressSerial.tostring() + " reason=rise_lt_6_5");
            return false;
        }
        state.ground_vertical_detach_applied = true;
        state.ground_vertical_detach_actual_rise = actualRise;
        state.ground_vertical_detach_origin = origin;
        state.ground_vertical_detach_trace_count = pathResult.traces;
        this.Log("[XNP GR GROUND FAST ACQUIRE] primary_set press_serial=" + pressSerial.tostring() + " offset=" + detachDistance.tostring() + " requested_z=" + candidate.z.tostring() + " actual_z=" + after.z.tostring());
        return true;
    },

    function ClearGroundAirborneCoastState(state)
    {
        if (state == null) { return; }
        state.ground_airborne_coast_active = false;
        state.ground_airborne_coast_nonce = 0;
        state.ground_airborne_coast_direction = Vector(0.0, 0.0, 0.0);
        state.ground_airborne_coast_speed = 0.0;
        state.ground_airborne_coast_last_speed_log_at = 0.0;
        state.ground_airborne_coast_landing_armed = false;
        state.ground_airborne_coast_started_at = 0.0;
        state.ground_airborne_coast_airborne_observed_at = 0.0;
        state.ground_airborne_coast_phase = "GROUND_END";
        state.ground_airborne_coast_flat_hold_z = 0.0;
        state.ground_airborne_coast_flat_started_at = 0.0;
        state.ground_airborne_coast_launch_forward = Vector(0.0, 0.0, 0.0);
        state.ground_airborne_coast_launch_right = Vector(0.0, 0.0, 0.0);
        state.ground_airborne_coast_last_direction = Vector(0.0, 0.0, 0.0);
        state.ground_airborne_coast_last_steer_label = "";
        state.ground_airborne_coast_last_input_mask = 0;
        state.ground_flat_grounded_tick_count = 0;
        state.ground_fall_contact_armed = false;
        state.ground_fall_started_at = 0.0;
        state.ground_fall_start_z = 0.0;
        state.ground_fall_descent_observed_at = 0.0;
    },

    function ResetGroundHorizontalDashTransaction(state, reason)
    {
        if (state == null) { return; }
        state = this.EnsurePlayerStateSchema(state, null);
        if (state == null) { return; }
        local oldNonce = state.ground_dash_nonce;
        state.ground_dash_pending = false;
        state.ground_dash_nonce = 0;
        state.ground_dash_commit_at = 0.0;
        state.ground_dash_direction = Vector(0.0, 0.0, 0.0);
        state.ground_dash_speed = 0.0;
        state.ground_dash_start_origin = null;
        state.ground_dash_cost_committed = false;
        state.ground_dash_lift_applied = false;
        state.ground_dash_verify_origin = null;
        state.ground_dash_displacement_check_at = 0.0;
        state.ground_dash_reapply_count = 0;
        state.ground_dash_verify_phase = "none";
        state.ground_dash_submode = "";
        state.ground_dash_speed_snapshot = 0.0;
        state.ground_dash_direction_snapshot = Vector(0.0, 0.0, 0.0);
        state.ground_dash_max_distance_snapshot = 0.0;
        this.ClearGroundAirborneLaunchPending(state);
        if (!state.ground_airborne_coast_active)
        {
            state.ground_airborne_coast_phase = "GROUND_END";
        }
        this.Log("[XNP GR NORMAL] ground_dash_transaction_reset nonce=" + oldNonce.tostring() + " reason=" + reason);
    },

    function PrepareGroundHorizontalDash(player, state, now, directGroundPress = false)
    {
        local validGroundState = state != null && (state.state_name == this.STATE_GROUND_HOLD || (directGroundPress && state.state_name == this.STATE_GROUND_IDLE));
        if (!validGroundState || !state.is_authoritatively_grounded || !this.IsOnGround(player) || !this.IsEligibleSurvivor(player) || this.IsOnLadder(player) || !this.HasSkillChargeAvailable(player, state, "ground_normal") || !this.CanPayDashHealthCost(player, "ground_normal"))
        {
            this.Log("[XNP GR NORMAL] horizontal_dash_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=requires_ground");
            return false;
        }
        local direction = this.GetGroundDashFlatDirection(player);
        if (direction == null) { return false; }
        local launchRight = this.NormalizeVector(Vector(-direction.y, direction.x, 0.0));
        if (launchRight == null) { return false; }
        state.ground_airborne_coast_phase <- "GROUND_DETACH_PREP";
        if (!this.TryApplyGroundVerticalDetach(player, state, now))
        {
            state.ground_airborne_coast_phase = "GROUND_END";
            return false;
        }
        local detachedOrigin = this.GetOriginSafe(player);
        if (detachedOrigin == null)
        {
            if (state.ground_vertical_detach_origin != null)
            {
                try { player.SetOrigin(state.ground_vertical_detach_origin); } catch (rollbackError) {}
            }
            state.ground_vertical_detach_applied = false;
            state.ground_airborne_coast_phase = "GROUND_END";
            return false;
        }
        this.ActionSerial += 1;
        state.ground_dash_pending <- true;
        state.ground_dash_nonce <- this.ActionSerial;
        state.ground_dash_commit_at <- now + this.Settings.ground_fast_acquire_timeout;
        state.ground_dash_direction <- direction;
        state.ground_dash_speed <- this.Settings.dash_speed;
        state.ground_dash_start_origin <- detachedOrigin;
        state.ground_dash_cost_committed <- false;
        state.ground_dash_lift_applied <- true;
        state.ground_dash_displacement_check_at <- 0.0;
        state.ground_dash_reapply_count <- 0;
        state.ground_dash_verify_phase <- "pending_airborne";
        state.ground_dash_submode <- "ground_normal";
        state.ground_dash_speed_snapshot <- this.Settings.dash_speed;
        state.ground_dash_direction_snapshot <- direction;
        state.ground_dash_max_distance_snapshot <- 0.0;
        state.ground_dash_verify_origin <- null;
        state.ground_airborne_launch_pending <- true;
        state.ground_airborne_launch_started_at <- now;
        state.ground_airborne_launch_deadline <- now + this.Settings.ground_fast_acquire_timeout;
        state.ground_airborne_launch_direction <- direction;
        state.ground_airborne_launch_speed <- this.Settings.dash_speed;
        state.ground_airborne_launch_press_serial <- state.normal_press_serial;
        state.ground_airborne_launch_hold_z <- 0.0;
        state.ground_airborne_launch_right <- launchRight;
        state.ground_airborne_coast_suppress_release_serial <- state.normal_press_serial;
        state.ground_airborne_coast_phase <- "GROUND_DETACH_ACQUIRE";
        state.ground_detach_base_z <- state.ground_vertical_detach_origin.z;
        state.ground_detach_target_offset <- this.Settings.ground_fast_acquire_primary_offset;
        state.ground_detach_started_at <- now;
        state.ground_detach_airborne_seen <- false;
        state.ground_detach_acquired_z <- 0.0;
        state.ground_detach_next_step_at <- now + this.Settings.think_interval;
        this.Log("[XNP GR NORMAL] horizontal_dash_prepared nonce=" + state.ground_dash_nonce.tostring());
        return true;
    },

    function FailGroundDetachAcquire(state, now, reason)
    {
        if (state == null) { return; }
        local elapsed = state.ground_detach_started_at > 0.0 ? now - state.ground_detach_started_at : 0.0;
        this.Log("[XNP GR GROUND FAST ACQUIRE] failed press_serial=" + state.ground_airborne_launch_press_serial.tostring() + " offset=" + state.ground_detach_target_offset.tostring() + " elapsed=" + elapsed.tostring() + " reason=" + reason);
        this.ResetGroundHorizontalDashTransaction(state, "detach_acquire_" + reason);
    },

    function ProcessGroundDetachAcquire(player, state, now)
    {
        if (state == null || state.ground_airborne_coast_phase != "GROUND_DETACH_ACQUIRE") { return "failed"; }
        local onGroundNow = this.IsOnGround(player);
        local authGrounded = state.is_authoritatively_grounded;
        local current = this.GetOriginSafe(player);
        if (current == null)
        {
            this.FailGroundDetachAcquire(state, now, "invalid_origin");
            return "failed";
        }
        if (!onGroundNow && !authGrounded)
        {
            state.ground_detach_airborne_seen = true;
            state.ground_detach_acquired_z = current.z;
            state.ground_airborne_launch_hold_z = current.z;
            local elapsed = state.ground_detach_started_at > 0.0 ? now - state.ground_detach_started_at : 0.0;
            this.Log("[XNP GR GROUND FAST ACQUIRE] acquired press_serial=" + state.ground_airborne_launch_press_serial.tostring() + " offset=" + state.ground_detach_target_offset.tostring() + " hold_z=" + current.z.tostring() + " elapsed=" + elapsed.tostring());
            return "acquired";
        }
        if (now - state.ground_detach_started_at >= this.Settings.ground_fast_acquire_timeout)
        {
            this.FailGroundDetachAcquire(state, now, "timeout");
            return "failed";
        }
        if (!onGroundNow && authGrounded)
        {
            this.Log("[XNP GR GROUND FAST ACQUIRE] waiting_auth press_serial=" + state.ground_airborne_launch_press_serial.tostring() + " offset=" + state.ground_detach_target_offset.tostring() + " on_ground=false auth_grounded=true");
            return "pending";
        }
        if (now < state.ground_detach_next_step_at) { return "pending"; }
        local nextOffset = state.ground_detach_target_offset + this.Settings.ground_fast_acquire_fallback_step;
        if (nextOffset > this.Settings.ground_fast_acquire_max_offset)
        {
            this.FailGroundDetachAcquire(state, now, "max_offset");
            return "failed";
        }
        local candidate = Vector(current.x, current.y, state.ground_detach_base_z + nextOffset);
        local pathResult = this.IsGroundVerticalDetachPathSafe(player, current, candidate);
        if (pathResult == null || !pathResult.safe)
        {
            this.FailGroundDetachAcquire(state, now, "unsafe");
            return "failed";
        }
        local shifted = false;
        try
        {
            player.SetOrigin(candidate);
            shifted = true;
        }
        catch (error)
        {
            shifted = false;
        }
        if (!shifted)
        {
            this.FailGroundDetachAcquire(state, now, "setorigin_failed");
            return "failed";
        }
        local after = this.GetOriginSafe(player);
        if (after == null)
        {
            this.FailGroundDetachAcquire(state, now, "setorigin_readback_failed");
            return "failed";
        }
        state.ground_detach_target_offset = nextOffset;
        state.ground_detach_next_step_at = now + this.Settings.think_interval;
        this.Log("[XNP GR GROUND FAST ACQUIRE] fallback_set press_serial=" + state.ground_airborne_launch_press_serial.tostring() + " offset=" + nextOffset.tostring() + " requested_z=" + candidate.z.tostring() + " actual_z=" + after.z.tostring());
        return "pending";
    },

    function TryStartGroundTapHorizontalDash(player, state, now, melee, walkPressed, attackPressed, attack2Down, attack2Pressed)
    {
        if (!this.IsHumanPlayer(player)) { return false; }
        local ent = this.GetEntityIndexSafe(player);
        if (state == null || !walkPressed)
        {
            return false;
        }
        if (state.normal_consumed_press_serial == state.normal_press_serial)
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=duplicate_press_serial");
            return false;
        }
        if (attack2Down || attack2Pressed)
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=higher_priority_right");
            return false;
        }
        if (attackPressed)
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=higher_priority_attack");
            return false;
        }
        if (!state.is_authoritatively_grounded || !this.IsOnGround(player))
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=not_grounded");
            return false;
        }
        if (!melee)
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=not_melee");
            return false;
        }
        if (this.IsOnLadder(player))
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=ladder");
            return false;
        }
        if (!this.IsEligibleSurvivor(player) || (state.state_name != this.STATE_GROUND_IDLE && state.state_name != this.STATE_GROUND_HOLD) || state.skill_busy || state.ground_dash_pending || state.ground_dash_verify_phase != "none" || state.ground_activation_consumed)
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=busy");
            return false;
        }
        if (!this.HasSkillChargeAvailable(player, state, "ground_normal"))
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=charge_lt_2");
            return false;
        }
        if (!this.CanPayDashHealthCost(player, "ground_normal"))
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=health");
            return false;
        }
        if (!this.PrepareGroundHorizontalDash(player, state, now, true))
        {
            this.Log("[XNP GR GROUND INPUT] rejected ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " reason=prepare_failed");
            return false;
        }
        state.walk_activation_armed = false;
        state.ground_activation_consumed = true;
        state.normal_consumed_press_serial = state.normal_press_serial;
        this.Log("[XNP GR GROUND HORIZONTAL] fresh_press_commit ent=" + ent.tostring() + " press_serial=" + state.normal_press_serial.tostring() + " nonce=" + state.ground_dash_nonce.tostring() + " cost=2");
        this.Log("[XNP GR GROUND] tap_committed nonce=" + state.ground_dash_nonce.tostring() + " cost=2");
        return true;
    },

    function SetGroundAirborneCoastVelocity(player, velocity)
    {
        if (!this.IsUsableEntity(player) || velocity == null) return false;
        try
        {
            player.SetVelocity(velocity);
            return true;
        }
        catch (error)
        {
            this.Log("[XNP GR GROUND COAST] velocity_set_failed error=" + error);
        }
        return false;
    },

    function IsGroundAirborneCoastWorldBlocked(player, state, origin)
    {
        if (state == null || origin == null || state.ground_airborne_coast_direction == null) { return true; }
        local direction = state.ground_airborne_coast_direction;
        local next = origin + Vector(direction.x * 48.0, direction.y * 48.0, 0.0);
        local heights = [8.0, 32.0, 64.0];
        foreach (height in heights)
        {
            local offset = Vector(0.0, 0.0, height);
            if (this.GRTraceBlockedByWorldStrict(origin + offset, next + offset, player, null)) { return true; }
        }
        return false;
    },

    function StopGroundAirborneCoast(player, state, reason)
    {
        if (state == null || !state.ground_airborne_coast_active) { return false; }
        local nonce = state.ground_airborne_coast_nonce;
        local landingArmed = state.ground_airborne_coast_landing_armed;
        local phase = state.ground_airborne_coast_phase;
        local elapsed = state.ground_airborne_coast_started_at > 0.0 ? this.GetCurrentTime() - state.ground_airborne_coast_started_at : 0.0;
        state.ground_airborne_coast_finishing = true;
        this.Log("[XNP GR GROUND COAST] stopped nonce=" + nonce.tostring() + " reason=" + reason + " phase=" + phase + " landing_armed=" + landingArmed.tostring() + " elapsed=" + elapsed.tostring());
        this.FinishGRDashStrike(player, state, reason);
        if (state.ground_airborne_coast_active) { this.ClearGroundAirborneCoastState(state); }
        state.ground_airborne_coast_finishing = false;
        return true;
    },

    function GetGroundCoastWASDDirection(state)
    {
        if (state == null) { return null; }
        local forward = state.ground_airborne_coast_launch_forward;
        local right = state.ground_airborne_coast_launch_right;
        if (forward == null || right == null) { return null; }
        local buttons = state.current_buttons;
        local x = 0.0;
        local y = 0.0;
        local label = "";
        local inputMask = 0;
        if ((buttons & this.Settings.ground_wasd_forward_button_mask) != 0)
        {
            x += forward.x;
            y += forward.y;
            label += "W";
            inputMask += 1;
        }
        if ((buttons & this.Settings.ground_wasd_moveleft_button_mask) != 0)
        {
            x += right.x;
            y += right.y;
            label += "A";
            inputMask += 2;
        }
        if ((buttons & this.Settings.ground_wasd_back_button_mask) != 0)
        {
            x -= forward.x;
            y -= forward.y;
            label += "S";
            inputMask += 4;
        }
        if ((buttons & this.Settings.ground_wasd_moveright_button_mask) != 0)
        {
            x -= right.x;
            y -= right.y;
            label += "D";
            inputMask += 8;
        }
        if (label == "")
        {
            local preserved = this.NormalizeVector(Vector(state.ground_airborne_coast_last_direction.x, state.ground_airborne_coast_last_direction.y, 0.0));
            if (preserved != null) { return { direction = preserved, label = "", active = false, input_mask = inputMask }; }
            return { direction = forward, label = "", active = false, input_mask = inputMask };
        }
        local desired = this.NormalizeVector(Vector(x, y, 0.0));
        if (desired == null) { return { direction = state.ground_airborne_coast_last_direction, label = label, active = true, input_mask = inputMask }; }
        return { direction = desired, label = label, active = true, input_mask = inputMask };
    },

    function UpdateGroundCoastSteering(state)
    {
        local result = this.GetGroundCoastWASDDirection(state);
        if (result == null || result.direction == null) { return { ok = false, write = false }; }
        if (result.input_mask == state.ground_airborne_coast_last_input_mask)
        {
            return { ok = true, write = false };
        }
        state.ground_airborne_coast_last_input_mask = result.input_mask;
        if (!result.active)
        {
            state.ground_airborne_coast_last_steer_label = "";
            return { ok = true, write = false };
        }
        state.ground_airborne_coast_direction = result.direction;
        state.ground_airborne_coast_last_direction = result.direction;
        state.ground_airborne_coast_last_steer_label = result.label;
        return { ok = true, write = true, direction = result.direction, label = result.label };
    },

    function TryCorrectGroundFlatAltitude(player, state)
    {
        local origin = this.GetOriginSafe(player);
        if (origin == null) { return false; }
        local delta = state.ground_airborne_coast_flat_hold_z - origin.z;
        if (abs(delta) <= this.Settings.ground_flat_hold_z_tolerance) { return true; }
        local maxStep = this.Settings.ground_flat_hold_max_vertical_correction;
        local correction = delta;
        if (correction > maxStep) { correction = maxStep; }
        else if (correction < -maxStep) { correction = -maxStep; }
        local target = Vector(origin.x, origin.y, origin.z + correction);
        local pathResult = this.IsGroundVerticalDetachPathSafe(player, origin, target);
        if (pathResult == null || !pathResult.safe)
        {
            this.Log("[XNP GR GROUND FLAT] altitude_anomaly nonce=" + state.ground_airborne_coast_nonce.tostring() + " reason=world_blocked before_z=" + origin.z.tostring() + " target_z=" + state.ground_airborne_coast_flat_hold_z.tostring());
            return false;
        }
        try
        {
            player.SetOrigin(target);
        }
        catch (error)
        {
            this.Log("[XNP GR GROUND FLAT] altitude_anomaly nonce=" + state.ground_airborne_coast_nonce.tostring() + " reason=setorigin_failed error=" + error);
            return false;
        }
        this.Log("[XNP GR GROUND FLAT] altitude_correct nonce=" + state.ground_airborne_coast_nonce.tostring() + " before_z=" + origin.z.tostring() + " target_z=" + state.ground_airborne_coast_flat_hold_z.tostring() + " correction=" + correction.tostring());
        return true;
    },

    function StartGroundFallPhase(player, state, now, reason)
    {
        if (state == null || state.ground_airborne_coast_phase == "GROUND_FALL") { return; }
        state.ground_airborne_coast_phase = "GROUND_FALL";
        local origin = this.GetOriginSafe(player);
        local velocity = this.ReadVelocityVector(player);
        state.ground_fall_contact_armed = false;
        state.ground_fall_started_at = now;
        state.ground_fall_start_z = origin == null ? 0.0 : origin.z;
        state.ground_fall_descent_observed_at = 0.0;
        local elapsed = state.ground_airborne_coast_flat_started_at > 0.0 ? now - state.ground_airborne_coast_flat_started_at : 0.0;
        local z = origin == null ? 0.0 : origin.z;
        local xySpeed = sqrt((velocity.x * velocity.x) + (velocity.y * velocity.y));
        this.Log("[XNP GR GROUND FALL] started nonce=" + state.ground_airborne_coast_nonce.tostring() + " elapsed=" + elapsed.tostring() + " z=" + z.tostring() + " xy_speed=" + xySpeed.tostring() + " brake=false reason=" + reason);
    },

    function MaintainGroundAirborneCoast(player, state, now)
    {
        if (state == null || !state.ground_airborne_coast_active) { return; }
        if (!this.IsEligibleSurvivor(player))
        {
            this.StopGroundAirborneCoast(player, state, "reset");
            return;
        }
        if (state.ground_airborne_coast_phase != "GROUND_FLAT_COAST" && state.ground_airborne_coast_phase != "GROUND_FALL")
        {
            this.StopGroundAirborneCoast(player, state, "reset");
            return;
        }
        local onGroundNow = this.IsOnGround(player);
        local clearance = this.MeasureGroundClearance(player);
        local armedThisTick = false;
        if (state.ground_airborne_coast_phase == "GROUND_FLAT_COAST")
        {
            if (onGroundNow || state.is_authoritatively_grounded)
            {
                state.ground_flat_grounded_tick_count += 1;
            }
            else
            {
                state.ground_flat_grounded_tick_count = 0;
            }
            if (state.ground_flat_grounded_tick_count >= this.Settings.ground_flat_ground_snap_reacquire_ticks)
            {
                this.StopGroundAirborneCoast(player, state, "flat_ground_snap_reacquired");
                return;
            }
        }
        if (!state.ground_airborne_coast_landing_armed)
        {
            if (!onGroundNow && !state.is_authoritatively_grounded)
            {
                state.ground_airborne_coast_landing_armed = true;
                state.ground_airborne_coast_airborne_observed_at = now;
                armedThisTick = true;
                this.Log("[XNP GR GROUND COAST] landing_armed nonce=" + state.ground_airborne_coast_nonce.tostring() + " source=engine_ground_false clearance=" + clearance.tostring());
            }
        }
        local origin = this.GetOriginSafe(player);
        if (origin == null)
        {
            this.StopGroundAirborneCoast(player, state, "reset");
            return;
        }
        local steerResult = this.UpdateGroundCoastSteering(state);
        if (steerResult == null || !steerResult.ok)
        {
            this.StopGroundAirborneCoast(player, state, "reset");
            return;
        }
        if (this.IsGroundAirborneCoastWorldBlocked(player, state, origin))
        {
            local blockedVelocity = this.ReadVelocityVector(player);
            this.SetGroundAirborneCoastVelocity(player, Vector(0.0, 0.0, blockedVelocity.z));
            this.StopGroundAirborneCoast(player, state, "world_blocked");
            return;
        }
        if (state.ground_airborne_coast_phase == "GROUND_FLAT_COAST" && now - state.ground_airborne_coast_flat_started_at >= this.Settings.ground_flat_hold_duration)
        {
            this.StartGroundFallPhase(player, state, now, "hold_complete");
        }
        if (state.ground_airborne_coast_phase == "GROUND_FALL")
        {
            local fallVelocity = this.ReadVelocityVector(player);
            local zDrop = origin == null ? 0.0 : state.ground_fall_start_z - origin.z;
            local fallElapsed = now - state.ground_fall_started_at;
            local groundedNow = state.is_authoritatively_grounded || onGroundNow;
            local fallContactArmedThisTick = false;
            if (state.ground_fall_descent_observed_at <= 0.0 && (zDrop >= 0.5 || fallVelocity.z < -1.0))
            {
                state.ground_fall_descent_observed_at = now;
                this.Log("[XNP GR GROUND FALL] descent_observed nonce=" + state.ground_airborne_coast_nonce.tostring() + " z_drop=" + zDrop.tostring() + " vz=" + fallVelocity.z.tostring());
            }
            if (!state.ground_fall_contact_armed && !onGroundNow && !state.is_authoritatively_grounded)
            {
                state.ground_fall_contact_armed = true;
                fallContactArmedThisTick = true;
                this.Log("[XNP GR GROUND FALL] contact_armed nonce=" + state.ground_airborne_coast_nonce.tostring() + " source=engine_airborne elapsed=" + fallElapsed.tostring());
            }
            if (state.ground_fall_contact_armed && !fallContactArmedThisTick && groundedNow)
            {
                this.Log("[XNP GR GROUND FALL] landed nonce=" + state.ground_airborne_coast_nonce.tostring() + " custom_brake=false");
                this.StopGroundAirborneCoast(player, state, "landed");
                return;
            }
            if (!state.ground_fall_contact_armed && fallElapsed >= this.Settings.ground_fall_grounded_grace && groundedNow)
            {
                local descentSeen = state.ground_fall_descent_observed_at > 0.0;
                this.Log("[XNP GR GROUND FALL] grounded_grace nonce=" + state.ground_airborne_coast_nonce.tostring() + " elapsed=" + fallElapsed.tostring() + " descent_seen=" + descentSeen.tostring());
                this.Log("[XNP GR GROUND FALL] landed nonce=" + state.ground_airborne_coast_nonce.tostring() + " custom_brake=false");
                this.StopGroundAirborneCoast(player, state, "landed");
                return;
            }
        }
        if (steerResult.write)
        {
            local current = this.ReadVelocityVector(player);
            local currentXYSpeed = sqrt((current.x * current.x) + (current.y * current.y));
            local steeringSpeed = currentXYSpeed < state.ground_airborne_coast_speed ? currentXYSpeed : state.ground_airborne_coast_speed;
            if (steeringSpeed > 0.01)
            {
                local targetZ = state.ground_airborne_coast_phase == "GROUND_FLAT_COAST" ? 0.0 : current.z;
                if (!this.SetGroundAirborneCoastVelocity(player, Vector(steerResult.direction.x * steeringSpeed, steerResult.direction.y * steeringSpeed, targetZ)))
                {
                    this.StopGroundAirborneCoast(player, state, "reset");
                    return;
                }
                this.Log("[XNP GR GROUND STEER] nonce=" + state.ground_airborne_coast_nonce.tostring() + " input=" + steerResult.label + " dir=" + this.VectorToLog(steerResult.direction) + " speed=" + steeringSpeed.tostring() + " basis=launch_locked write=mask_change");
            }
        }
        if (state.ground_airborne_coast_phase == "GROUND_FLAT_COAST" && !this.TryCorrectGroundFlatAltitude(player, state))
        {
            this.StartGroundFallPhase(player, state, now, "altitude_lock_blocked");
        }
    },

    function HandleGroundAirborneCoastSkillConflict(player, state, now, walkDown, attackPressed, attack2Pressed)
    {
        if (state == null || !state.ground_airborne_coast_active || (!attackPressed && !attack2Pressed)) { return; }
        this.StopGroundAirborneCoast(player, state, "superseded");
        if (attackPressed && walkDown && this.IsSkillAirborneConfirmed(player, state, now))
        {
            this.TryEnterAirHoldFromHeldAirborneKey(player, state, now);
        }
    },

    function SuppressGroundAirborneCoastReleaseIntent(state, walkReleased)
    {
        if (state == null || !walkReleased || state.ground_airborne_coast_suppress_release_serial <= 0) { return; }
        if (state.normal_press_serial == state.ground_airborne_coast_suppress_release_serial)
        {
            state.walk_activation_armed = false;
            state.normal_fresh_release = false;
        }
        state.ground_airborne_coast_suppress_release_serial = 0;
    },

    function ProcessGroundHorizontalDash(player, state, now)
    {
        state = this.EnsurePlayerStateSchema(state, player);
        if (state == null) { return; }
        if (state.ground_airborne_coast_active)
        {
            this.MaintainGroundAirborneCoast(player, state, now);
            return;
        }
        if (!state.ground_dash_pending || !state.ground_airborne_launch_pending) { return; }
        if (state.ground_dash_nonce <= 0 || !state.ground_dash_lift_applied || !state.ground_vertical_detach_applied || state.ground_vertical_detach_actual_rise < this.Settings.ground_vertical_detach_actual_rise_min)
        {
            this.ResetGroundHorizontalDashTransaction(state, "nonce_mismatch");
            return;
        }
        if (!this.IsEligibleSurvivor(player) || this.IsOnLadder(player) || !this.IsMeleeWeapon(this.GetActiveWeapon(player)))
        {
            this.ResetGroundHorizontalDashTransaction(state, "launch_invalid");
            return;
        }
        if (!this.CanPayDashHealthCost(player, "ground_normal") || !this.HasSkillChargeAvailable(player, state, "ground_normal"))
        {
            this.Log("[XNP GR NORMAL] horizontal_dash_cancelled_before_commit");
            this.ResetGroundHorizontalDashTransaction(state, "commit_cancelled");
            return;
        }
        local acquireResult = this.ProcessGroundDetachAcquire(player, state, now);
        if (acquireResult != "acquired") { return; }
        if (!state.ground_detach_airborne_seen)
        {
            this.FailGroundDetachAcquire(state, now, "airborne_not_confirmed");
            return;
        }
        local preparedNonce = state.ground_dash_nonce;
        local preparedDirection = state.ground_airborne_launch_direction;
        local preparedSpeed = state.ground_airborne_launch_speed;
        local preparedPressSerial = state.ground_airborne_launch_press_serial;
        local preparedHoldZ = state.ground_airborne_launch_hold_z;
        local preparedRight = state.ground_airborne_launch_right;
        this.Log("[XNP GR GROUND COAST] start_authority engine_airborne press_serial=" + preparedPressSerial.tostring() + " acquired_z=" + preparedHoldZ.tostring());
        if (!this.StartGRDashStrike(player, state, "normal", preparedDirection, preparedNonce, true))
        {
            this.ResetGroundHorizontalDashTransaction(state, "commit_start_failed");
            return;
        }
        if (state.state_name != this.STATE_AIR_DASH || state.dash_finish_done || state.action_nonce != preparedNonce)
        {
            this.ResetGroundHorizontalDashTransaction(state, "commit_finished_before_coast");
            return;
        }
        state.ground_dash_cost_committed = true;
        state.ground_dash_pending = false;
        state.ground_dash_verify_phase = "coast_active";
        state.ground_dash_displacement_check_at = 0.0;
        state.ground_airborne_launch_pending = false;
        state.ground_airborne_coast_active = true;
        state.ground_airborne_coast_nonce = state.action_nonce;
        state.ground_airborne_coast_direction = Vector(preparedDirection.x, preparedDirection.y, 0.0);
        state.ground_airborne_coast_speed = preparedSpeed;
        state.ground_airborne_coast_last_speed_log_at = 0.0;
        state.ground_airborne_coast_landing_armed = false;
        state.ground_airborne_coast_started_at = now;
        state.ground_airborne_coast_airborne_observed_at = 0.0;
        state.ground_airborne_coast_suppress_release_serial = preparedPressSerial;
        state.ground_airborne_coast_phase = "GROUND_FLAT_COAST";
        state.ground_airborne_coast_flat_hold_z = preparedHoldZ;
        state.ground_airborne_coast_flat_started_at = now;
        state.ground_airborne_coast_launch_forward = state.ground_airborne_coast_direction;
        state.ground_airborne_coast_launch_right = preparedRight;
        state.ground_airborne_coast_last_direction = state.ground_airborne_coast_direction;
        state.ground_airborne_coast_last_steer_label = "";
        state.ground_airborne_coast_last_input_mask = 0;
        state.ground_flat_grounded_tick_count = 0;
        if (!this.SetGroundAirborneCoastVelocity(player, Vector(state.ground_airborne_coast_direction.x * preparedSpeed, state.ground_airborne_coast_direction.y * preparedSpeed, 0.0)))
        {
            this.StopGroundAirborneCoast(player, state, "initial_velocity_failed");
            return;
        }
        this.Log("[XNP GR GROUND FLAT] started nonce=" + state.action_nonce.tostring() + " hold_z=" + preparedHoldZ.tostring() + " duration=" + this.Settings.ground_flat_hold_duration.tostring() + " speed=" + preparedSpeed.tostring());
    },
    function GetDashDurationForMode(mode)
    {
        local duration = this.Settings.dash_duration;
        if (mode == "normal") { duration *= this.Settings.normal_dash_distance_ratio; }
        return duration;
    },

    function GetDashMaxDistanceForMode(mode)
    {
        local distance = this.Settings.dash_max_distance;
        if (mode == "normal") { distance *= this.Settings.normal_dash_distance_ratio; }
        return distance;
    },
    function GetAttackDashMaxDistance()
    {
        return this.GetDashMaxDistanceForMode("attack");
    },

    function GetRightDashSafetyTimeout()
    {
        local speed = this.Settings.dash_speed * this.Settings.XNP_GR_RIGHT_DASH_SPEED_SCALE;
        if (speed <= 0.0) { return this.Settings.dash_duration; }
        local extra = this.Settings.XNP_GR_RIGHT_HARD_DEADLINE_EXTRA_SECONDS;
        if (extra < 0.0) { extra = 0.0; }
        if (extra > 0.05) { extra = 0.05; }
        return (this.GetAttackDashMaxDistance() / speed) + extra;
    },

    function GetGroundDashFlatDirection(player)
    {
        local forward = this.GetViewForward(player);
        if (forward == null) { return null; }
        local flat = this.NormalizeVector(Vector(forward.x, forward.y, 0.0));
        if (flat != null) { return flat; }
        try
        {
            local yaw = player.EyeAngles().y * 0.01745329252;
            return this.NormalizeVector(Vector(cos(yaw), sin(yaw), 0.0));
        }
        catch (error)
        {
            return null;
        }
    },

    function ApplyDashMovementVelocity(player, state, logInitial)
    {
        local velocity = this.BuildDashMovementVelocity(player, state);
        if (velocity == null) { return false; }
        if (this.IsRightDashPushMode(state))
        {
            local speedLimit = state.right_dash_speed_snapshot;
            if (speedLimit <= 0.0) { speedLimit = this.Settings.dash_speed * this.Settings.XNP_GR_RIGHT_DASH_SPEED_SCALE; }
            local magnitude = this.VectorLength(velocity);
            if (magnitude > speedLimit + 0.01)
            {
                local safeDirection = this.NormalizeVector(velocity);
                if (safeDirection == null) { return false; }
                velocity = Vector(safeDirection.x * speedLimit, safeDirection.y * speedLimit, safeDirection.z * speedLimit);
            }
            local cap = state.right_dash_cap_snapshot;
            if (cap <= 0.0) { cap = this.GetAttackDashMaxDistance(); }
            local remaining = cap - state.right_dash_path_distance;
            local frameSeconds = this.Settings.think_interval;
            if (frameSeconds <= 0.0) { frameSeconds = 0.03; }
            local frameDistance = this.VectorLength(velocity) * frameSeconds;
            if (remaining < frameDistance)
            {
                if (remaining <= 0.0) { velocity = Vector(0.0, 0.0, 0.0); }
                else
                {
                    local finalDirection = this.NormalizeVector(velocity);
                    local finalSpeed = remaining / frameSeconds;
                    velocity = Vector(finalDirection.x * finalSpeed, finalDirection.y * finalSpeed, finalDirection.z * finalSpeed);
                }
            }
        }
        local before = this.ReadVelocityVector(player);
        local applied = this.ApplyVelocity(player, velocity);
        if (logInitial && this.IsRightDashPushMode(state) && state.right_dash_velocity_logged_nonce != state.action_nonce)
        {
            state.right_dash_velocity_logged_nonce = state.action_nonce;
            this.Log("[XNP GR RIGHT] velocity_applied ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring() + " before=" + this.VectorToLog(before) + " after=" + this.VectorToLog(velocity) + " applied=" + applied.tostring());
        }
        return applied;
    },

    function StopRightDashResidualVelocity(player, state, reason, armGuard = true)
    {
        if (state == null || !this.IsUsableEntity(player)) { return false; }
        local direction = state.right_terminal_guard_direction;
        if (direction == null) { direction = state.dash_direction; }
        direction = this.NormalizeVector(direction);
        if (direction == null) { return false; }

        local current = this.ReadVelocityVector(player);
        local along = this.DotProduct(current, direction);
        local corrected = current;
        if (along > 0.0)
        {
            corrected = Vector(
                current.x - (direction.x * along),
                current.y - (direction.y * along),
                current.z - (direction.z * along)
            );
        }
        if (direction.z > 0.10 && corrected.z > 0.0)
        {
            corrected = Vector(corrected.x, corrected.y, 0.0);
        }
        local changed = along > 0.0 || corrected.z != current.z;
        if (changed) { this.ApplyVelocity(player, corrected); }

        if (armGuard)
        {
            local duration = this.Settings.XNP_GR_RIGHT_TERMINAL_GUARD_SECONDS;
            if (duration < 0.0) { duration = 0.0; }
            if (duration > 0.10) { duration = 0.10; }
            state.right_terminal_guard_active = duration > 0.0;
            state.right_terminal_guard_until = this.GetCurrentTime() + duration;
            state.right_terminal_guard_direction = direction;
            state.right_terminal_guard_nonce = state.action_nonce;
            this.Log("[XNP GR RIGHT TERMINAL] residual_cleared nonce=" + state.right_terminal_guard_nonce.tostring() + " reason=" + reason + " along=" + along.tostring() + " before=" + this.VectorToLog(current) + " after=" + this.VectorToLog(corrected) + " guard=" + duration.tostring());
        }
        return changed;
    },

    function MaintainRightDashTerminalVelocityGuard(player, state, now)
    {
        if (state == null || !state.right_terminal_guard_active) { return; }
        if (!this.IsUsableEntity(player) || now > state.right_terminal_guard_until)
        {
            state.right_terminal_guard_active = false;
            state.right_terminal_guard_until = 0.0;
            state.right_terminal_guard_direction = null;
            state.right_terminal_guard_nonce = 0;
            return;
        }
        this.StopRightDashResidualVelocity(player, state, "terminal_guard", false);
    },

    function FinishRightDashAtBudget(player, state, now, reason, correctionOrigin)
    {
        local corrected = false;
        if (correctionOrigin != null)
        {
            try
            {
                player.SetOrigin(correctionOrigin);
                corrected = true;
            }
            catch (error) { corrected = false; }
        }
        this.ApplyVelocity(player, Vector(0.0, 0.0, 0.0));
        if (correctionOrigin != null)
        {
            state.dash_previous_origin = state.dash_current_origin;
            state.dash_current_origin = correctionOrigin;
            state.right_dash_previous_budget_origin = correctionOrigin;
            this.RecordRightDashPathPoint(state, correctionOrigin);
        }
        local elapsed = now - state.dash_start_time;
        this.Log("[XNP GR RIGHT CAP] finish nonce=" + state.action_nonce.tostring() + " reason=" + reason + " path=" + state.right_dash_path_distance.tostring() + " elapsed=" + elapsed.tostring() + " corrected=" + corrected.tostring());
        this.FinishGRDashStrike(player, state, reason == "hard_deadline" ? "max_distance_hard_deadline" : "max_distance");
        if (correctionOrigin != null)
        {
            try { player.SetOrigin(correctionOrigin); } catch (finalCapError) {}
        }
        this.ApplyVelocity(player, Vector(0.0, 0.0, 0.0));
    },

    function UpdateRightDashPathBudget(player, state, origin, now)
    {
        if (!this.IsRightDashPushMode(state) || origin == null) { return false; }
        local cap = state.right_dash_cap_snapshot;
        if (cap <= 0.0) { cap = this.GetAttackDashMaxDistance(); state.right_dash_cap_snapshot = cap; }
        local previous = state.right_dash_previous_budget_origin;
        if (previous == null) { previous = state.dash_start_origin; }
        if (previous == null) { previous = origin; }
        local segmentVector = origin - previous;
        local segmentLength = this.VectorLength(segmentVector);
        if (segmentLength < 0.0) { segmentLength = 0.0; }
        local distanceBefore = state.right_dash_path_distance;
        local remainingBefore = cap - distanceBefore;
        if (segmentLength > 0.0)
        {
            state.right_dash_path_distance = distanceBefore + segmentLength;
            state.right_dash_previous_budget_origin = origin;
        }
        if (state.right_dash_path_distance >= cap)
        {
            local correctionOrigin = previous;
            if (segmentLength > 0.0 && remainingBefore > 0.0)
            {
                local segmentDirection = this.NormalizeVector(segmentVector);
                correctionOrigin = previous + Vector(segmentDirection.x * remainingBefore, segmentDirection.y * remainingBefore, segmentDirection.z * remainingBefore);
            }
            if (correctionOrigin != null && previous != null && this.GRTraceBlockedByWorldStrict(previous + Vector(0.0, 0.0, 32.0), correctionOrigin + Vector(0.0, 0.0, 32.0), player, null))
            {
                correctionOrigin = state.last_safe_dash_origin;
            }
            state.right_dash_path_distance = cap;
            this.FinishRightDashAtBudget(player, state, now, "path_cap", correctionOrigin);
            return true;
        }
        if (state.right_dash_hard_deadline > 0.0 && now >= state.right_dash_hard_deadline)
        {
            this.FinishRightDashAtBudget(player, state, now, "hard_deadline", origin);
            return true;
        }
        return false;
    },
    function StartGRDashStrike(player, state, triggerSource, directionOverride = null, preparedGroundNonce = 0, skipInitialGroundGate = false)
    {
        if (state == null || state.dash_started_for_current_cycle) { return false; }
        if (state.pending_skill_activation_token != "" && state.pending_skill_activation_token == state.last_started_skill_activation_token) { return false; }
        local now = this.GetCurrentTime();
        if (!this.EnsureTraceReady(player)) { return false; }
        local mode = triggerSource;
        if (mode != "attack" && mode != "right_dash_push") { mode = "normal"; }
        state = this.EnsurePlayerStateSchema(state, player);
        if (state == null) { return false; }
        this.ResolvePendingRightHeavyTransactions(player, state, now, "superseded_by_new_dash");
        local preparedGround = skipInitialGroundGate && mode == "normal" && state.ground_dash_pending && preparedGroundNonce > 0 && state.ground_dash_nonce == preparedGroundNonce && state.ground_dash_lift_applied;
        if ((state.ground_dash_pending || state.ground_dash_verify_phase != "none") && !preparedGround) { this.ResetGroundHorizontalDashTransaction(state, "new_skill_supersedes"); }
        local startedFromGround = preparedGround || this.IsValidGroundDashStartContext(player, state, now, mode);
        local costMode = (mode == "normal" ? (preparedGround ? "ground_normal" : "air_short_normal") : mode);
        local forward = null;
        if (directionOverride != null) { forward = this.NormalizeVector(directionOverride); }
        else if (mode == "right_dash_push") { forward = this.NormalizeVector(this.GetViewForward(player)); }
        else if (startedFromGround) { forward = this.GetGroundDashFlatDirection(player); }
        else { forward = this.ClampDashDirection(this.GetViewForward(player)); }
        if (forward == null) { return false; }
        if (!preparedGround && !this.IsValidDashStartContext(player, state, now, mode))
        {
            this.Log("[XNP GR GATE] dash_start_blocked ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " reason=invalid_context");
            return false;
        }
        if (!this.CanPayDashHealthCost(player, costMode))
        {
            this.ProbeEligibility(player, state, "dash_cost_unpayable");
            return false;
        }
        if (!this.HasSkillChargeAvailable(player, state, costMode)) { return false; }
        local chargeBeforeStart = state.skill_charges;
        if (preparedGround) { state.action_nonce = preparedGroundNonce; }
        else { this.ActionSerial += 1; state.action_nonce = this.ActionSerial; }
        this.ClearDashCostTransaction(state);
        if (!this.ApplyDashCostOnce(player, state, state.action_nonce, costMode))
        {
            this.Log("[XNP GR INPUT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " reason=health_cost");
            state.action_nonce = 0;
            this.ClearDashCostTransaction(state);
            return false;
        }
        if (!this.TryConsumeSkillCharge(player, state, costMode, state.action_nonce))
        {
            this.RollbackDashCost(player, state, costMode, "charge_unavailable");
            this.Log("[XNP GR INPUT] input_rejected ent=" + this.GetEntityIndexSafe(player).tostring() + " mode=" + mode + " reason=charge");
            state.action_nonce = 0;
            return false;
        }
        local chargeConsumedForStart = true;
        state.active_dash_nonce = state.action_nonce;
        state.skill_busy = true;
        this.DisableSlowFall(player, state, "dash_started");
        state.target_hit_entindices = {};
        state.attack_common_kill_targets = {};
        state.natural_push_targets = {};
        state.tutorial_range_push_targets = {};
        state.tutorial_range_push_last_scan_time = 0.0;
        state.primary_spark_candidate = null;
        state.primary_spark_played_nonce = 0;
        state.left_dash_teammate_contacts = {};
        state.normal_start_control_targets = {};
        state.normal_start_control_pulse_nonce = 0;
        state.right_line_sweep_targets = {};
        state.right_line_sweep_logged_nonce = 0;
        state.right_line_rejection_logged = {};
        state.right_dash_path_points = [];
        state.right_dash_path_distance = 0.0;
        state.right_dash_previous_budget_origin = null;
        state.right_dash_cap_snapshot = 0.0;
        state.right_dash_speed_snapshot = 0.0;
        state.right_dash_hard_deadline = 0.0;
        state.right_terminal_guard_active = false;
        state.right_terminal_guard_until = 0.0;
        state.right_terminal_guard_direction = null;
        state.right_terminal_guard_nonce = 0;
        state.right_target_previous_origins = {};
        state.right_final_path_catch_nonce = 0;
        state.right_heavy_verify = {};
        state.right_heavy_safe_displacement_targets = {};
        state.air_shove_hit_targets = {};
        state.common_blast_trigger_keys = {};
        state.common_blast_damage_targets = {};
        this.CleanupBoomerBlastTempEntities(state);
        state.boomer_blast_triggered_nonce = 0;
        state.boomer_blast_pending_nonce = 0;
        state.boomer_blast_center = null;
        state.boomer_blast_primary_target = -1;
        state.boomer_blast_affected_targets = {};
        if (mode == "attack")
        {
            state.boomer_blast_pending_nonce = state.action_nonce;
        }
        state.action_hit_count = 0;
        state.action_special_count = 0;
        state.air_action_spent = true;
        state.dash_direction = forward;
        state.dash_submode = costMode;
        state.dash_ground_speed_snapshot = (preparedGround ? state.ground_dash_speed_snapshot : 0.0);
        state.dash_ground_direction_snapshot = (preparedGround ? state.ground_dash_direction_snapshot : Vector(0.0, 0.0, 0.0));
        state.dash_ground_max_distance_snapshot = (preparedGround ? state.ground_dash_max_distance_snapshot : 0.0);
        state.dash_ground_drive_until = (preparedGround ? now + 0.15 : 0.0);
        state.dash_start_origin = this.GetOriginSafe(player);
        state.dash_travelled_distance = 0.0;
        state.last_safe_dash_origin = state.dash_start_origin;
        state.last_safe_dash_time = now;
        state.dash_previous_origin = state.dash_start_origin;
        state.dash_current_origin = state.dash_start_origin;
        state.dash_start_time = now;
        state.dash_duration_snapshot = (mode == "right_dash_push" ? this.GetRightDashSafetyTimeout() : this.GetDashDurationForMode(mode));
        state.dash_max_distance_snapshot = this.GetDashMaxDistanceForMode(mode);
        if (mode == "right_dash_push")
        {
            state.right_dash_cap_snapshot = this.GetAttackDashMaxDistance();
            state.right_dash_speed_snapshot = this.Settings.dash_speed * this.Settings.XNP_GR_RIGHT_DASH_SPEED_SCALE;
            state.right_dash_previous_budget_origin = state.dash_start_origin;
            local deadlineExtra = this.Settings.XNP_GR_RIGHT_HARD_DEADLINE_EXTRA_SECONDS;
            if (deadlineExtra < 0.0) { deadlineExtra = 0.0; }
            if (deadlineExtra > 0.05) { deadlineExtra = 0.05; }
            state.right_dash_hard_deadline = now + (state.right_dash_cap_snapshot / state.right_dash_speed_snapshot) + deadlineExtra;
        }
        state.dash_trigger_source = mode;
        state.dash_mode = mode;
        state.dash_finish_done = false;
        state.dash_finish_requested = false;
        state.dash_finish_reason = "";
        state.dash_started_for_current_cycle = true;
        state.dash_started_from_ground = startedFromGround;
        state.dash_aborted = false;
        state.slash_qualified_this_dash = false;
        state.slash_qualified_target = -1;
        state.slash_qualified_type = "";
        state.skill_key_released_during_dash = false;
        state.attack2_key_down = false;
        state.attack2_key_was_down = false;
        state.previousAttack2Down = false;
        state.duck_key_down = false;
        if (mode == "attack" && !startedFromGround)
        {
            state.air_session_attack_count += 1;
            state.current_slash_index = state.air_session_attack_count;
            this.Log("[XNP GR CHAIN] slash_started ent=" + this.GetEntityIndexSafe(player).tostring() + " air_session=" + state.air_session_id.tostring() + " slash=" + state.current_slash_index.tostring() + " nonce=" + state.action_nonce.tostring());
        }
        else
        {
            state.current_slash_index = 0;
        }
        state.dash_common_passthrough_count = 0;
        state.dash_common_passthrough_logged_nonce = 0;
        state.dash_passthrough_correction_logged_nonce = 0;
        state.common_aoe_pushed_targets = {};
        state.common_aoe_push_logged_nonce = 0;
        state.last_area_stun_scan_time = 0.0;
        state.area_stun_hit_targets = {};
        state.area_stun_target_count = 0;
        state.area_stun_special_count = 0;
        state.area_stun_common_count = 0;
        state.area_stun_logged_nonce = 0;
        state.tank_area_knockback_targets = {};
        state.tank_area_knockback_verify = {};
        state.attack_hit_explosion_sound_fired = false;
        state.attack_hit_explosion_sound_nonce = 0;
        state.right_tank_push_attempted = false;
        state.right_tank_push_applied = false;
        state.right_tank_surcharge_spent = false;
        state.right_tank_target_entindex = -1;
        state.tank_control_suppressed_nonce = ((mode == "attack" || mode == "normal") ? state.action_nonce : 0);
        state.attack_boomer_tank_control_suppressed_nonce = (mode == "attack" ? state.action_nonce : 0);
        state.last_world_trace_fraction = 1.0;
        state.last_world_trace_normal = null;
        this.ClearPendingTankTarget(state);
        state.pending_tank_contact_nonce = 0;
        state.pending_tank_not_reached_nonce = 0;
        this.PrepareDashCombo(player, state, mode);
        this.Log("dash_mode nonce=" + state.action_nonce.tostring() + " mode=" + mode + " dash_submode=" + costMode + " health_cost_selected=" + this.GetDashCostForMode(costMode).tostring() + " charge_cost_selected=" + this.GetSkillChargeCost(costMode).tostring());
        if (mode == "right_dash_push")
        {
            local rightSpeed = this.Settings.dash_speed * this.Settings.XNP_GR_RIGHT_DASH_SPEED_SCALE;
            printl("[XNP GR RIGHT] dash_started ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring() + " speed=" + rightSpeed.tostring());
            local rightPitch = 0.0;
            try { rightPitch = player.EyeAngles().x; } catch (pitchError) { rightPitch = 0.0; }
            this.Log("[XNP GR RIGHT CAP] start nonce=" + state.action_nonce.tostring() + " speed=" + state.right_dash_speed_snapshot.tostring() + " cap=" + state.right_dash_cap_snapshot.tostring() + " pitch=" + rightPitch.tostring());
        }
        if (!this.IsEligibleSurvivor(player))
        {
            this.RollbackDashCost(player, state, mode, "dash_cost_incapacitated");
            if (chargeConsumedForStart) { this.RollbackSkillCharge(player, state, chargeBeforeStart, mode, "dash_cost_incapacitated"); }
            this.AbortDashAndResetTransientState(player, state, "dash_cost_incapacitated");
            return false;
        }
        if (!this.ArmSkillFallImmunity(player, state, mode, state.action_nonce, now))
        {
            this.RollbackDashCost(player, state, mode, "fall_immunity_arm_failed");
            if (chargeConsumedForStart) { this.RollbackSkillCharge(player, state, chargeBeforeStart, mode, "fall_immunity_arm_failed"); }
            this.AbortDashAndResetTransientState(player, state, "fall_immunity_arm_failed");
            return false;
        }
        if (!this.ArmSkillSelfImpactGuard(player, state, mode, state.action_nonce, now))
        {
            this.ClearSkillFallImmunity(player, "self_impact_guard_arm_failed");
            this.RollbackDashCost(player, state, mode, "self_impact_guard_arm_failed");
            if (chargeConsumedForStart) { this.RollbackSkillCharge(player, state, chargeBeforeStart, mode, "self_impact_guard_arm_failed"); }
            this.AbortDashAndResetTransientState(player, state, "self_impact_guard_arm_failed");
            return false;
        }
        if (!this.ApplyDashMovementVelocity(player, state, true))
        {
            this.ClearSkillFallImmunity(player, "dash_velocity_failed");
            this.ClearSkillSelfImpactGuard(player, "dash_velocity_failed");
            this.RollbackDashCost(player, state, mode, "dash_velocity_failed");
            if (chargeConsumedForStart) { this.RollbackSkillCharge(player, state, chargeBeforeStart, mode, "dash_velocity_failed"); }
            this.AbortDashAndResetTransientState(player, state, "dash_velocity_failed");
            return false;
        }
        this.CommitDashCostTransaction(state, state.action_nonce);
        this.StartFall98Window(player, state, mode, state.action_nonce, now);
        this.StartSkillAdrenaline(player, state, mode, now);
        if (!startedFromGround) { this.ArmFallProtection(player, state, "dash_started"); }
        this.Log("dash_trigger trigger=" + mode + " nonce=" + state.action_nonce.tostring());
        this.SetState(player, state, this.STATE_AIR_DASH, "dash_started");
        if (mode == "attack") { this.ArmAttackDashInputContext(player, state); }
        if (mode == "right_dash_push") { this.PrintCenter(player, "RIGHT DASH PUSH"); }
        else { this.PrintCenter(player, "DASH STRIKE"); }
        this.Log("dash_started nonce=" + state.action_nonce.tostring());
        if (mode == "normal") { this.ProcessNormalDashStartControlPulse(player, state); }
        if (mode == "attack") { this.ApplyGRDashFrontAOE(player, state, forward); }
        if (startedFromGround && this.Settings.ground_dash_use_existing_area_pulse)
        {
            if (mode == "attack")
            {
                this.ProcessDashSweep(player, state);
                this.ProcessDashAreaPulse(player, state, state.action_nonce, state.dash_mode);
                this.ProcessCommonAOEPushForStep(player, state);
            }
            else if (mode == "right_dash_push")
            {
                this.ProcessRightDashLineSweep(player, state);
                this.ProcessDashAreaPulse(player, state, state.action_nonce, state.dash_mode);
            }
        }
        if (state.dash_finish_requested)
        {
            this.FinishGRDashStrike(player, state, state.dash_finish_reason);
        }
        if (state.pending_skill_activation_token != "")
        {
            state.last_started_skill_activation_token = state.pending_skill_activation_token;
        }
        return true;
    },

    function ProcessDash(player, state, now)
    {
        if (state.state_name != this.STATE_AIR_DASH) { return; }
        if (state.ground_airborne_coast_active) { return; }
        if (!this.IsEligibleForAirSkill(player))
        {
            this.AbortDashAndResetTransientState(player, state, "invalid");
            return;
        }
        local origin = this.GetOriginSafe(player);
        if (origin == null)
        {
            this.AbortDashAndResetTransientState(player, state, "no_origin");
            return;
        }
        if (this.UpdateRightDashPathBudget(player, state, origin, now)) { return; }
        if (this.IsRightDashPushMode(state) && state.right_dash_until > 0.0 && now >= state.right_dash_until)
        {
            this.FinishGRDashStrike(player, state, "right_dash_timeout");
            return;
        }
        local dashDuration = state.dash_duration_snapshot;
        if (dashDuration <= 0.0) { dashDuration = this.GetDashDurationForMode(state.dash_mode); }
        if ((now - state.dash_start_time) > dashDuration)
        {
            this.LogPendingTankNotReached(player, state, "duration");
            this.FinishGRDashStrike(player, state, "duration");
            return;
        }
        local dashMaxDistance = state.dash_max_distance_snapshot;
        if (dashMaxDistance <= 0.0) { dashMaxDistance = this.GetDashMaxDistanceForMode(state.dash_mode); }
        if (state.dash_start_origin != null && this.VectorLength(origin - state.dash_start_origin) >= dashMaxDistance)
        {
            this.LogPendingTankNotReached(player, state, "max_distance");
            this.FinishGRDashStrike(player, state, "max_distance");
            return;
        }
        local next = origin + Vector(state.dash_direction.x * 48.0, state.dash_direction.y * 48.0, state.dash_direction.z * 48.0);
        if (this.GRTraceBlockedByWorld(origin + Vector(0, 0, 32), next + Vector(0, 0, 32), player, state))
        {
            this.MarkSkillSelfImpactWorldBlocked(player, state, now, origin, next);
            if (state.dash_started_from_ground && this.Settings.ground_dash_use_existing_area_pulse)
            {
                state.dash_previous_origin = state.dash_current_origin;
                state.dash_current_origin = origin;
                if (this.IsDashAttackMode(state))
                {
                    this.ProcessDashSweep(player, state);
                    this.ProcessDashAreaPulse(player, state, state.action_nonce, state.dash_mode);
                    this.ProcessCommonAOEPushForStep(player, state);
                }
                else if (this.IsRightDashPushMode(state))
                {
                    this.ProcessRightDashLineSweep(player, state);
                    this.ProcessDashAreaPulse(player, state, state.action_nonce, state.dash_mode);
                }
            }
            if (this.TryApplyDashWallSlide(player, state))
            {
                this.LogPendingTankNotReached(player, state, "wall_slide");
                this.FinishGRDashStrike(player, state, "wall_slide");
                return;
            }
            this.Log("dash_world_blocked nonce=" + state.action_nonce.tostring() + " fraction=" + state.last_world_trace_fraction.tostring());
            this.LogPendingTankNotReached(player, state, "wall");
            this.FinishGRDashStrike(player, state, "wall");
            return;
        }
        state.dash_previous_origin = state.dash_current_origin;
        state.dash_current_origin = origin;
        state.pending_tank_step_start = state.dash_previous_origin;
        state.pending_tank_step_end = state.dash_current_origin;
        if (state.dash_start_origin != null)
        {
            state.dash_travelled_distance = this.VectorLength(origin - state.dash_start_origin);
        }
        state.attack_dash_context_dash_last_origin = state.dash_current_origin;
        state.attack_dash_context_dash_travelled = state.dash_travelled_distance;
        this.UpdateLastSafeDashOrigin(player, state, origin);
        if (this.IsDashAttackMode(state))
        {
            this.ProcessDashSweep(player, state);
            this.ProcessDashAreaPulse(player, state, state.action_nonce, state.dash_mode);
            this.ProcessCommonAOEPushForStep(player, state);
        }
        else if (this.IsRightDashPushMode(state))
        {
            this.ProcessRightDashLineSweep(player, state);
            this.ProcessDashAreaPulse(player, state, state.action_nonce, state.dash_mode);
        }
        if (this.TryConfirmPendingTankContact(player, state)) { return; }
        if (state.state_name != this.STATE_AIR_DASH) { return; }
        if (state.dash_finish_requested)
        {
            this.FinishGRDashStrike(player, state, state.dash_finish_reason);
            return;
        }
        this.TryInfectedPhysicsPassthrough(player, state, origin, next);
        if (this.IsRightDashPushMode(state))
        {
            local postPassthroughOrigin = this.GetOriginSafe(player);
            if (this.UpdateRightDashPathBudget(player, state, postPassthroughOrigin, now)) { return; }
        }
        if (state.dash_started_from_ground && state.dash_submode == "ground_normal" && now <= state.dash_ground_drive_until && state.dash_travelled_distance < state.dash_ground_max_distance_snapshot)
        {
            this.ApplyVelocity(player, Vector(state.dash_ground_direction_snapshot.x * state.dash_ground_speed_snapshot, state.dash_ground_direction_snapshot.y * state.dash_ground_speed_snapshot, this.ReadVelocityVector(player).z));
        }
        else
        {
            this.ApplyDashMovementVelocity(player, state, false);
        }
    },

    function ProcessThirdSlashFinisherWave(player, state, nonce)
    {
        if (!this.Settings.XNP_GR_THIRD_SLASH_FINISHER_ENABLE) { return 0; }
        if (state == null || nonce <= 0) { return 0; }
        if (state.third_slash_finisher_nonce == nonce) { return 0; }
        if (state.dash_mode != "attack" || state.current_slash_index != 3 || !state.slash_qualified_this_dash) { return 0; }
        state.third_slash_finisher_nonce = nonce;
        local origin = state.dash_current_origin;
        if (origin == null) { origin = this.GetOriginSafe(player); }
        if (origin == null) { return 0; }
        local radius = this.Settings.dash_area_stun_radius * this.Settings.XNP_GR_THIRD_SLASH_RADIUS_SCALE;
        local targets = this.GetAllDamageTargetsNear(origin, radius);
        local affected = 0;
        foreach (target in targets)
        {
            local targetType = this.GetDashAreaTargetType(target);
            if (targetType == "invalid") { continue; }
            local targetIndex = this.GetEntityIndexSafe(target);
            if (targetIndex < 0) { continue; }
            local tutorialKey = this.GetDashAreaDedupKey(nonce, targetIndex);
            if (tutorialKey in state.tutorial_range_push_targets) { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null) { continue; }
            if (this.VectorLength(center - origin) > radius) { continue; }
            if (targetType == "common")
            {
                this.ApplyDirectionalLaunch(player, target, targetType, "third_slash_finisher", nonce, state);
                this.RegisterDashDamageContext(player, target, nonce);
                this.ApplyDamageToTarget(target, player, this.Settings.XNP_GR_THIRD_SLASH_COMMON_DAMAGE);
            }
            else
            {
                if (this.IsHeavyDashControlTarget(targetType))
            {
                if (this.IsQualifiedSkillFxTarget(target))
                    {
                        this.PlayDashSkillImpactFX(player, target, targetType, nonce, "attack");
                        this.RegisterPrimarySkillSparkCandidate(player, target, targetType, nonce, "attack_area", state.dash_previous_origin, state.dash_current_origin);
                    }
                    state.tutorial_range_push_targets[tutorialKey] <- true;
                    affected += 1;
                    continue;
                }
                this.ApplyTutorialInfectedRangePush(target, state.dash_direction);
                this.ApplyDashAreaStun(player, target, targetType, nonce, "attack");
                if (this.IsQualifiedSkillFxTarget(target))
                {
                    this.PlayDashSkillImpactFX(player, target, targetType, nonce, "attack");
                    this.RegisterPrimarySkillSparkCandidate(player, target, targetType, nonce, "attack_area", state.dash_previous_origin, state.dash_current_origin);
                }
            }
            state.tutorial_range_push_targets[tutorialKey] <- true;
            affected += 1;
        }
        this.Log("[XNP GR FINISHER] third_slash_wave nonce=" + nonce.tostring() + " affected=" + affected.tostring());
        return affected;
    },
    function ShouldEnterChainHoldAfterSlash(player, state, now, reason)
    {
        if (state == null || state.dash_mode != "attack") { return false; }
        if (reason == "landed") { return false; }
        if (!state.slash_qualified_this_dash) { return false; }
        if (this.Settings.skill_chain_requires_skill_key_held && !state.skill_key_down) { return false; }
        if (state.skill_key_released_during_dash) { return false; }
        if (state.air_session_attack_count >= this.Settings.skill_air_session_max_attack_dashes.tointeger())
        {
            this.Log("[XNP GR CHAIN] chain_finished ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=max_three");
            return false;
        }
        if (!this.IsSkillAirborneConfirmed(player, state, now)) { return false; }
        if (!this.HasSkillChargeQuiet(state, "attack")) { return false; }
        return true;
    },

    function FinishGRDashStrike(player, state, reason)
    {
        if (state == null || state.dash_finish_done || state.dash_aborted || state.action_nonce <= 0) { return; }
        local finishingGroundCoast = state.ground_airborne_coast_active || state.ground_airborne_coast_finishing;
        if (!this.IsEligibleSurvivor(player))
        {
            this.AbortDashAndResetTransientState(player, state, "finish_invalid");
            return;
        }
        state.dash_finish_done = true;
        state.skill_busy = false;
        state.active_dash_nonce = 0;
        state.pending_cost_nonce = 0;
        this.PreserveRecentAttackDashContext(player, state, reason);
        if (reason != "tank_contact_impact")
        {
            this.LogPendingTankNotReached(player, state, reason);
        }
        local finishOrigin = this.GetOriginSafe(player);
        if (finishOrigin != null)
        {
            if (state.dash_current_origin != null)
            {
                state.dash_previous_origin = state.dash_current_origin;
            }
            state.dash_current_origin = finishOrigin;
        }
        else if (state.dash_current_origin == null)
        {
            state.dash_current_origin = state.dash_previous_origin;
        }
        if (this.IsDashAttackMode(state)) { this.ProcessDashSweep(player, state); }
        else if (this.IsRightDashPushMode(state))
        {
            this.ProcessRightDashLineSweep(player, state);
            this.ProcessRightDashFinalPathCatch(player, state);
        }
        if (this.IsDashAttackMode(state)) { this.ProcessThirdSlashFinisherWave(player, state, state.action_nonce); }
        this.FlushPrimarySkillSpark(player, state, state.action_nonce);
        if (this.IsDashAttackMode(state)) { this.FinishDashCombo(player, state, reason); }
        if (state.state_name == this.STATE_AIR_DASH && !this.IsRightDashPushMode(state) && !finishingGroundCoast) { this.ApplyPostDashBrake(player, state, reason); }
        if (!finishingGroundCoast) { this.ApplyPostDashOverlapEscape(player, state, reason); }
        if (this.IsRightDashPushMode(state)) { this.StopRightDashResidualVelocity(player, state, reason, true); }
        if (!state.dash_started_from_ground && this.IsEligibleSurvivor(player)) { this.ArmFallProtection(player, state, "dash_finished"); }
        this.HideOverlay(player, state);
        this.PrintCenter(player, "DASH STRIKE");
        this.Log("dash_completed nonce=" + state.action_nonce.tostring() + " trigger=" + state.dash_trigger_source + " reason=" + reason + " hit_count=" + state.action_hit_count.tostring() + " special_count=" + state.action_special_count.tostring());
        if (this.IsRightDashPushMode(state))
        {
            local rightDistance = 0.0;
            if (state.dash_start_origin != null && finishOrigin != null) { rightDistance = this.VectorLength(finishOrigin - state.dash_start_origin); }
            printl("[XNP GR RIGHT] dash_completed ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring() + " reason=" + reason + " distance=" + rightDistance.tostring());
        }
        if (this.IsRightDashPushMode(state)) { state.right_dash_until = 0.0; }
        this.ExtendSkillAdrenalinePost(player, state, state.dash_mode, this.GetCurrentTime());
        state.air_action_spent = true;
        state.dash_started_for_current_cycle = false;
        state.attack_input_consumed = false;
        if (this.IsRightDashPushMode(state)) { state.right_dash_latched = false; }
        if (state.dash_started_from_ground)
        {
            if (finishingGroundCoast)
            {
                this.ClearGroundAirborneCoastState(state);
                this.ResetGroundHorizontalDashTransaction(state, "coast_finished_" + reason);
                state.ground_airborne_coast_finishing = false;
            }
            state.air_action_spent = false;
            state.dash_started_from_ground = false;
            this.SetState(player, state, this.STATE_GROUND_IDLE, "ground_dash_completed_" + reason);
            return;
        }
        if (this.ShouldEnterChainHoldAfterSlash(player, state, this.GetCurrentTime(), reason))
        {
            state.air_action_spent = false;
            this.EnterAirHold(player, state, this.GetCurrentTime(), true);
            return;
        }
        if (reason == "landed") { this.SetState(player, state, this.STATE_GROUND_IDLE, "dash_completed_landed"); }
        else { this.SetState(player, state, this.STATE_AIR_SPENT, "dash_completed_" + reason); }
    },

    function IsEligibleForAirSkill(player)
    {
        local weapon = this.GetActiveWeapon(player);
        return this.IsEligibleSurvivor(player) && !this.IsOnLadder(player) && this.IsMeleeWeapon(weapon);
    },

    function EnterAirHold(player, state, now, chainMode)
    {
        state.hold_cycle_id += 1;
        state.hold_charge_started_at = now;
        state.hold_auto_dash_at = 0.0;
        state.dash_started_for_current_cycle = false;
        state.attack_input_consumed = false;
        local targetState = this.STATE_AIR_HOLD;
        local reason = "air_hold_started";
        local slowFallReason = "air_hold";
        if (chainMode)
        {
            targetState = this.STATE_AIR_HOLD_CHAIN;
            reason = "chain_hold_started";
            slowFallReason = "air_hold_chain";
        }
        this.SetState(player, state, targetState, reason);
        this.EnableSlowFall(player, state, slowFallReason);
        this.ArmFallProtection(player, state, slowFallReason);
        this.ShowOverlay(player, state);
        local nextSlash = state.air_session_attack_count + 1;
        this.PrintCenter(player, "GHOST WALK\nRELEASE SHIFT: DASH / LMB: ATTACK DASH");
        if (chainMode)
        {
            this.Log("[XNP GR CHAIN] chain_hold_entered ent=" + this.GetEntityIndexSafe(player).tostring() + " next_slash=" + nextSlash.tostring());
        }
        else
        {
            this.Log("air_hold_started");
        }
    },

    function LeaveAirHold(player, state, reason)
    {
        if (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN)
        {
            this.Log("air_hold_ended reason=" + reason);
        }
        this.DisableSlowFall(player, state, reason);
        this.HideOverlay(player, state);
        this.ClearCenter(player);
    },

    function StopHoldLoop(player, state, reason)
    {
        if (state == null || !state.hold_loop_active) { return; }
        state.hold_loop_active = false;
        state.hold_rearm_at = 0.0;
        this.Log("hold_loop_stopped ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
    },

    function ResetAirSessionOnLanding(player, state)
    {
        if (state.state_name == this.STATE_AIR_DASH)
        {
            this.FinishGRDashStrike(player, state, "landed");
        }
        this.ResolvePendingRightHeavyTransactions(player, state, this.GetCurrentTime(), "landing_reset");
        if (!state.was_on_ground)
        {
            this.Log("landed air_session=" + state.air_session_nonce.tostring());
        }
        state.landed_event_consumed = true;
        state.air_session_active = false;
        state.air_session_id = 0;
        state.air_session_attack_count = 0;
        state.held_air_activation_consumed = false;
        state.held_air_activation_session_id = 0;
        state.held_air_activation_entered_at = 0.0;
        state.dash_started_from_ground = false;
        state.airborne_candidate_since = 0.0;
        state.airborne_confirmed_at = 0.0;
        state.airborne_consecutive_ticks = 0;
        state.is_authoritatively_grounded = true;
        this.ClearPendingJumpSkillPress(state);
        state.aerial_chain_available = false;
        state.aerial_chain_charges = 0;
        state.aerial_chain_expires_at = 0.0;
        state.aerial_chain_dash_free = false;
        this.BeginFallProtectionGroundGrace(player, state);
        state.air_action_spent = false;
        state.action_nonce = 0;
        state.action_hit_count = 0;
        state.action_special_count = 0;
        state.current_slash_index = 0;
        state.slash_qualified_this_dash = false;
        state.slash_qualified_target = -1;
        state.slash_qualified_type = "";
        state.skill_key_released_during_dash = false;
        state.attack2_key_down = false;
        state.attack2_key_was_down = false;
        state.previousAttack2Down = false;
        state.duck_key_down = false;
        state.target_hit_entindices = {};
        state.attack_common_kill_targets = {};
        state.natural_push_targets = {};
        state.tutorial_range_push_targets = {};
        state.tutorial_range_push_last_scan_time = 0.0;
        state.primary_spark_candidate = null;
        state.primary_spark_played_nonce = 0;
        state.left_dash_teammate_contacts = {};
        state.normal_start_control_targets = {};
        state.normal_start_control_pulse_nonce = 0;
        state.right_line_sweep_targets = {};
        state.right_line_sweep_logged_nonce = 0;
        state.right_line_rejection_logged = {};
        state.right_dash_path_points = [];
        state.right_dash_path_distance = 0.0;
        state.right_dash_previous_budget_origin = null;
        state.right_dash_cap_snapshot = 0.0;
        state.right_dash_speed_snapshot = 0.0;
        state.right_dash_hard_deadline = 0.0;
        state.right_target_previous_origins = {};
        state.right_final_path_catch_nonce = 0;
        state.right_heavy_verify = {};
        state.right_heavy_safe_displacement_targets = {};
        state.air_shove_hit_targets = {};
        state.common_blast_trigger_keys = {};
        state.common_blast_damage_targets = {};
        state.rock_melee_window_attack_id = 0;
        state.rock_melee_window_until = 0.0;
        state.rock_melee_next_scan_at = 0.0;
        state.rock_melee_scan_count = 0;
        state.rock_melee_processed = {};
        state.rock_melee_active = false;
        state.rock_melee_complete_logged = false;
        state.rock_melee_previous_origins = {};
        state.rock_melee_previous_velocities = {};
        state.rock_melee_first_seen_at = {};
        state.rock_melee_probe_logged = {};
        state.rock_melee_enum_logged = {};
        state.rock_melee_enum_seen_ids = {};
        state.rock_melee_next_probe_at = 0.0;
        state.rock_melee_previous_swing_start = null;
        state.rock_melee_previous_swing_end = null;
        state.rock_melee_entities_seen = 0;
        state.rock_melee_candidate_count = 0;
        state.rock_melee_intersection_count = 0;
        state.rock_melee_destroyed_count = 0;
        state.rock_entity_destroyed_count = 0;
        state.rock_parry_success_count = 0;
        state.rock_parry_player_failure_count = 0;
        state.rock_melee_confirmed_contact_count = 0;
        state.rock_melee_remove_failures = 0;
        state.rock_melee_pending_verify = 0;
        state.right_dash_latched = false;
        state.right_dash_nonce = 0;
        state.right_dash_until = 0.0;
        state.dash_previous_origin = null;
        state.dash_current_origin = null;
        state.dash_direction = null;
        state.dash_start_origin = null;
        state.dash_travelled_distance = 0.0;
        state.dash_start_time = 0.0;
        state.dash_trigger_source = "";
        state.dash_mode = "";
        state.dash_finish_done = false;
        state.dash_finish_requested = false;
        state.dash_finish_reason = "";
        state.dash_started_for_current_cycle = false;
        state.dash_started_from_ground = false;
        state.attack_input_consumed = false;
        state.dash_cost_applied = false;
        state.dash_cost_amount_applied = 0.0;
        state.dash_cost_health_before = 0;
        state.dash_cost_buffer_before = 0.0;
        state.dash_cost_buffer_after = 0.0;
        state.dash_cost_temp_spent = 0.0;
        state.dash_cost_hp_spent = 0;
        state.dash_cost_source = "";
        state.pending_cost_nonce = 0;
        state.active_dash_nonce = 0;
        state.skill_busy = false;
        state.dash_aborted = false;
        state.ground_activation_consumed = false;
        state.ground_activation_press_serial = 0;
        state.dash_common_passthrough_count = 0;
        state.dash_common_passthrough_logged_nonce = 0;
        state.dash_passthrough_correction_logged_nonce = 0;
        state.common_aoe_pushed_targets = {};
        state.common_aoe_push_logged_nonce = 0;
        state.last_area_stun_scan_time = 0.0;
        state.area_stun_hit_targets = {};
        state.area_stun_target_count = 0;
        state.area_stun_special_count = 0;
        state.area_stun_common_count = 0;
        state.area_stun_logged_nonce = 0;
        state.last_world_trace_fraction = 1.0;
        state.last_world_trace_normal = null;
        state.tank_knockback_nonce = 0;
        state.tank_knockback_failed_reasons = {};
        if (!state.skill_key_down)
        {
            this.StopHoldLoop(player, state, "key_released");
        }
        else
        {
            state.hold_rearm_at = 0.0;
        }
        this.HideOverlay(player, state);
        this.ClearCenter(player);
        this.SetState(player, state, this.STATE_GROUND_IDLE, "landed");
    },

    function AbortDashAndResetTransientState(player, state, reason)
    {
        if (state == null) { return; }
        local abortingGroundCoast = state.ground_airborne_coast_active || state.ground_airborne_coast_finishing;
        if (state.dash_cost_applied && !abortingGroundCoast) { this.RollbackDashCost(player, state, state.dash_mode, "abort_" + reason); }
        local oldNonce = state.action_nonce;
        state.dash_aborted = true;
        if (oldNonce > 0)
        {
            this.Log("dash_aborted nonce=" + oldNonce.tostring() + " reason=" + reason);
            this.FlushPrimarySkillSpark(player, state, oldNonce);
        }
        if (oldNonce > 0 && !this.IsRightDashPushMode(state) && !abortingGroundCoast) { this.ApplyPostDashBrake(player, state, reason); }
        if (oldNonce > 0 && this.IsRightDashPushMode(state)) { this.StopRightDashResidualVelocity(player, state, "abort_" + reason, true); }
        this.DisableSlowFall(player, state, "dash_aborted");
        this.HideOverlay(player, state);
        this.ClearCenter(player);
        state.action_nonce = 0;
        state.action_hit_count = 0;
        state.action_special_count = 0;
        state.target_hit_entindices = {};
        state.attack_common_kill_targets = {};
        state.natural_push_targets = {};
        state.tutorial_range_push_targets = {};
        state.tutorial_range_push_last_scan_time = 0.0;
        state.primary_spark_candidate = null;
        state.primary_spark_played_nonce = 0;
        state.left_dash_teammate_contacts = {};
        state.normal_start_control_targets = {};
        state.normal_start_control_pulse_nonce = 0;
        state.right_line_sweep_targets = {};
        state.right_line_sweep_logged_nonce = 0;
        state.right_line_rejection_logged = {};
        state.right_dash_path_points = [];
        state.right_dash_path_distance = 0.0;
        state.right_dash_previous_budget_origin = null;
        state.right_dash_cap_snapshot = 0.0;
        state.right_dash_speed_snapshot = 0.0;
        state.right_dash_hard_deadline = 0.0;
        state.right_target_previous_origins = {};
        state.right_final_path_catch_nonce = 0;
        this.AbortPendingRightHeavyTransactions(player, state, "dash_abort");
        state.right_heavy_verify = {};
        state.right_heavy_safe_displacement_targets = {};
        state.air_shove_hit_targets = {};
        state.common_blast_trigger_keys = {};
        state.common_blast_damage_targets = {};
        state.right_dash_nonce = 0;
        state.right_dash_until = 0.0;
        state.dash_previous_origin = null;
        state.dash_current_origin = null;
        state.dash_direction = null;
        state.dash_start_origin = null;
        state.dash_start_time = 0.0;
        state.dash_trigger_source = "";
        state.dash_mode = "";
        state.dash_finish_done = true;
        state.dash_finish_requested = false;
        state.dash_finish_reason = "";
        state.dash_cost_applied = false;
        state.dash_cost_amount_applied = 0.0;
        state.dash_cost_health_before = 0;
        state.dash_cost_buffer_before = 0.0;
        state.dash_cost_buffer_after = 0.0;
        state.dash_cost_temp_spent = 0.0;
        state.dash_cost_hp_spent = 0;
        state.dash_cost_source = "";
        state.pending_cost_nonce = 0;
        state.active_dash_nonce = 0;
        state.skill_busy = false;
        state.dash_started_for_current_cycle = false;
        state.dash_started_from_ground = false;
        state.attack_input_consumed = false;
        this.ClearAttackDashInputContext(state);
        state.dash_common_passthrough_count = 0;
        state.dash_common_passthrough_logged_nonce = 0;
        state.dash_passthrough_correction_logged_nonce = 0;
        state.common_aoe_pushed_targets = {};
        state.common_aoe_push_logged_nonce = 0;
        state.last_area_stun_scan_time = 0.0;
        state.area_stun_hit_targets = {};
        state.area_stun_target_count = 0;
        state.area_stun_special_count = 0;
        state.area_stun_common_count = 0;
        state.area_stun_logged_nonce = 0;
        state.last_world_trace_fraction = 1.0;
        state.last_world_trace_normal = null;
        if (abortingGroundCoast)
        {
            this.Log("[XNP GR GROUND COAST] stopped nonce=" + oldNonce.tostring() + " reason=" + reason);
            this.ClearGroundAirborneCoastState(state);
            this.ResetGroundHorizontalDashTransaction(state, "coast_aborted_" + reason);
            state.ground_airborne_coast_finishing = false;
        }
        this.ClearTankImpactState(state);
        this.SetState(player, state, this.STATE_GROUND_IDLE, "dash_aborted_" + reason);
    },

    function GetAdjustedCooldownValue(nextAttack, now)
    {
        if (nextAttack == null || nextAttack <= now) { return null; }
        local interval = nextAttack - now;
        if (interval <= 0.0 || interval > 5.0) { return null; }
        local newInterval = interval / this.Settings.melee_speed_multiplier;
        if (newInterval < this.Settings.melee_speed_min_interval) { newInterval = this.Settings.melee_speed_min_interval; }
        local adjusted = now + newInterval;
        if (adjusted >= nextAttack) { return null; }
        return adjusted;
    },

    function StartRockMeleeWindow(player, state, now)
    {
        if (!this.Settings.XNP_GR_ROCK_BREAK_ENABLED || state == null || state.melee_attack_serial <= 0) { return; }
        if (state.melee_window_started_token == state.melee_swing_active_token) { return; }
        state.melee_window_started_token = state.melee_swing_active_token;
        state.rock_melee_window_attack_id = state.melee_attack_serial;
        state.rock_melee_window_until = now + this.Settings.XNP_GR_ROCK_MELEE_WINDOW_SECONDS;
        state.rock_melee_next_scan_at = now;
        state.rock_melee_scan_count = 0;
        state.rock_melee_processed = {};
        state.rock_melee_active = true;
        state.rock_melee_complete_logged = false;
        state.rock_melee_previous_origins = {};
        state.rock_melee_previous_velocities = {};
        state.rock_melee_first_seen_at = {};
        state.rock_melee_probe_logged = {};
        state.rock_melee_enum_logged = {};
        state.rock_melee_enum_seen_ids = {};
        state.rock_melee_next_probe_at = now;
        state.rock_melee_previous_swing_start = null;
        state.rock_melee_previous_swing_end = null;
        state.rock_melee_entities_seen = 0;
        state.rock_melee_candidate_count = 0;
        state.rock_melee_intersection_count = 0;
        state.rock_melee_destroyed_count = 0;
        state.rock_entity_destroyed_count = 0;
        state.rock_parry_success_count = 0;
        state.rock_parry_player_failure_count = 0;
        state.rock_melee_confirmed_contact_count = 0;
        state.rock_melee_remove_failures = 0;
        state.rock_melee_pending_verify = 0;
        this.Log("[XNP GR ROCK] melee_window_started attack_id=" + state.rock_melee_window_attack_id.tostring() + " duration=" + this.Settings.XNP_GR_ROCK_MELEE_WINDOW_SECONDS.tostring() + " interval=" + this.Settings.XNP_GR_ROCK_SCAN_INTERVAL.tostring());
    },

    function GetEntityOwnerSafe(entity)
    {
        if (!this.IsUsableEntity(entity)) { return null; }
        local owner = null;
        try { owner = entity.GetOwnerEntity(); } catch (error) { owner = null; }
        if (this.IsUsableEntity(owner)) { return owner; }
        try { owner = NetProps.GetPropEntity(entity, "m_hOwnerEntity"); } catch (error2) { owner = null; }
        if (this.IsUsableEntity(owner)) { return owner; }
        try { owner = NetProps.GetPropEntity(entity, "m_hThrower"); } catch (error3) { owner = null; }
        if (this.IsUsableEntity(owner)) { return owner; }
        return null;
    },

    function IsGeneratedRockDebris(entity)
    {
        local index = this.GetEntityIndexSafe(entity);
        return index >= 0 && index in this.RockDebrisEntityIds;
    },

    function LogRockVelocityEvidence(data, rockIndex, velocity, observed, observedValid, apiValid, now, reason)
    {
        if (data == null) { return; }
        local stationary = !observedValid && !apiValid;
        local sourceChanged = !("last_velocity_evidence_source" in data) || data.last_velocity_evidence_source != data.velocity_source;
        local validChanged = !("last_velocity_evidence_valid" in data) || data.last_velocity_evidence_valid != data.velocity_valid;
        local stationaryChanged = !("last_velocity_evidence_stationary" in data) || data.last_velocity_evidence_stationary != stationary;
        local lastAt = "last_velocity_evidence_at" in data ? data.last_velocity_evidence_at : 0.0;
        local finalCleanup = reason == "cleanup";
        if (reason != "registered" && !finalCleanup && !sourceChanged && !validChanged && !stationaryChanged && (now - lastAt) < 0.25) { return; }
        data.last_velocity_evidence_at = now;
        data.last_velocity_evidence_source = data.velocity_source;
        data.last_velocity_evidence_valid = data.velocity_valid;
        data.last_velocity_evidence_stationary = stationary;
        this.Log("[XNP GR ROCK] velocity_evidence rock=" + rockIndex.tostring() + " event=" + reason + " entity_velocity_api=" + this.VectorToLog(velocity) + " netprop_velocity=" + this.VectorToLog(velocity) + " observed_displacement_velocity=" + this.VectorToLog(observed) + " rock_velocity_source=" + data.velocity_source + " rock_velocity_valid=" + data.velocity_valid.tostring() + " rock_velocity_disagreement=" + (observedValid && apiValid && this.VectorLength(observed - velocity) > 20.0).tostring());
    },

    function UpdateActiveTankRockRegistry(now)
    {
        if (!this.Settings.XNP_GR_ROCK_BREAK_ENABLED || now < this.RockRegistryNextScanAt) { return; }
        this.RockRegistryNextScanAt = now + this.Settings.XNP_GR_ROCK_REGISTRY_INTERVAL;
        local seen = {};
        local rock = null;
        while ((rock = Entities.FindByClassname(rock, "tank_rock")) != null)
        {
            if (!this.IsUsableEntity(rock)) { continue; }
            local rockIndex = this.GetEntityIndexSafe(rock);
            local origin = this.GetOriginSafe(rock);
            if (rockIndex < 0 || origin == null) { continue; }
            local velocity = this.ReadVelocityVector(rock);
            local owner = this.GetEntityOwnerSafe(rock);
            seen[rockIndex] <- true;
            if (!(rockIndex in this.ActiveTankRocks))
            {
                this.ActiveTankRocks[rockIndex] <-
                {
                    entindex = rockIndex,
                    entity = rock,
                    current_origin = origin,
                    previous_origin = origin,
                    velocity = Vector(0.0, 0.0, 0.0),
                    previous_velocity = Vector(0.0, 0.0, 0.0),
                    entity_velocity_api = velocity,
                    netprop_velocity = velocity,
                    observed_displacement_velocity = Vector(0.0, 0.0, 0.0),
                    observed_delta_time = 0.0,
                    velocity_source = "stationary_test_pending",
                    velocity_valid = false,
                    first_seen_time = now,
                    last_seen_time = now,
                    last_velocity_evidence_at = 0.0,
                    last_velocity_evidence_source = "",
                    last_velocity_evidence_valid = false,
                    last_velocity_evidence_stationary = true,
                    owner = owner,
                    processed = false,
                };
                this.LogRockVelocityEvidence(this.ActiveTankRocks[rockIndex], rockIndex, velocity, Vector(0.0, 0.0, 0.0), false, false, now, "registered");
            }
            else
            {
                local data = this.ActiveTankRocks[rockIndex];
                data.previous_origin = data.current_origin;
                data.previous_velocity = data.velocity;
                local elapsed = now - data.last_seen_time;
                local observed = Vector(0.0, 0.0, 0.0);
                if (elapsed > 0.0001)
                {
                    observed = Vector((origin.x - data.current_origin.x) / elapsed, (origin.y - data.current_origin.y) / elapsed, (origin.z - data.current_origin.z) / elapsed);
                }
                local apiSentinel = velocity != null && velocity.x == -1.0 && velocity.y == -1.0 && velocity.z == -1.0;
                local observedValid = this.VectorLength(observed) > 0.01;
                local apiValid = velocity != null && !apiSentinel && this.VectorLength(velocity) > 0.01;
                data.current_origin = origin;
                data.entity_velocity_api = velocity;
                data.netprop_velocity = velocity;
                data.observed_displacement_velocity = observed;
                data.observed_delta_time = elapsed;
                data.velocity = Vector(0.0, 0.0, 0.0);
                data.velocity_source = "stationary_test_rock";
                if (apiValid)
                {
                    data.velocity = velocity;
                    data.velocity_source = "entity_velocity_api";
                }
                if (observedValid)
                {
                    data.velocity = observed;
                    data.velocity_source = "observed_displacement_velocity";
                }
                data.velocity_valid = observedValid || apiValid;
                data.entity = rock;
                data.owner = owner;
                data.last_seen_time = now;
                this.LogRockVelocityEvidence(data, rockIndex, velocity, observed, observedValid, apiValid, now, "update");
            }
        }
        local removed = [];
        foreach (rockIndex, data in this.ActiveTankRocks)
        {
            if (!(rockIndex in seen) || !this.IsUsableEntity(data.entity))
            {
                removed.append(rockIndex);
            }
        }
        foreach (rockIndex in removed)
        {
            local reason = "entity_invalid";
            if (rockIndex in this.ActiveTankRocks && this.ActiveTankRocks[rockIndex].processed) { reason = "processed"; }
            if (rockIndex in this.ActiveTankRocks)
            {
                local removedData = this.ActiveTankRocks[rockIndex];
                this.LogRockVelocityEvidence(removedData, rockIndex, removedData.entity_velocity_api, removedData.observed_displacement_velocity, removedData.velocity_valid, removedData.velocity_valid, now, "cleanup");
            }
            this.Log("[XNP GR ROCK REG] removed rock=" + rockIndex.tostring() + " reason=" + reason);
            delete this.ActiveTankRocks[rockIndex];
        }
    },

    function ClearActiveTankRockRegistry(reason)
    {
        foreach (rockIndex, data in this.ActiveTankRocks)
        {
            this.LogRockVelocityEvidence(data, rockIndex, data.entity_velocity_api, data.observed_displacement_velocity, data.velocity_valid, data.velocity_valid, this.GetCurrentTime(), "cleanup");
            this.Log("[XNP GR ROCK REG] removed rock=" + rockIndex.tostring() + " reason=" + reason);
        }
        this.ActiveTankRocks = {};
        this.RockRegistryNextScanAt = 0.0;
    },

    function IsLiveTankRock(entity, state, now)
    {
        if (!this.IsUsableEntity(entity) || state == null || this.GetClassname(entity) != "tank_rock") { return false; }
        local index = this.GetEntityIndexSafe(entity);
        if (index < 0 || index in this.ProcessedRockEntityIds) { return false; }
        if (!(index in this.ActiveTankRocks)) { return false; }
        return !this.ActiveTankRocks[index].processed;
    },

    function DistanceSegmentToSegment(p1, q1, p2, q2)
    {
        local epsilon = 0.0001;
        local u = q1 - p1;
        local v = q2 - p2;
        local w = p1 - p2;
        local a = this.DotProduct(u, u);
        local b = this.DotProduct(u, v);
        local c = this.DotProduct(v, v);
        local d = this.DotProduct(u, w);
        local e = this.DotProduct(v, w);
        local denominator = (a * c) - (b * b);
        local sNumerator = denominator;
        local sDenominator = denominator;
        local tNumerator = denominator;
        local tDenominator = denominator;
        if (denominator < epsilon)
        {
            sNumerator = 0.0;
            sDenominator = 1.0;
            tNumerator = e;
            tDenominator = c;
        }
        else
        {
            sNumerator = (b * e) - (c * d);
            tNumerator = (a * e) - (b * d);
            if (sNumerator < 0.0)
            {
                sNumerator = 0.0;
                tNumerator = e;
                tDenominator = c;
            }
            else if (sNumerator > sDenominator)
            {
                sNumerator = sDenominator;
                tNumerator = e + b;
                tDenominator = c;
            }
        }
        if (tNumerator < 0.0)
        {
            tNumerator = 0.0;
            if ((0.0 - d) < 0.0)
            {
                sNumerator = 0.0;
            }
            else if ((0.0 - d) > a)
            {
                sNumerator = sDenominator;
            }
            else
            {
                sNumerator = 0.0 - d;
                sDenominator = a;
            }
        }
        else if (tNumerator > tDenominator)
        {
            tNumerator = tDenominator;
            if (((0.0 - d) + b) < 0.0)
            {
                sNumerator = 0.0;
            }
            else if (((0.0 - d) + b) > a)
            {
                sNumerator = sDenominator;
            }
            else
            {
                sNumerator = (0.0 - d) + b;
                sDenominator = a;
            }
        }
        local sc = 0.0;
        local tc = 0.0;
        if (sNumerator > epsilon || sNumerator < (0.0 - epsilon)) { sc = sNumerator / sDenominator; }
        if (tNumerator > epsilon || tNumerator < (0.0 - epsilon)) { tc = tNumerator / tDenominator; }
        local separation = w + Vector((sc * u.x) - (tc * v.x), (sc * u.y) - (tc * v.y), (sc * u.z) - (tc * v.z));
        return this.VectorLength(separation);
    },

    function IsRockPointInsideForwardAssist(point, chestOrigin, viewForward, swingStart, swingEnd)
    {
        if (point == null || chestOrigin == null || viewForward == null) { return false; }
        local vertical = point.z - chestOrigin.z;
        if (vertical < 0.0) { vertical = 0.0 - vertical; }
        if (vertical > this.Settings.XNP_GR_ROCK_SWING_VERTICAL_TOLERANCE) { return false; }
        local direction = this.NormalizeVector(point - chestOrigin);
        if (direction != null && this.DotProduct(direction, viewForward) < this.Settings.XNP_GR_ROCK_MIN_FORWARD_DOT) { return false; }
        return this.DistancePointToSegment(point, swingStart, swingEnd) <= this.Settings.XNP_GR_ROCK_SWING_CAPSULE_RADIUS;
    },

    function GetRockSwingIntersection(state, rockData, chestOrigin, viewForward, swingStart, swingEnd)
    {
        if (state == null || rockData == null) { return null; }
        local currentOrigin = rockData.current_origin;
        local previousOrigin = rockData.previous_origin;
        if (this.IsRockPointInsideForwardAssist(currentOrigin, chestOrigin, viewForward, swingStart, swingEnd))
        {
            return { method = "current", trace_end = currentOrigin };
        }
        if (previousOrigin != null)
        {
            local previousInside = this.IsRockPointInsideForwardAssist(previousOrigin, chestOrigin, viewForward, swingStart, swingEnd);
            local currentFront = this.IsRockPointInsideForwardAssist(currentOrigin, chestOrigin, viewForward, swingStart, swingEnd);
            if (previousInside || currentFront || this.DistanceSegmentToSegment(previousOrigin, currentOrigin, swingStart, swingEnd) <= this.Settings.XNP_GR_ROCK_SWING_CAPSULE_RADIUS)
            {
                local direction = this.NormalizeVector(currentOrigin - chestOrigin);
                if (direction == null || this.DotProduct(direction, viewForward) >= this.Settings.XNP_GR_ROCK_MIN_FORWARD_DOT)
                {
                    return { method = "trajectory", trace_end = currentOrigin };
                }
            }
        }
        // Prediction remains diagnostic-only; only current/observed sweep contact can destroy a rock.
        return null;
    },

    function CaptureRockOutcomeSample(data, player, label, now)
    {
        if (data == null) { return false; }
        local hp = this.GetHealthSafe(player);
        local actualEffectiveTemp = this.GetCurrentTemporaryHealthBuffer(player);
        local incapacitated = !this.IsUsableEntity(player) || this.ReadIntProp(player, "m_isIncapacitated", 0) != 0;
        if (incapacitated) { data.player_incapacitated_observed = true; }
        local postContactHpCost = 0;
        local postContactTempCost = 0.0;
        local rewardSurviving = 0.0;
        local expectedHealthWithoutRockDamage = data.health_at_confirmed_contact;
        if (data.parry_transaction != null)
        {
            postContactHpCost = data.parry_transaction.post_contact_skill_cost_hp;
            postContactTempCost = data.parry_transaction.post_contact_skill_cost_temp;
            rewardSurviving = this.GetParryLedgerRewardSurviving(data.parry_transaction, now);
            expectedHealthWithoutRockDamage = this.GetParryLedgerExpectedHealth(data.parry_transaction);
        }
        local hpLoss = expectedHealthWithoutRockDamage - hp;
        if (hpLoss < 0) { hpLoss = 0; }
        local rawElapsed = now - data.temp_buffer_time_at_contact;
        if (rawElapsed < 0.0) { rawElapsed = 0.0; }
        local naturalDecayExpected = rawElapsed * data.pain_pills_decay_rate_at_contact;
        local expectedTempWithoutReward = data.raw_temp_buffer_at_contact - naturalDecayExpected - postContactTempCost;
        if (expectedTempWithoutReward < 0.0) { expectedTempWithoutReward = 0.0; }
        local expectedTempWithoutRockDamage = expectedTempWithoutReward + rewardSurviving;
        if (expectedTempWithoutRockDamage < 0.0) { expectedTempWithoutRockDamage = 0.0; }
        local actualTempWithoutReward = actualEffectiveTemp - rewardSurviving;
        if (actualTempWithoutReward < 0.0) { actualTempWithoutReward = 0.0; }
        local tempLoss = expectedTempWithoutReward - actualTempWithoutReward - data.temp_health_tolerance;
        if (tempLoss < 0.0) { tempLoss = 0.0; }
        data.natural_decay_expected = naturalDecayExpected;
        data.expected_temp_without_rock_damage = expectedTempWithoutRockDamage;
        data.actual_effective_temp = actualEffectiveTemp;
        data.post_contact_skill_cost_hp = postContactHpCost;
        data.post_contact_skill_cost_temp = postContactTempCost;
        data.post_contact_reward_surviving = rewardSurviving;
        data.reward_masking_detected = rewardSurviving > 0.0 && tempLoss > 0.0;
        if (hpLoss > data.rock_damage_permanent_observed) { data.rock_damage_permanent_observed = hpLoss; }
        if (tempLoss > data.rock_damage_temporary_observed) { data.rock_damage_temporary_observed = tempLoss; }
        if (data.parry_transaction != null)
        {
            data.rock_damage_blocked_count = data.parry_transaction.rock_damage_blocked_count;
            data.unattributed_damage_events = data.parry_transaction.unattributed_damage_events;
        }
        data.rock_attributed_damage_total = data.rock_damage_permanent_observed.tofloat() + data.rock_damage_temporary_observed;
        if ((hpLoss > 0 || tempLoss > 0.0) && (data.unattributed_damage_events > 0 || data.parry_transaction == null)) { data.unattributed_resource_loss = true; }
        local pass = !incapacitated && hpLoss <= 0 && tempLoss <= 0.0 && !data.unattributed_resource_loss;
        if (label == "0.05") { data.outcome_sample_0_05_recorded = true; data.outcome_sample_0_05_pass = pass; }
        else if (label == "0.20") { data.outcome_sample_0_20_recorded = true; data.outcome_sample_0_20_pass = pass; }
        else { data.outcome_sample_0_50_recorded = true; data.outcome_sample_0_50_pass = pass; }
        this.Log("[XNP GR ROCK] outcome_sample rock=" + data.rock_index.tostring() + " attack_id=" + data.attack_id.tostring() + " stage=" + label + " health=" + hp.tostring() + " expected_health_without_rock_damage=" + expectedHealthWithoutRockDamage.tostring() + " expected_temp_without_rock_damage=" + expectedTempWithoutRockDamage.tostring() + " actual_effective_temp=" + actualEffectiveTemp.tostring() + " natural_decay_expected=" + naturalDecayExpected.tostring() + " post_contact_cost_hp=" + postContactHpCost.tostring() + " post_contact_cost_temp=" + postContactTempCost.tostring() + " post_contact_reward_surviving=" + rewardSurviving.tostring() + " reward_can_mask_rock_damage=false" + " incapacitated=" + incapacitated.tostring() + " permanent_loss=" + hpLoss.tostring() + " temporary_loss=" + tempLoss.tostring() + " skill_cost_hp_precontact=" + data.skill_cost_hp_spent.tostring() + " skill_cost_temp_precontact=" + data.skill_cost_temp_spent.tostring() + " sample_pass=" + pass.tostring());
        return pass;
    },

    function FinalizeRockParryResult(data, state)
    {
        if (data == null || data.result_finalized) { return; }
        data.result_finalized = true;
        local allRecorded = data.outcome_sample_0_05_recorded && data.outcome_sample_0_20_recorded && data.outcome_sample_0_50_recorded;
        local allPass = data.outcome_sample_0_05_pass && data.outcome_sample_0_20_pass && data.outcome_sample_0_50_pass;
        local reason = "";
        if (data.forced_failure_reason != "") { reason = data.forced_failure_reason; }
        else if (!data.contact_confirmed) { reason = "failed_contact_not_confirmed"; }
        else if (!data.destroy_observed) { reason = "failed_rock_not_removed"; }
        else if (!allRecorded) { reason = "failed_outcome_sample_missing"; }
        else if (data.player_incapacitated_observed) { reason = "failed_player_incapacitated"; }
        else if (data.rock_damage_permanent_observed > 0) { reason = "failed_permanent_health_loss"; }
        else if (data.rock_damage_temporary_observed > 0.0) { reason = "failed_temporary_health_loss"; }
        else if (data.rock_attributed_damage_total > 0.0) { reason = "failed_attributed_rock_damage"; }
        else if (data.unattributed_resource_loss) { reason = "failed_unattributed_resource_loss"; }
        else if (!allPass) { reason = "failed_outcome_sample"; }
        if (state != null && state.rock_melee_window_attack_id == data.attack_id)
        {
            if (data.destroy_observed) { state.rock_entity_destroyed_count += 1; state.rock_melee_destroyed_count += 1; }
            if (reason == "") { state.rock_parry_success_count += 1; }
            else { state.rock_parry_player_failure_count += 1; }
            if (state.rock_melee_pending_verify > 0) { state.rock_melee_pending_verify -= 1; }
        }
        local outcome = reason == "" ? "success_candidate_for_user_runtime" : reason;
        this.Log("[XNP GR ROCK] rock_parry_outcome=" + outcome + " rock=" + data.rock_index.tostring() + " attack_id=" + data.attack_id.tostring() + " confirmed_contact=" + data.contact_confirmed.tostring() + " rock_entity_removed=" + data.destroy_observed.tostring() + " rock_attributed_damage_total=" + data.rock_attributed_damage_total.tostring() + " rock_damage_permanent_observed=" + data.rock_damage_permanent_observed.tostring() + " rock_damage_temporary_observed=" + data.rock_damage_temporary_observed.tostring() + " player_incapacitated_after=" + data.player_incapacitated_observed.tostring() + " outcome_sample_0_05=" + data.outcome_sample_0_05_pass.tostring() + " outcome_sample_0_20=" + data.outcome_sample_0_20_pass.tostring() + " outcome_sample_0_50=" + data.outcome_sample_0_50_pass.tostring() + " unattributed_resource_loss=" + data.unattributed_resource_loss.tostring());
    },

    function MarkPendingRockParryFailure(player, reason)
    {
        local playerIndex = this.GetEntityIndexSafe(player);
        if (playerIndex < 0) { return; }
        foreach (verifyId, data in this.RockDestroyVerifications)
        {
            if (data.player_index == playerIndex && !data.result_finalized) { data.forced_failure_reason = reason; data.player_incapacitated_observed = true; }
        }
    },

    function CompleteRockMeleeWindow(state)
    {
        if (state == null || state.rock_melee_complete_logged || state.rock_melee_pending_verify > 0) { return; }
        state.rock_melee_complete_logged = true;
        state.rock_melee_active = false;
        local reason = "no_rock_entity_discovered";
        if (state.rock_parry_success_count > 0) { reason = "success_candidate_for_user_runtime"; }
        else if (state.rock_entity_destroyed_count > 0 && state.rock_parry_player_failure_count > 0) { reason = "rock_destroyed_but_player_failed"; }
        else if (state.rock_melee_confirmed_contact_count > 0 && state.rock_entity_destroyed_count == 0) { reason = "confirmed_contact_but_rock_not_removed"; }
        else if (state.rock_melee_candidate_count > 0) { reason = "candidate_without_confirmed_contact"; }
        this.Log("[XNP GR ROCK] window_complete attack_id=" + state.rock_melee_window_attack_id.tostring() + " confirmed_contacts=" + state.rock_melee_confirmed_contact_count.tostring() + " entity_destroyed=" + state.rock_entity_destroyed_count.tostring() + " parry_success=" + state.rock_parry_success_count.tostring() + " player_failures=" + state.rock_parry_player_failure_count.tostring() + " reason=" + reason);
    },

    function GetActiveRockDebrisCount()
    {
        local count = 0;
        foreach (batchId, batch in this.RockDebrisBatches)
        {
            count += batch.entities.len();
        }
        return count;
    },

    function SpawnRockDebris(origin, sourceVelocity, attackDirection, attackId, rockIndex)
    {
        if (origin == null) { return 0; }
        local active = this.GetActiveRockDebrisCount();
        local minCount = this.Settings.XNP_GR_ROCK_DEBRIS_COUNT_MIN.tointeger();
        local maxCount = this.Settings.XNP_GR_ROCK_DEBRIS_COUNT_MAX.tointeger();
        if (minCount < 3) { minCount = 3; }
        if (maxCount > 6) { maxCount = 6; }
        if (maxCount < minCount) { maxCount = minCount; }
        local available = this.Settings.XNP_GR_ROCK_DEBRIS_MAX_ACTIVE.tointeger() - active;
        if (available < minCount) { return 0; }
        this.RockDebrisSerial += 1;
        local batchId = this.RockDebrisSerial;
        local count = minCount + (batchId % ((maxCount - minCount) + 1));
        if (count > available) { count = available; }
        local forward = this.NormalizeVector(attackDirection);
        if (forward == null) { forward = Vector(1.0, 0.0, 0.0); }
        local retained = Vector(sourceVelocity.x * this.Settings.XNP_GR_ROCK_DEBRIS_SPEED_SCALE, sourceVelocity.y * this.Settings.XNP_GR_ROCK_DEBRIS_SPEED_SCALE, sourceVelocity.z * this.Settings.XNP_GR_ROCK_DEBRIS_SPEED_SCALE);
        local entities = [];
        for (local i = 0; i < count; i += 1)
        {
            local name = "xnp_gr_rock_debris_" + batchId.tostring() + "_" + i.tostring();
            local offset = Vector(((i % 3) - 1) * 6.0, (((i + 1) % 3) - 1) * 6.0, (i % 2) * 5.0);
            local debris = null;
            try
            {
                debris = SpawnEntityFromTable("prop_physics_override",
                {
                    targetname = name,
                    model = this.Settings.XNP_GR_ROCK_DEBRIS_MODEL,
                    origin = origin + offset,
                    solid = 0,
                    physdamagescale = 0.0,
                });
            }
            catch (error) { debris = null; }
            if (!this.IsUsableEntity(debris)) { continue; }
            try { NetProps.SetPropInt(debris, "m_CollisionGroup", 2); } catch (error2) {}
            try { NetProps.SetPropInt(debris, "m_takedamage", 0); } catch (error3) {}
            local debrisIndex = this.GetEntityIndexSafe(debris);
            if (debrisIndex >= 0) { this.RockDebrisEntityIds[debrisIndex] <- true; }
            local spread = (i.tofloat() - ((count - 1).tofloat() * 0.5)) * 42.0;
            local velocity = Vector(retained.x + (forward.x * 120.0) - (forward.y * spread), retained.y + (forward.y * 120.0) + (forward.x * spread), 80.0 + ((i % 3) * 24.0));
            try { debris.SetVelocity(velocity); } catch (error4) {}
            entities.append({ entity = debris, targetname = name, entindex = debrisIndex });
        }
        if (entities.len() <= 0) { return 0; }
        this.RockDebrisBatches[batchId] <-
        {
            entities = entities,
            cleanup_at = this.GetCurrentTime() + this.Settings.XNP_GR_ROCK_DEBRIS_LIFETIME,
        };
        this.Log("[XNP GR ROCK] debris_spawned rock=" + rockIndex.tostring() + " attack_id=" + attackId.tostring() + " count=" + entities.len().tostring() + " asset=" + this.Settings.XNP_GR_ROCK_DEBRIS_MODEL);
        return entities.len();
    },

    function ProcessRockDebrisCleanup(now)
    {
        if (this.RockDebrisBatches.len() <= 0) { return; }
        local completed = [];
        foreach (batchId, batch in this.RockDebrisBatches)
        {
            if (now < batch.cleanup_at) { continue; }
            foreach (item in batch.entities)
            {
                try { DoEntFire(item.targetname, "Kill", "", 0.0, null, null); } catch (error) {}
                if (item.entindex in this.RockDebrisEntityIds) { delete this.RockDebrisEntityIds[item.entindex]; }
            }
            completed.append(batchId);
            this.Log("[XNP GR ROCK] debris_cleanup batch=" + batchId.tostring());
        }
        foreach (batchId in completed)
        {
            if (batchId in this.RockDebrisBatches) { delete this.RockDebrisBatches[batchId]; }
        }
    },

    function ClearAllRockDebris(reason)
    {
        foreach (batchId, batch in this.RockDebrisBatches)
        {
            foreach (item in batch.entities)
            {
                try { DoEntFire(item.targetname, "Kill", "", 0.0, null, null); } catch (error) {}
                if (item.entindex in this.RockDebrisEntityIds) { delete this.RockDebrisEntityIds[item.entindex]; }
            }
            this.Log("[XNP GR ROCK] debris_cleanup batch=" + batchId.tostring() + " reason=" + reason);
        }
        this.RockDebrisBatches = {};
        this.RockDebrisEntityIds = {};
    },

    function GetActiveSecondaryShardCount()
    {
        return this.SecondaryShards.len();
    },

    function SpawnSecondaryShardVisual(shardId, origin)
    {
        local name = "xnp_gr_secondary_shard_" + shardId.tostring();
        local visual = null;
        try
        {
            visual = SpawnEntityFromTable("prop_dynamic_override",
            {
                targetname = name,
                model = this.Settings.XNP_GR_ROCK_DEBRIS_MODEL,
                origin = origin,
                solid = 0,
                disableshadows = 1,
            });
        }
        catch (error) { visual = null; }
        if (!this.IsUsableEntity(visual))
        {
            try
            {
                visual = SpawnEntityFromTable("prop_dynamic",
                {
                    targetname = name,
                    model = this.Settings.XNP_GR_ROCK_DEBRIS_MODEL,
                    origin = origin,
                    solid = 0,
                    disableshadows = 1,
                });
            }
            catch (error2) { visual = null; }
        }
        if (this.IsUsableEntity(visual))
        {
            try { NetProps.SetPropInt(visual, "m_CollisionGroup", 2); } catch (error3) {}
            try { NetProps.SetPropInt(visual, "m_takedamage", 0); } catch (error4) {}
        }
        return { entity = visual, targetname = name };
    },

    function CleanupSecondaryShard(shardId, reason)
    {
        if (!(shardId in this.SecondaryShards)) { return; }
        local shard = this.SecondaryShards[shardId];
        try { DoEntFire(shard.targetname, "Kill", "", 0.0, null, null); } catch (error) {}
        local batchId = shard.batch_id;
        delete this.SecondaryShards[shardId];
        this.Log("[XNP GR SHARD] cleaned shard=" + shardId.tostring() + " reason=" + reason);
        if (batchId in this.SecondaryShardBatches)
        {
            local anyActive = false;
            foreach (otherId in this.SecondaryShardBatches[batchId].shards)
            {
                if (otherId in this.SecondaryShards) { anyActive = true; break; }
            }
            if (!anyActive) { delete this.SecondaryShardBatches[batchId]; }
        }
    },

    function CleanupSecondaryShardBatch(batchId, reason)
    {
        if (!(batchId in this.SecondaryShardBatches)) { return false; }
        local ids = [];
        foreach (shardId in this.SecondaryShardBatches[batchId].shards) { ids.append(shardId); }
        foreach (shardId in ids) { this.CleanupSecondaryShard(shardId, reason); }
        if (batchId in this.SecondaryShardBatches) { delete this.SecondaryShardBatches[batchId]; }
        return true;
    },

    function CleanupOldestSecondaryShardBatch(reason)
    {
        local oldestId = -1;
        local oldestTime = 0.0;
        foreach (batchId, batch in this.SecondaryShardBatches)
        {
            if (oldestId < 0 || batch.spawn_time < oldestTime)
            {
                oldestId = batchId;
                oldestTime = batch.spawn_time;
            }
        }
        if (oldestId < 0) { return false; }
        return this.CleanupSecondaryShardBatch(oldestId, reason);
    },

    function ClearAllSecondaryShards(reason)
    {
        local ids = [];
        foreach (shardId, shard in this.SecondaryShards) { ids.append(shardId); }
        foreach (shardId in ids) { this.CleanupSecondaryShard(shardId, reason); }
        this.SecondaryShards = {};
        this.SecondaryShardBatches = {};
    },

    function TrySpawnSecondaryShardBatch(rockIndex, origin, attackDirection, ownerPlayer, attackId)
    {
        local chance = this.Settings.XNP_GR_ROCK_SECONDARY_CHANCE_PERCENT.tointeger();
        if (chance < 0) { chance = 0; }
        if (chance > 100) { chance = 100; }
        local roll = RandomInt(1, 100);
        local shouldSpawn = roll <= chance;
        if (!shouldSpawn || origin == null)
        {
            this.Log("[XNP GR SHARD] roll rock=" + rockIndex.tostring() + " value=" + roll.tostring() + " chance=" + chance.tostring() + " spawned=false");
            return false;
        }
        local count = this.Settings.XNP_GR_ROCK_SECONDARY_COUNT.tointeger();
        if (count != 3) { count = 3; }
        local maxActive = this.Settings.XNP_GR_ROCK_SECONDARY_MAX_ACTIVE.tointeger();
        while (this.GetActiveSecondaryShardCount() + count > maxActive)
        {
            if (!this.CleanupOldestSecondaryShardBatch("max_active_oldest_batch")) { return false; }
        }
        local forward = this.NormalizeVector(attackDirection);
        if (forward == null) { forward = Vector(1.0, 0.0, 0.0); }
        local right = this.NormalizeVector(Vector(0.0 - forward.y, forward.x, 0.0));
        if (right == null) { right = Vector(0.0, 1.0, 0.0); }
        this.SecondaryShardBatchSerial += 1;
        local batchId = this.SecondaryShardBatchSerial;
        local now = this.GetCurrentTime();
        this.SecondaryShardBatches[batchId] <- { spawn_time = now, source_rock = rockIndex, attack_id = attackId, shards = [] };
        for (local i = 0; i < 3; i += 1)
        {
            local yawOffset = 0.0;
            if (i == 0) { yawOffset = RandomFloat(-22.0, -14.0); }
            else if (i == 1) { yawOffset = RandomFloat(-3.0, 3.0); }
            else { yawOffset = RandomFloat(14.0, 22.0); }
            local pitchOffset = RandomFloat(-12.0, 16.0);
            local speed = RandomFloat(this.Settings.XNP_GR_ROCK_SECONDARY_SPEED_MIN, this.Settings.XNP_GR_ROCK_SECONDARY_SPEED_MAX);
            local gravity = RandomFloat(this.Settings.XNP_GR_ROCK_SECONDARY_GRAVITY_MIN, this.Settings.XNP_GR_ROCK_SECONDARY_GRAVITY_MAX);
            local yawScale = yawOffset / 57.2958;
            local pitchScale = pitchOffset / 57.2958;
            local direction = this.NormalizeVector(Vector(
                forward.x + (right.x * yawScale),
                forward.y + (right.y * yawScale),
                forward.z + pitchScale
            ));
            if (direction == null) { direction = forward; }
            this.SecondaryShardSerial += 1;
            local shardId = this.SecondaryShardSerial;
            local spawnOrigin = origin + Vector(direction.x * 12.0, direction.y * 12.0, 8.0 + (i * 2.0));
            local visual = this.SpawnSecondaryShardVisual(shardId, spawnOrigin);
            if (!this.IsUsableEntity(visual.entity))
            {
                this.CleanupSecondaryShardBatch(batchId, "visual_spawn_failed");
                this.Log("[XNP GR SHARD] roll rock=" + rockIndex.tostring() + " value=" + roll.tostring() + " chance=" + chance.tostring() + " spawned=false");
                return false;
            }
            local velocity = Vector(direction.x * speed, direction.y * speed, direction.z * speed);
            this.SecondaryShards[shardId] <-
            {
                id = shardId,
                batch_id = batchId,
                visual_entity = visual.entity,
                targetname = visual.targetname,
                origin = spawnOrigin,
                previous_origin = spawnOrigin,
                velocity = velocity,
                gravity = gravity,
                owner_player = ownerPlayer,
                owner_index = this.GetEntityIndexSafe(ownerPlayer),
                spawn_time = now,
                lifetime = this.Settings.XNP_GR_ROCK_SECONDARY_LIFETIME,
                exploded = false,
            };
            this.SecondaryShardBatches[batchId].shards.append(shardId);
            this.Log("[XNP GR SHARD] spawned shard=" + shardId.tostring() + " index=" + (i + 1).tostring() + "/3 velocity=" + this.VectorToLog(velocity) + " yaw_offset=" + yawOffset.tostring() + " pitch_offset=" + pitchOffset.tostring());
        }
        local success = this.SecondaryShardBatches[batchId].shards.len() == 3;
        this.Log("[XNP GR SHARD] roll rock=" + rockIndex.tostring() + " value=" + roll.tostring() + " chance=" + chance.tostring() + " spawned=" + success.tostring());
        return success;
    },

    function FindSecondaryShardTarget(startPos, endPos, ownerPlayer)
    {
        local segmentLength = this.VectorLength(endPos - startPos);
        local midpoint = startPos + Vector((endPos.x - startPos.x) * 0.5, (endPos.y - startPos.y) * 0.5, (endPos.z - startPos.z) * 0.5);
        local candidates = this.GetAllDamageTargetsNear(midpoint, (segmentLength * 0.5) + 80.0);
        local best = null;
        local bestDistance = 0.0;
        foreach (target in candidates)
        {
            if (!this.IsAllowedDamageTarget(target) || target == ownerPlayer) { continue; }
            local center = this.GetTargetCenter(target);
            if (center == null) { continue; }
            local targetRadius = this.GetClassname(target) == "infected" ? 24.0 : 42.0;
            if (this.DistancePointToSegment(center, startPos, endPos) > this.Settings.XNP_GR_ROCK_SECONDARY_HULL_RADIUS + targetRadius) { continue; }
            if (this.GRTraceBlockedByWorldStrict(startPos, center, ownerPlayer, target)) { continue; }
            local distance = this.VectorLength(center - startPos);
            if (best == null || distance < bestDistance)
            {
                best = target;
                bestDistance = distance;
            }
        }
        if (best == null) { return null; }
        return { entity = best, distance = bestDistance, contact = this.GetTargetCenter(best) };
    },

    function TraceSecondaryShardWorld(startPos, endPos, ownerPlayer)
    {
        local trace = { start = startPos, end = endPos, ignore = ownerPlayer };
        try { TraceLine(trace); } catch (error) { return { hit = true, distance = 0.0, contact = startPos, entity = null }; }
        if (!("hit" in trace) || !trace.hit) { return { hit = false, distance = this.VectorLength(endPos - startPos), contact = endPos, entity = null }; }
        local fraction = 0.0;
        if ("fraction" in trace) { fraction = trace.fraction; }
        local delta = endPos - startPos;
        local contact = startPos + Vector(delta.x * fraction, delta.y * fraction, delta.z * fraction);
        local entity = null;
        if ("enthit" in trace) { entity = trace.enthit; }
        return { hit = true, distance = this.VectorLength(delta) * fraction, contact = contact, entity = entity };
    },

    function ExplodeSecondaryShard(shardId, target, contact)
    {
        if (!(shardId in this.SecondaryShards)) { return false; }
        local shard = this.SecondaryShards[shardId];
        if (shard.exploded || !this.IsAllowedDamageTarget(target)) { return false; }
        shard.exploded = true;
        local targetIndex = this.GetEntityIndexSafe(target);
        local targetType = this.GetTargetType(target);
        this.Log("[XNP GR SHARD] entity_contact shard=" + shardId.tostring() + " target=" + targetIndex.tostring() + " type=" + targetType);
        if (this.IsUsableEntity(shard.owner_player))
        {
            try { EmitSoundOn(this.Settings.XNP_GR_ROCK_DESTROY_SOUND, shard.owner_player); } catch (error2) {}
        }
        local targets = this.GetAllDamageTargetsNear(contact, this.Settings.XNP_GR_SHARD_EXPLOSION_RADIUS);
        foreach (victim in targets)
        {
            if (!this.IsAllowedDamageTarget(victim)) { continue; }
            this.ApplyDamageToTarget(victim, shard.owner_player, this.Settings.XNP_GR_SHARD_EXPLOSION_DAMAGE);
        }
        this.Log("[XNP GR SHARD] exploded shard=" + shardId.tostring() + " damage=" + this.Settings.XNP_GR_SHARD_EXPLOSION_DAMAGE.tostring() + " radius=" + this.Settings.XNP_GR_SHARD_EXPLOSION_RADIUS.tostring());
        this.CleanupSecondaryShard(shardId, "exploded");
        return true;
    },

    function ProcessSecondaryShards(now)
    {
        if (now < this.SecondaryShardNextUpdateAt || this.SecondaryShards.len() <= 0) { return; }
        local interval = this.Settings.XNP_GR_ROCK_SECONDARY_UPDATE_INTERVAL;
        this.SecondaryShardNextUpdateAt = now + interval;
        local shardIds = [];
        foreach (shardId, shard in this.SecondaryShards) { shardIds.append(shardId); }
        foreach (shardId in shardIds)
        {
            if (!(shardId in this.SecondaryShards)) { continue; }
            local shard = this.SecondaryShards[shardId];
            if (now - shard.spawn_time >= shard.lifetime)
            {
                this.CleanupSecondaryShard(shardId, "lifetime");
                continue;
            }
            local previous = shard.origin;
            shard.previous_origin = previous;
            shard.velocity = Vector(shard.velocity.x, shard.velocity.y, shard.velocity.z - (shard.gravity * interval));
            local next = previous + Vector(shard.velocity.x * interval, shard.velocity.y * interval, shard.velocity.z * interval);
            local targetHit = this.FindSecondaryShardTarget(previous, next, shard.owner_player);
            local worldHit = this.TraceSecondaryShardWorld(previous, next, shard.owner_player);
            if (targetHit != null && (!worldHit.hit || targetHit.distance <= worldHit.distance + this.Settings.XNP_GR_ROCK_SECONDARY_HULL_RADIUS))
            {
                this.ExplodeSecondaryShard(shardId, targetHit.entity, targetHit.contact);
                continue;
            }
            if (worldHit.hit)
            {
                if (this.IsAllowedDamageTarget(worldHit.entity))
                {
                    this.ExplodeSecondaryShard(shardId, worldHit.entity, worldHit.contact);
                }
                else
                {
                    this.CleanupSecondaryShard(shardId, "world_collision_visual_only");
                }
                continue;
            }
            shard.origin = next;
            if (this.IsUsableEntity(shard.visual_entity))
            {
                try { shard.visual_entity.SetOrigin(next); } catch (error2) {}
            }
        }
    },

    function DisableTankRockCollision(rock, rockIndex, attackId)
    {
        if (!this.IsUsableEntity(rock)) { return false; }
        local changed = false;
        try { rock.SetVelocity(Vector(0.0, 0.0, 0.0)); changed = true; } catch (error) {}
        try { NetProps.SetPropInt(rock, "m_CollisionGroup", 2); changed = true; } catch (error2) {}
        try { NetProps.SetPropInt(rock, "m_takedamage", 0); changed = true; } catch (error3) {}
        try { NetProps.SetPropInt(rock, "m_nSolidType", 0); changed = true; } catch (error4) {}
        try { rock.__KeyValueFromInt("solid", 0); changed = true; } catch (error5) {}
        this.Log("[XNP GR ROCK] collision_disabled rock=" + rockIndex.tostring() + " attack_id=" + attackId.tostring() + " applied=" + changed.tostring());
        return changed;
    },

    function DestroyTankRockFromMelee(player, state, rock, attackId, origin, velocity, attackDirection, method)
    {
        if (state == null) { return false; }
        local rockIndex = this.GetEntityIndexSafe(rock);
        if (rockIndex < 0) { return false; }
        local key = attackId.tostring() + ":" + rockIndex.tostring();
        if (key in state.rock_melee_processed || rockIndex in this.ProcessedRockEntityIds) { return false; }
        state.rock_melee_processed[key] <- true;
        state.rock_melee_confirmed_contact_count += 1;
        this.ProcessedRockEntityIds[rockIndex] <- true;
        if (rockIndex in this.ActiveTankRocks) { this.ActiveTankRocks[rockIndex].processed = true; }
        local savedOrigin = origin;
        local savedVelocity = velocity;
        local savedDirection = this.NormalizeVector(attackDirection);
        if (savedDirection == null) { savedDirection = Vector(1.0, 0.0, 0.0); }
        local savedModel = this.GetModelNameSafe(rock);
        local savedPreviousOrigin = savedOrigin;
        if (rockIndex in this.ActiveTankRocks && this.ActiveTankRocks[rockIndex].previous_origin != null)
        {
            savedPreviousOrigin = this.ActiveTankRocks[rockIndex].previous_origin;
        }
        local parryTransaction = this.ArmParryDamageTransaction(player, rock, rockIndex, attackId, method, savedOrigin, savedPreviousOrigin, savedVelocity, savedModel);
        local killName = "xnp_gr_tank_rock_" + attackId.tostring() + "_" + rockIndex.tostring();
        try
        {
            rock.__KeyValueFromString("targetname", killName);
        }
        catch (error) {}
        this.DisableTankRockCollision(rock, rockIndex, attackId);
        this.SpawnRockDebris(savedOrigin, savedVelocity, attackDirection, attackId, rockIndex);
        try { EmitSoundOn(this.Settings.XNP_GR_ROCK_DESTROY_SOUND, player); } catch (error2) {}
        local killIssued = false;
        if (this.IsUsableEntity(rock))
        {
            try
            {
                rock.Kill();
                killIssued = true;
            }
            catch (error3) {}
        }
        local contactTime = this.GetCurrentTime();
        local rawTempBufferAtContact = this.ReadFloatProp(player, "m_healthBuffer", 0.0);
        local tempBufferTimeAtContact = this.ReadFloatProp(player, "m_healthBufferTime", contactTime);
        local painPillsDecayRateAtContact = this.GetPainPillsDecayRate();
        local tempHealthTolerance = 0.05;
        this.RockDestroySerial += 1;
        local verifyId = this.RockDestroySerial;
        this.RockDestroyVerifications[verifyId] <-
        {
            entity = rock,
            rock_index = rockIndex,
            attack_id = attackId,
            player_index = this.GetEntityIndexSafe(player),
            targetname = killName,
            origin = savedOrigin,
            velocity = savedVelocity,
            attack_direction = savedDirection,
            model = savedModel,
            contact_point = savedOrigin,
            contact_confirmed = true,
            player_health_before = this.GetHealthSafe(player),
            player_temp_health_before = this.GetCurrentTemporaryHealthBuffer(player),
            player_incapacitated_before = this.ReadIntProp(player, "m_isIncapacitated", 0) != 0,
            health_before_skill = state.dash_cost_health_before,
            temp_health_before_skill = state.dash_cost_buffer_before,
            skill_cost_requested = state.dash_cost_amount_applied,
            skill_cost_hp_spent = state.dash_cost_hp_spent,
            skill_cost_temp_spent = state.dash_cost_temp_spent,
            health_after_skill_cost = this.GetHealthSafe(player),
            temp_health_after_skill_cost = this.GetCurrentTemporaryHealthBuffer(player),
            health_at_confirmed_contact = this.GetHealthSafe(player),
            temp_health_at_confirmed_contact = this.GetCurrentTemporaryHealthBuffer(player),
            raw_temp_buffer_at_contact = rawTempBufferAtContact,
            temp_buffer_time_at_contact = tempBufferTimeAtContact,
            pain_pills_decay_rate_at_contact = painPillsDecayRateAtContact,
            temp_health_tolerance = tempHealthTolerance,
            expected_temp_without_rock_damage = this.GetCurrentTemporaryHealthBuffer(player),
            actual_effective_temp = this.GetCurrentTemporaryHealthBuffer(player),
            post_contact_skill_cost_hp = 0,
            post_contact_skill_cost_temp = 0.0,
            post_contact_reward_surviving = 0.0,
            reward_masking_detected = false,
            natural_decay_expected = 0.0,
            confirmed_contact_time = contactTime,
            temp_health_comparison_mode = "RAW_SNAPSHOT_DECAY_COMPENSATED",
            parry_transaction = parryTransaction,
            rock_damage_permanent_observed = 0,
            rock_damage_temporary_observed = 0.0,
            rock_attributed_damage_total = 0.0,
            rock_damage_blocked_count = 0,
            unattributed_damage_events = 0,
            unattributed_resource_loss = false,
            player_incapacitated_observed = false,
            forced_failure_reason = "",
            outcome_sample_0_05_recorded = false,
            outcome_sample_0_20_recorded = false,
            outcome_sample_0_50_recorded = false,
            outcome_sample_0_05_pass = false,
            outcome_sample_0_20_pass = false,
            outcome_sample_0_50_pass = false,
            destroy_observed = false,
            outcome_sample_stage = 0,
            outcome_final_at = this.GetCurrentTime() + 0.50,
            verify_at = this.GetCurrentTime() + 0.05,
            fallback_used = false,
            secondary_resolved = false,
            result_finalized = false,
        };
        state.rock_melee_pending_verify += 1;
        this.Log("[XNP GR ROCK] destroyed rock=" + rockIndex.tostring() + " attack_id=" + attackId.tostring() + " method=" + method + " model=" + savedModel + " remove_method=Kill requested=" + killIssued.tostring());
        return true;
    },

    function ProcessRockDestroyVerifications(now)
    {
        if (this.RockDestroyVerifications.len() <= 0) { return; }
        local completed = [];
        foreach (verifyId, data in this.RockDestroyVerifications)
        {
            if (now < data.verify_at) { continue; }
            local player = this.GetEntityFromIndex(data.player_index);
            local state = this.IsUsableEntity(player) ? this.GetPlayerState(player) : null;
            if (!this.IsUsableEntity(data.entity))
            {
                if (!data.destroy_observed) { data.destroy_observed = true; this.MarkParryTransactionDestroyVerified(data.player_index, data.rock_index, data.attack_id); this.Log("[XNP GR ROCK] destroy_verified rock=" + data.rock_index.tostring() + " attack_id=" + data.attack_id.tostring() + " valid=false entity_removed=true"); }
                if (data.outcome_sample_stage == 0) { this.CaptureRockOutcomeSample(data, player, "0.05", now); data.outcome_sample_stage = 1; data.verify_at = now + 0.15; continue; }
                if (data.outcome_sample_stage == 1) { this.CaptureRockOutcomeSample(data, player, "0.20", now); data.outcome_sample_stage = 2; data.verify_at = data.outcome_final_at; continue; }
                this.CaptureRockOutcomeSample(data, player, "0.50", now);
                this.FinalizeRockParryResult(data, state);
                if (!data.secondary_resolved) { data.secondary_resolved = true; this.TrySpawnSecondaryShardBatch(data.rock_index, data.contact_point, data.attack_direction, player, data.attack_id); }
                if (data.rock_index in this.ProcessedRockEntityIds) { delete this.ProcessedRockEntityIds[data.rock_index]; }
                if (state != null && state.rock_melee_window_attack_id == data.attack_id) { this.CompleteRockMeleeWindow(state); }
                completed.append(verifyId); continue;
            }
            if (!data.fallback_used)
            {
                data.fallback_used = true; this.DisableTankRockCollision(data.entity, data.rock_index, data.attack_id);
                try { DoEntFire(data.targetname, "Kill", "", 0.0, null, null); } catch (error) {}
                data.verify_at = now + this.Settings.XNP_GR_ROCK_DESTROY_VERIFY_DELAY;
                this.Log("[XNP GR ROCK] destroy_fallback rock=" + data.rock_index.tostring() + " attack_id=" + data.attack_id.tostring() + " method=DoEntFire"); continue;
            }
            data.forced_failure_reason = "failed_rock_not_removed";
            this.FinalizeRockParryResult(data, state);
            if (data.rock_index in this.ProcessedRockEntityIds) { delete this.ProcessedRockEntityIds[data.rock_index]; }
            if (state != null && state.rock_melee_window_attack_id == data.attack_id) { this.CompleteRockMeleeWindow(state); }
            completed.append(verifyId);
        }
        foreach (verifyId in completed) { if (verifyId in this.RockDestroyVerifications) { delete this.RockDestroyVerifications[verifyId]; } }
    },

    function ClearRockDestroyVerifications(reason)
    {
        foreach (verifyId, data in this.RockDestroyVerifications)
        {
            if (this.IsUsableEntity(data.entity))
            {
                this.DisableTankRockCollision(data.entity, data.rock_index, data.attack_id);
                try { DoEntFire(data.targetname, "Kill", "", 0.0, null, null); } catch (error) {}
            }
            this.Log("[XNP GR ROCK] destroy_verification_cleanup rock=" + data.rock_index.tostring() + " attack_id=" + data.attack_id.tostring() + " reason=" + reason);
        }
        this.RockDestroyVerifications = {};
    },

    function ProcessRockMeleeWindow(player, state, now)
    {
        if (!this.Settings.XNP_GR_ROCK_BREAK_ENABLED || state == null || !state.rock_melee_active) { return; }
        if (now > state.rock_melee_window_until)
        {
            this.CompleteRockMeleeWindow(state);
            return;
        }
        if (state.rock_melee_scan_count >= this.Settings.XNP_GR_ROCK_SCAN_MAX_PASSES.tointeger()) { return; }
        if (now < state.rock_melee_next_scan_at) { return; }
        state.rock_melee_scan_count += 1;
        state.rock_melee_next_scan_at = now + this.Settings.XNP_GR_ROCK_SCAN_INTERVAL;
        local eye = this.GetEyePosition(player);
        local forward = this.NormalizeVector(this.GetViewForward(player));
        if (eye == null || forward == null) { return; }
        local playerOrigin = this.GetOriginSafe(player);
        local swingStart = eye - Vector(0.0, 0.0, 18.0);
        if (playerOrigin != null) { swingStart = playerOrigin + Vector(0.0, 0.0, this.Settings.XNP_GR_ROCK_SWING_HEIGHT); }
        local swingEnd = swingStart + Vector(forward.x * this.Settings.XNP_GR_ROCK_SWING_DISTANCE, forward.y * this.Settings.XNP_GR_ROCK_SWING_DISTANCE, forward.z * this.Settings.XNP_GR_ROCK_SWING_DISTANCE);
        local scanCenter = this.GetOriginSafe(player);
        if (scanCenter == null) { scanCenter = swingStart; }
        foreach (rockIndex, rockData in this.ActiveTankRocks)
        {
            local rock = rockData.entity;
            if (!this.IsUsableEntity(rock) || rockData.processed) { continue; }
            local key = state.rock_melee_window_attack_id.tostring() + ":" + rockIndex.tostring();
            if (key in state.rock_melee_processed) { continue; }
            local origin = rockData.current_origin;
            if (origin == null) { continue; }
            if (this.VectorLength(origin - scanCenter) > this.Settings.XNP_GR_ROCK_SCAN_RADIUS) { continue; }
            local velocity = rockData.velocity;
            if (!this.IsLiveTankRock(rock, state, now))
            {
                continue;
            }
            if (!(rockIndex in state.rock_melee_enum_seen_ids))
            {
                state.rock_melee_enum_seen_ids[rockIndex] <- true;
                state.rock_melee_entities_seen += 1;
            }
            state.rock_melee_candidate_count += 1;
            local candidateKey = "candidate:" + rockIndex.tostring();
            if (!(candidateKey in state.rock_melee_probe_logged))
            {
                state.rock_melee_probe_logged[candidateKey] <- true;
                this.Log("[XNP GR ROCK] candidate rock=" + rockIndex.tostring() + " class=" + this.GetClassname(rock) + " model=" + this.GetModelNameSafe(rock) + " distance=" + this.VectorLength(origin - swingStart).tostring() + " speed=" + this.VectorLength(velocity).tostring());
            }
            local intersection = this.GetRockSwingIntersection(state, rockData, swingStart, forward, swingStart, swingEnd);
            if (intersection != null && !this.GRTraceBlockedByWorldStrict(swingStart, intersection.trace_end, player, rock))
            {
                state.rock_melee_intersection_count += 1;
                this.Log("[XNP GR ROCK] confirmed_contact rock=" + rockIndex.tostring() + " attack_id=" + state.rock_melee_window_attack_id.tostring() + " method=" + intersection.method + " contact=" + this.VectorToLog(intersection.trace_end) + " distance_from_contact_to_rock_origin=" + this.VectorLength(intersection.trace_end - origin).tostring());
                this.DestroyTankRockFromMelee(player, state, rock, state.rock_melee_window_attack_id, intersection.trace_end, velocity, forward, intersection.method);
            }
        }
        state.rock_melee_previous_swing_start = swingStart;
        state.rock_melee_previous_swing_end = swingEnd;
    },

    function ProcessFastMeleeCooldown(player, weapon, state, now, meleeSwingStarted)
    {
        if (!this.Settings.fast_melee_cooldown_enabled) { return; }
        if (meleeSwingStarted)
        {
            if (state.melee_speed_applied_token == state.melee_swing_active_token) { return; }
            state.fast_melee_apply_serial = state.melee_swing_active_token;
            state.fast_melee_pending_serial = state.melee_swing_active_token;
            state.fast_melee_pending_until = now + 0.25;
        }
        if (state.fast_melee_pending_serial <= 0 || state.fast_melee_applied_serial == state.fast_melee_pending_serial) { return; }
        if (now > state.fast_melee_pending_until)
        {
            state.fast_melee_applied_serial = state.fast_melee_pending_serial;
            return;
        }
        local changed = false;
        local primary = this.ReadFloatProp(weapon, "m_flNextPrimaryAttack", null);
        local oldRemaining = 0.0;
        local newRemaining = 0.0;
        if (primary != null && primary != state.fast_last_primary)
        {
            oldRemaining = primary - now;
            local adjusted = this.GetAdjustedCooldownValue(primary, now);
            if (adjusted != null && this.SetFloatProp(weapon, "m_flNextPrimaryAttack", adjusted))
            {
                state.fast_last_primary = adjusted;
                newRemaining = adjusted - now;
                changed = true;
            }
            else { state.fast_last_primary = primary; }
        }
        if (changed)
        {
            state.fast_melee_applied_serial = state.fast_melee_pending_serial;
            state.melee_speed_applied_token = state.fast_melee_applied_serial;
            this.Log("melee_speed_applied ent=" + this.GetEntityIndexSafe(player).tostring() + " attack_serial=" + state.fast_melee_applied_serial.tostring() + " old_remaining=" + oldRemaining.tostring() + " new_remaining=" + newRemaining.tostring());
        }
    },

    function ProcessFastSwitch(player, weapon, state)
    {
        local index = this.GetEntityIndexSafe(weapon);
        local category = "other";
        if (this.IsMeleeWeapon(weapon)) { category = "melee"; }
        if (state.last_weapon_category == "other" && category == "melee" && state.last_weapon_entindex != index)
        {
            try
            {
                player.UseAdrenaline(this.Settings.fast_switch_adrenaline_seconds);
                this.Log("quickdraw_applied ent=" + this.GetEntityIndexSafe(player).tostring() + " weapon=" + this.GetClassname(weapon));
            }
            catch (error) {}
        }
        state.last_weapon_category = category;
        state.last_weapon_entindex = index;
    },

    function UpdateInputActivationRearm(state, now, walkDown, previousWalkDown, attackDown, previousAttackDown, attack2Down, previousAttack2Down, walkPressed, attackPressed, attack2Pressed)
    {
        if (state == null) { return; }
        if (attackPressed) { state.attack_activation_serial += 1; }
        if (attack2Pressed) { state.right_activation_serial += 1; }

        if (walkDown)
        {
            state.walk_release_ticks = 0;
        }
        else
        {
            if (previousWalkDown)
            {
                state.walk_release_ticks = 1;
                state.walk_released_at = now;
            }
            else if (state.walk_release_ticks < 2)
            {
                state.walk_release_ticks += 1;
            }
            if (!state.walk_activation_armed && (state.walk_release_ticks >= 2 || (state.walk_released_at > 0.0 && now - state.walk_released_at >= 0.05)))
            {
                state.walk_activation_armed = true;
            }
        }

        if (attackDown)
        {
            state.attack_release_ticks = 0;
        }
        else
        {
            if (previousAttackDown)
            {
                state.attack_release_ticks = 1;
                state.attack_released_at = now;
            }
            else if (state.attack_release_ticks < 2)
            {
                state.attack_release_ticks += 1;
            }
            if (!state.attack_activation_armed && (state.attack_release_ticks >= 2 || (state.attack_released_at > 0.0 && now - state.attack_released_at >= 0.05)))
            {
                state.attack_activation_armed = true;
            }
            if (!state.melee_swing_armed && (state.attack_release_ticks >= 2 || (state.attack_released_at > 0.0 && now - state.attack_released_at >= 0.05)))
            {
                state.melee_swing_armed = true;
            }
        }

        if (attack2Down)
        {
            state.right_release_ticks = 0;
        }
        else
        {
            if (previousAttack2Down)
            {
                state.right_release_ticks = 1;
                state.right_released_at = now;
            }
            else if (state.right_release_ticks < 2)
            {
                state.right_release_ticks += 1;
            }
            if (!state.right_activation_armed && (state.right_release_ticks >= 2 || (state.right_released_at > 0.0 && now - state.right_released_at >= 0.05)))
            {
                state.right_activation_armed = true;
            }
        }
    },

    function BeginMeleeSwingToken(state, now, melee, attackPressed)
    {
        if (state == null || !melee || !attackPressed || !state.melee_swing_armed) { return false; }
        state.melee_swing_token_serial += 1;
        state.melee_swing_active_token = state.melee_swing_token_serial;
        state.melee_attack_serial = state.melee_swing_active_token;
        state.melee_attack_started_at = now;
        state.melee_swing_armed = false;
        return true;
    },

    function CollectSkillIntent(player, state, now, onGround, melee, walkDown, walkPressed, walkReleased, attackPressed, attack2Down, attack2Pressed, duckDown, buttons)
    {
        if (state == null || state.skill_commit_tick == state.input_tick_serial) { return null; }
        if (attack2Pressed && state.right_activation_armed)
        {
            return {
                mode = "right_dash_push",
                token = "right:" + state.right_activation_serial.tostring(),
                priority = 3,
                melee = melee,
                walk_down = walkDown,
                attack2_down = attack2Down,
                attack2_pressed = attack2Pressed,
                duck_down = duckDown,
                buttons = buttons,
            };
        }
        local canAttack = state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN || state.state_name == this.STATE_GROUND_HOLD || (onGround && state.state_name == this.STATE_GROUND_IDLE);
        if (attackPressed && state.attack_activation_armed && walkDown && canAttack)
        {
            return {
                mode = "attack",
                token = "attack:" + state.attack_activation_serial.tostring(),
                priority = 2,
            };
        }
        local canNormal = state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN;
        if (walkReleased && state.walk_activation_armed && canNormal)
        {
            return {
                mode = "normal",
                token = "normal:" + state.skill_key_press_serial.tostring(),
                priority = 1,
            };
        }
        return null;
    },

    function MarkSkillIntentCommitted(state, intent)
    {
        state.skill_commit_tick = state.input_tick_serial;
        state.last_committed_skill_activation_token = intent.token;
        if (intent.mode == "normal") { state.walk_activation_armed = false; }
        if (intent.mode == "attack") { state.attack_activation_armed = false; }
        if (intent.mode == "right_dash_push") { state.right_activation_armed = false; }
        this.Log("[XNP GR INPUT] skill_intent_committed tick=" + state.input_tick_serial.tostring() + " mode=" + intent.mode + " token=" + intent.token);
    },

    function CommitSkillIntent(player, state, now, intent)
    {
        if (intent == null || state == null) { return false; }
        if (state.skill_commit_tick == state.input_tick_serial) { return false; }
        if (intent.token == state.last_committed_skill_activation_token) { return false; }
        state.pending_skill_activation_token = intent.token;
        local started = false;
        if (intent.mode == "right_dash_push")
        {
            started = this.TryStartRightDashPushInput(player, state, now, intent.melee, intent.walk_down, intent.duck_down, intent.attack2_down, intent.attack2_pressed, intent.buttons);
        }
        else if (intent.mode == "attack")
        {
            if (state.state_name == this.STATE_GROUND_IDLE)
            {
                this.TryEnterGroundHold(player, state, now);
            }
            if (state.state_name == this.STATE_GROUND_HOLD)
            {
                started = this.StartGroundDash(player, state, "attack");
            }
            else if ((state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN) && !state.attack_input_consumed && !state.dash_started_for_current_cycle)
            {
                started = this.StartGRDashStrike(player, state, "attack");
                if (started)
                {
                    state.attack_input_consumed = true;
                    this.Log("air_hold_ended reason=dash_attack");
                    this.HideOverlay(player, state);
                    this.ClearCenter(player);
                    this.Log("[XNP GR LEFT] dash_started ent=" + this.GetEntityIndexSafe(player).tostring() + " nonce=" + state.action_nonce.tostring());
                }
            }
        }
        else if (intent.mode == "normal")
        {
            if (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN)
            {
                started = this.StartGRDashStrike(player, state, "normal");
                if (started) { this.Log("[XNP GR NORMAL] air_short_dash_started nonce=" + state.action_nonce.tostring() + " max_distance=" + state.dash_max_distance_snapshot.tostring()); }
            }
        }
        if (started)
        {
            this.MarkSkillIntentCommitted(state, intent);
        }
        state.pending_skill_activation_token = "";
        return started;
    },

    function FinishInputFrame(state, buttons)
    {
        if (state == null) { return; }
        state.previous_buttons = buttons;
        state.previousAttack2Down = (buttons & this.Settings.attack2_button_mask) != 0;
    },

    function RecoverStaleSkillLifecycle(player, state, now, walkDown, attackDown, attack2Down)
    {
        if (state == null) { return false; }
        local recovered = [];
        if (state.state_name != this.STATE_AIR_DASH)
        {
            if (state.pending_cost_nonce > 0 || state.dash_cost_applied)
            {
                this.RollbackDashCost(player, state, "lifecycle", "stale_pending_cost");
                recovered.append("pending_cost");
            }
            if (state.skill_busy || state.active_dash_nonce > 0)
            {
                state.skill_busy = false;
                state.active_dash_nonce = 0;
                recovered.append("active_dash");
            }
        }
        if (!attack2Down && state.right_dash_latched)
        {
            state.right_dash_latched = false;
            recovered.append("attack2_latch");
        }
        if (!attackDown && state.state_name != this.STATE_AIR_DASH && state.state_name != this.STATE_AIR_SPENT && state.attack_input_consumed)
        {
            state.attack_input_consumed = false;
            recovered.append("attack_latch");
        }
        if (!walkDown && state.state_name == this.STATE_GROUND_IDLE && state.hold_loop_active)
        {
            this.StopHoldLoop(player, state, "lifecycle_recovery");
            recovered.append("walk_latch");
        }
        if (!state.attack_dash_input_context_active && state.attack_dash_input_context_nonce > 0 && state.attack_dash_context_recent_until > 0.0 && now > state.attack_dash_context_recent_until)
        {
            this.ClearAttackDashInputContext(state);
            recovered.append("recent_attack_context");
        }
        if (recovered.len() <= 0) { return false; }
        if (now - state.last_lifecycle_recovery_time >= 0.50)
        {
            state.last_lifecycle_recovery_time = now;
            local reasonText = "";
            foreach (reason in recovered)
            {
                if (reasonText != "") { reasonText += ","; }
                reasonText += reason;
            }
            this.Log("[XNP GR INPUT] lifecycle_recovered ent=" + this.GetEntityIndexSafe(player).tostring() + " stale=" + reasonText + " reason=watchdog");
        }
        return true;
    },

    function ProbeEligibility(player, state, reason)
    {
        if (!this.Settings.probe_eligibility_debug) { return; }
        if (state == null || state.last_eligibility_reason == reason) { return; }
        local now = this.GetCurrentTime();
        state.last_eligibility_reason = reason;
        state.last_eligibility_log_time = now;
        this.Probe("eligibility ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
    },

    function ProcessPlayer(player)
    {
        if (!this.RuntimeHandlerEnterLogged)
        {
            this.RuntimeHandlerEnterLogged = true;
            this.Log("runtime_handler_enter marker=" + this.BuildMarker);
        }
        if (!this.IsSurvivorPlayer(player)) { return; }
        local state = this.GetPlayerState(player);
        if (state == null) { return; }
        if (!this.IsEligibleSurvivor(player))
        {
            this.ProbeEligibility(player, state, "dead");
            this.HideSkillHUD(player, state);
            if (state.state_name != this.STATE_GROUND_IDLE)
            {
                this.ResetGroundHorizontalDashTransaction(state, "invalid_player");
                this.ResetPlayer(player, "player_invalid");
            }
            return;
        }
        local now = this.GetCurrentTime();
        local weapon = this.GetActiveWeapon(player);
        local melee = this.IsMeleeWeapon(weapon);
        local onGround = this.IsOnGround(player);
        local buttons = this.ReadButtons(player);
        this.ShowVersionNotice(player, state, now, "process_player");
        state.current_buttons = buttons;
        local previousButtons = state.previous_buttons;
        local walkDown = (buttons & this.Settings.walk_button_mask) != 0;
        local attackDown = (buttons & this.Settings.attack_button_mask) != 0;
        local previousWalkDown = (previousButtons & this.Settings.walk_button_mask) != 0;
        local previousAttackDown = (previousButtons & this.Settings.attack_button_mask) != 0;
        local attack2Down = (buttons & this.Settings.attack2_button_mask) != 0;
        local previousAttack2Down = state.previousAttack2Down;
        local attack2Pressed = attack2Down && !previousAttack2Down;
        local duckDown = (buttons & this.Settings.duck_button_mask) != 0;
        local walkPressed = walkDown && !previousWalkDown;
        local walkReleased = !walkDown && previousWalkDown;
        local attackPressed = attackDown && !previousAttackDown;
        state.input_tick_serial += 1;
        this.UpdateInputActivationRearm(state, now, walkDown, previousWalkDown, attackDown, previousAttackDown, attack2Down, previousAttack2Down, walkPressed, attackPressed, attack2Pressed);
        state.skill_key_down = walkDown;
        state.skill_key_was_down = previousWalkDown;
        local humanGroundInput = this.IsHumanPlayer(player);
        if (humanGroundInput)
        {
            state.normal_button_down = walkDown;
            state.normal_fresh_press = walkPressed;
            state.normal_fresh_release = walkReleased;
        }
        state.attack_key_down = attackDown;
        state.attack_key_was_down = previousAttackDown;
        state.attack2_key_down = attack2Down;
        state.attack2_key_was_down = previousAttack2Down;
        state.duck_key_down = duckDown;
        this.RecoverStaleSkillLifecycle(player, state, now, walkDown, attackDown, attack2Down);
        this.UpdateAuthoritativeAirborneState(player, state, now);
        onGround = state.is_authoritatively_grounded;
        state.is_on_ground = onGround;
        if (humanGroundInput && walkDown != previousWalkDown)
        {
            this.Log("[XNP GR GROUND INPUT] human_edge ent=" + this.GetEntityIndexSafe(player).tostring() + " buttons=" + buttons.tostring() + " previous=" + previousButtons.tostring() + " walk_down=" + walkDown.tostring() + " fresh_press=" + walkPressed.tostring() + " grounded=" + onGround.tostring() + " state=" + state.state_name + " melee=" + melee.tostring());
        }
        this.UpdateSkillChargeRecharge(player, state, now);
        this.UpdateSkillHUD(player, state, now);
        this.MaintainFall98Window(player, state, now);
        this.MaintainSkillFallImmunity(player, state, now, onGround);
        this.MaintainSkillSelfImpactGuard(player, state, now, onGround);
        this.MaintainSkillAdrenaline(player, state, now);
        if (walkPressed) { state.ground_activation_consumed = false; }
        if (walkPressed)
        {
            this.RegisterSkillKeyPress(player, state, now, walkPressed);
            if (humanGroundInput) { state.normal_press_serial = state.skill_key_press_serial; }
        }
        if (walkReleased)
        {
            if (state.pending_jump_skill_press)
            {
                this.Log("[XNP GR GATE] jump_buffer_cancelled ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=key_released");
                this.ClearPendingJumpSkillPress(state);
            }
            state.ground_press_blocked_until_release = false;
            state.ground_press_rejected_logged = false;
            state.suppress_skill_until_release_after_tongue_escape = false;
        }
        if (walkPressed && state.tongue_escape_armed)
        {
            this.TryManualTongueEscapeFromSkillInput(player, state, now);
            this.FinishInputFrame(state, buttons);
            return;
        }
        state.was_on_ground = onGround;
        if (this.IsUsableEntity(weapon))
        {
            this.ProcessFastSwitch(player, weapon, state);
        }
        if (walkPressed) { this.Probe("walk_pressed ent=" + this.GetEntityIndexSafe(player).tostring()); }
        if (walkReleased) { this.Probe("walk_released ent=" + this.GetEntityIndexSafe(player).tostring()); }
        if (attackPressed) { this.Probe("attack_pressed ent=" + this.GetEntityIndexSafe(player).tostring()); }
        local meleeSwingStarted = this.BeginMeleeSwingToken(state, now, melee, attackPressed);
        if (meleeSwingStarted)
        {
            state.melee_special_hit_keys = {};
            state.common_blast_trigger_keys = {};
            state.common_blast_damage_targets = {};
            this.StartRockMeleeWindow(player, state, now);
        }
        if (state.rock_melee_active) { this.ProcessRockMeleeWindow(player, state, now); }
        if (walkPressed && !this.HasSkillChargeAvailable(player, state, "ground_normal")) { this.ProbeEligibility(player, state, "charge_empty"); }
        if (walkReleased)
        {
            this.StopHoldLoop(player, state, "key_released");
            if (state.state_name == this.STATE_AIR_DASH)
            {
                state.skill_key_released_during_dash = true;
            }
        }
        this.ProcessFallRuntimeRescue(player, state, now);
        this.MaintainFallProtection(player, state);
        this.MaintainSmokerBreakoutState(player, state, now);
        this.MaintainTankStun(state);
        this.ProcessTankAreaKnockbackVerify(player, state, now);
        this.ProcessRightHeavyPushVerify(player, state, now);
        this.ProcessTankPlayerRecoilVerify(player, state, now);
        this.ProcessTankImpact(player, state, now);
        this.HandleGroundAirborneCoastSkillConflict(player, state, now, walkDown, attackPressed, attack2Pressed);
        this.ProcessGroundHorizontalDash(player, state, now);
        this.ProcessDash(player, state, now);
        this.MaintainRightDashTerminalVelocityGuard(player, state, now);
        this.SuppressGroundAirborneCoastReleaseIntent(state, walkReleased);
        if (state.state_name == this.STATE_AIR_DASH)
        {
            this.FinishInputFrame(state, buttons);
            return;
        }
        if (state.suppress_skill_until_release_after_tongue_escape && walkDown)
        {
            this.FinishInputFrame(state, buttons);
            return;
        }
        if (humanGroundInput && state.normal_fresh_press && this.TryStartGroundTapHorizontalDash(player, state, now, melee, state.normal_fresh_press, attackPressed, attack2Down, attack2Pressed))
        {
            this.FinishInputFrame(state, buttons);
            return;
        }
        local skillIntent = this.CollectSkillIntent(player, state, now, onGround, melee, walkDown, walkPressed, walkReleased, attackPressed, attack2Down, attack2Pressed, duckDown, buttons);
        if (this.CommitSkillIntent(player, state, now, skillIntent))
        {
            this.FinishInputFrame(state, buttons);
            return;
        }
        if (melee && !((state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN) && attackPressed)) { this.ProcessFastMeleeCooldown(player, weapon, state, now, meleeSwingStarted); }
        if (!melee || this.IsOnLadder(player))
        {
            if (!melee) { this.ProbeEligibility(player, state, "not_melee"); }
            else { this.ProbeEligibility(player, state, "ladder"); }
            this.ClearPendingJumpSkillPress(state);
            if (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN) { this.LeaveAirHold(player, state, "air_hold_cancelled"); }
            if (state.state_name == this.STATE_GROUND_HOLD) { this.LeaveGroundHold(player, state, "ground_hold_cancelled_weapon"); }
            if (state.state_name != this.STATE_AIR_DASH) { this.HideOverlay(player, state); }
            this.FinishInputFrame(state, buttons);
            return;
        }
        if (onGround)
        {
            this.ProbeEligibility(player, state, "ground");
            if (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN)
            {
                this.CancelAirHoldOnGroundContact(player, state);
            }
            if (state.state_name == this.STATE_GROUND_HOLD)
            {
                if (!walkDown)
                {
                    this.LeaveGroundHold(player, state, "ground_hold_cancelled_key");
                    this.FinishInputFrame(state, buttons);
                    return;
                }
                this.FinishInputFrame(state, buttons);
                return;
            }
            if (walkDown && this.TryEnterGroundHold(player, state, now))
            {
                this.FinishInputFrame(state, buttons);
                return;
            }
            if (!walkDown)
            {
                this.ProbeEligibility(player, state, "walk_not_down");
            }
            this.FinishInputFrame(state, buttons);
            return;
        }
        if (state.air_action_spent)
        {
            this.ProbeEligibility(player, state, "air_spent");
            this.FinishInputFrame(state, buttons);
            return;
        }
        if (state.state_name == this.STATE_AIR_HOLD || state.state_name == this.STATE_AIR_HOLD_CHAIN)
        {
            this.ApplySlowFall(player, state);
            this.ShowOverlay(player, state);
            this.FinishInputFrame(state, buttons);
            return;
        }
        if (this.CanStartSkill(player, state, now, walkPressed))
        {
            this.FinishInputFrame(state, buttons);
            return;
        }
        else if (!walkDown)
        {
            this.ProbeEligibility(player, state, "walk_not_down");
        }
        this.FinishInputFrame(state, buttons);
    },

    function Think()
    {
        if (this.Settings == null || !this.Settings.enabled) { return this.Defaults.think_interval; }
        local now = this.GetCurrentTime();
        this.CleanupSpecialHitDedup(now);
        this.CleanupExplosionSoundDedup(now);
        this.CleanupImpactFeedbackDedup(now);
        this.CleanupDashDamageContext(now);
        this.CleanupTankMeleeRuntimeGuards(now);
        this.CleanupTeammateComboRuntime(now);
        this.CleanupCommonBlastDamageGuard(now);
        this.CleanupWitchMeleeCombos();
        this.MaintainX2MeleeOverdrives(now);
        this.MaintainSmokerBreakoutPending(now);
        this.MaintainAreaStunControllers(now);
        this.MaintainVerifiedSpecialLaunches(now);
        this.MaintainDashSkillFxCleanup(now);
        this.MaintainCommonRagdollLaunch(now);
        this.UpdateActiveTankRockRegistry(now);
        this.ProcessRockDebrisCleanup(now);
        this.ProcessRockDestroyVerifications(now);
        this.ProcessSecondaryShards(now);
        this.CleanupParryDamageTransactions(now);
        local player = null;
        while ((player = Entities.FindByClassname(player, "player")) != null)
        {
            this.ProcessPlayer(player);
        }
        return this.Settings.think_interval;
    },

    function GetThinkInterval()
    {
        if (this.Settings == null) { return this.Defaults.think_interval; }
        return this.Settings.think_interval;
    },

    function ResetPlayer(player, reason)
    {
        this.ClearSkillFallImmunity(player, "reset_" + reason);
        this.ClearSkillSelfImpactGuard(player, "reset_" + reason);
        this.ClearX2MeleeOverdriveForPlayer(player, reason);
        this.ClearTeammateComboForPlayer(player);
        local state = this.GetPlayerState(player);
        if (state == null) { return; }
        this.ResetGroundHorizontalDashTransaction(state, "state_reset");
        this.CleanupBoomerBlastTempEntities(state);
        state.boomer_blast_triggered_nonce = 0;
        state.boomer_blast_pending_nonce = 0;
        state.boomer_blast_center = null;
        state.boomer_blast_primary_target = -1;
        state.boomer_blast_affected_targets = {};
        state.tutorial_range_push_targets = {};
        state.tutorial_range_push_last_scan_time = 0.0;
        state.primary_spark_candidate = null;
        state.primary_spark_played_nonce = 0;
        state.left_dash_teammate_contacts = {};
        state.right_terminal_guard_active = false;
        state.right_terminal_guard_until = 0.0;
        state.right_terminal_guard_direction = null;
        state.right_terminal_guard_nonce = 0;
        state.ground_skill_raw_prev_down = false;
        state.ground_skill_raw_armed = true;
        state.ground_airborne_coast_suppress_release_serial = 0;
        if (state.state_name == this.STATE_GROUND_IDLE && state.last_reset_reason == reason && !state.skill_busy && state.pending_cost_nonce <= 0 && state.active_dash_nonce <= 0) { return; }
        if (state.state_name == this.STATE_AIR_DASH)
        {
            this.AbortDashAndResetTransientState(player, state, reason);
        }
        if (state.dash_cost_applied) { this.RollbackDashCost(player, state, state.dash_mode, "reset_" + reason); }
        this.HideOverlay(player, state);
        this.ClearCenter(player);
        state.state_name = this.STATE_GROUND_IDLE;
        state.state_start_time = this.GetCurrentTime();
        state.air_action_spent = false;
        state.action_nonce = 0;
        state.action_hit_count = 0;
        state.action_special_count = 0;
        state.target_hit_entindices = {};
        state.attack_common_kill_targets = {};
        state.natural_push_targets = {};
        state.normal_start_control_targets = {};
        state.normal_start_control_pulse_nonce = 0;
        state.right_line_sweep_targets = {};
        state.right_line_sweep_logged_nonce = 0;
        state.right_dash_path_points = [];
        state.right_dash_path_distance = 0.0;
        state.right_dash_previous_budget_origin = null;
        state.right_dash_cap_snapshot = 0.0;
        state.right_dash_speed_snapshot = 0.0;
        state.right_dash_hard_deadline = 0.0;
        state.right_target_previous_origins = {};
        state.right_final_path_catch_nonce = 0;
        this.AbortPendingRightHeavyTransactions(player, state, "player_reset");
        state.right_heavy_verify = {};
        state.right_heavy_safe_displacement_targets = {};
        state.air_shove_hit_targets = {};
        state.common_blast_trigger_keys = {};
        state.common_blast_damage_targets = {};
        state.rock_melee_window_attack_id = 0;
        state.rock_melee_window_until = 0.0;
        state.rock_melee_next_scan_at = 0.0;
        state.rock_melee_scan_count = 0;
        state.rock_melee_processed = {};
        state.rock_melee_active = false;
        state.rock_melee_complete_logged = false;
        state.rock_melee_previous_origins = {};
        state.rock_melee_previous_velocities = {};
        state.rock_melee_first_seen_at = {};
        state.rock_melee_probe_logged = {};
        state.rock_melee_enum_logged = {};
        state.rock_melee_enum_seen_ids = {};
        state.rock_melee_next_probe_at = 0.0;
        state.rock_melee_previous_swing_start = null;
        state.rock_melee_previous_swing_end = null;
        state.rock_melee_entities_seen = 0;
        state.rock_melee_candidate_count = 0;
        state.rock_melee_intersection_count = 0;
        state.rock_melee_destroyed_count = 0;
        state.rock_entity_destroyed_count = 0;
        state.rock_parry_success_count = 0;
        state.rock_parry_player_failure_count = 0;
        state.rock_melee_confirmed_contact_count = 0;
        state.rock_melee_remove_failures = 0;
        state.rock_melee_pending_verify = 0;
        state.right_dash_latched = false;
        state.right_dash_nonce = 0;
        state.right_dash_until = 0.0;
        state.dash_previous_origin = null;
        state.dash_current_origin = null;
        state.dash_direction = null;
        state.dash_start_origin = null;
        state.dash_start_time = 0.0;
        state.dash_trigger_source = "";
        state.dash_mode = "";
        state.dash_finish_done = false;
        state.dash_finish_requested = false;
        state.dash_finish_reason = "";
        state.dash_started_for_current_cycle = false;
        state.dash_started_from_ground = false;
        state.attack_input_consumed = false;
        state.dash_cost_applied = false;
        state.dash_cost_amount_applied = 0.0;
        state.dash_cost_health_before = 0;
        state.dash_cost_buffer_before = 0.0;
        state.dash_cost_buffer_after = 0.0;
        state.dash_cost_temp_spent = 0.0;
        state.dash_cost_hp_spent = 0;
        state.dash_cost_source = "";
        state.pending_cost_nonce = 0;
        state.active_dash_nonce = 0;
        state.skill_busy = false;
        state.dash_aborted = false;
        state.ground_activation_consumed = false;
        state.ground_activation_press_serial = 0;
        state.dash_common_passthrough_count = 0;
        state.dash_common_passthrough_logged_nonce = 0;
        state.dash_passthrough_correction_logged_nonce = 0;
        state.common_aoe_pushed_targets = {};
        state.common_aoe_push_logged_nonce = 0;
        state.last_area_stun_scan_time = 0.0;
        state.area_stun_hit_targets = {};
        state.area_stun_target_count = 0;
        state.area_stun_special_count = 0;
        state.area_stun_common_count = 0;
        state.area_stun_logged_nonce = 0;
        state.last_world_trace_fraction = 1.0;
        state.last_world_trace_normal = null;
        state.last_safe_dash_origin = null;
        state.last_safe_dash_time = 0.0;
        state.post_dash_brake_nonce = 0;
        state.tank_overlap_checked_nonce = 0;
        state.tank_overlap_resolved_nonce = 0;
        state.tank_overlap_failed_nonce = 0;
        state.tank_knockback_nonce = 0;
        state.tank_knockback_failed_reasons = {};
        this.MaintainTankStun(state);
        if (this.IsUsableEntity(state.tank_stun_target))
        {
            this.SetFloatProp(state.tank_stun_target, "m_flLaggedMovementValue", state.tank_stun_original_speed);
        }
        state.tank_stun_target = null;
        state.tank_stun_target_entindex = -1;
        state.tank_stun_until = 0.0;
        state.tank_stun_original_speed = 1.0;
        state.tank_recoil_nonce = 0;
        this.ClearPendingTankTarget(state);
        state.pending_tank_contact_nonce = 0;
        state.pending_tank_candidate_log_nonce = 0;
        state.pending_tank_not_reached_nonce = 0;
        state.pending_tank_damage_context_nonce = 0;
        state.tank_melee_minor_stagger_until = 0.0;
        state.last_safe_dash_origin = null;
        state.last_safe_dash_time = 0.0;
        state.post_dash_brake_nonce = 0;
        state.tank_overlap_checked_nonce = 0;
        state.tank_overlap_resolved_nonce = 0;
        state.tank_overlap_failed_nonce = 0;
        this.ClearTankImpactState(state);
        state.fall_protection_active = false;
        state.fall_damage_guard_active = false;
        state.slow_fall_active = false;
        state.fall_protection_until = 0.0;
        state.fall_protection_air_until = 0.0;
        state.fall_protection_ground_contact_time = 0.0;
        state.fall_protection_ground_until = 0.0;
        state.fall_protection_pending_finish = false;
        state.fall_protection_source = "";
        state.fall_protection_armed_logged = false;
        state.fall_protection_consumed_logged = false;
        state.fall_protection_block_logged = false;
        state.fall_protection_failure_logged = false;
        this.ClearFallRuntimeRescueState(state);
        this.ClearFall98State(state);
        state.third_slash_finisher_nonce = 0;
        state.charge_ready_feedback_armed = false;
        state.charge_ready_feedback_last_at = 0.0;
        state.tank_melee_combo = {};
        state.fall_velocity_clamp_count = 0;
        state.hold_loop_active = false;
        state.hold_rearm_at = 0.0;
        state.hold_auto_dash_at = 0.0;
        state.skill_hud_temp_gain = 0;
        state.smoker_breakout_aftershock_active = false;
        state.smoker_breakout_aftershock_until = 0.0;
        state.smoker_breakout_aftershock_next_at = 0.0;
        state.smoker_breakout_aftershock_targets = {};
        state.smoker_breakout_aftershock_nonce = 0;
        state.tongue_escape_armed = false;
        state.tongue_escape_token = 0;
        state.tongue_escape_victim_userid = 0;
        state.tongue_escape_smoker_userid = 0;
        state.tongue_escape_smoker_entindex = -1;
        state.tongue_escape_grabbed_at = 0.0;
        state.tongue_escape_consumed = false;
        state.tongue_escape_last_skill_press_at = 0.0;
        state.tongue_escape_waiting_for_fresh_press = false;
        state.tongue_escape_duplicate_logged = false;
        state.tongue_escape_reject_reasons = {};
        state.suppress_skill_until_release_after_tongue_escape = false;
        state.aerial_chain_dash_free = false;
        state.air_session_active = false;
        state.air_session_id = 0;
        state.air_session_attack_count = 0;
        state.held_air_activation_consumed = false;
        state.held_air_activation_session_id = 0;
        state.held_air_activation_entered_at = 0.0;
        state.airborne_candidate_since = 0.0;
        state.airborne_confirmed_at = 0.0;
        state.airborne_consecutive_ticks = 0;
        state.is_authoritatively_grounded = true;
        state.ground_press_blocked_until_release = false;
        state.ground_press_rejected_logged = false;
        this.ClearPendingJumpSkillPress(state);
        state.current_slash_index = 0;
        state.slash_qualified_this_dash = false;
        state.slash_qualified_target = -1;
        state.slash_qualified_type = "";
        state.skill_key_released_during_dash = false;
        state.attack2_key_down = false;
        state.attack2_key_was_down = false;
        state.previousAttack2Down = false;
        state.duck_key_down = false;
        state.previous_buttons = 0;
        state.current_buttons = 0;
        state.skill_key_down = false;
        state.skill_key_was_down = false;
        state.attack_key_down = false;
        state.attack_key_was_down = false;
        state.last_lifecycle_recovery_time = 0.0;
        state.landed_event_consumed = true;
        this.HideSkillHUD(player, state);
        this.ResetSkillCooldownState(state);
        this.ClearSkillAdrenalineState(state);
        if (reason == "round_start" || reason == "map_transition" || reason == "player_spawn" || reason == "player_team" || reason == "defibrillator_used")
        {
            this.InitializeSkillCharges(state, true);
        }
        this.ResetComboState(player, state, reason);
        state.last_reset_reason = reason;
        this.Log("state_reset reason=" + reason);
    },

    function ResetAll(reason)
    {
        this.SkillFallImmunity = {};
        this.SkillFallImmunitySerial = 0;
        this.SkillSelfImpactGuard = {};
        this.SkillSelfImpactGuardSerial = 0;
        this.ClearAllX2MeleeOverdrives(reason);
        this.WitchMeleeCombo = {};
        this.WitchComboDamageGuard = {};
        this.X2ExtraDamageGuard = {};
        this.DashDamageContext = {};
        this.SpecialHitDedup = {};
        this.ExplosionSoundDedup = {};
        this.SkillImpactSparkDedup = {};
        this.SkillImpactFxDedup = {};
        this.ImpactShakeDedup = {};
        this.TankComboExtraDamageGuard = {};
        this.ProcessedTankMeleeAttackIds = {};
        this.TankX2SparkDedup = {};
        this.SkillAttackTankSparkDedup = {};
        this.TankComboRejectLogDedup = {};
        this.TeammateComboState = {};
        this.TeammateComboExtraDamageGuard = {};
        this.ProcessedTeammateMeleeAttackIds = {};
        this.TeammateComboRejectLogDedup = {};
        this.MeleePrimarySparkDedup = {};
        this.CommonBlastDamageGuard = {};
        this.CommonRagdollPending = {};
        this.SmokerBreakoutPending = {};
        this.ProcessedRockEntityIds = {};
        this.ClearRockDestroyVerifications(reason);
        this.RockDestroySerial = 0;
        this.ClearParryDamageTransactions(reason);
        this.ClearActiveTankRockRegistry(reason);
        this.ClearAllRockDebris(reason);
        this.ClearAllSecondaryShards(reason);
        this.SecondaryShardSerial = 0;
        this.SecondaryShardBatchSerial = 0;
        this.SecondaryShardNextUpdateAt = 0.0;
        this.ClearVerifiedSpecialLaunches(reason);
        this.ClearAreaStunControllers(reason);
        this.AreaFxCleanup = {};
        local player = null;
        while ((player = Entities.FindByClassname(player, "player")) != null)
        {
            if (this.IsSurvivorPlayer(player)) { local state = this.GetPlayerState(player); this.ResetGroundHorizontalDashTransaction(state, "round_start_or_round_reset"); this.ResetPlayer(player, reason); }
        }
    },

    function NotifyAll()
    {
        if (!this.Settings.load_message) { return; }
        if (this.BalanceNoticeShown) { return; }
        local player = null;
        while ((player = Entities.FindByClassname(player, "player")) != null)
        {
            if (!this.IsSurvivorPlayer(player)) { continue; }
            local index = this.GetEntityIndexSafe(player);
            if (index < 0) { continue; }
            try { ClientPrint(player, 3, this.Settings.load_message_text); } catch (error) {}
            this.NotifiedUsers[index] <- true;
        }
        this.BalanceNoticeShown = true;
    },

    function ShowVersionNotice(player, state, now, reason)
    {
        if (!this.Settings.version_notice_enabled || state == null) { return; }
        if (!this.IsHumanPlayer(player) || !this.IsEligibleSurvivor(player)) { return; }
        if (this.Settings.version_notice_once_per_map && state.version_notice_shown) { return; }
        try { ClientPrint(player, 3, this.Settings.version_notice_line1); } catch (error) {}
        try { ClientPrint(player, 3, this.Settings.version_notice_line2); } catch (error2) {}
        state.version_notice_shown = true;
        state.version_notice_until = now + this.Settings.version_notice_show_seconds;
        this.Log("[XNP GR NOTICE] shown ent=" + this.GetEntityIndexSafe(player).tostring() + " reason=" + reason);
    },

    function StartThinker()
    {
        if (this.Thinker != null && this.IsUsableEntity(this.Thinker)) { return; }
        local thinker = null;
        try { thinker = SpawnEntityFromTable("info_target", { targetname = this.ThinkName }); } catch (error) { thinker = null; }
        if (!this.IsUsableEntity(thinker))
        {
            this.Log("BLOCKER thinker_spawn_failed");
            return;
        }
        try
        {
            thinker.ValidateScriptScope();
            local scope = thinker.GetScriptScope();
            scope["XNP_GhostrunnerExecutionBranchThink"] <- function()
            {
                if ("XNP_GhostrunnerExecutionBranch" in getroottable())
                {
                    ::XNP_GhostrunnerExecutionBranch.Think();
                    return ::XNP_GhostrunnerExecutionBranch.GetThinkInterval();
                }
                return 1.0;
            };
            AddThinkToEnt(thinker, "XNP_GhostrunnerExecutionBranchThink");
            this.Probe("think_registered entity=" + this.ThinkName);
        }
        catch (error2)
        {
            this.Log("BLOCKER thinker_install_failed error=" + error2);
            return;
        }
        this.Thinker = thinker;
    },

    function RegisterEvents()
    {
        if (this.EventsRegistered) { return; }
        __CollectEventCallbacks(this, "OnGameEvent_", "GameEventCallbacks", RegisterScriptGameEventListener);
        this.EventsRegistered = true;
    },

    function PrecacheRockDebrisAsset()
    {
        try
        {
            PrecacheModel(this.Settings.XNP_GR_ROCK_DEBRIS_MODEL);
            this.Log("[XNP GR ROCK] debris_precached asset=" + this.Settings.XNP_GR_ROCK_DEBRIS_MODEL);
            return true;
        }
        catch (error)
        {
            this.Log("[XNP GR ROCK] debris_precache_failed asset=" + this.Settings.XNP_GR_ROCK_DEBRIS_MODEL + " error=" + error);
        }
        return false;
    },

    function PrecacheBoomerBlastAssets()
    {
        if (!this.Settings.boomer_blast_enabled) { return false; }
        this.Log("[XNP GR BOOMER BLAST] particle_route=info_particle_system sound_emit_route=EmitSoundOn particle=" + this.Settings.boomer_blast_particle + " sound=" + this.Settings.boomer_blast_sound);
        return true;
    },

    function Init()
    {
        this.LoadSettings();
        this.PrecacheRockDebrisAsset();
        this.PrecacheBoomerBlastAssets();
        this.RegisterEvents();
        this.StartThinker();
        this.Log("fall_damage_hook_installed method=root_AllowTakeDamage");
        this.NotifyAll();
        this.Log("init complete version=" + this.Version + " build_marker=" + this.BuildMarker);
    },

    function OnGameEvent_round_start(params) { this.ResetAll("round_start"); },
    function OnGameEvent_round_end(params) { this.ResetAll("round_end"); },
    function OnGameEvent_map_transition(params) { this.ResetAll("map_transition"); },
    function OnGameEvent_mission_lost(params) { this.ResetAll("mission_lost"); },
    function OnGameEvent_player_spawn(params)
    {
        local player = null;
        try { player = GetPlayerFromUserID(params.userid); } catch (error) { player = null; }
        if (player != null) { local state = this.GetPlayerState(player); this.ResetGroundHorizontalDashTransaction(state, "player_spawn"); this.ResetPlayer(player, "player_spawn"); }
    },
    function OnGameEvent_defibrillator_used(params)
    {
        local player = null;
        try { player = GetPlayerFromUserID(params.subject); } catch (error) { player = null; }
        if (player != null) { this.ResetPlayer(player, "defibrillator_used"); }
    },
    function OnGameEvent_player_team(params)
    {
        local player = null;
        try { player = GetPlayerFromUserID(params.userid); } catch (error) { player = null; }
        if (player != null) { this.ResetPlayer(player, "player_team"); }
    },
    function ResolveDirectRockEventEntity(params)
    {
        foreach (key in ["entityid", "entindex", "victim_entindex"])
        {
            if (!(key in params)) { continue; }
            local entity = null;
            try { entity = this.GetEntityFromIndex(params[key].tointeger()); } catch (error) { entity = null; }
            if (this.IsUsableEntity(entity)) { return entity; }
        }
        return null;
    },
    function ResolveDirectRockEventAttacker(params)
    {
        if (!("attacker" in params)) { return null; }
        local attacker = null;
        try { attacker = GetPlayerFromUserID(params.attacker); } catch (error) { attacker = null; }
        if (this.IsUsableEntity(attacker)) { return attacker; }
        try { attacker = this.GetEntityFromIndex(params.attacker.tointeger()); } catch (error2) { attacker = null; }
        if (this.IsUsableEntity(attacker)) { return attacker; }
        return null;
    },
    function TryDestroyRockFromDirectHitEvent(params, eventName)
    {
        if (!this.Settings.XNP_GR_ROCK_BREAK_ENABLED) { return false; }
        local rock = this.ResolveDirectRockEventEntity(params);
        if (!this.IsUsableEntity(rock) || this.GetClassname(rock) != "tank_rock") { return false; }
        local attacker = this.ResolveDirectRockEventAttacker(params);
        if (!this.IsMeleeDamageEvent(attacker, params)) { return false; }
        local state = this.GetPlayerState(attacker);
        if (state == null || !state.rock_melee_active || state.rock_melee_window_attack_id <= 0) { return false; }
        local origin = this.GetOriginSafe(rock);
        if (origin == null) { return false; }
        local velocity = this.ReadVelocityVector(rock);
        local forward = this.NormalizeVector(this.GetViewForward(attacker));
        if (forward == null) { forward = Vector(1.0, 0.0, 0.0); }
        this.Log("[XNP GR ROCK] direct_hit_event event=" + eventName + " rock=" + this.GetEntityIndexSafe(rock).tostring() + " attack_id=" + state.rock_melee_window_attack_id.tostring());
        return this.DestroyTankRockFromMelee(attacker, state, rock, state.rock_melee_window_attack_id, origin, velocity, forward, "direct_hit_event");
    },
    function OnGameEvent_entity_hurt(params)
    {
        this.TryDestroyRockFromDirectHitEvent(params, "entity_hurt");
    },
    function OnGameEvent_player_hurt(params)
    {
        local attacker = null;
        local victim = null;
        try
        {
            attacker = GetPlayerFromUserID(params.attacker);
        }
        catch (error)
        {
            attacker = null;
        }
        try
        {
            victim = GetPlayerFromUserID(params.userid);
        }
        catch (error2)
        {
            victim = null;
        }
        this.TryCorrectParryResidualPostHurt(params, victim, attacker);
        if (!this.IsMeleeDamageEvent(attacker, params)) { return; }
        local state = this.GetPlayerState(attacker);
        if (state == null) { return; }
        local attackId = state.melee_attack_serial;
        if (attackId <= 0) { attackId = (this.GetCurrentTime() * 10.0).tointeger(); }
        if (this.IsValidTeammateTarget(attacker, victim))
        {
            if (this.IsTeammateComboExtraDamageGuarded(attacker, victim)) { return; }
            if (this.IsMarkedInternalDamage(attacker, victim)) { return; }
            local teammateDamage = this.GetDamageAmountFromParams(params);
            if (teammateDamage <= 0.0) { return; }
            if (this.IsDashAttackMode(state))
            {
                this.PlayAttackDashConfirmedHitExplosionSound(attacker, state, victim, "teammate", state.action_nonce);
                this.TryTriggerBoomerBlastFromAttackContact(attacker, state, victim, "teammate");
            }
            local victimIndex = this.GetEntityIndexSafe(victim);
            local victimKey = victimIndex.tostring();
            local activeRangeKey = this.GetDashAreaDedupKey(state.action_nonce, victimIndex);
            if (this.IsRightDashPushMode(state) && activeRangeKey in state.tutorial_range_push_targets) { return; }
            local teammateSource = "melee";
            if (victimKey in state.left_dash_teammate_contacts)
            {
                local contact = state.left_dash_teammate_contacts[victimKey];
                if (contact != null && typeof contact == "table" && this.GetCurrentTime() <= contact.expires_at && contact.nonce == state.action_nonce)
                {
                    teammateSource = "left_dash";
                }
            }
            this.HandleTeammateMeleeCombo(attacker, victim, state, attackId, teammateDamage, teammateSource);
            return;
        }
        if (!this.IsQualifiedSpecialInfected(victim)) { return; }
        if (this.GetSpecialInfectedType(victim) == "tank" && this.IsTankComboExtraDamageGuarded(attacker, victim))
        {
            this.LogTankComboRejectOnce(attacker, victim, attackId, "extra_damage_guard", "");
            return;
        }
        if (this.IsCommonBlastDamageGuarded(attacker, victim)) { return; }
        if (this.IsX2ExtraDamageGuarded(attacker, victim) || this.IsWitchComboDamageGuarded(attacker, victim)) { return; }
        if (this.IsMarkedInternalDamage(attacker, victim)) { return; }
        local damageAmount = this.GetDamageAmountFromParams(params);
        if (damageAmount <= 0.0) { return; }
        if (this.IsNativeMeleeEventFromAttackDashContext(attacker, victim, state, damageAmount)) { return; }
        if (this.IsDamageFromActiveDashContext(attacker, victim)) { return; }
        if (this.IsTankTarget(victim))
        {
            if (!this.HandleTankOrdinaryMeleeCombo(attacker, victim, state, attackId, damageAmount)) { return; }
        }
        else
        {
            this.HandleX2OrdinaryMeleeHit(attacker, victim, state, attackId, damageAmount, 1.0);
        }
        this.HandleQualifiedSpecialHit(attacker, victim, "melee", attackId, damageAmount);
    },
    function OnGameEvent_infected_hurt(params)
    {
        local attacker = null;
        try
        {
            attacker = GetPlayerFromUserID(params.attacker);
        }
        catch (error)
        {
            attacker = null;
        }
        local victim = null;
        if ("entityid" in params) { victim = this.GetEntityFromIndex(params.entityid); }
        if (!this.IsMeleeDamageEvent(attacker, params)) { return; }
        local state = this.GetPlayerState(attacker);
        if (state == null) { return; }
        local attackId = state.melee_attack_serial;
        if (attackId <= 0) { attackId = (this.GetCurrentTime() * 10.0).tointeger(); }
        if (this.GetSpecialInfectedType(victim) == "tank" && this.IsTankComboExtraDamageGuarded(attacker, victim))
        {
            this.LogTankComboRejectOnce(attacker, victim, attackId, "extra_damage_guard", "");
            return;
        }
        if (this.IsCommonBlastDamageGuarded(attacker, victim)) { return; }
        if (this.IsX2ExtraDamageGuarded(attacker, victim) || this.IsWitchComboDamageGuarded(attacker, victim)) { return; }
        if (this.IsMarkedInternalDamage(attacker, victim)) { return; }
        local damageAmount = this.GetDamageAmountFromParams(params);
        if (damageAmount <= 0.0) { return; }
        if (this.IsNativeMeleeEventFromAttackDashContext(attacker, victim, state, damageAmount)) { return; }
        if (this.IsDamageFromActiveDashContext(attacker, victim)) { return; }
        if (this.GetClassname(victim) == "infected")
        {
            this.HandleX2OrdinaryMeleeHit(attacker, victim, state, attackId, damageAmount, 1.0);
            this.HandleCommonMeleeImpact(attacker, victim, state, attackId);
            return;
        }
        if (!this.IsQualifiedSpecialInfected(victim)) { return; }
        if (this.IsTankTarget(victim))
        {
            if (!this.HandleTankOrdinaryMeleeCombo(attacker, victim, state, attackId, damageAmount)) { return; }
        }
        else
        {
            this.HandleX2OrdinaryMeleeHit(attacker, victim, state, attackId, damageAmount, 1.0);
        }
        this.HandleQualifiedSpecialHit(attacker, victim, "melee", attackId, damageAmount);
    },
    function OnGameEvent_player_death(params)
    {
        local player = null;
        try { player = GetPlayerFromUserID(params.userid); } catch (error) { player = null; }
        if (player != null)
        {
            this.MarkPendingRockParryFailure(player, "failed_player_incapacitated");
            this.ResetGroundHorizontalDashTransaction(this.GetPlayerState(player), "player_death");
            this.ClearTongueEscapeForSmoker(player, "smoker_death");
            this.ResetPlayer(player, "player_death");
        }
    },
    function OnGameEvent_player_incapacitated(params)
    {
        local player = null;
        try { player = GetPlayerFromUserID(params.userid); } catch (error) { player = null; }
        if (player != null)
        {
            this.MarkPendingRockParryFailure(player, "failed_player_incapacitated");
            local state = this.GetPlayerState(player);
            this.ResetGroundHorizontalDashTransaction(state, "player_incapacitated");
            if (state != null && state.fall_protection_active && !state.fall_protection_failure_logged)
            {
                state.fall_protection_failure_logged = true;
                state.fall_guard_health_after = this.GetHealthSafe(player);
                local now = this.GetCurrentTime();
                local graceRemaining = state.fall_protection_ground_until - now;
                if (graceRemaining < 0.0) { graceRemaining = 0.0; }
                this.Log("FALL_GUARD_FAILURE ent=" + this.GetEntityIndexSafe(player).tostring() + " session=" + state.fall_protection_session.tostring() + " health_before=" + state.fall_guard_health_before.tostring() + " health_after=" + state.fall_guard_health_after.tostring() + " damage_type=" + state.fall_guard_last_damage_type.tostring() + " damage_amount=" + state.fall_guard_last_damage_amount.tostring() + " state=" + state.state_name + " ground_grace_remaining=" + graceRemaining.tostring() + " hook_seen=" + state.fall_guard_hook_seen.tostring() + " physical_cushion_used=" + state.fall_guard_cushion_used.tostring());
            }
            this.ResetPlayer(player, "player_incapacitated");
        }
    },
    function OnGameEvent_tongue_grab(params)
    {
        this.HandleSmokerBreakoutGrab(params, "tongue_grab");
    },
    function OnGameEvent_choke_start(params)
    {
        this.HandleSmokerBreakoutGrab(params, "choke_start");
    },
    function OnGameEvent_tongue_release(params)
    {
        this.ConfirmSmokerBreakoutRelease(params, "tongue_release");
    },
    function OnGameEvent_choke_end(params)
    {
        this.ConfirmSmokerBreakoutRelease(params, "choke_end");
    },
    function OnGameEvent_player_disconnect(params)
    {
        local player = null;
        try { player = GetPlayerFromUserID(params.userid); } catch (error) { player = null; }
        if (player != null) { this.ResetGroundHorizontalDashTransaction(this.GetPlayerState(player), "player_disconnect"); }
        this.ResetAll("player_disconnect");
    },
    function OnGameEvent_bot_player_replace(params) { this.ResetAll("bot_player_replace"); },
    function OnGameEvent_player_bot_replace(params) { this.ResetAll("player_bot_replace"); },
};

::XNP_GhostrunnerExecutionBranch <- XNP_GhostrunnerExecutionBranchTable;
::AllowTakeDamage <- function(damageTable)
{
    if ("XNP_GhostrunnerExecutionBranch" in getroottable())
    {
        return ::XNP_GhostrunnerExecutionBranch.AllowTakeDamage(damageTable);
    }
    return true;
};
::XNP_GhostrunnerExecutionBranch.Init();
