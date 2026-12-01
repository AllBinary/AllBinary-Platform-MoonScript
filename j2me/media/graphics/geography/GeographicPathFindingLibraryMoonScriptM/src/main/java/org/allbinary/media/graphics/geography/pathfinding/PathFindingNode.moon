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
-- package org.allbinary.media.graphics.geography.pathfinding
PathFindingNode = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathFindingNode'] = PathFindingNode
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
PathFindingNode.__index = PathFindingNode
PathFindingNode.className = 'PathFindingNode'
PathFindingNode.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFindingNode'
PathFindingNode._init_fields = =>
  self.parent = NullUtil.getInstance().NULL_OBJECT
  self.geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  return
PathFindingNode._jinit = (self, parent, geographicMapCellPosition) ->
  PathFindingNode._init_fields(self)
  self.parent = parent
  self\setGeographicMapCellPositionP(geographicMapCellPosition)
  if rawequal(self.geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    error(require('java.lang.Exception').new('No GeographicMapCellPosition'), 0)
  return self
PathFindingNode.new = (...) ->
  self = setmetatable({}, PathFindingNode)
  PathFindingNode._jinit(self, ...)
  return self
PathFindingNode.getParentP = =>
  return self.parent
PathFindingNode.setGeographicMapCellPositionP = (geographicMapCellPosition) =>
  self.geographicMapCellPosition = geographicMapCellPosition
  return
PathFindingNode.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append((getmetatable(self).javaClassName or getmetatable(self).className))
  stringBuffer\append(CommonLabels.getInstance().COLON_SEP)
  stringBuffer\append(' Path: ')
  stringBuffer\append(tostring(self.geographicMapCellPosition))
  pathFindingNode = self\getParentP()
  while not rawequal(pathFindingNode, nil)
    stringBuffer\append(tostring(pathFindingNode.geographicMapCellPosition))
    stringBuffer\append(CommonSeps.getInstance().SPACE)
    pathFindingNode = pathFindingNode\getParentP()
  return tostring(stringBuffer)
PathFindingNode.__tostring = (self) ->
  return self\toString()
return PathFindingNode

