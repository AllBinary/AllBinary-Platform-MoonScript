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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
BaseGameInitialization.__index = BaseGameInitialization
BaseGameInitialization.className = 'BaseGameInitialization'
BaseGameInitialization.javaClassName = 'org.allbinary.game.init.BaseGameInitialization'
BaseGameInitialization.java_implements = ' GameInitializationInterface '
BaseGameInitialization.java_interfaces = ->
  return {GameInitializationInterface}
BaseGameInitialization._init_fields = =>
  if self.resourceInitializationArray == nil
    self.resourceInitializationArray = nil
  if self.portion == nil
    self.portion = 0
  if self.initialized == nil
    self.initialized = false
  self.EARLY_RESOURCES = 0
  self.GAME_RESOURCES = 1
  self.EARLY_CHANGABLE_RESOURCES = 2
  self.GAME_CHANGABLE_RESOURCES = 3
  if self.gameInitialized == nil
    self.gameInitialized = false
  if self.allLoaded == nil
    self.allLoaded = false
  return
BaseGameInitialization._jinit = (self, resourceInitializationArray, portion) ->
  BaseGameInitialization._init_fields(self)
  self.resourceInitializationArray = resourceInitializationArray
  self.portion = portion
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
    if self.allLoaded
      self\clearResources()
    if rawequal(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\getList()\size(), 0)
      self.resourceInitializationArray[self.EARLY_CHANGABLE_RESOURCES + 1]\init()
    self.resourceInitializationArray[self.GAME_CHANGABLE_RESOURCES + 1]\init()
    self.allLoaded = true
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
  self.allLoaded = false
  GameFeatureImageCacheFactory.releaseAll()
  featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
  featuredAnimationInterfaceFactoryInterfaceFactory\clear()
  FeaturedResourceRelativeRelationshipFactory.getInstance()\clear()
  return
BaseGameInitialization.setGameInitialized = (gameInitialized) =>
  self.gameInitialized = gameInitialized
  return
BaseGameInitialization.isGameInitialized = =>
  return self.gameInitialized
BaseGameInitialization.getPortion = =>
  return self.portion
BaseGameInitialization.setInitialized = (initialized) =>
  self.initialized = initialized
  return
BaseGameInitialization.isInitialized = =>
  return self.initialized
BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION = BaseGameInitialization.new(java_new_array(nil, 0), 0)
return BaseGameInitialization

