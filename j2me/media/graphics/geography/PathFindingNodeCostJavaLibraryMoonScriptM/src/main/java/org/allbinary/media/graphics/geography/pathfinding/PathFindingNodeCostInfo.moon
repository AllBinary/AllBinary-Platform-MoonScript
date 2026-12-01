-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
PathFindingNodeCostInfo = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo'] = PathFindingNodeCostInfo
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
Comparable = {}
PathFindingNodeCostInfoData = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData')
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
PathFindingNodeCostInfo.__index = PathFindingNodeCostInfo
PathFindingNodeCostInfo.className = 'PathFindingNodeCostInfo'
PathFindingNodeCostInfo.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo'
PathFindingNodeCostInfo.java_implements = ' Comparable '
PathFindingNodeCostInfo.java_interfaces = ->
  return {Comparable}
PathFindingNodeCostInfo._init_fields = =>
  self.pathFindingNodeCostInfoData = PathFindingNodeCostInfoData.getInstance()
  if self.costFromStartP == nil
    self.costFromStartP = 0
  if self.costToEndP == nil
    self.costToEndP = 0
  if self.totalCostP == nil
    self.totalCostP = 0
  return
PathFindingNodeCostInfo._jinit = (self, costFromStart, costToGoal) ->
  PathFindingNodeCostInfo._init_fields(self)
  self.costFromStartP = costFromStart
  self.costToEndP = costToGoal
  self\setCalculatedTotalCost()
  return self
PathFindingNodeCostInfo.new = (...) ->
  self = setmetatable({}, PathFindingNodeCostInfo)
  PathFindingNodeCostInfo._jinit(self, ...)
  return self
PathFindingNodeCostInfo.setCostToEnd = (costToEnd) =>
  self.costToEndP = costToEnd
  return
PathFindingNodeCostInfo.setTotalCost = (totalCost) =>
  self.totalCostP = totalCost
  return
PathFindingNodeCostInfo.setCalculatedTotalCost = =>
  self.totalCostP = self.costFromStartP + self.costToEndP
  if self.totalCostP > self.pathFindingNodeCostInfoData.MAX_NODE_COST
    error(require('java.lang.Exception').new('Max Cost Exceeded'), 0)
  return
PathFindingNodeCostInfo.setCostFromStart = (cost) =>
  self.costFromStartP = cost
  return
PathFindingNodeCostInfo.addCostFromStart = (cost) =>
  self.costFromStartP = self.costFromStartP + (cost)
  return
PathFindingNodeCostInfo.compareTo = (pathFindingNodeCostInfo) =>
  if self.totalCostP < pathFindingNodeCostInfo.totalCostP
    return -1
  elseif self.totalCostP > pathFindingNodeCostInfo.totalCostP
    return 1
  return 0
PathFindingNodeCostInfo.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append((getmetatable(self).javaClassName or getmetatable(self).className))
  stringBuffer\append(CommonLabels.getInstance().COLON_SEP)
  stringBuffer\append('CostFromStart: ')
  stringBuffer\appendlong(self.costFromStartP)
  stringBuffer\append(' CostToEnd: ')
  stringBuffer\appendlong(self.costToEndP)
  stringBuffer\append(' TotalCost: ')
  stringBuffer\appendlong(self.totalCostP)
  return tostring(stringBuffer)
PathFindingNodeCostInfo.__tostring = (self) ->
  return self\toString()
return PathFindingNodeCostInfo

