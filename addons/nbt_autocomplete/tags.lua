-- NBT Autocomplete: Copyright (C) 2023-2026, Damian Mazur ("mt1006") and Contributors. LGPL-3.0-only, see LICENSE
-- The files of suggestions_v3 as they are
return {
  compound = [==[
map_decoration
+type :MapDecorationType
+x :double
+z :double
+rotation :float

effect
+Id :RegistryId(minecraft:mob_effect) @Recommended(3) @Until(1.21)
+id :RegistryKey(minecraft:mob_effect) @Recommended(3) @Since(1.21)
+amplifier :byte @Recommended(2) @OldName(1.21, Amplifier)
+duration :int @Recommended(1) @OldName(1.21, Duration)
+ambient :boolean @OldName(1.21, Ambient)
+show_particles :boolean @OldName(1.21, ShowParticles)
+show_icon :boolean @OldName(1.21, ShowIcon)
+FactorCalculationData :compound @Until(1.21)

effect_with_hidden &effect
+hidden_effect :#effect @OldName(1.21, HiddenEffect)

sound_event
+sound_id :RegistryKey(minecraft:sound_event) @Recommended
+range :float

item_effect
+type :RegistryKey(minecraft:consume_effect_type) @Recommended
+effects :Depends<list<#effect>, RegistrySet(minecraft:mob_effect)>(type, minecraft:apply_effects, minecraft:remove_effects) @RelevantIfEq(type, minecraft:apply_effects, minecraft:remove_effects)
+probability :float @RelevantIfEq(type, minecraft:apply_effects)
+diameter :float @RelevantIfEq(type, minecraft:teleport_randomly)
+sound :either<RegistryKey(minecraft:sound_event), #sound_event> @RelevantIfEq(type, minecraft:play_sound)

global_pos
+pos :BlockPos
+dimension :RegistryKey(minecraft:dimension)

item_stack
+id :RegistryKey(minecraft:item) @Recommended
+count :int @OldName(1.21, Count)
+components :ItemComponents($../id$) @OldName(1.21, tag)

item_stack_with_slot &item_stack
+Slot :byte

item_stack_with_player_slot &item_stack
+slot :byte

equipment
+mainhand :#item_stack
+offhand :#item_stack
+feet :#item_stack
+legs :#item_stack
+chest :#item_stack
+head :#item_stack
+body :#item_stack
+saddle :#item_stack

vibration_info
+game_event :string
+distance :float
+pos :list<double>(3)
+source :UUID
+projectile_owner :UUID

vibration_selector
+event :#vibration_info
+tick :long

vibration_listener
+event :#vibration_info
+selector :#vibration_selector
+event_delay :int

potion_contents
+potion :RegistryKey(minecraft:potion)
+custom_color :int
+custom_effects :list<#effect>
+custom_name :string @Since(1.21.2)

#TODO: add support for short form with ID only on 26.3+?
block_state
+id :RegistryKey(minecraft:block) @OldName(26.3, Name)
+properties :BlockStateTags($../Name$) @OldName(26.3, Properties)

suspicious_stew_effect
+id :RegistryKey(minecraft:mob_effect)
+duration :int

drop_chances
+mainhand :float
+offhand :float
+feet :float
+legs :float
+chest :float
+head :float
+body :float
+saddle :float

spawn_data
+entity :compound
	+entity :TagsFromId(minecraft:entity_type, entity/$id$)
	+custom_spawn_rules :compound
		+block_light_limit :int
		+sky_light_limit :int
	+equipment :compound @Since(1.21)
		+loot_table :LootTable
		+slot_drop_chances :either<float, #drop_chances>

spawn_potential
+weight :int
+data :#spawn_data

villager/offers
+Recipes :list<compound>
	+buy :#item_stack @Recommended
	+sell :#item_stack @Recommended
	+buyB :#item_stack
	+uses :int
	+maxUses :int
	+rewardExp :boolean
	+specialPrice :int
	+demand :int
	+priceMultiplier :float
	+xp :int

villager/data
+type :RegistryKey(minecraft:villager_type)
+profession :RegistryKey(minecraft:villager_profession)
+level :DescribedEnum(1, novice, 2, apprentice, 3, journeyman, 4, expert, 5, master)

villager/gossip
+Target :UUID
+Type :DynamicEnum(GossipType)
+Value :int

# since 1.21.2
lock
+items :RegistrySet(minecraft:item)
+count :either<int, compound>
	+min :int
	+max :int
+components :ItemComponents
+predicates :compound

sign_text
+messages :list<TextComponent>(4)
+filtered_messages :list<TextComponent>(4)
+color :DynamicEnum(DyeColor)
+has_glowing_text :boolean

trial_spawner_config
+spawn_range :int
+total_mobs :float
+simultaneous_mobs :float
+total_mobs_added_per_player :float
+simultaneous_mobs_added_per_player :float
+ticks_between_spawn :int
+spawn_potentials :list<compound>
	+weight :int
	+data :#spawn_data
+loot_tables_to_eject :list<compound>
	+weight :int
	+data :LootTable
+items_to_drop_when_ominous :LootTable

block_predicate
+blocks :RegistrySet(minecraft:block) @Recommended
+nbt :TagsWithId(block/$../blocks$)
+state :BlockStateTags($../blocks$)

quaternion_compound
+angle :float
+axis :list<float>(3)

transformation
+translation :list<float>(3)
+left_rotation :either<list<float>(4), #quaternion_compound>
+scale :list<float>(3)
+right_rotation :either<list<float>(4), #quaternion_compound>

brightness
+block :int
+sky :int

interaction_info
+player :UUID
+timestamp :long

armor_stand_pose
+Head :list<float>(3)
+Body :list<float>(3)
+LeftArm :list<float>(3)
+RightArm :list<float>(3)
+LeftLeg :list<float>(3)
+RightLeg :list<float>(3)

warden_anger
+suspects :list<compound>
	+uuid :UUID
	+anger :int

attribute
+id :RegistryKey(minecraft:attribute) @OldName(1.21, Name)
+base :double @Recommended @OldName(1.21, Base)
+modifiers :list<compound> @OldName(1.21, Modifiers)
	+Operation :DescribedEnum(0, add, 1, multiply_base, 2, multiply)
	+UUID :RandomUUID @Until(1.21)
	+id :string @OldName(1.21, Name)
	+amount :double @OldName(1.21, Amount)
	+operation :DynamicEnum(AttributeModifierOperation) @Since(1.21)

waypoint_icon
+color :int
+style :Enum(default, bowtie)

vault_server_data
+items_to_eject :list<#item_stack>
+rewarded_players :list<UUID>
+state_updating_resumes_at :long
+total_ejections_needed :int

vault_config
+activation_range :double
+deactivation_range :double
+key_item :#item_stack
+loot_table :LootTable
+override_loot_table_to_display :LootTable

vault_shared_data
+display_item :#item_stack
+connected_particles_range :double
+connected_players :list<UUID>

profile
+name :string
+id :UUID
+properties :list<compound>
	+name :string
	+value :string
	+signature :string

kinetic_weapon_conditions
+max_duration_ticks :int
+min_speed :float
+min_relative_speed :float

firework_explosion
+shape :DynamicEnum(FireworkExplosionShape)
+color :int
+fade_colors :int
+has_trail :boolean
+has_twinkle :boolean

# until 1.21.5
legacy_hover_event_show_entity
+name :InnerTextComponent
+type :RegistryKey(minecraft:entity_type)
+id :list<int>

# until 1.21
legacy_block_pos
+X :int
+Y :int
+Z :int
]==],
  text = [==[
initial_content
+type :Enum(text, translatable, score, selector, keybind, nbt) @Until(1.21.9)
+type :Enum(text, translatable, score, selector, keybind, nbt, object) @Since(1.21.9)
+text :string
+translate :TranslationKey
+selector :EntitySelector
+keybind :Keybind
+nbt :string
+object :Enum(atlas, player) @Since(1.21.9)
+score :compound
	+name :string
	+objective :string

common
+extra :InnerTextComponent
+separator :InnerTextComponent @RelevantIfEq(type, selector, nbt) @RelevantIfNotDef(text, translate, keybind, score, object)
+source :Enum(block, entity, storage) @RelevantIfEq(type, nbt) @RelevantIfNotDef(text, translate, selector, keybind, score, object)
+interpret :boolean @RelevantIfEq(type, nbt) @RelevantIfNotDef(text, translate, selector, keybind, score, object)
+plain :boolean @RelevantIfEq(type, nbt) @RelevantIfNotDef(text, translate, selector, keybind, score, object) @Since(26.1)
+block :string @RelevantIfEq(type, nbt) @RelevantIfNotDef(text, translate, selector, keybind, score, object)
+entity :EntitySelector @RelevantIfEq(type, nbt) @RelevantIfNotDef(text, translate, selector, keybind, score, object)
+storage :string @RelevantIfEq(type, nbt) @RelevantIfNotDef(text, translate, selector, keybind, score, object)
+fallback :TranslationKey @RelevantIfEq(type, translatable) @RelevantIfNotDef(text, selector, keybind, nbt, score, object) @Until(26.1)
+fallback :either<TranslationKey, InnerTextComponent> @RelevantIfEq(type, translatable, object) @RelevantIfNotDef(text, selector, keybind, nbt, score) @Since(26.1)
+with :list<InnerTextComponent> @RelevantIfEq(type, translatable) @RelevantIfNotDef(text, selector, keybind, nbt, score, object)
+atlas :Atlas @RelevantIfEq(object, atlas) @RecommendedIfRelevant @Since(1.21.9)
+sprite :Sprite($../atlas$) @RelevantIfEq(object, atlas) @RecommendedIfRelevant @Since(1.21.9)
+player :#profile @RelevantIfEq(object, player) @RecommendedIfRelevant @Since(1.21.9)
+hat :boolean @RelevantIfEq(object, player) @RecommendedIfRelevant @Since(1.21.9)

style
+color :TextColor
+shadow_color :int @Since(1.21.4)
+font :Font
+bold :boolean
+italic :boolean
+underlined :boolean
+strikethrough :boolean
+obfuscated :boolean
+insertion :string
+hoverEvent :compound @Until(1.21.5)
	+action :Enum(show_text, show_item, show_entity) @Recommended
	+contents :Depends<InnerTextComponent, #item_stack, #legacy_hover_event_show_entity>(action, show_text, show_item, show_entity)
+clickEvent :compound @Until(1.21.5)
	+action :Enum(open_url, open_file, run_command, suggest_command, change_page, copy_to_clipboard) @Recommended
	+value :string
+hover_event :compound @Since(1.21.5)
	+action :Enum(show_text, show_item, show_entity)
	+value :InnerTextComponent @RelevantIfEq(action, show_text)
	+id :RegistryKey("$@action@show_item;minecraft:item;show_entity;minecraft:entity_type$") @RelevantIfEq(action, show_item, show_entity)
	+count :int @RelevantIfEq(action, show_item)
	+components :compound @RelevantIfEq(action, show_item)
	+name :InnerTextComponent @RelevantIfEq(action, show_entity)
	+uuid :UUID @RelevantIfEq(action, show_entity)
+click_event :compound @Since(1.21.5)
	+action :Enum(open_url, open_file, run_command, suggest_command, change_page, copy_to_clipboard) @Until(1.21.6)
	+action :Enum(open_url, open_file, run_command, suggest_command, change_page, copy_to_clipboard, show_dialog, custom) @Since(1.21.6)
	+url :string @RelevantIfEq(action, open_url)
	+path :string @RelevantIfEq(action, open_file)
	+command :string @RelevantIfEq(action, run_command, suggest_command)
	+page :int @RelevantIfEq(action, change_page)
	+value :string @RelevantIfEq(action, copy_to_clipboard)
	+dialog :string @RelevantIfEq(action, show_dialog) @Since(1.21.6)
	+id :string @RelevantIfEq(action, custom) @Since(1.21.6)
	+payload :string @RelevantIfEq(action, custom) @Since(1.21.6)
#TODO: test hover_event.id
#TODO: suggestions for click_event.dialog
]==],
  entity = [==[
_entity
+Pos :list<double>(3)
+Motion :list<double>(3)
+Rotation :list<float>(2)
+FallDistance :float @Until(1.21.5)
+fall_distance :double @Since(1.21.5)
+Fire :short
+Air :int
+OnGround :boolean
+Invulnerable :boolean
+PortalCooldown :int
+UUID :UUID
+CustomName :TextComponent
+CustomNameVisible :boolean
+Silent :boolean
+NoGravity :boolean
+Glowing :boolean
+TicksFrozen :int
+HasVisualFire :boolean
+data :compound @Since(1.21.5)
+Tags :list<string>
+Team :ScoreboardTeam @Since(26.3)
+Passengers :list<TagsFromId(minecraft:entity_type, entity/$id$)>
+invulnerable_time :int @Since(26.3)

_living_entity &_entity
+AbsorptionAmount :float
+Brain :Brain($../id$)
+DeathTime :short
+FallFlying :boolean
+Health :float
+HurtByTimestamp :int @Until(26.2)
+HurtTime :short
+SleepingX :int @Until(1.21.5)
+SleepingY :int @Until(1.21.5)
+SleepingZ :int @Until(1.21.5)
+Team :ScoreboardTeam @Until(26.3)
+ActiveEffects :list<#effect_with_hidden> @Until(1.21)
+active_effects :list<#effect_with_hidden> @Since(1.21)
+Attributes :list<#attribute> @Until(1.21)
+attributes :list<#attribute> @Since(1.21)
+current_explosion_impact_pos :list<double>(3) @Since(26.1)
+current_impulse_context_reset_grace_time :int @Since(26.1)
+equipment :#equipment @Since(1.21.5)
+last_hurt_by_player :UUID @Since(1.21.5)
+last_hurt_by_player_memory_time :int @Since(1.21.5)
+last_hurt_by_mob :UUID @Since(1.21.5)
+locator_bar_icon :#waypoint_icon @Since(1.21.6)
+sleeping_pos :BlockPos @Since(1.21.5)
+ticks_since_last_hurt_by_mob :int @Since(1.21.5)

#TODO: test sleeping_pos

_mob &_living_entity
+ArmorDropChances :list<float> @Until(1.21.5)
+ArmorItems :list<#item_stack> @Until(1.21.5)
+CanPickUpLoot :boolean
+HandDropChances :list<float> @Until(1.21.5)
+HandItems :list<#item_stack> @Until(1.21.5)
+PersistenceRequired :boolean
+body_armor_item :#item_stack @Since(1.21) @Until(1.21.5)
+body_armor_drop_chance :float @Since(1.21) @Until(1.21.5)
+drop_chances :#drop_chances @Since(1.21.5)
+leash :either<UUID, BlockPos> @OldName(1.21, Leash)
+home_radius :int @Since(1.21.6)
+home_pos :BlockPos @Since(1.21.6)
+LeftHanded :boolean
+DeathLootTable :LootTable
+DeathLootTableSeed :LongSeed
+NoAI :boolean

_ageable_mob &_mob
+Age :int
+AgeLocked :boolean @Since(26.1)
+ForcedAge :int

_animal &_ageable_mob
+InLove :int
+LoveCause :UUID

_fish &_mob
+FromBucket :boolean

_boat &_entity
+leash :either<UUID, BlockPos> @OldName(1.21, Leash)

_chest_boat &_boat
+LootTable :LootTable
+LootTableSeed :LongSeed
+Items :list<#item_stack_with_slot>

#TODO: test
_minecart &_entity
+CustomDisplayTile :boolean @Until(1.21.5)
+DisplayState :#block_state @RelevantIfEq(CustomDisplayTile, true, 1b) @Until(1.21.5)
+DisplayOffset :int @RelevantIfEq(CustomDisplayTile, true, 1b) @Until(1.21.5)
+DisplayState :#block_state @Since(1.21.5)
+DisplayOffset :int @Since(1.21.5)
+FlippedRotation :boolean
+HasTicked :boolean

_minecart_container &_minecart
+LootTable :LootTable
+LootTableSeed :LongSeed
+Items :list<#item_stack_with_slot>

_projectile &_entity
+Owner :UUID
+LeftOwner :boolean
+HasBeenShot :boolean
+can_break :list<#block_predicate> @Since(26.3)

_arrow &_projectile
+life :short
+inBlockState :#block_state
+shake :byte
+inGround :boolean
+damage :double
+pickup :DescribedEnum<byte>(0, disallowed, 1, allowed, 2, creative_only) @OptRecommended
+crit :boolean
+PierceLevel :byte
+SoundEvent :RegistryKey(minecraft:sound_event)
+item :#item_stack
+ShotFromCrossbow :boolean @Until(1.21)
+weapon :#item_stack @Since(1.21)

_hurting_projectile &_projectile
+power :list<double>(3) @Until(1.21)
+acceleration_power :double @Since(1.21)

_item_projectile &_projectile
+Item :#item_stack

_fireball &_hurting_projectile
+Item :#item_stack

_horse &_animal
+EatingHaystack :boolean
+Bred :boolean
+Temper :int
+Tame :boolean
+Owner :UUID

_chested_horse &_horse
+ChestedHorse :boolean
+Items :list<#item_stack_with_slot>

_llama &_chested_horse
+Strength :int
+Variant :DescribedEnum<int>(0, creamy, 1, white, 2, brown, 3, gray)

_tamable_animal &_animal
+Owner :UUID
+Sitting :boolean

_zombie &_mob
+IsBaby :boolean @OptRecommended
+CanBreakDoors :boolean
+InWaterTime :int
+DrownedConversionTime :int

_piglin &_mob
+CanPickUpLoot :boolean @Since(1.21.6)
+IsImmuneToZombification :boolean @OptRecommended
+TimeInOverworld :int

_patrolling_monster &_mob
+PatrolTarget :BlockPos @Since(1.21)
+patrol_target :BlockPos @Since(1.21)
+PatrolLeader :boolean
+Patrolling :boolean

_raider &_patrolling_monster
+Wave :int
+CanJoinRaid :boolean
+RaidId :int

_slime &_mob
+Size :int @OptRecommended
+wasOnGround :boolean

_villager &_ageable_mob
+Offers :#villager/offers @OptRecommended
+Inventory :list<#item_stack>

_block_attached_entity &_entity
+TileX :int @Until(1.21.5)
+TileY :int @Until(1.21.5)
+TileZ :int @Until(1.21.5)
+block_pos :BlockPos @OptRecommended @Since(1.21.5)

_item_frame &_block_attached_entity
+Item :#item_stack @OptRecommended
+ItemRotation :byte @OptRecommended
+ItemDropChance :float @OptRecommended
+Facing :DescribedEnum<byte>(0, down, 1, up, 2, north, 3, south, 4, west, 5, east) @OptRecommended
+Invisible :boolean @OptRecommended
+Fixed :boolean @OptRecommended

_display &_entity
+transformation :either<list<float>(16), #transformation>
+interpolation_duration :int
+start_interpolation :int
+teleport_duration :int
+billboard :DynamicEnum(DisplayBillboardConstraints)
+view_range :float
+shadow_radius :float
+shadow_strength :float
+width :float
+height :float
+glow_color_override :int
+brightness :#brightness

_brain/allay
+liked_player :UUID
+liked_noteblock :#global_pos
+liked_noteblock_cooldown_ticks :int
+item_pickup_cooldown_ticks :int
+is_panicking :boolean

_brain/armadillo
+is_panicking :boolean
+temptation_cooldown_ticks :int
+gaze_cooldown_ticks :int
+is_tempted :boolean
+danger_detected_recently :boolean

_brain/axolotl
+play_dead_ticks :int
+temptation_cooldown_ticks :int
+is_tempted :boolean
+has_hunting_cooldown :boolean
+is_panicking :boolean

_brain/breeze
+breeze_jump_cooldown :EmptyCompound
+breeze_jump_inhaling :EmptyCompound
+breeze_shoot :EmptyCompound
+breeze_shoot_charging :EmptyCompound
+breeze_shoot_recover :EmptyCompound
+breeze_shoot_cooldown :EmptyCompound
+breeze_jump_target :BlockPos
+breeze_leaving_water :EmptyCompound

_brain/camel
+is_panicking :boolean
+temptation_cooldown_ticks :int
+gaze_cooldown_ticks :int
+is_tempted :int

_brain/frog
+long_jump_cooling_down :int
+temptation_cooldown_ticks :int
+is_tempted :boolean
+is_in_water :EmptyCompound
+is_pregnant :EmptyCompound
+is_panicking :boolean

_brain/goat
+long_jump_cooling_down :int
+temptation_cooldown_ticks :int
+is_tempted :boolean
+ram_cooldown_ticks :int
+is_panicking :boolean

_brain/hoglin
+is_panicking :boolean

_brain/piglin
+item_pickup_cooldown_ticks :int
+angry_at :UUID
+universal_anger :boolean
+admiring_item :boolean
+admiring_disabled :boolean
+hunted_recently :boolean

_brain/piglin_brute
+angry_at :UUID
+home :#global_pos

_brain/sniffer
+is_panicking :boolean
+sniff_cooldown :EmptyCompound
+sniffer_explored_positions :list<#global_pos>
+temptation_cooldown_ticks :int
+is_tempted :boolean

_brain/villager
+home :#global_pos
+job_site :#global_pos
+potential_job_site :#global_pos
+meeting_point :#global_pos
+item_pickup_cooldown_ticks :int
+last_slept :long
+last_woken :long
+last_worked_at_poi :long
+golem_detected_recently :boolean

_brain/warden
+recent_projectile :EmptyCompound
+is_sniffing :EmptyCompound
+is_emerging :EmptyCompound
+roar_sound_delay :EmptyCompound
+dig_cooldown :EmptyCompound
+roar_sound_cooldown :EmptyCompound
+sniff_cooldown :EmptyCompound
+touch_cooldown :EmptyCompound
+vibration_cooldown :EmptyCompound
+sonic_boom_cooldown :EmptyCompound
+sonic_boom_sound_cooldown :EmptyCompound
+sonic_boom_sound_delay :EmptyCompound

acacia_boat =_boat

acacia_chest_boat =_chest_boat

allay &_mob
+CanDuplicate :boolean @Until(1.21.5)
+DuplicationCooldown :int
+Inventory :list<#item_stack> @OptRecommended
+listener :#vibration_listener

area_effect_cloud &_entity
+Age :int
+Duration :int @OptRecommended
+Particle :ParticleType(particle/$type$) @OptRecommended @Until(1.21.6)
+ReapplicationDelay :int
+DurationOnUse :int
+RadiusOnUse :float
+RadiusPerTick :float
+Radius :float @OptRecommended
+WaitTime :int
+custom_particle :ParticleType(particle/$type$) @OptRecommended @Since(1.21.6)
+potion_contents :#potion_contents @OptRecommended
+potion_duration_scale :float @Since(1.21.5)

armadillo &_animal
+state :DynamicEnum(ArmadilloState) @OptRecommended
+scute_time :int

armor_stand &_living_entity
+ArmorItems :list<#item_stack> @Until(1.21.5)
+HandItems :list<#item_stack> @Until(1.21.5)
+Invisible :boolean @OptRecommended
+Small :boolean
+ShowArms :boolean @OptRecommended
+DisabledSlots :ArmorStandSlots
+NoBasePlate :boolean
+Marker :boolean
+Pose :#armor_stand_pose

arrow =_arrow

axolotl &_animal
+Variant :DescribedEnum<int>(0, lucy, 1, wild, 2, gold, 3, cyan, 4, blue) @OptRecommended
+FromBucket :boolean

bamboo_chest_raft =_chest_boat

bamboo_raft =_boat

bat &_mob
+BatFlags :DescribedEnum<byte>(0, "not resting", 1, "resting")

bee &_animal
+HasNectar :boolean @OptRecommended
+HasStung :boolean @OptRecommended
+TicksSincePollination :int
+CannotEnterHiveTicks :int
+CropsGrownSincePollination :int
+HivePos :BlockPos @Until(1.21)
+FlowerPos :BlockPos @Until(1.21)
+hive_pos :BlockPos @OptRecommended @Since(1.21)
+flower_pos :BlockPos @Since(1.21)

birch_boat =_boat

birch_chest_boat =_chest_boat

blaze =_mob

block_display &_display
+block_state :#block_state

bogged &_mob
+sheared :boolean

breeze =_mob

breeze_wind_charge =_hurting_projectile

camel &_horse
+LastPoseTick :long

cat &_tamable_animal
+CollarColor :DescribedEnum<byte>(0, white, 1, orange, 2, magenta, 3, light_blue, 4, yellow, 5, lime, 6, pink, 7, gray, 8, light_gray, 9, cyan, 10, purple, 11, blue, 12, brown, 13, green, 14, red, 15, black) @OptRecommended(1)
+sound_variant :RegistryKey(minecraft:cat_sound_variant) @OptRecommended(2) @Since(26.1)
+variant :RegistryKey(minecraft:cat_variant) @OptRecommended(3)

cave_spider =_mob

cherry_boat =_boat

cherry_chest_boat =_chest_boat

chest_minecart =_minecart_container

chicken &_animal
+IsChickenJockey :boolean
+EggLayTime :int
+sound_variant :RegistryKey(minecraft:chicken_sound_variant) @OptRecommended(1) @Since(26.1)
+variant :RegistryKey(minecraft:chicken_variant) @OptRecommended(2)

cod =_fish

command_block_minecart &_minecart
+Command :string @OptRecommended
+SuccessCount :int
+CustomName :TextComponent
+TrackOutput :boolean
+LastOutput :TextComponent @RelevantIfEq(TrackOutput, true, 1b)
+UpdateLastExecution :boolean
+LastExecution :long @RelevantIfEq(UpdateLastExecution, true, 1b)

# since 1.21.9
copper_golem &_mob
+next_weather_age :long
+weather_state :DynamicEnum(WeatheringCopperWeatherState) @OptRecommended

cow &_animal
+sound_variant :RegistryKey(minecraft:cow_sound_variant) @OptRecommended(1) @Since(26.1)
+variant :RegistryKey(minecraft:cow_variant) @OptRecommended(2)

creaking =_mob

creeper &_mob
+powered :boolean @OptRecommended
+Fuse :short @OptRecommended
+ExplosionRadius :byte @OptRecommended
+ignited :boolean @OptRecommended

# since 26.3
cushion &_block_attached_entity
+color :DynamicEnum(DyeColor) @OptRecommended

dark_oak_boat =_boat

dark_oak_chest_boat =_chest_boat

dolphin &_ageable_mob
+TreasurePosX :int @Until(1.21.5)
+TreasurePosY :int @Until(1.21.5)
+TreasurePosZ :int @Until(1.21.5)
+GotFish :boolean
+Moistness :int

donkey =_chested_horse

dragon_fireball =_hurting_projectile

drowned =_zombie

egg =_item_projectile

elder_guardian =_mob

end_crystal &_entity
+BeamTarget :BlockPos @Until(1.21)
+beam_target :BlockPos @Since(1.21)
+ShowBottom :boolean

ender_dragon &_entity
+DragonPhase :DescribedEnum<int>(0, holding_pattern, 1, strafe_player, 2, landing_approach, 3, landing, 4, takeoff, 5, sitting_flaming, 6, sitting_scanning, 7, sitting_attacking, 8, charging_player, 9, dying, 10, hovering)
+DragonDeathTime :int
+sitting_damage_received :float @Since(26.2)

ender_pearl =_item_projectile

enderman &_mob
+carriedBlockState :#block_state @OptRecommended
+anger_end_time :int @OldName(1.21.11, AngerTime)
+angry_at :UUID @OldName(1.21.11, AngryAt)

endermite &_mob
+Lifetime :int

evoker &_raider
+SpellTicks :int

evoker_fangs &_entity
+Warmup :int
+Owner :UUID

experience_bottle =_item_projectile

experience_orb &_entity
+Health :short
+Age :short
+Value :short
+Count :int

eye_of_ender &_entity
+Item :#item_stack

falling_block &_entity
+BlockState :#block_state @OptRecommended
+Time :int
+HurtEntities :boolean
+FallHurtAmount :float
+FallHurtMax :int
+DropItem :boolean
+TileEntityData :Tags($../BlockState/Name$)
+CancelDrop :boolean

fireball &_fireball
+ExplosionPower :byte @OptRecommended

firework_rocket &_projectile
+Life :int
+LifeTime :int
+FireworksItem :#item_stack @OptRecommended
+ShotAtAngle :boolean

fishing_bobber =_projectile

fox &_animal
+Trusted :list<UUID>
+Sleeping :boolean
+Type :DynamicEnum(FoxVariant) @OptRecommended
+Sitting :boolean @OptRecommended
+Crouching :boolean

frog &_animal
+variant :RegistryKey(minecraft:frog_variant) @OptRecommended

furnace_minecart &_minecart
+PushX :double
+PushZ :double
+Fuel :short @OptRecommended

ghast &_mob
+ExplosionPower :byte @OptRecommended

giant =_mob

glow_item_frame =_item_frame

glow_squid &_ageable_mob
+DarkTicksRemaining :int

goat &_animal
+IsScreamingGoat :boolean @OptRecommended
+HasLeftHorn :boolean @OptRecommended
+HasRightHorn :boolean @OptRecommended

guardian =_mob

# since 1.21.6
happy_ghast &_animal
+still_timeout :int

hoglin &_animal
+IsImmuneToZombification :boolean @OptRecommended
+TimeInOverworld :int
+CannotBeHunted :boolean

hopper_minecart &_minecart_container
+Enabled :boolean

horse &_horse
+Variant :HorseExtendedVariant @OptRecommended

husk =_zombie

illusioner &_raider
+SpellTicks :int

interaction &_entity
+width :float @OptRecommended
+height :float @OptRecommended
+attack :#interaction_info @OptRecommended
+interaction :#interaction_info @OptRecommended
+response :boolean

iron_golem &_mob
+PlayerCreated :boolean
+anger_end_time :int @OldName(1.21.11, AngerTime)
+angry_at :UUID @OldName(1.21.11, AngryAt)

item &_entity
+Health :short
+Age :short
+PickupDelay :short
+Owner :UUID
+Thrower :UUID
+Item :#item_stack @OptRecommended

item_display &_display
+item :#item_stack @OptRecommended
+item_display :DynamicEnum(ItemDisplayContext) @OptRecommended

item_frame =_item_frame

jungle_boat =_boat

jungle_chest_boat =_chest_boat

leash_knot =_block_attached_entity

lightning_bolt =_entity

# since 1.21.5
lingering_potion =_item_projectile

llama =_llama

llama_spit =_projectile

magma_cube =_slime

mangrove_boat =_boat

mangrove_chest_boat =_chest_boat

# since 1.21.9
mannequin &_living_entity
+description :TextComponent
+hidden_layers :list<DynamicEnum(PlayerModelPart)>
+hide_description :boolean
+immovable :boolean
+main_hand :DynamicEnum(HumanoidArm)
+pose :DynamicEnum(Pose)
+profile :#profile

marker =_entity

minecart =_minecart

mooshroom &_animal
+Type :DynamicEnum(MushroomCowVariant) @OptRecommended(2)
+stew_effects :list<#suspicious_stew_effect> @OptRecommended(1)

mule =_chested_horse

oak_boat =_boat

oak_chest_boat =_chest_boat

ocelot &_animal
+Trusting :boolean

ominous_item_spawner &_entity
+item :#item_stack @OptRecommended
+spawn_item_after_ticks :long

painting &_block_attached_entity
+facing :DescribedEnum<byte>(0, south, 1, west, 2, north, 3, east) @OptRecommended(1)
+variant :RegistryKey(minecraft:painting_variant) @OptRecommended(2)

pale_oak_boat =_boat

pale_oak_chest_boat =_chest_boat

panda &_animal
+MainGene :DynamicEnum(PandaGene)
+HiddenGene :DynamicEnum(PandaGene)

parrot &_tamable_animal
+Variant :DescribedEnum(0, red_blue, 1, blue, 2, green, 3, yellow_blue, 4, gray) @OptRecommended

phantom &_mob
+AX :int @Until(1.21.5)
+AY :int @Until(1.21.5)
+AZ :int @Until(1.21.5)
+anchor_pos :BlockPos @Since(1.21.5)
+size :int @OldName(1.21.5, Size)

pig &_animal
+sound_variant :RegistryKey(minecraft:pig_sound_variant) @OptRecommended(1) @Since(26.1)
+variant :RegistryKey(minecraft:pig_variant) @OptRecommended(2)

piglin &_piglin
+IsBaby :boolean
+CannotHunt :boolean

piglin_brute =_piglin

pillager &_raider
+Inventory :list<#item_stack>

player &_living_entity
+Inventory :list<#item_stack_with_player_slot> @OptRecommended
+SelectedItemSlot :int
+SleepTimer :short
+XpP :float
+XpLevel :int
+XpTotal :int
+XpSeed :int
+Score :int
+foodLevel :int
+foodTickTimer :int
+foodSaturationLevel :float
+foodExhaustionLevel :float
+abilities :compound
	+invulnerable :boolean
	+flying :boolean
	+mayfly :boolean
	+instabuild :boolean
	+mayBuild :boolean
	+flySpeed :float
	+walkSpeed :float
+EnderItems :list<#item_stack_with_slot>
+ShoulderEntityLeft :TagsFromId(minecraft:entity_type, entity/$id$)
+ShoulderEntityRight :TagsFromId(minecraft:entity_type, entity/$id$)
+LastDeathLocation :#global_pos
+current_explosion_impact_pos :list<double>(3) @Until(26.1)
+ignore_fall_damage_from_current_explosion :boolean @Until(26.1)
#TODO: \/ test if it work fine, as since 26.1 it's in living_entity
+current_impulse_context_reset_grace_time :int @Until(26.1)
+Dimension :RegistryKey(minecraft:dimension)
+warden_spawn_tracker :compound
+enteredNetherPosition :compound @Until(1.21.5)
	+x :double
	+y :double
	+z :double
+entered_nether_pos :list<double>(3) @Since(1.21.5)
+seenCredits :boolean
+recipeBook :compound
+SpawnAngle :float @Until(1.21.5)
+SpawnDimension :RegistryKey(minecraft:dimension) @Until(1.21.5)
+SpawnForced :boolean @Until(1.21.5)
+SpawnX :int @Until(1.21.5)
+SpawnY :int @Until(1.21.5)
+SpawnZ :int @Until(1.21.5)
+respawn :compound @Since(1.21.5)
	+angle :float
	+dimension :RegistryKey(minecraft:dimension)
	+forced :boolean
	+pos :#block_pos
+spawn_extra_particles_on_fall :boolean
+raid_omen_position :#block_pos
#TODO: warden_spawn_tracker, recipeBook

polar_bear &_animal
+anger_end_time :int @OldName(1.21.11, AngerTime)
+angry_at :UUID @OldName(1.21.11, AngryAt)

# since 26.3
poplar_chest_boat =_chest_boat

# since 26.3
poplar_boat =_boat

# until 1.21.5
potion =_item_projectile

pufferfish &_fish
+PuffState :int

rabbit &_animal
+RabbitType :DescribedEnum(0, brown, 1, white, 2, black, 3, white_splotched, 4, gold, 5, salt, 99, evil) @OptRecommended
+MoreCarrotTicks :int

ravager &_raider
+AttackTick :int
+StunTick :int
+RoarTick :int

salmon &_fish
+type :DynamicEnum(SalmonVariant) @OptRecommended

sheep &_animal
+Sheared :boolean @OptRecommended
+Color :DescribedEnum<byte>(0, white, 1, orange, 2, magenta, 3, light_blue, 4, yellow, 5, lime, 6, pink, 7, gray, 8, light_gray, 9, cyan, 10, purple, 11, blue, 12, brown, 13, green, 14, red, 15, black) @OptRecommended

shulker &_mob
+AttachFace :DescribedEnum<byte>(0, down, 1, up, 2, north, 3, south, 4, west, 5, east) @OptRecommended
+Peek :byte
+Color :DescribedEnum<byte>(0, white, 1, orange, 2, magenta, 3, light_blue, 4, yellow, 5, lime, 6, pink, 7, gray, 8, light_gray, 9, cyan, 10, purple, 11, blue, 12, brown, 13, green, 14, red, 15, black, 16, default) @OptRecommended

shulker_bullet &_projectile
+Steps :int
+TXD :double
+TYD :double
+TZD :double
+Dir :DescribedEnum<byte>(0, down, 1, up, 2, north, 3, south, 4, west, 5, east)
+Target :UUID

silverfish =_mob

skeleton &_mob
+StrayConversionTime :int

skeleton_horse &_horse
+SkeletonTrap :boolean @OptRecommended
+SkeletonTrapTime :int

slime =_slime

small_fireball =_fireball

sniffer =_animal

snow_golem &_mob
+Pumpkin :boolean @OptRecommended

snowball =_item_projectile

spawner_minecart &_minecart
+Delay :short
+SpawnData :#spawn_data
+SpawnPotentials :list<#spawn_potential> @OptRecommended
+MinSpawnDelay :int
+MaxSpawnDelay :int
+SpawnCount :int
+MaxNearbyEntities :int
+RequiredPlayerRange :int
+SpawnRange :int

spectral_arrow &_arrow
+Duration :int @OptRecommended

spider =_mob

# since 1.21.5
splash_potion =_item_projectile

spruce_boat =_boat

spruce_chest_boat =_chest_boat

squid =_ageable_mob

stray =_mob

strider =_animal

# since 26.2
sulfur_cube &_slime
+from_bucket :boolean
+fuse :int
+pickup_timer :int

tadpole &_fish
+Age :int
+AgeLocked :boolean @Since(26.1)

text_display &_display
+line_width :int
+text_opacity :byte
+background :int
+shadow :boolean
+see_through :boolean
+default_background :boolean
+alignment :DynamicEnum(DisplayTextDisplayAlign)
+text :TextComponent @OptRecommended

tnt &_entity
+fuse :short @OptRecommended
+block_state :#block_state @OptRecommended
+explosion_power :float @OptRecommended @Since(1.21.2)
+owner :UUID @Since(1.21.6)

tnt_minecart &_minecart
+fuse :int @OptRecommended @OldName(1.21.4, TNTFuse)
+explosion_power :float @OptRecommended @Since(1.21.2)
+explosion_speed_factor :float @OptRecommended @Since(1.21.4)

trader_llama &_llama
+DespawnDelay :int

trident &_arrow
+DealtDamage :boolean

tropical_fish &_fish
+Variant :TropicalFishExtendedVariant @OptRecommended

turtle &_animal
+HomePosX :int @Until(1.21.5)
+HomePosY :int @Until(1.21.5)
+HomePosZ :int @Until(1.21.5)
+TravelPosX :int @Until(1.21.5)
+TravelPosY :int @Until(1.21.5)
+TravelPosZ :int @Until(1.21.5)
+has_egg :boolean @OldName(1.21.5, HasEgg)
+home_pos :BlockPos @Since(1.21.5) @Until(1.21.6)

vex &_mob
+BoundX :int @Until(1.21.5)
+BoundY :int @Until(1.21.5)
+BoundZ :int @Until(1.21.5)
+bound_pos :BlockPos @Since(1.21.5)
+life_ticks :int @OldName(1.21.5, LifeTicks)
+owner :UUID @Since(1.21.6)

villager &_villager
+VillagerData :#villager/data @OptRecommended
+FoodLevel :byte
+Gossips :list<#villager/gossip>
+LastRestock :long
+LastGossipDecay :long
+RestocksToday :int
+AssignProfessionWhenSpawned :boolean @Until(26.3)
+VillagerDataFinalized :boolean @Since(26.1)
+Xp :int

vindicator &_raider
+Johnny :boolean

wandering_trader &_villager
+DespawnDelay :int
+WanderTarget :BlockPos @Since(1.21)
+wander_target :BlockPos @Since(1.21)

warden &_mob
+anger :#warden_anger
+listener :#vibration_listener

wind_charge =_hurting_projectile

witch =_raider

wither &_mob
+Invul :int

wither_skeleton =_mob

wither_skull &_hurting_projectile
+dangerous :boolean

wolf &_tamable_animal
+CollarColor :DescribedEnum<byte>(0, white, 1, orange, 2, magenta, 3, light_blue, 4, yellow, 5, lime, 6, pink, 7, gray, 8, light_gray, 9, cyan, 10, purple, 11, blue, 12, brown, 13, green, 14, red, 15, black) @OptRecommended(1)
+anger_end_time :int @OldName(1.21.11, AngerTime)
+angry_at :UUID @OldName(1.21.11, AngryAt)
+sound_variant :RegistryKey(minecraft:wolf_sound_variant) @OptRecommended(2)
+variant :RegistryKey(minecraft:wolf_variant) @OptRecommended(3)

zoglin &_mob
+IsBaby :boolean

zombie =_zombie

zombie_horse =_horse

zombie_villager &_zombie
+VillagerData :#villager/data
+Offers :#villager/offers
+Gossip :list<#villager/gossip>
+ConversionTime :int
+ConversionPlayer :UUID
+VillagerDataFinalized :boolean @Since(26.1)
+Xp :int

zombified_piglin &_zombie
+anger_end_time :int @OldName(1.21.11, AngerTime)
+angry_at :UUID @OldName(1.21.11, AngryAt)
]==],
  block = [==[
_base_container
+CustomName :TextComponent
+Lock :string @Until(1.21.2)
+lock :#lock @Since(1.21.2)

_with_single_item
+LootTable :LootTable
+LootTableSeed :LongSeed
+item :#item_stack

_with_items &_base_container
+LootTable :LootTable
+LootTableSeed :LongSeed
+Items :list<#item_stack_with_slot> @RelevantIfNotDef(LootTable)

_furnace &_base_container
+Items :list<#item_stack_with_slot>
+cooking_time_spent :short @OldName(1.21.4, CookTime) @Until(26.3)
+cooking_total_time :short @OldName(1.21.4, CookTimeTotal) @Until(26.3)
+lit_time_remaining :short @OldName(1.21.4, BurnTime) @Until(26.3)
+lit_total_time :short @Since(1.21.4) @Until(26.3)
+cooking_time_spent :int @Since(26.3)
+cooking_total_time :int @Since(26.3)
+lit_time_remaining :int @Since(26.3)
+lit_total_time :int @Since(26.3)
+speed_multiplier :float @Since(26.3)
+RecipesUsed :FurnaceRecipesUsed

_sculk_sensor
+last_vibration_frequency :int
+listener :#vibration_listener

_sign
+allow_op_features :boolean @Since(26.3)
+front_text :#sign_text
+back_text :#sign_text
+is_waxed :boolean

banner
+CustomName :TextComponent
+patterns :list<compound>
	+pattern :either<RegistryKey(minecraft:banner_pattern), compound>
		+asset_id :string
		+translation_key :TranslationKey
	+color :DynamicEnum(DyeColor)

barrel =_with_items

beacon
+primary_effect :RegistryKey(minecraft:mob_effect)
+secondary_effect :RegistryKey(minecraft:mob_effect)
+CustomName :TextComponent
+Lock :string @Until(1.21.2)
+lock :#lock @Since(1.21.2)

beehive
+bees :list<compound>
	+entity_data :TagsWithId(entity/minecraft:bee)
	+min_ticks_in_hive :int
	+ticks_in_hive :int
+flower_pos :BlockPos @OldName(1.21, FlowerPos)

blast_furnace =_furnace

brewing_stand &_base_container
+BrewTime :short @Until(26.3)
+BrewTime :int @Since(26.3)
+Fuel :byte @Until(26.3)
+Fuel :int @Since(26.3)
+Items :list<#item_stack_with_slot>
+speed_multiplier :float @Since(26.3)
+total_brew_time :int @Since(26.3)
+total_fuel :int @Since(26.3)

brushable_block =_with_single_item

calibrated_sculk_sensor =_sculk_sensor

campfire
+Items :list<#item_stack_with_slot>
+CookingTimes :int_array
+CookingTotalTimes :int_array

chest =_with_items

chiseled_bookshelf
+Items :list<#item_stack_with_slot>
+last_interacted_slot :int

command_block
+Command :string @OptRecommended
+SuccessCount :int
+CustomName :TextComponent
+TrackOutput :boolean
+LastOutput :TextComponent @RelevantIfEq(TrackOutput, true, 1b)
+UpdateLastExecution :boolean
+LastExecution :long @RelevantIfEq(UpdateLastExecution, true, 1b)
+powered :boolean
+conditionMet :boolean
+auto :boolean

comparator
+OutputSignal :int

conduit
+Target :UUID

crafter &_with_items
+crafting_ticks_remaining :int

creaking_heart
+creaking :UUID

decorated_pot &_with_single_item
+sherds :list<RegistryKey(minecraft:item)>(4)

dispenser =_with_items

dropper =_with_items

enchanting_table
+CustomName :TextComponent

end_gateway
+Age :long
+exit_portal :BlockPos @OldName(1.21, ExitPortal)
+ExactTeleport :boolean

furnace =_furnace

hanging_sign =_sign

hopper &_with_items
+TransferCooldown :int

jigsaw
+name :string
+target :string
+pool :RegistryKey(minecraft:worldgen/template_pool)
+final_state :string
+joint :DynamicEnum(JigsawJointType)
+placement_priority :int
+selection_priority :int

jukebox
+RecordItem :#item_stack
+ticks_since_song_started :long

lectern
+Book :#item_stack
+Page :int

mob_spawner
+Delay :short
+SpawnData :#spawn_data
+SpawnPotentials :list<compound> @OptRecommended
	+weight :int
	+data :#spawn_data
+MinSpawnDelay :int
+MaxSpawnDelay :int
+SpawnCount :int
+MaxNearbyEntities :int
+RequiredPlayerRange :int
+SpawnRange :int

piston
+blockState :#block_state
+facing :DescribedEnum<byte>(0, down, 1, up, 2, north, 3, south, 4, west, 5, east)
+progress :float
+extending :boolean
+source :boolean

# since 26.2
potent_sulfur
+countdown :int

sculk_catalyst
+cursors :list<compound>
	+pos :BlockPos @Recommended
	+charge :int
	+decay_delay :Enum<int>(0, 1)
	+update_delay :int
	+facings :list<DynamicEnum(Direction)>

sculk_sensor =_sculk_sensor

sculk_shrieker
+warning_level :int
+listener :#vibration_listener

shulker_box =_with_items

sign =_sign

# since 1.21.9
shelf
+Items :list<#item_stack_with_slot>
+align_items_to_bottom :boolean

skull
+profile :either<string, #profile>
+note_block_sound :string
+custom_name :TextComponent

smoker =_furnace

structure_block
+name :string
+author :string
+metadata :string
+posX :int
+posY :int
+posZ :int
+sizeX :int
+sizeY :int
+sizeZ :int
+rotation :Enum(NONE, CLOCKWISE_90, CLOCKWISE_180, COUNTERCLOCKWISE_90)
+mirror :Enum(NONE, LEFT_RIGHT, FRONT_BACK)
+mode :Enum(SAVE, LOAD, CORNER, DATA)
+ignoreEntities :boolean
+strict :boolean
+powered :boolean
+showair :boolean
+showboundingbox :boolean
+integrity :float
+seed :LongSeed

test_block
+mode :DynamicEnum(TestBlockMode)
+message :string
+powered :boolean

test_instance_block
+data :compound
	+test :RegistryKey(minecraft:test_instance)
	+size :int_array(3)
	+rotation :DescribedEnum(Rotation)
	+ignore_entities :boolean
	+status :DescribedEnum(TestInstanceStatus)
	+error_message :TextComponent
+errors :list<compound> @Since(1.21.9)
	+pos :BlockPos
	+text :TextComponent

trapped_chest =_with_items

trial_spawner
+registered_players :list<UUID>
+current_mobs :list<UUID>
+cooldown_ends_at :long
+next_mob_spawns_at :long
+total_mobs_spawned :int
+spawn_data :#spawn_data
+ejecting_loot_table :LootTable
+normal_config :#trial_spawner_config
+ominous_config :#trial_spawner_config
+target_cooldown_length :int
+required_player_range :int

vault
+config :#vault_config
+server_data :#vault_server_data
+shared_data :#vault_shared_data
]==],
  particle = [==[
_block
+block_state :either<RegistryKey(minecraft:block), #block_state>

block =_block
block_crumble =_block
block_marker =_block
dust_pillar =_block
falling_dust =_block

_geyser
+water_blocks :int

geyser =_geyser
geyser_plume =_geyser

_geyser_base
+water_blocks :int
+burst_impulse_base :float

geyser_base =_geyser_base
geyser_poof =_geyser_base

dragon_breath
+power :float

dust
+color :int
+scale :float

dust_color_transition
+from_color :int
+to_color :int
+scale :float

_spell
+color :int
+power :float

effect =_spell
instant_effect =_spell

_color
+color :int

entity_effect =_color
flash =_color
tinted_leaves =_color

sculk_charge
+roll :float

item
+item :#item_stack

shriek
+delay :int

trail
+color :int
+duration :int
+target :list<double>(3)

#TODO: UUID -> EntityUUID
vibration
+destination :compound
	+type :Enum(block, entity) @Recommended
	+pos :BlockPos @RelevantIfEq(type, block)
	+source_entity :UUID @RelevantIfEq(type, entity)
	+y_offset :float @RelevantIfEq(type, entity)
+arrival_in_ticks :int
]==],
  item = [==[
#TODO: fix, it should be relevant when applied to item in villager "gives"
additional_trade_cost :int @Since(26.1)

attack_animation :compound @AlwaysRelevant @Since(26.3)
+type :DynamicEnum(SwingAnimationType)
+duration :int

attack_range :compound @AlwaysRelevant @Since(1.21.11)
+min_reach :float
+max_reach :float
+min_creative_reach :float
+max_creative_reach :float
+hitbox_margin :float
+mob_factor :float

attribute_modifiers :list<compound> @AlwaysRelevant @Since(1.21.5)
+type :RegistryKey(minecraft:attribute)
+slot :DynamicEnum(EquipmentSlotGroup)
+id :string
+amount :double
+operation :DynamicEnum(AttributeModifierOperation)
+display :compound @Since(1.21.6)
	+type :DynamicEnum(ItemAttributeModifiersDisplayType)
	+value :TextComponent @RelevantIfEq(type, override)

attribute_modifiers :compound @AlwaysRelevant @Until(1.21.5)
+modifiers :list<compound>
	+type :RegistryKey(minecraft:attribute)
	+slot :DynamicEnum(EquipmentSlotGroup)
	+id :string
	+amount :double
	+operation :DynamicEnum(AttributeModifierOperation)
+show_in_tooltip :boolean

banner_patterns :list<compound>
+color :DynamicEnum(DyeColor)
+pattern :RegistryKey(minecraft:banner_pattern)

base_color :DynamicEnum(DyeColor)

bees :list<compound>
+entity_data :TagsWithId(entity/minecraft:bee)
+min_ticks_in_hive :int
+ticks_in_hive :int

block_entity_data :TagsWithId(block/$../../id$)

block_state :BlockStateTags($../../id$)

block_transformer :RegistryKey(minecraft:block_transformer) @AlwaysRelevant @Since(26.3)

blocks_attacks :compound @AlwaysRelevant @Since(1.21.5)
+block_delay_seconds :int
+disable_cooldown_scale :int
+bypassed_by :RegistryTagKey(minecraft:damage_type) @Until(26.1)
+bypassed_by :RegistrySet(minecraft:damage_type) @Since(26.1)
+block_sound :RegistryKey(minecraft:sound_event)
+disabled_sound :RegistryKey(minecraft:sound_event)
+damage_reductions :list<compound>
	+type :RegistrySet(minecraft:damage_type)
	+base :float
	+factor :float
	+horizontal_blocking_angle :float
+item_damage :compound
	+threshold :float
	+base :float
	+factor :float

break_sound :RegistryKey(minecraft:sound_event) @Since(1.21.5)

brewing_fuel :compound @AlwaysRelevant @Since(26.3)
+uses :either<int, RegistryKey(minecraft:context_int_provider)>
+speed_multiplier :either<float, RegistryKey(minecraft:context_float_provider)>

bucket_entity_data :compound
+NoAI :boolean
+Silent :boolean
+NoGravity :boolean
+Glowing :boolean
+Invulnerable :boolean
+Health :float
+Age :int
+Variant :int
+HuntingCooldown :long
+BucketVariantTag :int

bundle_contents :list<#item_stack>

can_break :list<#block_predicate> @AlwaysRelevant @Since(1.21.5)
can_break :compound @AlwaysRelevant @Until(1.21.5)
+predicates :list<#block_predicate>
+show_in_tooltip :boolean

can_place_on :list<#block_predicate> @Since(1.21.5)
can_place_on :compound @Until(1.21.5)
+predicates :list<#block_predicate>
+show_in_tooltip :boolean

charged_projectiles :list<#item_stack>

compostable :compound @AlwaysRelevant @Since(26.3)
+layers :either<int, RegistryKey(minecraft:context_int_provider)>

consumable :compound @AlwaysRelevant @Since(1.21.2)
+consume_seconds :float
+animation :DynamicEnum(ItemUseAnimation)
+sound :RegistryKey(minecraft:sound_event)
+has_consume_particles :boolean
+on_consume_effects :list<#item_effect>

container :list<compound>
+item :#item_stack
+slot :int

container_loot :compound
+loot_table :LootTable
+seed :LongSeed

cooking_fuel :compound @AlwaysRelevant @Since(26.3)
+burn_time :either<int, RegistryKey(minecraft:context_int_provider)>
+speed_multiplier :either<float, RegistryKey(minecraft:context_float_provider)>

custom_data :compound

custom_model_data :int @Until(1.21.4)
custom_model_data :compound @Since(1.21.4)
+floats :list<float>
+flags :list<boolean>
+strings :list<string>
+colors :list<int>

custom_name :TextComponent @AlwaysRelevant

damage :int

damage_resistant :compound @AlwaysRelevant @Since(1.21.2)
+types :RegistryTagKey(minecraft:damage_type) @Until(26.1)
+types :RegistrySet(minecraft:damage_type) @Since(26.1)

damage_type :RegistryKey(minecraft:damage_type) @AlwaysRelevant @Since(1.21.11)

death_protection :compound @AlwaysRelevant @Since(1.21.2)
+death_effects :list<#item_effect>

debug_stick_state :compound

dye :DynamicEnum(DyeColor) @AlwaysRelevant @Since(26.1)

dyed_color :int @Since(1.21.5)
dyed_color :compound @Until(1.21.5)
+rgb :int
+show_in_tooltip :boolean

enchantable :compound @AlwaysRelevant @Since(1.21.2)
+value :int

enchantment_glint_override :boolean @AlwaysRelevant

enchantments :Enchantments @AlwaysRelevant @Since(1.21.5)
enchantments :compound @AlwaysRelevant @Until(1.21.5)
+levels :Enchantments
+show_in_tooltip :boolean

entity_data :TagsFromId(minecraft:entity_type, entity/$id$)

#TODO: camera_overlay suggestions?
equippable :compound @AlwaysRelevant @Since(1.21.2)
+slot :DynamicEnum(EquipmentSlot) @Recommended
+equip_sound :RegistryKey(minecraft:sound_event)
+model :string @Until(1.21.4)
+asset_id :string @Since(1.21.4)
+allowed_entities :RegistrySet(minecraft:entity_type)
+dispensable :boolean
+swappable :boolean
+damage_on_hurt :boolean
+camera_overlay :string
+equip_on_interact :boolean @Since(1.21.5)
+can_be_sheared :boolean @Since(1.21.6)
+shearing_sound :RegistryKey(minecraft:sound_event) @Since(1.21.6)

fire_resistant :EmptyCompound @AlwaysRelevant @Until(1.21.2)

firework_explosion :#firework_explosion

fireworks :compound
+explosions :list<#firework_explosion>
+flight_duration :int

food :compound @AlwaysRelevant
+nutrition :int @Recommended
+saturation :float @Recommended
+can_always_eat :boolean
+eat_seconds :float @Until(1.21.2)
+using_converts_to :#item_stack @Until(1.21.2)
+effects :list<compound> @Until(1.21.2)
	+effect :#effect
	+probability :float
#TODO: test effects

glider :EmptyCompound @AlwaysRelevant @Since(1.21.2)

hide_additional_tooltip :EmptyCompound @Until(1.21.5)

hide_tooltip :EmptyCompound @AlwaysRelevant @Until(1.21.5)

instrument :RegistryKey(minecraft:instrument)

intangible_projectile :EmptyCompound

interact_animation :compound @AlwaysRelevant @Since(26.3)
+type :DynamicEnum(SwingAnimationType)
+duration :int

item_model :ItemModel @Since(1.21.2)

item_name :TextComponent @AlwaysRelevant

jukebox_playable :compound @AlwaysRelevant
+song :RegistryKey(minecraft:jukebox_song)
+show_in_tooltip :boolean @Until(1.21.5)

kinetic_weapon :compound @Since(1.21.11)
+contact_cooldown_ticks :int
+delay_ticks :int
+dismount_conditions :#kinetic_weapon_conditions
+knockback_conditions :#kinetic_weapon_conditions
+damage_conditions :#kinetic_weapon_conditions
+forward_movement :float
+damage_multiplier :float
+sound :RegistryKey(minecraft:sound_event)
+hit_sound :RegistryKey(minecraft:sound_event)

lock :string @Until(1.21.2)

lock :compound @Since(1.21.2)
+items :list<RegistryKey(minecraft:item)>
+count :compound
	+min :int
	+max :int
+components :compound
+predicates :compound

lodestone_tracker :compound
+target :compound
	+pos :int_array
	+dimension :RegistryKey(minecraft:dimension)
+tracked :boolean

lore :list<TextComponent>

map_color :int @AlwaysRelevant @Until(26.3)

map_decorations :MapDecorations

map_id :int

max_damage :int

max_stack_size :int

minimum_attack_charge :float @AlwaysRelevant @Since(1.21.11)

mob_visibility :compound @Since(26.3)
+targeting_entity_types :RegistrySet(minecraft:entity_type)
+visibility :float

note_block_sound :RegistryKey(minecraft:sound_event)

ominous_bottle_amplifier :int

piercing_weapon :compound @Since(1.21.11)
+deals_knockback :boolean
+dismounts :boolean
+sound :RegistryKey(minecraft:sound_event)
+hit_sound :RegistryKey(minecraft:sound_event)

pot_decorations :list<PotDecoration> @Until(26.3)
pot_decorations :compound @Since(26.3)
+back :#item_stack
+left :#item_stack
+right :#item_stack
+front :#item_stack

potion_contents :#potion_contents

#TODO: relevant if potion_contents or custom_effects present
potion_duration_scale :float @Since(1.21.5)

#TODO: improve?
profile :#profile

provides_banner_patterns :RegistryTagKey(minecraft:banner_pattern) @AlwaysRelevant @Since(1.21.5) @Until(26.1)
provides_banner_patterns :RegistrySet(minecraft:banner_pattern) @AlwaysRelevant @Since(26.1)

provides_pottery_pattern :RegistryKey(minecraft:decorated_pot_pattern) @AlwaysRelevant @Since(26.3)

provides_trim_material :RegistryKey(minecraft:trim_material) @AlwaysRelevant @Since(1.21.5)

rarity :DynamicOrderedEnum(Rarity) @AlwaysRelevant

recipes :list<Recipe>

repair_cost :int

repairable :compound @AlwaysRelevant @Since(1.21.2)
+items :list<RegistryKey(minecraft:item)>

sign_text_back :#sign_text @Since(26.3)

sign_text_front :#sign_text @Since(26.3)

stored_enchantments :Enchantments @Since(1.21.5)
stored_enchantments :compound @Until(1.21.5)
+levels :Enchantments
+show_in_tooltip :boolean

sulfur_cube_content :#item_stack @RelevantComponentForItem(minecraft:sulfur_cube_spawn_egg, minecraft:sulfur_cube_bucket) @Since(26.2)

suspicious_stew_effects :list<#suspicious_stew_effect>

swing_animation :compound @AlwaysRelevant @Since(1.21.11) @Until(26.3)
+type :DynamicEnum(SwingAnimationType)
+duration :int

tool :compound @AlwaysRelevant
+default_mining_speed :float
+damage_per_block :int
+rules :list<compound>
	+blocks :RegistrySet(minecraft:block)
	+speed :float
	+correct_for_drops :boolean
+can_destroy_blocks_in_creative :boolean @Since(1.21.5)

tooltip_display :compound @AlwaysRelevant @Since(1.21.5)
+hide_tooltip :boolean
+hidden_components :list<string>

tooltip_style :string @AlwaysRelevant @Since(1.21.2)

trim :compound
+pattern :RegistryKey(minecraft:trim_pattern)
+material :RegistryKey(minecraft:trim_material)
+show_in_tooltip :boolean @Until(1.21.5)

unbreakable :EmptyCompound @Since(1.21.5)
unbreakable :compound @Until(1.21.5)
+show_in_tooltip :boolean

use_cooldown :compound @AlwaysRelevant @Since(1.21.2)
+seconds :float @Recommended
+cooldown_group :string

use_effects :compound @AlwaysRelevant @Since(1.21.11)
+can_sprint :boolean
+interact_vibrations :boolean
+speed_multiplier :boolean

use_remainder :#item_stack @AlwaysRelevant @Since(1.21.2)

villager_food :compound @AlwaysRelevant @Since(26.3)
+nutrition :int

waxed :EmptyCompound @Since(26.3)

weapon :compound @AlwaysRelevant @Since(1.21.5)
+item_damage_per_attack :int
+disable_blocking_for_seconds :int

writable_book_content :compound
+pages :list<string>

written_book_content :compound
+pages :list<TextComponent>
+title :string
+author :string
+generation :DescribedEnum<int>(0, original, 1, "copy of original", 2, "copy of copy", 3, tattered)
+resolved :boolean

axolotl/variant :DynamicEnum(AxolotlVariant) @RelevantComponentForItem(minecraft:axolotl_spawn_egg, minecraft:axolotl_bucket)

cat/collar :DynamicEnum(DyeColor) @RelevantComponentForItem(minecraft:cat_spawn_egg)

cat/sound_variant :RegistryKey(minecraft:cat_sound_variant) @RelevantComponentForItem(minecraft:cat_spawn_egg) @Since(26.1)

cat/variant :RegistryKey(minecraft:cat_variant) @RelevantComponentForItem(minecraft:cat_spawn_egg)

chicken/sound_variant :RegistryKey(minecraft:chicken_sound_variant) @RelevantComponentForItem(minecraft:chicken_spawn_egg) @Since(26.1)

chicken/variant :RegistryKey(minecraft:chicken_variant) @RelevantComponentForItem(minecraft:chicken_spawn_egg)

cushion/color :DynamicEnum(DyeColor) @RelevantComponentForItem(minecraft:cushion) @Since(26.3)

cow/sound_variant :RegistryKey(minecraft:cow_sound_variant) @RelevantComponentForItem(minecraft:cow_spawn_egg) @Since(26.1)

cow/variant :RegistryKey(minecraft:cow_variant) @RelevantComponentForItem(minecraft:cow_spawn_egg)

fox/variant :DynamicEnum(FoxVariant) @RelevantComponentForItem(minecraft:fox_spawn_egg)

frog/variant :RegistryKey(minecraft:frog_variant) @RelevantComponentForItem(minecraft:frog_spawn_egg)

horse/variant :DynamicEnum(EquineVariant) @RelevantComponentForItem(minecraft:horse_spawn_egg)

llama/variant :DynamicEnum(LlamaVariant) @RelevantComponentForItem(minecraft:llama_spawn_egg, minecraft:trader_llama_spawn_egg)

mooshroom/variant :DynamicEnum(MushroomCowVariant) @RelevantComponentForItem(minecraft:mooshroom_spawn_egg)

painting/variant :RegistryKey(minecraft:painting_variant) @RelevantComponentForItem(minecraft:painting)

parrot/variant :DynamicEnum(ParrotVariant) @RelevantComponentForItem(minecraft:parrot_spawn_egg)

pig/sound_variant :RegistryKey(minecraft:pig_sound_variant) @RelevantComponentForItem(minecraft:pig_spawn_egg)

pig/variant :RegistryKey(minecraft:pig_variant) @RelevantComponentForItem(minecraft:pig_spawn_egg) @Since(26.1)

rabbit/variant :DynamicEnum(RabbitVariant) @RelevantComponentForItem(minecraft:rabbit_spawn_egg)

salmon/size :DynamicEnum(SalmonVariant) @RelevantComponentForItem(minecraft:salmon_spawn_egg, minecraft:salmon_bucket)

sheep/color :DynamicEnum(DyeColor) @RelevantComponentForItem(minecraft:sheep_spawn_egg)

shulker/color :DynamicEnum(DyeColor) @RelevantComponentForItem(minecraft:shulker_spawn_egg)

tropical_fish/base_color :DynamicEnum(DyeColor) @RelevantComponentForItem(minecraft:tropical_fish_spawn_egg, minecraft:tropical_fish_bucket)

tropical_fish/pattern :DynamicEnum(TropicalFishPattern) @RelevantComponentForItem(minecraft:tropical_fish_spawn_egg, minecraft:tropical_fish_bucket)

tropical_fish/pattern_color :DynamicEnum(DyeColor) @RelevantComponentForItem(minecraft:tropical_fish_spawn_egg, minecraft:tropical_fish_bucket)

villager/variant :RegistryKey(minecraft:villager_type) @RelevantComponentForItem(minecraft:villager_spawn_egg)

wolf/collar :DynamicEnum(DyeColor) @RelevantComponentForItem(minecraft:wolf_spawn_egg)

wolf/sound_variant :RegistryKey(minecraft:wolf_sound_variant) @RelevantComponentForItem(minecraft:wolf_spawn_egg)

wolf/variant :RegistryKey(minecraft:wolf_variant) @RelevantComponentForItem(minecraft:wolf_spawn_egg)

zombie_nautilus/variant :RegistryKey(minecraft:zombie_nautilus_variant) @RelevantComponentForItem(minecraft:zombie_nautilus_spawn_egg) @Since(1.21.11)
]==],
  block2be = [==[
banner
+black_banner
+black_wall_banner
+blue_banner
+blue_wall_banner
+brown_banner
+brown_wall_banner
+cyan_banner
+cyan_wall_banner
+gray_banner
+gray_wall_banner
+green_banner
+green_wall_banner
+light_blue_banner
+light_blue_wall_banner
+light_gray_banner
+light_gray_wall_banner
+lime_banner
+lime_wall_banner
+magenta_banner
+magenta_wall_banner
+orange_banner
+orange_wall_banner
+pink_banner
+pink_wall_banner
+purple_banner
+purple_wall_banner
+red_banner
+red_wall_banner
+white_banner
+white_wall_banner
+yellow_banner
+yellow_wall_banner

beehive
+bee_nest

brushable_block
+suspicious_gravel
+suspicious_sand

campfire
+soul_campfire

chest
+copper_chest
+exposed_copper_chest
+oxidized_copper_chest
+waxed_copper_chest
+waxed_exposed_copper_chest
+waxed_oxidized_copper_chest
+waxed_weathered_copper_chest
+weathered_copper_chest

command_block
+chain_command_block
+repeating_command_block

copper_golem_statue
+exposed_copper_golem_statue
+oxidized_copper_golem_statue
+waxed_copper_golem_statue
+waxed_exposed_copper_golem_statue
+waxed_oxidized_copper_golem_statue
+waxed_weathered_copper_golem_statue
+weathered_copper_golem_statue

hanging_sign
+acacia_hanging_sign
+acacia_wall_hanging_sign
+bamboo_hanging_sign
+bamboo_wall_hanging_sign
+birch_hanging_sign
+birch_wall_hanging_sign
+cherry_hanging_sign
+cherry_wall_hanging_sign
+crimson_hanging_sign
+crimson_wall_hanging_sign
+dark_oak_hanging_sign
+dark_oak_wall_hanging_sign
+jungle_hanging_sign
+jungle_wall_hanging_sign
+mangrove_hanging_sign
+mangrove_wall_hanging_sign
+oak_hanging_sign
+oak_wall_hanging_sign
+pale_oak_hanging_sign
+pale_oak_wall_hanging_sign
+poplar_hanging_sign
+poplar_wall_hanging_sign
+spruce_hanging_sign
+spruce_wall_hanging_sign
+warped_hanging_sign
+warped_wall_hanging_sign

mob_spawner
+spawner

piston
+moving_piston

shelf
+acacia_shelf
+bamboo_shelf
+birch_shelf
+cherry_shelf
+crimson_shelf
+dark_oak_shelf
+jungle_shelf
+mangrove_shelf
+oak_shelf
+pale_oak_shelf
+poplar_shelf
+spruce_shelf
+warped_shelf

shulker_box
+black_shulker_box
+blue_shulker_box
+brown_shulker_box
+cyan_shulker_box
+gray_shulker_box
+green_shulker_box
+light_blue_shulker_box
+light_gray_shulker_box
+lime_shulker_box
+magenta_shulker_box
+orange_shulker_box
+pink_shulker_box
+purple_shulker_box
+red_shulker_box
+white_shulker_box
+yellow_shulker_box

sign
+acacia_sign
+acacia_wall_sign
+bamboo_sign
+bamboo_wall_sign
+birch_sign
+birch_wall_sign
+cherry_sign
+cherry_wall_sign
+crimson_sign
+crimson_wall_sign
+dark_oak_sign
+dark_oak_wall_sign
+jungle_sign
+jungle_wall_sign
+mangrove_sign
+mangrove_wall_sign
+oak_sign
+oak_wall_sign
+pale_oak_sign
+pale_oak_wall_sign
+poplar_sign
+poplar_wall_sign
+spruce_sign
+spruce_wall_sign
+warped_sign
+warped_wall_sign

skull
+creeper_head
+creeper_wall_head
+dragon_head
+dragon_wall_head
+piglin_head
+piglin_wall_head
+player_head
+player_wall_head
+skeleton_skull
+skeleton_wall_skull
+wither_skeleton_skull
+wither_skeleton_wall_skull
+zombie_head
+zombie_wall_head
]==],
}
