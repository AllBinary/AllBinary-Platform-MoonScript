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
-- package org.allbinary.game.layer.waypoint
WaypointInfoHudPaintable = {}
package.loaded['org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable'] = WaypointInfoHudPaintable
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
SelectionHudPaintable = require('org.allbinary.game.layer.SelectionHudPaintable')
KeyValueDrawString = java_lazy('org.allbinary.graphics.draw.KeyValueDrawString')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
WaypointInfoHudPaintable.__index = WaypointInfoHudPaintable
WaypointInfoHudPaintable.className = 'WaypointInfoHudPaintable'
WaypointInfoHudPaintable.javaClassName = 'org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable'
setmetatable(WaypointInfoHudPaintable, {__index: SelectionHudPaintable})
WaypointInfoHudPaintable._init_fields = =>
  if self.keyvalueDrawString == nil
    self.keyvalueDrawString = nil
  self.rtsLayerP = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  if self.textLine2Y == nil
    self.textLine2Y = 0
  return
WaypointInfoHudPaintable._jinit = (self) ->
  java_super_init(SelectionHudPaintable, self)
  WaypointInfoHudPaintable._init_fields(self)
  self.keyvalueDrawString = KeyValueDrawString.new('Owner: ', self.textX)
  return self
WaypointInfoHudPaintable.new = (...) ->
  self = setmetatable({}, WaypointInfoHudPaintable)
  WaypointInfoHudPaintable._jinit(self, ...)
  return self
WaypointInfoHudPaintable.updateMeasurement = (graphics) =>
  java_super(SelectionHudPaintable, 'updateMeasurement', 1)(self, graphics)
  font = graphics\getFont()
  self.textLine2Y = (self.y + font\getHeight())
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(WaypointInfoHudPaintable, 'updateMeasurement', 1, jm_fn_3)
WaypointInfoHudPaintable.updateSelectionInfo = =>
  rtsLayer = self.rtsLayerP
  self\setName(rtsLayer\getName())
  self\setAnimationInterface(rtsLayer\getVerticleBuildAnimationInterface())
  self.keyvalueDrawString\update(rtsLayer\getParentLayer()\getName())
  return
java_overload(WaypointInfoHudPaintable, 'updateSelectionInfo', 0)
WaypointInfoHudPaintable.setRtsLayer = (rtsLayer) =>
  self.rtsLayerP = rtsLayer
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(WaypointInfoHudPaintable, 'setRtsLayer', 1, jm_fn_4)
WaypointInfoHudPaintable.getRtsLayer = =>
  return self.rtsLayerP
java_overload(WaypointInfoHudPaintable, 'getRtsLayer', 0)
WaypointInfoHudPaintable.paint = (graphics) =>
  java_super(SelectionHudPaintable, 'paint', 1)(self, graphics)
  self.keyvalueDrawString\paint(graphics, self.textLine2Y)
  self\getAnimationInterface()\paintXY(graphics, self.imageX, self.y)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(WaypointInfoHudPaintable, 'paint', 1, jm_fn_5)
return WaypointInfoHudPaintable

