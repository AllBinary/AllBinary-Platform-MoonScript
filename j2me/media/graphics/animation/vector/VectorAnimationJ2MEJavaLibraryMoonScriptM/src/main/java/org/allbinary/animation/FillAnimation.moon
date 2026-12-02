-- Generated Code Do Not Modify
-- package org.allbinary.animation
FillAnimation = {}
package.loaded['org.allbinary.animation.FillAnimation'] = FillAnimation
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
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
FillAnimation.__index = FillAnimation
FillAnimation.className = 'FillAnimation'
FillAnimation.javaClassName = 'org.allbinary.animation.FillAnimation'
setmetatable(FillAnimation, {__index: IndexedAnimation})
FillAnimation._init_fields = =>
  if self.pixelBuffer == nil
    self.pixelBuffer = nil
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  return
FillAnimation._jinit = (self, pixelBuffer, width, height, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  FillAnimation._init_fields(self)
  self.width = 100
  self.height = 100
  self.pixelBuffer = pixelBuffer
  return self
FillAnimation.new = (...) ->
  self = setmetatable({}, FillAnimation)
  FillAnimation._jinit(self, ...)
  return self
FillAnimation.setBasicColorP = (basicColor) =>
  changed = false
  if rawequal(self\getBasicColorP(), nil) or (not rawequal(require('allbinary_java').number_value(self\getBasicColorP(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(IndexedAnimation, 'setBasicColorP', 1)(self, basicColor)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(FillAnimation, 'setBasicColorP', 1, jm_fn_3)
FillAnimation.changeBasicColor = (basicColor) =>
  changed = false
  if rawequal(self\getChangeBasicColor(), nil) or (not rawequal(require('allbinary_java').number_value(self\getChangeBasicColor(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(IndexedAnimation, 'changeBasicColor', 1)(self, basicColor)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(FillAnimation, 'changeBasicColor', 1, jm_fn_4)
FillAnimation.setAlpha = (alpha) =>
  changed = false
  if not rawequal(self.alphaP, alpha)
    changed = true
  java_super(IndexedAnimation, 'setAlpha', 1)(self, alpha)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(FillAnimation, 'setAlpha', 1, jm_fn_5)
FillAnimation.setScale = (scaleX, scaleY) =>
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(FillAnimation, 'setScale', 2, jm_fn_6)
FillAnimation.setMaxScale = (maxScaleX, maxScaleY) =>
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(FillAnimation, 'setMaxScale', 2, jm_fn_7)
FillAnimation.updateModifiers = =>
  return
java_overload(FillAnimation, 'updateModifiers', 0)
FillAnimation.paint = (g) =>
  g\drawRGB(self.pixelBuffer, 0, self.width, 0, 0, self.width, self.height, true)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(FillAnimation, 'paint', 1, jm_fn_8)
return FillAnimation

