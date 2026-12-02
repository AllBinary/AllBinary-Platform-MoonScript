-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.layer
PathAnimation = {}
package.loaded['org.allbinary.game.layer.PathAnimation'] = PathAnimation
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Animation = require('org.allbinary.animation.Animation')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
LinePathAnimation = java_lazy('org.allbinary.game.layer.LinePathAnimation')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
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
PathAnimation.__index = PathAnimation
PathAnimation.className = 'PathAnimation'
PathAnimation.javaClassName = 'org.allbinary.game.layer.PathAnimation'
setmetatable(PathAnimation, {__index: Animation})
PathAnimation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.linePathAnimation == nil
    self.linePathAnimation = nil
  if self.pathFindingLayer == nil
    self.pathFindingLayer = nil
  self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
  self.startColor = BasicColorFactory.getInstance().RED
  self.middleColor = BasicColorFactory.getInstance().BLUE
  self.endColor = BasicColorFactory.getInstance().GREEN
  return
PathAnimation._jinit = (self, pathFindingLayer, linePathAnimation) ->
  java_super_init(Animation, self)
  PathAnimation._init_fields(self)
  self.pathFindingLayer = pathFindingLayer
  self.linePathAnimation = linePathAnimation
  return self
PathAnimation.new = (...) ->
  self = setmetatable({}, PathAnimation)
  PathAnimation._jinit(self, ...)
  return self
PathAnimation.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  self.allBinaryGameLayerManagerP = allBinaryGameLayerManager
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(PathAnimation, 'setAllBinaryGameLayerManager', 1, jm_fn_3)
PathAnimation.nextFrame = =>
  return
java_overload(PathAnimation, 'nextFrame', 0)
PathAnimation.paintXY = (graphics, x, y) =>
  jm_fn_4 = ->
    waypointBehaviorBase = self.pathFindingLayer\getWaypointBehavior()
    if not rawequal(waypointBehaviorBase, nil)
      geographicMapCellHistory = waypointBehaviorBase\getCurrentGeographicMapCellHistory()
      list = geographicMapCellHistory\getTracked()
      size = list\size()
      if size > 0
        geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
        geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
        tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
        geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        nextPoint = nil
        point = nil
        start = size - 2
        for index = 0, size - 1 - 1
          if rawequal(index, start)
            self\setBasicColorP(self.startColor)
            self.basicSetColorUtil\setBasicColorP3(graphics, self\getBasicColorP(), self\getColor())
          elseif geographicMapCellHistory\isVisited(geographicMapCellPosition)
            self\setBasicColorP(self.endColor)
            self.basicSetColorUtil\setBasicColorP3(graphics, self\getBasicColorP(), self\getColor())
          else
            self\setBasicColorP(self.middleColor)
            self.basicSetColorUtil\setBasicColorP3(graphics, self\getBasicColorP(), self\getColor())
          geographicMapCellPosition = list\get(index)
          point = geographicMapCellPosition\getMidPoint()
          geographicMapCellPosition = list\get(index + 1)
          nextPoint = geographicMapCellPosition\getMidPoint()
          self.linePathAnimation\paint(graphics, point, nextPoint, tiledLayer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF('Cleared Target', self, CanvasStrings.getInstance().PAINT)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(PathAnimation, 'paintXY', 3, jm_fn_5)
return PathAnimation

