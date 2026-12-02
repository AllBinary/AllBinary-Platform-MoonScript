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
PathFinder.__index = PathFinder
PathFinder.className = 'PathFinder'
PathFinder.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathFinder'
setmetatable(PathFinder, {__index: GeographicPathFinderBase})
PathFinder._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  self.mathUtil = MathUtil.getInstance()
  self.openPriorityQueue = ABPriorityQueue.new()
  self.closedSet = ABHashSet.new()
  self.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT
  self.costArray = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
  return
PathFinder._jinit = (self) ->
  java_super_init(GeographicPathFinderBase, self)
  PathFinder._init_fields(self)
  return self
PathFinder.new = ->
  return PathFinder._jinit(setmetatable({}, PathFinder))
PathFinder.init = (geographicMapInterface) =>
  self.geographicMapInterface = geographicMapInterface
  tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  self.costArray = java_new_array(nil, tiledLayer\getColumns(), tiledLayer\getRows())
  basicGeographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  node = nil
  sizeX = (self.costArray.n or (#self.costArray))
  sizeY = (self.costArray[1].n or (#self.costArray[1]))
  for column = 0, sizeX - 1
    for row = 0, sizeY - 1
      geographicMapCellType = geographicMapInterface\getCellTypeAt(basicGeographicMapCellPositionFactory\getAt(column, row))
      raceTrackGeographicMapCellType = geographicMapCellType
      node = PathFindingNodeCost.new(NullUtil.getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory\getAt(column, row), PathFindingNodeCostInfo.new(java_int(raceTrackGeographicMapCellType\getTravelCost()), -1))
      self.costArray[column + 1][row + 1] = node
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap'))
  java_overload(PathFinder, 'init', 1, jm_fn_4)
PathFinder.searchTotalPath = (startPathFindingNodeList, endPathFindingNodeList, totalPaths) =>
  jm_fn_5 = ->
    do
      return '__jreturn', self\search(startPathFindingNodeList\get(0), endPathFindingNodeList\get(0))
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'search', e)
    return self.basicArrayListUtil\getImmutableInstance()
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList')) and type(java_a3) == 'number'
  java_overload(PathFinder, 'searchTotalPath', 3, jm_fn_6)
PathFinder.searchTotalPathN = (startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) =>
  if rawequal(multipassState.step, 0)
    multipassState.step = multipassState.step + 1
  elseif rawequal(multipassState.step, 1)
    self\searchStart(startPathFindingNodeList\get(0), endPathFindingNodeList\get(0), multipassState)
  elseif rawequal(multipassState.step, 2)
    return self\searchN(startPathFindingNodeList\get(0), endPathFindingNodeList\get(0), multipassState)
  return self.basicArrayListUtil\getImmutableInstance()
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList')) and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'MultipassState'))
  java_overload(PathFinder, 'searchTotalPathN', 4, jm_fn_7)
PathFinder.search = (startPathFindingNode, endPathFindingNode) =>
  list = self\findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
  pathList = BasicArrayListD.new()
  pathList\add(list)
  return pathList
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNode')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNode'))
  java_overload(PathFinder, 'search', 2, jm_fn_8)
PathFinder.searchStart = (startPathFindingNode, endPathFindingNode, multipassState) =>
  self\findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNode')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNode')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'searchStart', 3, jm_fn_9)
PathFinder.searchN = (startPathFindingNode, endPathFindingNode, multipassState) =>
  list = self\findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
  if rawequal(list, nil)
    return self.basicArrayListUtil\getImmutableInstance()
  pathList = BasicArrayListD.new()
  pathList\add(list)
  multipassState.iteration = 0
  multipassState.step = 0
  return pathList
do
  jm_fn_10 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingNode')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNode')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'searchN', 3, jm_fn_10)
PathFinder.findPath = (start, target) =>
  self.openPriorityQueue\clear()
  self.closedSet\clear()
  discoveryCalculation = 0
  node = nil
  targetColumn = target\getColumn()
  targetRow = target\getRow()
  sizeX = (self.costArray.n or (#self.costArray))
  sizeY = (self.costArray[1].n or (#self.costArray[1]))
  for column = 0, sizeX - 1
    for row = 0, sizeY - 1
      discoveryCalculation = java_int(self.mathUtil\abs(column - targetColumn)) + self.mathUtil\abs(row - targetRow)
      node = self.costArray[column + 1][row + 1]
      node.pathFindingNodeCostInfoP.totalCostP = 0
      node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
  startNode = self.costArray[start\getColumn() + 1][start\getRow() + 1]
  self.openPriorityQueue\add(startNode)
  geographicMapInterface = self.geographicMapInterface
  basicGeographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  targetNode = self.costArray[target\getColumn() + 1][target\getRow() + 1]
  current = nil
  while true
    current = self.openPriorityQueue\poll()
    self.closedSet\add(current)
    if require('allbinary_java').equals(current, targetNode)
      return self\extractPath(start, current)
    neighbor = nil
    neighborInfo = nil
    calculatedCost = 0
    for column = current.geographicMapCellPosition\getColumn() - 1, current.geographicMapCellPosition\getColumn() + 2 - 1
      for row = current.geographicMapCellPosition\getRow() - 1, current.geographicMapCellPosition\getRow() + 2 - 1
        while true
          if column > 0 and row > 0 and column < allBinaryTiledLayer\getColumns() and row < allBinaryTiledLayer\getRows() and geographicMapInterface\isOnMap(basicGeographicMapCellPositionFactory\getAt(column, row))
            neighbor = self.costArray[column + 1][row + 1]
            if self.closedSet\contains(neighbor)
              break
            neighborInfo = neighbor.pathFindingNodeCostInfoP
            calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP
            if calculatedCost < neighborInfo.totalCostP or (not (self.openPriorityQueue\contains(neighbor)))
              neighborInfo.totalCostP = calculatedCost
              neighbor.parent = current
              if not (self.openPriorityQueue\contains(neighbor))
                if geographicMapInterface\isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)
                  self.openPriorityQueue\add(neighbor)
          break
    if not (not (self.openPriorityQueue\isEmpty()))
      break
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(PathFinder, 'findPath', 2, jm_fn_11)
PathFinder.findPathStart = (start, target, multipassState) =>
  self.openPriorityQueue\clear()
  self.closedSet\clear()
  discoveryCalculation = 0
  node = nil
  targetColumn = target\getColumn()
  targetRow = target\getRow()
  sizeX = (self.costArray.n or (#self.costArray))
  sizeY = (self.costArray[1].n or (#self.costArray[1]))
  for column = 0, sizeX - 1
    for row = 0, sizeY - 1
      discoveryCalculation = java_int(self.mathUtil\abs(column - targetColumn)) + self.mathUtil\abs(row - targetRow)
      node = self.costArray[column + 1][row + 1]
      node.pathFindingNodeCostInfoP.totalCostP = 0
      node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
  startNode = self.costArray[start\getColumn() + 1][start\getRow() + 1]
  self.openPriorityQueue\add(startNode)
  multipassState.step = multipassState.step + 1
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'findPathStart', 3, jm_fn_12)
PathFinder.findPathEnd = (start, target, multipassState) =>
  geographicMapInterface = self.geographicMapInterface
  basicGeographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  targetNode = self.costArray[target\getColumn() + 1][target\getRow() + 1]
  current = nil
  total = 0
  while true
    current = self.openPriorityQueue\poll()
    self.closedSet\add(current)
    if require('allbinary_java').equals(current, targetNode)
      return self\extractPath(start, current)
    neighbor = nil
    neighborInfo = nil
    calculatedCost = 0
    for column = current.geographicMapCellPosition\getColumn() - 1, current.geographicMapCellPosition\getColumn() + 2 - 1
      for row = current.geographicMapCellPosition\getRow() - 1, current.geographicMapCellPosition\getRow() + 2 - 1
        while true
          if column > 0 and row > 0 and column < allBinaryTiledLayer\getColumns() and row < allBinaryTiledLayer\getRows() and geographicMapInterface\isOnMap(basicGeographicMapCellPositionFactory\getAt(column, row))
            neighbor = self.costArray[column + 1][row + 1]
            if self.closedSet\contains(neighbor)
              break
            neighborInfo = neighbor.pathFindingNodeCostInfoP
            calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP
            if calculatedCost < neighborInfo.totalCostP or (not (self.openPriorityQueue\contains(neighbor)))
              neighborInfo.totalCostP = calculatedCost
              neighbor.parent = current
              if not (self.openPriorityQueue\contains(neighbor))
                if geographicMapInterface\isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)
                  self.openPriorityQueue\add(neighbor)
          break
    total = total + 1
    if total > 10
      return self.basicArrayListUtil\getImmutableInstance()
    if not (not (self.openPriorityQueue\isEmpty()))
      break
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_13 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(PathFinder, 'findPathEnd', 3, jm_fn_13)
PathFinder.extractPath = (start, current) =>
  path = BasicArrayListD.new()
  while not rawequal(current.parent, NullUtil.getInstance().NULL_OBJECT)
    path\add(current.geographicMapCellPosition)
    current = current.parent
  path\add(start)
  self.basicArrayListUtil\reverse(path)
  return path
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'PathFindingNodeCost'))
  java_overload(PathFinder, 'extractPath', 2, jm_fn_14)
return PathFinder

