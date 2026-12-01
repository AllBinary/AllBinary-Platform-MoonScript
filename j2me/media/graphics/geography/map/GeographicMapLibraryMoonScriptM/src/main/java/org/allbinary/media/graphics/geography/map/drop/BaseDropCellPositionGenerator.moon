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
-- package org.allbinary.media.graphics.geography.map.drop
BaseDropCellPositionGenerator = {}
package.loaded['org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator'] = BaseDropCellPositionGenerator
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
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
DropCellPositionGeneratorInterface = require('org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface')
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
BaseDropCellPositionGenerator.__index = BaseDropCellPositionGenerator
BaseDropCellPositionGenerator.className = 'BaseDropCellPositionGenerator'
BaseDropCellPositionGenerator.javaClassName = 'org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator'
BaseDropCellPositionGenerator.java_implements = ' DropCellPositionGeneratorInterface '
BaseDropCellPositionGenerator.java_interfaces = ->
  return {DropCellPositionGeneratorInterface}
BaseDropCellPositionGenerator._jinit = (self) ->
  return self
BaseDropCellPositionGenerator.new = ->
  return BaseDropCellPositionGenerator._jinit(setmetatable({}, BaseDropCellPositionGenerator))
BaseDropCellPositionGenerator.getName = =>
  return (getmetatable(self).javaClassName or getmetatable(self).className)
BaseDropCellPositionGenerator.update = (allBinaryGameLayerManager, geographicMapInterface) =>
  return
BaseDropCellPositionGenerator.isDropAllowedAt = (geographicMapCellPosition) =>
  return true
BaseDropCellPositionGenerator.processTick = (allBinaryLayerManager) =>
  return
return BaseDropCellPositionGenerator

