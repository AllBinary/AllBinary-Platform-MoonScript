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
PathGenerator = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathGenerator'] = PathGenerator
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
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
PathGeneratorInterface = require('org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface')
GeographicPathFinderBase = java_lazy('org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase')
MultipassState = java_lazy('org.allbinary.media.graphics.geography.pathfinding.MultipassState')
PathFindingInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo')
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
PathGenerator.__index = PathGenerator
PathGenerator.className = 'PathGenerator'
PathGenerator.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathGenerator'
PathGenerator.java_implements = ' PathGeneratorInterface '
PathGenerator.java_interfaces = ->
  return {PathGeneratorInterface}
PathGenerator.getInstance = ->
  return PathGenerator.SINGLETON
PathGenerator._jinit = (self) ->
  return self
PathGenerator.new = (...) ->
  self = setmetatable({}, PathGenerator)
  PathGenerator._jinit(self, ...)
  return self
PathGenerator.init = (geographicMapInterface, totalPaths) =>
  return
PathGenerator.getInstanceNoCache = (geographicMapInterface, pathFindingInfo, totalPaths) =>
  geographicMapCellPositionBasicArrayList = self\create(geographicMapInterface, pathFindingInfo, totalPaths)
  return geographicMapCellPositionBasicArrayList
PathGenerator.createList = (geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
PathGenerator.create = (geographicMapInterface, pathFindingInfo, totalPaths) =>
  startPathFindingNodeList = pathFindingInfo\getStartPathFindingNodeList()
  endPathFindingNodeList = pathFindingInfo\getEndPathFindingNodeList()
  geographicPathFinderInterface = pathFindingInfo\getPathFinder()
  geographicMapCellPositionBasicArrayList = geographicPathFinderInterface\searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths)
  return geographicMapCellPositionBasicArrayList
PathGenerator.createN = (geographicMapInterface, pathFindingInfo, totalPaths, multipassState) =>
  startPathFindingNodeList = pathFindingInfo\getStartPathFindingNodeList()
  endPathFindingNodeList = pathFindingInfo\getEndPathFindingNodeList()
  geographicPathFinderInterface = pathFindingInfo\getPathFinder()
  geographicMapCellPositionBasicArrayList = geographicPathFinderInterface\searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
  return geographicMapCellPositionBasicArrayList
PathGenerator.isValid = (pathList, geographicMapCellHistory) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
PathGenerator.SINGLETON = PathGenerator.new()
return PathGenerator

