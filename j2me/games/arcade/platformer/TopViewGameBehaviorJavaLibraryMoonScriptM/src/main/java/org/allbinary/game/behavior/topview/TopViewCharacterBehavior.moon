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
-- package org.allbinary.game.behavior.topview
TopViewCharacterBehavior = {}
package.loaded['org.allbinary.game.behavior.topview.TopViewCharacterBehavior'] = TopViewCharacterBehavior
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
Direction = java_lazy('org.allbinary.direction.Direction')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
BasicTopViewGeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory')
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
TopViewCharacterBehavior.__index = TopViewCharacterBehavior
TopViewCharacterBehavior.className = 'TopViewCharacterBehavior'
TopViewCharacterBehavior.javaClassName = 'org.allbinary.game.behavior.topview.TopViewCharacterBehavior'
TopViewCharacterBehavior._jinit = (self) ->
  return self
TopViewCharacterBehavior.new = ->
  return TopViewCharacterBehavior._jinit(setmetatable({}, TopViewCharacterBehavior))
TopViewCharacterBehavior.terrainEvent = (layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition) =>
  return
TopViewCharacterBehavior.terrainMove = (layer, geographicMapInterfaceArray, x, y) =>
  return
TopViewCharacterBehavior.hasSolidBlock = (geographicMapInterfaceArray, geographicMapCellTypeArray) =>
  size = (geographicMapInterfaceArray.n or (#geographicMapInterfaceArray))
  basicTopViewGeographicMapCellTypeFactory = nil
  for index = 0, size - 1
    basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index + 1]\getGeographicMapCellTypeFactory()
    if basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE\isType(geographicMapCellTypeArray[index + 1])
      return true
  return false
return TopViewCharacterBehavior

