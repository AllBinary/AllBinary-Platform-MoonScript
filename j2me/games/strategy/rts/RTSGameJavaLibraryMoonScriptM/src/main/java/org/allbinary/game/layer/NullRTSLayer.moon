-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
NullRTSLayer = {}
package.loaded['org.allbinary.game.layer.NullRTSLayer'] = NullRTSLayer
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
GameNotificationHud = java_lazy('org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud')
DestroyedEvent = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEvent')
PlayerGameInput = java_lazy('org.allbinary.game.input.PlayerGameInput')
NullRTSFormInputFactory = java_lazy('org.allbinary.game.input.form.NullRTSFormInputFactory')
RTSFormInput = java_lazy('org.allbinary.game.input.form.RTSFormInput')
Capital = java_lazy('org.allbinary.game.layer.capital.Capital')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
Sound = java_lazy('org.allbinary.media.audio.Sound')
NullPathFindingLayer = require('org.allbinary.game.layer.NullPathFindingLayer')
RTSPlayerLayerInterface = require('org.allbinary.game.layer.RTSPlayerLayerInterface')
PlayerOwnedRTSLayers = java_lazy('org.allbinary.game.layer.PlayerOwnedRTSLayers')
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
NullRTSLayer.__index = NullRTSLayer
NullRTSLayer.className = 'NullRTSLayer'
NullRTSLayer.javaClassName = 'org.allbinary.game.layer.NullRTSLayer'
setmetatable(NullRTSLayer, {__index: NullPathFindingLayer})
NullRTSLayer.java_implements = ' RTSPlayerLayerInterface '
NullRTSLayer.java_interfaces = ->
  return {RTSPlayerLayerInterface}
NullRTSLayer._jinit = (self) ->
  java_super_init(NullPathFindingLayer, self)
  return self
NullRTSLayer.new = ->
  return NullRTSLayer._jinit(setmetatable({}, NullRTSLayer))
NullRTSLayer.getName = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'getName', 0)
NullRTSLayer.processInput = (layerManager) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(NullRTSLayer, 'processInput', 1, jm_fn_4)
NullRTSLayer.initInputProcessors = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'initInputProcessors', 0)
NullRTSLayer.getGameNotificationHud = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'getGameNotificationHud', 0)
NullRTSLayer.getCurrentScrollSelectionForm = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'getCurrentScrollSelectionForm', 0)
NullRTSLayer.setCurrentScrollSelectionForm = (currentScrollSelectionForm) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ScrollSelectionForm'))
  java_overload(NullRTSLayer, 'setCurrentScrollSelectionForm', 1, jm_fn_5)
NullRTSLayer.getBuildingScrollSelectionForm = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'getBuildingScrollSelectionForm', 0)
NullRTSLayer.getPlayerGameInput = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'getPlayerGameInput', 0)
NullRTSLayer.onEvent = (eventObject) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(NullRTSLayer, 'onEvent', 1, jm_fn_6)
NullRTSLayer.onDestroyed = (destroyedEvent) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DestroyedEvent'))
  java_overload(NullRTSLayer, 'onDestroyed', 1, jm_fn_7)
NullRTSLayer.processTick = (allBinaryLayerManager) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(NullRTSLayer, 'processTick', 1, jm_fn_8)
NullRTSLayer.getCapital = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'getCapital', 0)
NullRTSLayer.getRTSFormInput = =>
  return NullRTSFormInputFactory.getInstance()
java_overload(NullRTSLayer, 'getRTSFormInput', 0)
NullRTSLayer.add = (sound) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Sound'))
  java_overload(NullRTSLayer, 'add', 1, jm_fn_9)
NullRTSLayer.getPlayerOwnedRTSLayers = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'getPlayerOwnedRTSLayers', 0)
NullRTSLayer.implmentsArtificialIntelligenceCompositeInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullRTSLayer, 'implmentsArtificialIntelligenceCompositeInterface', 0)
NullRTSLayer.NULL_RTS_LAYER = NullRTSLayer.new()
return NullRTSLayer

