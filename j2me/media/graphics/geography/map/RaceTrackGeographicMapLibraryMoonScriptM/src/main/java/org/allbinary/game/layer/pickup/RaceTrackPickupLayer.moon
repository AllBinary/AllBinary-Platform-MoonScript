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
-- package org.allbinary.game.layer.pickup
RaceTrackPickupLayer = {}
package.loaded['org.allbinary.game.layer.pickup.RaceTrackPickupLayer'] = RaceTrackPickupLayer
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
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
BasicGroupFactory = java_lazy('org.allbinary.game.identification.BasicGroupFactory')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
RemoteInfo = java_lazy('org.allbinary.game.multiplayer.layer.RemoteInfo')
TileLayerPositionIntoViewPosition = java_lazy('org.allbinary.game.view.TileLayerPositionIntoViewPosition')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
ViewPosition = java_lazy('org.allbinary.view.ViewPosition')
ViewPositionEventHandler = java_lazy('org.allbinary.view.event.ViewPositionEventHandler')
PickupLayer = require('org.allbinary.game.layer.pickup.PickupLayer')
CountedPickedUpLayerInterfaceFactory = java_lazy('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory')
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
RaceTrackPickupLayer.__index = RaceTrackPickupLayer
RaceTrackPickupLayer.className = 'RaceTrackPickupLayer'
RaceTrackPickupLayer.javaClassName = 'org.allbinary.game.layer.pickup.RaceTrackPickupLayer'
setmetatable(RaceTrackPickupLayer, {__index: PickupLayer})
RaceTrackPickupLayer._init_fields = =>
  self.viewPositionEventHandler = ViewPositionEventHandler.getInstance()
  return
RaceTrackPickupLayer._jinit = (self) ->
  java_super_init(PickupLayer, self, RaceTrackPickupLayer.NAME, RemoteInfo.REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance()\getInstance(0), Rectangle.new(PointFactory.getInstance().ZERO_ZERO, 0, 0), TileLayerPositionIntoViewPosition.new())
  RaceTrackPickupLayer._init_fields(self)
  return self
RaceTrackPickupLayer.new = (...) ->
  self = setmetatable({}, RaceTrackPickupLayer)
  RaceTrackPickupLayer._jinit(self, ...)
  return self
RaceTrackPickupLayer.setTiledLayer = (tiledLayer) =>
  viewPosition = self\getViewPosition()
  viewPosition\setTiledLayer(tiledLayer)
  self.viewPositionEventHandler\addListener(self)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryTiledLayer'))
  java_overload(RaceTrackPickupLayer, 'setTiledLayer', 1, jm_fn_3)
RaceTrackPickupLayer.setDestroyed = (destroyed) =>
  java_super(PickupLayer, 'setDestroyed', 1)(self, destroyed)
  if self\isDestroyed()
    self.viewPositionEventHandler\removeListener(self)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(RaceTrackPickupLayer, 'setDestroyed', 1, jm_fn_4)
RaceTrackPickupLayer.NAME = 'RaceTrackPickupLayer'
return RaceTrackPickupLayer

