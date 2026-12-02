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
PathFindingNodeCostInfoFactory = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory'] = PathFindingNodeCostInfoFactory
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
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
PathFindingNodeCostInfoFactoryBase = require('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase')
PathFindingNodeCostInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
PathFindingNodeCostInfoFactory.__index = PathFindingNodeCostInfoFactory
PathFindingNodeCostInfoFactory.className = 'PathFindingNodeCostInfoFactory'
PathFindingNodeCostInfoFactory.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory'
setmetatable(PathFindingNodeCostInfoFactory, {__index: PathFindingNodeCostInfoFactoryBase})
PathFindingNodeCostInfoFactory._init_fields = =>
  if self.pathFindingNodeCostInfoAdjacencyList == nil
    self.pathFindingNodeCostInfoAdjacencyList = nil
  return
PathFindingNodeCostInfoFactory._jinit = (self, max) ->
  java_super_init(PathFindingNodeCostInfoFactoryBase, self)
  PathFindingNodeCostInfoFactory._init_fields(self)
  self.pathFindingNodeCostInfoAdjacencyList = java_new_array(nil, max, max)
  return self
PathFindingNodeCostInfoFactory.new = (...) ->
  self = setmetatable({}, PathFindingNodeCostInfoFactory)
  PathFindingNodeCostInfoFactory._jinit(self, ...)
  return self
PathFindingNodeCostInfoFactory.create = (geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) =>
  self\getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(PathFindingNodeCostInfoFactory, 'create', 5, jm_fn_3)
PathFindingNodeCostInfoFactory.getInstance_j4 = (goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) =>
  pathFindingNodeCostInfo = self\getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition)
  if rawequal(pathFindingNodeCostInfo, nil)
    pathFindingNodeCostInfo = PathFindingNodeCostInfo.new(costFromStart, costToEnd)
    pathFindingNodeCostInfo\setCalculatedTotalCost()
    self.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition\getId() + 1][goingToGeographicMapCellPosition\getId() + 1] = pathFindingNodeCostInfo
  else
    pathFindingNodeCostInfo\setCostFromStart(costFromStart)
    pathFindingNodeCostInfo\setCostToEnd(costToEnd)
    pathFindingNodeCostInfo\setCalculatedTotalCost()
  return pathFindingNodeCostInfo
PathFindingNodeCostInfoFactory.getInstance_j2 = (goingToFromGeographicMapCellPosition, geographicMapCellPosition) =>
  return self.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition\getId() + 1][goingToFromGeographicMapCellPosition\getId() + 1]
PathFindingNodeCostInfoFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 4
    return self\getInstance_j4(...)
  if count == 2
    return self\getInstance_j2(...)
  parent = getmetatable(PathFindingNodeCostInfoFactory).__index
  if parent.getInstance
    return parent.getInstance(self, ...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
PathFindingNodeCostInfoFactory.getInstance__jdispatcher = PathFindingNodeCostInfoFactory.getInstance
PathFindingNodeCostInfoFactory.getTotalCost = (geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) =>
  return self\getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition'))
  java_overload(PathFindingNodeCostInfoFactory, 'getTotalCost', 3, jm_fn_4)
return PathFindingNodeCostInfoFactory

