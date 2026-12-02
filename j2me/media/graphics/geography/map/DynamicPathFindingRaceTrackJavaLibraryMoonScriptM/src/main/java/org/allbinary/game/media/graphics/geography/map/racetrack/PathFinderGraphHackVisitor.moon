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
-- package org.allbinary.game.media.graphics.geography.map.racetrack
PathFinderGraphHackVisitor = {}
package.loaded['org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor'] = PathFinderGraphHackVisitor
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
GraphPath = java_lazy('org.jgrapht.GraphPath')
DefaultWeightedEdge = java_lazy('org.jgrapht.graph.DefaultWeightedEdge')
SimpleWeightedGraph = java_lazy('org.jgrapht.graph.SimpleWeightedGraph')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
BasicGeographicMapUtil = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
RaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap')
PathFindingNode = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNode')
BasePathFinderGraphVisitor = require('org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor')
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
PathFinderGraphHackVisitor.__index = PathFinderGraphHackVisitor
PathFinderGraphHackVisitor.className = 'PathFinderGraphHackVisitor'
PathFinderGraphHackVisitor.javaClassName = 'org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor'
setmetatable(PathFinderGraphHackVisitor, {__index: BasePathFinderGraphVisitor})
PathFinderGraphHackVisitor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
PathFinderGraphHackVisitor._jinit = (self, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) ->
  java_super_init(BasePathFinderGraphVisitor, self, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
  PathFinderGraphHackVisitor._init_fields(self)
  return self
PathFinderGraphHackVisitor.new = (...) ->
  self = setmetatable({}, PathFinderGraphHackVisitor)
  PathFinderGraphHackVisitor._jinit(self, ...)
  return self
PathFinderGraphHackVisitor.visit = (graph, startPathFindingNodeList, endPathFindingNodeList) =>
  self\fixStart(graph, startPathFindingNodeList)
  self\fixEnd(graph, endPathFindingNodeList)
  self\fixOverPassEdges(graph)
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SimpleWeightedGraph')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList')) and (java_a3 == nil or java_is(java_a3, 'BasicArrayList'))
  java_overload(PathFinderGraphHackVisitor, 'visit', 3, jm_fn_3)
PathFinderGraphHackVisitor.fixStart = (graph, startPathFindingNodeList) =>
  geographicMapCellPositionFactory = self.geographicMapInterface\getGeographicMapCellPositionFactory()
  tiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  for index = startPathFindingNodeList\size() - 1, 0, -1
    startPathFindingNode = startPathFindingNodeList\get(index)
    geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
    column = geographicMapCellPosition\getColumn()
    row = geographicMapCellPosition\getRow()
    nextRow = row + 1
    if tiledLayer\isOnTileLayer(column, nextRow)
      geographicMapCellPositionNeighbor = geographicMapCellPositionFactory\getAt(column, nextRow)
      graph\removeEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SimpleWeightedGraph')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(PathFinderGraphHackVisitor, 'fixStart', 2, jm_fn_4)
PathFinderGraphHackVisitor.fixEnd = (graph, endPathFindingNodeList) =>
  geographicMapCellPositionFactory = self.geographicMapInterface\getGeographicMapCellPositionFactory()
  tiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  for index = endPathFindingNodeList\size() - 1, 0, -1
    endPathFindingNode = endPathFindingNodeList\get(index)
    geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition
    graph\addVertex(geographicMapCellPosition)
    column = geographicMapCellPosition\getColumn()
    row = geographicMapCellPosition\getRow()
    nextRow = row + 1
    if tiledLayer\isOnTileLayer(column, nextRow)
      geographicMapCellPositionNeighbor = geographicMapCellPositionFactory\getAt(column, nextRow)
      graph\addEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SimpleWeightedGraph')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(PathFinderGraphHackVisitor, 'fixEnd', 2, jm_fn_5)
PathFinderGraphHackVisitor.fixOverPassEdges = (graph) =>
  geographicMapCellPositionFactory = self.geographicMapInterface\getGeographicMapCellPositionFactory()
  raceTrackGeographicMap = self.geographicMapInterface
  CellPositionArray = raceTrackGeographicMap\getRaceTrackData()\getOverPassGeographicMapCellPositionArray()
  for index = (CellPositionArray.n or (#CellPositionArray)) - 1, 0, -1
    overPassGeographicMapCellPosition = CellPositionArray[index + 1]
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Fixing Over Pass: ') .. require('allbinary_java').to_string(overPassGeographicMapCellPosition\getColumn())) .. require('allbinary_java').to_string(', ')) .. require('allbinary_java').to_string(overPassGeographicMapCellPosition\getRow()), self, 'fixOverPassEdges')
    underPassGeographicMapCellPosition = geographicMapCellPositionFactory\getAt(overPassGeographicMapCellPosition\getColumn(), overPassGeographicMapCellPosition\getRow())
    rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory\getAt(overPassGeographicMapCellPosition\getColumn() + 1, overPassGeographicMapCellPosition\getRow())
    leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory\getAt(overPassGeographicMapCellPosition\getColumn() - 1, overPassGeographicMapCellPosition\getRow())
    graph\removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
    graph\removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
    graph\addVertex(overPassGeographicMapCellPosition)
    graph\addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
    graph\addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SimpleWeightedGraph'))
  java_overload(PathFinderGraphHackVisitor, 'fixOverPassEdges', 1, jm_fn_6)
PathFinderGraphHackVisitor.fixPath = (startPathFindingNodeList, endPathFindingNodeList, pathList) =>
  for index = startPathFindingNodeList\size() - 1, 0, -1
    endPathFindingNode = endPathFindingNodeList\get(index)
    startPathFindingNode = startPathFindingNodeList\get(index)
    if BasicGeographicMapUtil.getInstance()\isSameCellPosition(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
      if pathList\remove(endPathFindingNode.geographicMapCellPosition)
        pathList\remove(startPathFindingNode.geographicMapCellPosition)
        pathList\addAt(0, startPathFindingNode.geographicMapCellPosition)
  self\removeOverPassEdges(pathList)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList')) and (java_a3 == nil or java_is(java_a3, 'BasicArrayList'))
  java_overload(PathFinderGraphHackVisitor, 'fixPath', 3, jm_fn_7)
PathFinderGraphHackVisitor.removeOverPassEdges = (pathList) =>
  geographicMapCellPositionFactory = self.geographicMapInterface\getGeographicMapCellPositionFactory()
  raceTrackGeographicMap = self.geographicMapInterface
  CellPositionArray = raceTrackGeographicMap\getRaceTrackData()\getOverPassGeographicMapCellPositionArray()
  for index = (CellPositionArray.n or (#CellPositionArray)) - 1, 0, -1
    overPassGeographicMapCellPosition = CellPositionArray[index + 1]
    underPassGeographicMapCellPosition = geographicMapCellPositionFactory\getAt(overPassGeographicMapCellPosition\getColumn(), overPassGeographicMapCellPosition\getRow())
    indexOf = pathList\indexOf(overPassGeographicMapCellPosition)
    if not rawequal(indexOf, -1)
      pathList\set(indexOf, underPassGeographicMapCellPosition)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(PathFinderGraphHackVisitor, 'removeOverPassEdges', 1, jm_fn_8)
PathFinderGraphHackVisitor.isValid = (graphPath) =>
  if graphPath\getEdgeList()\size() > self.edgeMinimum and graphPath\getWeight() < self.maxPathWeight and graphPath\getWeight() > self.minPathWeight
    return true
  else
    return false
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GraphPath'))
  java_overload(PathFinderGraphHackVisitor, 'isValid', 1, jm_fn_9)
return PathFinderGraphHackVisitor

