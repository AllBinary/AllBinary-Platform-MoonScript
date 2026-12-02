-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.game.displayable.canvas
BaseGameBehavior = {}
package.loaded['org.allbinary.game.displayable.canvas.BaseGameBehavior'] = BaseGameBehavior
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
GameAdStateFactory = java_lazy('org.allbinary.business.advertisement.GameAdStateFactory')
GameAdState = java_lazy('org.allbinary.game.GameAdState')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
CurrentDisplayableFactory = java_lazy('org.allbinary.graphics.opengles.CurrentDisplayableFactory')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
DemoGameBehavior = require('org.allbinary.game.displayable.canvas.DemoGameBehavior')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
BaseGameBehavior.__index = BaseGameBehavior
BaseGameBehavior.className = 'BaseGameBehavior'
BaseGameBehavior.javaClassName = 'org.allbinary.game.displayable.canvas.BaseGameBehavior'
setmetatable(BaseGameBehavior, {__index: DemoGameBehavior})
BaseGameBehavior._jinit = (self) ->
  java_super_init(DemoGameBehavior, self)
  return self
BaseGameBehavior.new = ->
  return BaseGameBehavior._jinit(setmetatable({}, BaseGameBehavior))
BaseGameBehavior.getInstance = ->
  return BaseGameBehavior.instanceC
BaseGameBehavior.init = =>
  gameAdState = GameAdStateFactory.getInstance()\getCurrentInstance()
  gameAdState\playingAdState()
  return
java_overload(BaseGameBehavior, 'init', 0)
BaseGameBehavior.pause = (allBinaryGameCanvas) =>
  features = Features.getInstance()
  if features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD)
    currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
    currentDisplayableFactory\setRunnable(allBinaryGameCanvas.gamePauseRunnable)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'pause', 1, jm_fn_3)
BaseGameBehavior.unPause = (allBinaryGameCanvas) =>
  if Features.getInstance()\isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD)
    currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
    currentDisplayableFactory\setRunnable(allBinaryGameCanvas.gameRunnable)
    currentDisplayableFactory\setDisplayable(allBinaryGameCanvas)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'unPause', 1, jm_fn_4)
BaseGameBehavior.updateTouch = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\updateTouch2()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'updateTouch', 1, jm_fn_5)
BaseGameBehavior.updateScreenButtonPaintable = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\updateScreenButtonPaintable2()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'updateScreenButtonPaintable', 1, jm_fn_6)
BaseGameBehavior.setGameState = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\updateGameState()
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'setGameState', 1, jm_fn_7)
BaseGameBehavior.removeAllGameKeyInputListeners = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\removeAllGameKeyInputListeners2()
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'removeAllGameKeyInputListeners', 1, jm_fn_8)
BaseGameBehavior.updateEndGameProcessor = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\updateEndGameProcessor2()
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'updateEndGameProcessor', 1, jm_fn_9)
BaseGameBehavior.buildGame = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\buildGame2()
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'buildGame', 1, jm_fn_10)
BaseGameBehavior.run = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\run2()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameCanvas'))
  java_overload(BaseGameBehavior, 'run', 1, jm_fn_11)
BaseGameBehavior.setHighScore = (abeClientInformation, allBinaryGameCanvas, name, score, autoSubmit, isLast) =>
  allBinaryGameCanvas\setHighScore2(abeClientInformation, name, score, autoSubmit, isLast)
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryGameCanvas')) and (java_a3 == nil or type(java_a3) == 'string') and type(java_a4) == 'number' and type(java_a5) == 'boolean' and type(java_a6) == 'boolean'
  java_overload(BaseGameBehavior, 'setHighScore', 6, jm_fn_12)
BaseGameBehavior.instanceC = BaseGameBehavior.new()
return BaseGameBehavior

