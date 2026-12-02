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
-- package org.allbinary.android.input.api3
VirtualKeyboardAPI3 = {}
package.loaded['org.allbinary.android.input.api3.VirtualKeyboardAPI3'] = VirtualKeyboardAPI3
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
Activity = java_lazy('android.app.Activity')
VirtualKeyboard = require('org.allbinary.android.input.VirtualKeyboard')
VirtualKeyboardEvent = java_lazy('org.allbinary.input.event.VirtualKeyboardEvent')
VirtualKeyboardEventHandler = java_lazy('org.allbinary.input.event.VirtualKeyboardEventHandler')
VirtualKeyboardEventListenerInterface = java_lazy('org.allbinary.input.event.VirtualKeyboardEventListenerInterface')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
HideVirtualKeyboardRunnable = java_lazy('org.allbinary.android.input.api3.HideVirtualKeyboardRunnable')
ShowVirtualKeyboardRunnable = java_lazy('org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable')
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
VirtualKeyboardAPI3.__index = VirtualKeyboardAPI3
VirtualKeyboardAPI3.className = 'VirtualKeyboardAPI3'
VirtualKeyboardAPI3.javaClassName = 'org.allbinary.android.input.api3.VirtualKeyboardAPI3'
setmetatable(VirtualKeyboardAPI3, {__index: VirtualKeyboard})
VirtualKeyboardAPI3.java_implements = ' VirtualKeyboardEventListenerInterface '
VirtualKeyboardAPI3.java_interfaces = ->
  return {VirtualKeyboardEventListenerInterface}
VirtualKeyboardAPI3._init_fields = =>
  if self.virtualKeyboard == nil
    self.virtualKeyboard = false
  if self.activity == nil
    self.activity = nil
  if self.showVirtualKeyboardRunnable == nil
    self.showVirtualKeyboardRunnable = nil
  if self.hideVirtualKeyboardRunnable == nil
    self.hideVirtualKeyboardRunnable = nil
  return
VirtualKeyboardAPI3._jinit = (self, activity) ->
  java_super_init(VirtualKeyboard, self)
  VirtualKeyboardAPI3._init_fields(self)
  self.activity = activity
  self.showVirtualKeyboardRunnable = ShowVirtualKeyboardRunnable.new(self.activity)
  self.hideVirtualKeyboardRunnable = HideVirtualKeyboardRunnable.new(self.activity)
  virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance()
  virtualKeyboardEventHandler\removeAllListeners()
  virtualKeyboardEventHandler\addListenerInterface(self)
  return self
VirtualKeyboardAPI3.new = (...) ->
  self = setmetatable({}, VirtualKeyboardAPI3)
  VirtualKeyboardAPI3._jinit(self, ...)
  return self
VirtualKeyboardAPI3.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(VirtualKeyboardAPI3, 'onEvent', 1, jm_fn_3)
VirtualKeyboardAPI3.onVirtualKeyboardEvent = (virtualKeyboardEvent) =>
  isShow = virtualKeyboardEvent\getSource()
  if isShow
    self\showVirtualKeyboard()
  else
    self\hideVirtualKeyboard()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'VirtualKeyboardEvent'))
  java_overload(VirtualKeyboardAPI3, 'onVirtualKeyboardEvent', 1, jm_fn_4)
VirtualKeyboardAPI3.forceHide = =>
  self\hideVirtualKeyboard()
  return
java_overload(VirtualKeyboardAPI3, 'forceHide', 0)
VirtualKeyboardAPI3.hide = =>
  if self.virtualKeyboard
    self\forceHide()
  return
java_overload(VirtualKeyboardAPI3, 'hide', 0)
VirtualKeyboardAPI3.showVirtualKeyboard = =>
  self.activity\runOnUiThread(self.showVirtualKeyboardRunnable)
  self.virtualKeyboard = true
  return
java_overload(VirtualKeyboardAPI3, 'showVirtualKeyboard', 0)
VirtualKeyboardAPI3.hideVirtualKeyboard = =>
  self.activity\runOnUiThread(self.hideVirtualKeyboardRunnable)
  self.virtualKeyboard = false
  return
java_overload(VirtualKeyboardAPI3, 'hideVirtualKeyboard', 0)
VirtualKeyboardAPI3.MAX_API = require('java.lang.Integer').MAX_VALUE
VirtualKeyboardAPI3.MIN_API = 3
return VirtualKeyboardAPI3

