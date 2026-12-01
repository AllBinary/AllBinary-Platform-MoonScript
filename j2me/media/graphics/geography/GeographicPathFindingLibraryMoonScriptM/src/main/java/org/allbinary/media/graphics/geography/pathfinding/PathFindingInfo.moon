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
PathFindingInfo = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo'] = PathFindingInfo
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
PathFindingInfoInterface = require('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface')
GeographicPathFinderBase = java_lazy('org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase')
PathFindingNode = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNode')
PathFindingNodeCostInfoFactoryBase = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase')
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
PathFindingInfo.__index = PathFindingInfo
PathFindingInfo.className = 'PathFindingInfo'
PathFindingInfo.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo'
PathFindingInfo.java_implements = ' PathFindingInfoInterface '
PathFindingInfo.java_interfaces = ->
  return {PathFindingInfoInterface}
PathFindingInfo._init_fields = =>
  self.pathFinder = GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE
  if self.startPathFindingNodeList == nil
    self.startPathFindingNodeList = nil
  if self.endPathFindingNodeList == nil
    self.endPathFindingNodeList = nil
  if self.pathFindingNodeCostInfoFactoryInterface == nil
    self.pathFindingNodeCostInfoFactoryInterface = nil
  return
PathFindingInfo._jinit = (self, pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList) ->
  PathFindingInfo._init_fields(self)
  self.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface
  self.startPathFindingNodeList = startPathFindingNodeList
  self.endPathFindingNodeList = endPathFindingNodeList
  return self
PathFindingInfo.new = (...) ->
  self = setmetatable({}, PathFindingInfo)
  PathFindingInfo._jinit(self, ...)
  return self
PathFindingInfo.getStartPathFindingNodeList = =>
  return self.startPathFindingNodeList
PathFindingInfo.getEndPathFindingNodeList = =>
  return self.endPathFindingNodeList
PathFindingInfo.getPathFinder = =>
  return self.pathFinder
PathFindingInfo.addStartPathFindingNode = (startPathFindingNode) =>
  self.startPathFindingNodeList\add(startPathFindingNode)
  return
PathFindingInfo.addEndPathFindingNode = (endPathFindingNode) =>
  self.endPathFindingNodeList\add(endPathFindingNode)
  return
PathFindingInfo.setPathFinder = (pathFinder) =>
  self.pathFinder = pathFinder
  return
PathFindingInfo.getPathFindingNodeCostInfoFactoryInterface = =>
  return self.pathFindingNodeCostInfoFactoryInterface
PathFindingInfo.NULL_PATH_FINDING_INFO = PathFindingInfo.new(PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil.getInstance()\getImmutableInstance(), BasicArrayListUtil.getInstance()\getImmutableInstance())
return PathFindingInfo

