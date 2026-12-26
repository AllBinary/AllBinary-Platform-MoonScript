-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
BaseGameInitialization = {}
package.loaded['org.allbinary.game.init.BaseGameInitialization'] = BaseGameInitialization
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
PlatformInputMappingFactory = java_lazy('org.allbinary.game.input.PlatformInputMappingFactory')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
FeaturedResourceRelativeRelationshipFactory = java_lazy('org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory')
ResourceInitialization = java_lazy('org.allbinary.game.resource.ResourceInitialization')
ResourceLoadingLevelFactory = java_lazy('org.allbinary.game.resource.ResourceLoadingLevelFactory')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
GameFeatureImageCacheFactory = java_lazy('org.allbinary.image.GameFeatureImageCacheFactory')
CompleteMotionGestureInputToGameMotionGestureInput = java_lazy('org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput')
BasicTouchInputFactory = java_lazy('org.allbinary.input.motion.button.BasicTouchInputFactory')
CancelTouchButtonInputFactory = java_lazy('org.allbinary.input.motion.button.CancelTouchButtonInputFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
GameInitializationInterface = require('org.allbinary.game.init.GameInitializationInterface')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
BaseGameInitialization.__index = BaseGameInitialization
BaseGameInitialization.className = 'BaseGameInitialization'
BaseGameInitialization.javaClassName = 'org.allbinary.game.init.BaseGameInitialization'
BaseGameInitialization.java_implements = ' GameInitializationInterface '
BaseGameInitialization.java_interfaces = ->
  return {GameInitializationInterface}
BaseGameInitialization._init_fields = =>
  if self.resourceInitializationArray == nil
    self.resourceInitializationArray = nil
  if self.portion_pBaseGameInitialization == nil
    self.portion_pBaseGameInitialization = 0
  if self.initialized_pBaseGameInitialization == nil
    self.initialized_pBaseGameInitialization = false
  self.EARLY_RESOURCES = 0
  self.GAME_RESOURCES = 1
  self.EARLY_CHANGABLE_RESOURCES = 2
  self.GAME_CHANGABLE_RESOURCES = 3
  if self.gameInitialized_pBaseGameInitialization == nil
    self.gameInitialized_pBaseGameInitialization = false
  if self.allLoaded_pBaseGameInitialization == nil
    self.allLoaded_pBaseGameInitialization = false
  return
BaseGameInitialization._jinit = (self, resourceInitializationArray, portion) ->
  BaseGameInitialization._init_fields(self)
  self.resourceInitializationArray = resourceInitializationArray
  self.portion_pBaseGameInitialization = portion
  return self
BaseGameInitialization.new = (...) ->
  self = setmetatable({}, BaseGameInitialization)
  BaseGameInitialization._jinit(self, ...)
  return self
BaseGameInitialization.initKey = (portion) =>
  return
BaseGameInitialization.initKeyMapping = (abeClientInformation, portion) =>
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(InputFeatureFactory.getInstance().INPUT_MAPPING)
    PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\init(abeClientInformation)
    ProgressCanvasFactory.getInstance()\addNormalPortion(50, 'Game Keys')
    ChangedGameFeatureListener.getInstance()\remove(InputFeatureFactory.getInstance().INPUT_MAPPING)
  return
BaseGameInitialization.init = (abeClientInformation, commandListener, level) =>
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  if (not (self\isInitialized())) and (rawequal(level, resourceLoadingLevelFactory.LOAD_ALL\getLevel()) or rawequal(level, resourceLoadingLevelFactory.LOAD_EARLY\getLevel()))
    localPortion = 40
    if rawequal(level, resourceLoadingLevelFactory.LOAD_EARLY\getLevel())
      localPortion = 8
    self\setInitialized(true)
    self\initKey(self\getPortion())
    self\initKeyMapping(abeClientInformation, self\getPortion())
    GameKeyEventFactory.getInstance()\init()
    progressCanvas = ProgressCanvasFactory.getInstance()
    progressCanvas\addNormalPortion(localPortion, 'Game Key Events')
    BasicTouchInputFactory.getInstance()\init(PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping())
    CancelTouchButtonInputFactory.getInstance()
    progressCanvas\addNormalPortion(localPortion, 'Touch Input')
    CompleteMotionGestureInputToGameMotionGestureInput.getInstance()\init()
    progressCanvas\addNormalPortion(localPortion, 'Motion Input')
    GameFeatureImageCacheFactory.init()
    progressCanvas\addNormalPortion(localPortion, 'Image Cache')
    self.resourceInitializationArray[self.EARLY_RESOURCES + 1]\init()
  return
BaseGameInitialization.resourceInitialization = (level) =>
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  if self\resourceAnimationChange() and rawequal(level, resourceLoadingLevelFactory.LOAD_EARLY\getLevel())
    self\clearResources()
    self.resourceInitializationArray[self.EARLY_CHANGABLE_RESOURCES + 1]\init()
  if self\resourceAnimationChange() and rawequal(level, resourceLoadingLevelFactory.LOAD_ALL\getLevel())
    if self.allLoaded_pBaseGameInitialization
      self\clearResources()
    if rawequal(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\getList()\size(), 0)
      self.resourceInitializationArray[self.EARLY_CHANGABLE_RESOURCES + 1]\init()
    self.resourceInitializationArray[self.GAME_CHANGABLE_RESOURCES + 1]\init()
    self.allLoaded_pBaseGameInitialization = true
  return
BaseGameInitialization.resourceAnimationChange = =>
  changedGameFeatureListener = ChangedGameFeatureListener.getInstance()
  gameConfigurationCentral = GameConfigurationCentral.getInstance()
  if changedGameFeatureListener\isChangedGameConfiguration(gameConfigurationCentral.SCALE)
    return true
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(MainFeatureFactory.getInstance().STATIC)
    return true
  return false
BaseGameInitialization.clearResources = =>
  self.allLoaded_pBaseGameInitialization = false
  GameFeatureImageCacheFactory.releaseAll()
  featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
  featuredAnimationInterfaceFactoryInterfaceFactory\clear()
  FeaturedResourceRelativeRelationshipFactory.getInstance()\clear()
  return
BaseGameInitialization.setGameInitialized = (gameInitialized) =>
  self.gameInitialized_pBaseGameInitialization = gameInitialized
  return
BaseGameInitialization.isGameInitialized = =>
  return self.gameInitialized_pBaseGameInitialization
BaseGameInitialization.getPortion = =>
  return self.portion_pBaseGameInitialization
BaseGameInitialization.setInitialized = (initialized) =>
  self.initialized_pBaseGameInitialization = initialized
  return
BaseGameInitialization.isInitialized = =>
  return self.initialized_pBaseGameInitialization
BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION = BaseGameInitialization.new(java_new_array(nil, 0), 0)
return BaseGameInitialization

