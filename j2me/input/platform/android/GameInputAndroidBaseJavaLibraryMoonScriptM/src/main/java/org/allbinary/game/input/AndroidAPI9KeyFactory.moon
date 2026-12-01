-- Generated Code Do Not Modify
-- package org.allbinary.game.input
AndroidAPI9KeyFactory = {}
package.loaded['org.allbinary.game.input.AndroidAPI9KeyFactory'] = AndroidAPI9KeyFactory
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
KeyEvent = java_lazy('android.view.KeyEvent')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
AndroidKeyFactory = require('org.allbinary.game.input.AndroidKeyFactory')
AndroidGameKey = java_lazy('org.allbinary.game.input.AndroidGameKey')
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
AndroidAPI9KeyFactory.__index = AndroidAPI9KeyFactory
AndroidAPI9KeyFactory.className = 'AndroidAPI9KeyFactory'
AndroidAPI9KeyFactory.javaClassName = 'org.allbinary.game.input.AndroidAPI9KeyFactory'
setmetatable(AndroidAPI9KeyFactory, {__index: AndroidKeyFactory})
AndroidAPI9KeyFactory.getInstance = ->
  if rawequal(AndroidAPI9KeyFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    AndroidAPI9KeyFactory.instance_f = AndroidAPI9KeyFactory.new()
  return AndroidAPI9KeyFactory.instance_f
AndroidAPI9KeyFactory._jinit = (self) ->
  java_super_init(AndroidKeyFactory, self)
  self.KEYCODE_BUTTON_L1 = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_L1, 'BUTTON L1')
  self.KEYCODE_BUTTON_R1 = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_R1, 'BUTTON R1')
  self.KEYCODE_BUTTON_THUMBR = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_THUMBR, 'BUTTON THUMBR')
  self.KEYCODE_BUTTON_THUMBL = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_THUMBL, 'BUTTON THUMBL')
  self.KEYCODE_BUTTON_START = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_START, 'BUTTON START')
  self.KEYCODE_BUTTON_MODE = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_MODE, 'BUTTON MODE')
  self.KEYCODE_BUTTON_B = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_B, 'BUTTON B')
  self.KEYCODE_BUTTON_A = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_A, 'BUTTON A')
  self.KEYCODE_BUTTON_X = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_X, 'BUTTON X')
  self.KEYCODE_BUTTON_Y = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_Y, 'BUTTON Y')
  self.KEYCODE_BUTTON_L2 = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_L2, 'BUTTON L2')
  self.KEYCODE_BUTTON_R2 = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_R2, 'BUTTON R2')
  self.KEYCODE_BUTTON_SELECT = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_SELECT, 'BUTTON SELECT')
  self.KEYCODE_BUTTON_C = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_C, 'BUTTON C')
  self.KEYCODE_BUTTON_Z = AndroidGameKey.new(KeyEvent.KEYCODE_BUTTON_Z, 'BUTTON Z')
  return self
AndroidAPI9KeyFactory.new = (...) ->
  self = setmetatable({}, AndroidAPI9KeyFactory)
  AndroidAPI9KeyFactory._jinit(self, ...)
  return self
AndroidAPI9KeyFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return AndroidAPI9KeyFactory

