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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
PathFindingNodeCostInfo.__index = PathFindingNodeCostInfo
PathFindingNodeCostInfo.className = 'PathFindingNodeCostInfo'
PathFindingNodeCostInfo.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo'
PathFindingNodeCostInfo.java_implements = ' Comparable '
PathFindingNodeCostInfo.java_interfaces = ->
  return {Comparable}
PathFindingNodeCostInfo._init_fields = =>
  self.pathFindingNodeCostInfoData_pPathFindingNodeCostInfo = PathFindingNodeCostInfoData.getInstance()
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
  if self.totalCostP > self.pathFindingNodeCostInfoData_pPathFindingNodeCostInfo.MAX_NODE_COST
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
    return -(1)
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
  return require('allbinary_java').to_string(stringBuffer)
PathFindingNodeCostInfo.__tostring = (self) ->
  return self\toString()
return PathFindingNodeCostInfo

