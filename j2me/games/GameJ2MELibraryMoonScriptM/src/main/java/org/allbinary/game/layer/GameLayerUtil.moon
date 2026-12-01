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
-- package org.allbinary.game.layer
GameLayerUtil = {}
package.loaded['org.allbinary.game.layer.GameLayerUtil'] = GameLayerUtil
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
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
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
GameLayerUtil.__index = GameLayerUtil
GameLayerUtil.className = 'GameLayerUtil'
GameLayerUtil.javaClassName = 'org.allbinary.game.layer.GameLayerUtil'
GameLayerUtil._jinit = (self) ->
  return self
GameLayerUtil.new = (...) ->
  self = setmetatable({}, GameLayerUtil)
  GameLayerUtil._jinit(self, ...)
  return self
GameLayerUtil.isOnScreen = (layer) ->
  displayInfo = DisplayInfoSingleton.getInstance()
  viewPosition = layer\getViewPosition()
  return GameLayerUtil.isInside(viewPosition\getX(), viewPosition\getY(), viewPosition\getX2(), viewPosition\getY2(), 0, 0, displayInfo\getLastWidth(), displayInfo\getLastHeight())
GameLayerUtil.isInside = (rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) ->
  if rectX1 > rect2X1 and rectX2 < rect2X2 and rectY1 > rect2Y1 and rectY2 < rect2Y2
    return true
  else
    return false
  return
return GameLayerUtil

