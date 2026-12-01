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
DemoGameBehavior = {}
package.loaded['org.allbinary.game.displayable.canvas.DemoGameBehavior'] = DemoGameBehavior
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
GameTypeFactory = java_lazy('org.allbinary.game.GameTypeFactory')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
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
DemoGameBehavior.__index = DemoGameBehavior
DemoGameBehavior.className = 'DemoGameBehavior'
DemoGameBehavior.javaClassName = 'org.allbinary.game.displayable.canvas.DemoGameBehavior'
DemoGameBehavior._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
DemoGameBehavior._jinit = (self) ->
  DemoGameBehavior._init_fields(self)
  return self
DemoGameBehavior.new = ->
  return DemoGameBehavior._jinit(setmetatable({}, DemoGameBehavior))
DemoGameBehavior.getInstance = ->
  return DemoGameBehavior.instance_f
DemoGameBehavior.init = =>
  return
DemoGameBehavior.pause = (allBinaryGameCanvas) =>
  return
DemoGameBehavior.unPause = (allBinaryGameCanvas) =>
  return
DemoGameBehavior.updateTouch = (allBinaryGameCanvas) =>
  return
DemoGameBehavior.updateScreenButtonPaintable = (allBinaryGameCanvas) =>
  allBinaryGameCanvas\setTouchPaintableP(NullPaintable.getInstance())
  return
DemoGameBehavior.setGameState = (allBinaryGameCanvas) =>
  return
DemoGameBehavior.removeAllGameKeyInputListeners = (allBinaryGameCanvas) =>
  return
DemoGameBehavior.updateEndGameProcessor = (allBinaryGameCanvas) =>
  return
DemoGameBehavior.buildGame = (allBinaryGameCanvas) =>
  return
DemoGameBehavior.run = (allBinaryGameCanvas) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(tostring(GameTypeFactory.getInstance().BOT), self, commonStrings.RUN)
  return
DemoGameBehavior.setHighScore = (abeClientInformation, allBinaryGameCanvas, name, score, autoSubmit, isLast) =>
  return
DemoGameBehavior.instance_f = DemoGameBehavior.new()
return DemoGameBehavior

