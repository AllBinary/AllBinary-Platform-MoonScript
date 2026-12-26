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
PathFinder = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathFinder'] = PathFinder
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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
RaceTrackGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType')
ABHashSet = java_lazy('org.allbinary.util.ABHashSet')
ABPriorityQueue = java_lazy('org.allbinary.util.ABPriorityQueue')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
GeographicPathFinderBase = require('org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase')
MultipassState = java_lazy('org.allbinary.media.graphics.geography.pathfinding.MultipassState')
PathFindingNode = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNode')
PathFindingNodeCost = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost')
PathFindingNodeCostInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
PathFinder.__index = PathFinder
PathFinder.className = 'PathFinder'
PathFinder.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFinder'
setmetatable(PathFinder, {__index: GeographicPathFinderBase})
PathFinder._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicArrayListUtil_pPathFinder = BasicArrayListUtil.getInstance()
  self.mathUtil_pPathFinder = MathUtil.getInstance()
  self.openPriorityQueue_pPathFinder = ABPriorityQueue.new()
  self.closedSet_pPathFinder = ABHashSet.new()
  self.geographicMapInterface_pPathFinder = NullUtil.getInstance().NULL_OBJECT
  self.costArray_pPathFinder = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
  return
PathFinder._jinit = (self) ->
  java_super_init(GeographicPathFinderBase, self)
  PathFinder._init_fields(self)
  return self
PathFinder.new = ->
  return PathFinder._jinit(setmetatable({}, PathFinder))
PathFinder.init = (geographicMapInterface) =>
  self.geographicMapInterface_pPathFinder = geographicMapInterface
  tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  self.costArray_pPathFinder = java_new_array(nil, tiledLayer\getColumns(), tiledLayer\getRows())
  basicGeographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  node = nil
  sizeX = (self.costArray_pPathFinder.n or (#self.costArray_pPathFinder))
  sizeY = (self.costArray_pPathFinder[1].n or (#self.costArray_pPathFinder[1]))
  for column = 0, sizeX - 1
    for row = 0, sizeY - 1
      geographicMapCellType = geographicMapInterface\getCellTypeAt(basicGeographicMapCellPositionFactory\getAt(column, row))
      raceTrackGeographicMapCellType = geographicMapCellType
      node = PathFindingNodeCost.new(NullUtil.getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory\getAt(column, row), PathFindingNodeCostInfo.new(raceTrackGeographicMapCellType\getTravelCost(), -(1)))
      self.costArray_pPathFinder[column + 1][row + 1] = node
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap'))
  java_overload(PathFinder, 'init', 1, jm_fn_4, 'ClassOrInterfaceType:BasicGeographicMap')
PathFinder.searchTotalPath = (startPathFindingNodeList, endPathFindingNodeList, totalPaths) =>
  jm_fn_5 = ->
    do
      return '__jreturn', self\search(startPathFindingNodeList\get(0), endPathFindingNodeList\get(0))
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'search', e)
      return self.basicArrayListUtil_pPathFinder\getImmutableInstance()
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList')) and type(java_a3) == 'number'
  java_overload(PathFinder, 'searchTotalPath', 3, jm_fn_6, 'ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:BasicArrayList,INT:')
PathFinder.searchTotalPathN = (startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) =>
  if rawequal(multipassState.step, 0)
    multipassState.step = (((multipassState.step + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  elseif rawequal(multipassState.step, 1)
    self\searchStart(startPathFindingNodeList\get(0), endPathFindingNodeList\get(0), multipassState)
  elseif rawequal(multipassState.step, 2)
    return self\searchN(startPathFindingNodeList\get(0), endPathFindingNodeList\get(0), multipassState)
  return self.basicArrayListUtil_pPathFinder\getImmutableInstance()
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList')) and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'MultipassState'))
  java_overload(PathFinder, 'searchTotalPathN', 4, jm_fn_7, 'ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:BasicArrayList,INT:,ClassOrInterfaceType:MultipassState')
PathFinder.search = (startPathFindingNode, endPathFindingNode) =>
  list = self\findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
  pathList = BasicArrayListD.new()
  pathList\add(list)
  return pathList
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNode')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNode'))
  java_overload(PathFinder, 'search', 2, jm_fn_8, 'ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:PathFindingNode')
PathFinder.searchStart = (startPathFindingNode, endPathFindingNode, multipassState) =>
  self\findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNode')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNode')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'searchStart', 3, jm_fn_9, 'ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:MultipassState')
PathFinder.searchN = (startPathFindingNode, endPathFindingNode, multipassState) =>
  list = self\findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
  if rawequal(list, nil)
    return self.basicArrayListUtil_pPathFinder\getImmutableInstance()
  pathList = BasicArrayListD.new()
  pathList\add(list)
  multipassState.iteration = 0
  multipassState.step = 0
  return pathList
do
  jm_fn_10 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNode')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNode')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'searchN', 3, jm_fn_10, 'ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:PathFindingNode,ClassOrInterfaceType:MultipassState')
PathFinder.findPath = (start, target) =>
  self.openPriorityQueue_pPathFinder\clear()
  self.closedSet_pPathFinder\clear()
  discoveryCalculation = 0
  node = nil
  targetColumn = target\getColumn()
  targetRow = target\getRow()
  sizeX = (self.costArray_pPathFinder.n or (#self.costArray_pPathFinder))
  sizeY = (self.costArray_pPathFinder[1].n or (#self.costArray_pPathFinder[1]))
  for column = 0, sizeX - 1
    for row = 0, sizeY - 1
      discoveryCalculation = self.mathUtil_pPathFinder\abs((((column - targetColumn) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + self.mathUtil_pPathFinder\abs((((row - targetRow) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      node = self.costArray_pPathFinder[column + 1][row + 1]
      node.pathFindingNodeCostInfoP.totalCostP = 0
      node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
  startNode = self.costArray_pPathFinder[start\getColumn() + 1][start\getRow() + 1]
  self.openPriorityQueue_pPathFinder\add(startNode)
  geographicMapInterface = self.geographicMapInterface_pPathFinder
  basicGeographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  targetNode = self.costArray_pPathFinder[target\getColumn() + 1][target\getRow() + 1]
  current = nil
  while true
    current = self.openPriorityQueue_pPathFinder\poll()
    self.closedSet_pPathFinder\add(current)
    if require('allbinary_java').equals(current, targetNode)
      return self\extractPath(start, current)
    neighbor = nil
    neighborInfo = nil
    calculatedCost = 0
    do
      column = (((current.geographicMapCellPosition\getColumn() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      while column < (((current.geographicMapCellPosition\getColumn() + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        do
          row = (((current.geographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          while row < (((current.geographicMapCellPosition\getRow() + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            while true
              if column > 0 and row > 0 and column < allBinaryTiledLayer\getColumns() and row < allBinaryTiledLayer\getRows() and geographicMapInterface\isOnMap(basicGeographicMapCellPositionFactory\getAt(column, row))
                neighbor = self.costArray_pPathFinder[column + 1][row + 1]
                if self.closedSet_pPathFinder\contains(neighbor)
                  break
                neighborInfo = neighbor.pathFindingNodeCostInfoP
                calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP
                if calculatedCost < neighborInfo.totalCostP or (not (self.openPriorityQueue_pPathFinder\contains(neighbor)))
                  neighborInfo.totalCostP = calculatedCost
                  neighbor.parent = current
                  if not (self.openPriorityQueue_pPathFinder\contains(neighbor))
                    if geographicMapInterface\isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)
                      self.openPriorityQueue_pPathFinder\add(neighbor)
              break
            row = (((row + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        column = (((column + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if not (not (self.openPriorityQueue_pPathFinder\isEmpty()))
      break
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(PathFinder, 'findPath', 2, jm_fn_11, 'ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition')
PathFinder.findPathStart = (start, target, multipassState) =>
  self.openPriorityQueue_pPathFinder\clear()
  self.closedSet_pPathFinder\clear()
  discoveryCalculation = 0
  node = nil
  targetColumn = target\getColumn()
  targetRow = target\getRow()
  sizeX = (self.costArray_pPathFinder.n or (#self.costArray_pPathFinder))
  sizeY = (self.costArray_pPathFinder[1].n or (#self.costArray_pPathFinder[1]))
  for column = 0, sizeX - 1
    for row = 0, sizeY - 1
      discoveryCalculation = self.mathUtil_pPathFinder\abs((((column - targetColumn) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + self.mathUtil_pPathFinder\abs((((row - targetRow) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      node = self.costArray_pPathFinder[column + 1][row + 1]
      node.pathFindingNodeCostInfoP.totalCostP = 0
      node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
  startNode = self.costArray_pPathFinder[start\getColumn() + 1][start\getRow() + 1]
  self.openPriorityQueue_pPathFinder\add(startNode)
  multipassState.step = (((multipassState.step + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'findPathStart', 3, jm_fn_12, 'ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:MultipassState')
PathFinder.findPathEnd = (start, target, multipassState) =>
  geographicMapInterface = self.geographicMapInterface_pPathFinder
  basicGeographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  targetNode = self.costArray_pPathFinder[target\getColumn() + 1][target\getRow() + 1]
  current = nil
  total = 0
  while true
    current = self.openPriorityQueue_pPathFinder\poll()
    self.closedSet_pPathFinder\add(current)
    if require('allbinary_java').equals(current, targetNode)
      return self\extractPath(start, current)
    neighbor = nil
    neighborInfo = nil
    calculatedCost = 0
    do
      column = (((current.geographicMapCellPosition\getColumn() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      while column < (((current.geographicMapCellPosition\getColumn() + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        do
          row = (((current.geographicMapCellPosition\getRow() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          while row < (((current.geographicMapCellPosition\getRow() + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            while true
              if column > 0 and row > 0 and column < allBinaryTiledLayer\getColumns() and row < allBinaryTiledLayer\getRows() and geographicMapInterface\isOnMap(basicGeographicMapCellPositionFactory\getAt(column, row))
                neighbor = self.costArray_pPathFinder[column + 1][row + 1]
                if self.closedSet_pPathFinder\contains(neighbor)
                  break
                neighborInfo = neighbor.pathFindingNodeCostInfoP
                calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP
                if calculatedCost < neighborInfo.totalCostP or (not (self.openPriorityQueue_pPathFinder\contains(neighbor)))
                  neighborInfo.totalCostP = calculatedCost
                  neighbor.parent = current
                  if not (self.openPriorityQueue_pPathFinder\contains(neighbor))
                    if geographicMapInterface\isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)
                      self.openPriorityQueue_pPathFinder\add(neighbor)
              break
            row = (((row + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        column = (((column + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    total = (((total + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if total > 10
      return self.basicArrayListUtil_pPathFinder\getImmutableInstance()
    if not (not (self.openPriorityQueue_pPathFinder\isEmpty()))
      break
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_13 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'findPathEnd', 3, jm_fn_13, 'ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:MultipassState')
PathFinder.extractPath = (start, current) =>
  path = BasicArrayListD.new()
  while not rawequal(current.parent, NullUtil.getInstance().NULL_OBJECT)
    path\add(current.geographicMapCellPosition)
    current = current.parent
  path\add(start)
  self.basicArrayListUtil_pPathFinder\reverse(path)
  return path
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNodeCost'))
  java_overload(PathFinder, 'extractPath', 2, jm_fn_14, 'ClassOrInterfaceType:GeographicMapCellPosition,ClassOrInterfaceType:PathFindingNodeCost')
return PathFinder

