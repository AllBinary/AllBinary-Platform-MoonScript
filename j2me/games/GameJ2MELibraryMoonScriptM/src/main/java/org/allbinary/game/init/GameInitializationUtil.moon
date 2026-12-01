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
GameInitializationUtil = {}
package.loaded['org.allbinary.game.init.GameInitializationUtil'] = GameInitializationUtil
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
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
GameInitializedEvent = java_lazy('org.allbinary.game.configuration.event.GameInitializedEvent')
GameInitializedEventHandler = java_lazy('org.allbinary.game.configuration.event.GameInitializedEventHandler')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
ResourceLoadingLevelFactory = java_lazy('org.allbinary.game.resource.ResourceLoadingLevelFactory')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
BasicBuildGameInitializerFactory = java_lazy('org.allbinary.game.init.BasicBuildGameInitializerFactory')
GameInitializationInterface = java_lazy('org.allbinary.game.init.GameInitializationInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
GameInitializationUtil.__index = GameInitializationUtil
GameInitializationUtil.className = 'GameInitializationUtil'
GameInitializationUtil.javaClassName = 'org.allbinary.game.init.GameInitializationUtil'
GameInitializationUtil._init_fields = =>
  self.EVENT = GameInitializedEvent.new(self)
  return
GameInitializationUtil._jinit = (self) ->
  GameInitializationUtil._init_fields(self)
  return self
GameInitializationUtil.new = ->
  return GameInitializationUtil._jinit(setmetatable({}, GameInitializationUtil))
GameInitializationUtil.initDemo = (abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface) =>
  mainFeatureFactory = MainFeatureFactory.getInstance()
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(mainFeatureFactory.STATIC)
    gameInitializationInterface = gameInitializationInterfaceFactoryInterface\getInstance()
    features = Features.getInstance()
    if features\isFeature(mainFeatureFactory.LOAD_ALL)
      self\initGame(abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface)
    elseif features\isFeature(mainFeatureFactory.LOAD_ONDEMAND)
      resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
      gameInitializationInterface\init(abeClientInformation, canvas\getCustomCommandListener(), resourceLoadingLevelFactory.LOAD_EARLY\getLevel())
      self.EVENT\setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_EARLY)
    else
      error(require('java.lang.Exception').new('No Loading Feature Available'), 0)
    GameInitializedEventHandler.getInstance()\fireEvent(self.EVENT)
  return
GameInitializationUtil.initGame = (abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface) =>
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(MainFeatureFactory.getInstance().STATIC)
    gameInitializationInterface = gameInitializationInterfaceFactoryInterface\getInstance()
    resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
    gameInitializationInterface\init(abeClientInformation, canvas\getCustomCommandListener(), resourceLoadingLevelFactory.LOAD_ALL\getLevel())
    self.EVENT\setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_ALL)
    GameInitializedEventHandler.getInstance()\fireEvent(self.EVENT)
    ChangedGameFeatureListener.getInstance()\remove(MainFeatureFactory.getInstance().STATIC)
  return
GameInitializationUtil.getInstance = ->
  return GameInitializationUtil.instance_f
GameInitializationUtil.instance_f = GameInitializationUtil.new()
return GameInitializationUtil

