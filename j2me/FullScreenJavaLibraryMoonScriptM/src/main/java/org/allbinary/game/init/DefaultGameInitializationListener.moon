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
DefaultGameInitializationListener = {}
package.loaded['org.allbinary.game.init.DefaultGameInitializationListener'] = DefaultGameInitializationListener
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
GameInitializedEvent = java_lazy('org.allbinary.game.configuration.event.GameInitializedEvent')
GameInitializedEventHandler = java_lazy('org.allbinary.game.configuration.event.GameInitializedEventHandler')
GameInitializedListenerInterface = java_lazy('org.allbinary.game.configuration.event.GameInitializedListenerInterface')
FeatureResourceInitializationUtil = java_lazy('org.allbinary.game.resource.FeatureResourceInitializationUtil')
SWTJOGLProcessor = java_lazy('org.allbinary.graphics.threed.SWTJOGLProcessor')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
DefaultGameInitializationListener.__index = DefaultGameInitializationListener
DefaultGameInitializationListener.className = 'DefaultGameInitializationListener'
DefaultGameInitializationListener.javaClassName = 'org.allbinary.game.init.DefaultGameInitializationListener'
DefaultGameInitializationListener.java_implements = ' GameInitializedListenerInterface '
DefaultGameInitializationListener.java_interfaces = ->
  return {GameInitializedListenerInterface}
DefaultGameInitializationListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.swtJOGLProcessor = SWTJOGLProcessor.getInstance()
  self.firstTime = true
  return
DefaultGameInitializationListener._jinit = (self) ->
  DefaultGameInitializationListener._init_fields(self)
  gameInitializedEventHandler = GameInitializedEventHandler.getInstance()
  gameInitializedEventHandler\removeAllListeners()
  gameInitializedEventHandler\addListenerInterface(self)
  return self
DefaultGameInitializationListener.new = (...) ->
  self = setmetatable({}, DefaultGameInitializationListener)
  DefaultGameInitializationListener._jinit(self, ...)
  return self
DefaultGameInitializationListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
DefaultGameInitializationListener.onGameInitialized = (gameInitializedEvent) =>
  ON_GAME_INITIALIZED = 'onGameInitialized'
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    self.logUtil\putF(commonStrings.START, self, ON_GAME_INITIALIZED)
    while not (self.swtJOGLProcessor\isHolderCreated())
      self.logUtil\putF(commonStrings.UPDATE, self, ON_GAME_INITIALIZED)
      require('java.lang.Thread').sleep(20)
    FeatureResourceInitializationUtil.getInstance()\init(gameInitializedEvent\getLevel())
    if self.firstTime
      self.firstTime = false
    else
      self.swtJOGLProcessor\onSurfaceChanged()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(commonStrings.EXCEPTION, self, ON_GAME_INITIALIZED, e)
  return
return DefaultGameInitializationListener

