-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2002 AllBinary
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
-- package org.allbinary.game.layer.geological.resources
GeologicalGeographicMapCellPositionFactory = {}
package.loaded['org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory'] = GeologicalGeographicMapCellPositionFactory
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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
MyRandomFactory = java_lazy('org.allbinary.game.rand.MyRandomFactory')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellPositionFactoryInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface')
GeologicalGeographicMapCellPosition = java_lazy('org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition')
GeologicalResource = java_lazy('org.allbinary.game.layer.geological.resources.GeologicalResource')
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
GeologicalGeographicMapCellPositionFactory.__index = GeologicalGeographicMapCellPositionFactory
GeologicalGeographicMapCellPositionFactory.className = 'GeologicalGeographicMapCellPositionFactory'
GeologicalGeographicMapCellPositionFactory.javaClassName = 'org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory'
GeologicalGeographicMapCellPositionFactory.java_implements = ' GeographicMapCellPositionFactoryInterface '
GeologicalGeographicMapCellPositionFactory.java_interfaces = ->
  return {GeographicMapCellPositionFactoryInterface}
GeologicalGeographicMapCellPositionFactory._init_fields = =>
  if self.resourcePerMapCellType == nil
    self.resourcePerMapCellType = nil
  return
GeologicalGeographicMapCellPositionFactory._jinit = (self, resourcePerMapCellType) ->
  GeologicalGeographicMapCellPositionFactory._init_fields(self)
  self.resourcePerMapCellType = resourcePerMapCellType
  return self
GeologicalGeographicMapCellPositionFactory.new = (...) ->
  self = setmetatable({}, GeologicalGeographicMapCellPositionFactory)
  GeologicalGeographicMapCellPositionFactory._jinit(self, ...)
  return self
GeologicalGeographicMapCellPositionFactory.getInstance = (geographicMapInterface, i_column, i_row, columns, rows, width, height) =>
  tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  resources = self.resourcePerMapCellType[tiledLayer\getCell(i_column, i_row) + 1] + MyRandomFactory.getInstance()\getAbsoluteNextInt(1000)
  return GeologicalGeographicMapCellPosition.new(i_column, i_row, columns, rows, width, height, GeologicalResource.new(resources))
return GeologicalGeographicMapCellPositionFactory

