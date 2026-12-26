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

