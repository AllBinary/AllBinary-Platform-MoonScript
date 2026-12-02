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
-- package org.allbinary.animation.caption
CaptionAnimationHelper = {}
package.loaded['org.allbinary.animation.caption.CaptionAnimationHelper'] = CaptionAnimationHelper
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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
TextAnimation = java_lazy('org.allbinary.animation.text.TextAnimation')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
CaptionAnimationHelperBase = require('org.allbinary.animation.caption.CaptionAnimationHelperBase')
CaptionAnimation = java_lazy('org.allbinary.animation.caption.CaptionAnimation')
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
CaptionAnimationHelper.__index = CaptionAnimationHelper
CaptionAnimationHelper.className = 'CaptionAnimationHelper'
CaptionAnimationHelper.javaClassName = 'org.allbinary.animation.caption.CaptionAnimationHelper'
setmetatable(CaptionAnimationHelper, {__index: CaptionAnimationHelperBase})
CaptionAnimationHelper._init_fields = =>
  self.timeHelper = TimeDelayHelper.new(620)
  self.textAnimation = TextAnimation.new(StringUtil.getInstance().EMPTY_STRING, AnimationBehavior.getInstance())
  if self.captionAnimation == nil
    self.captionAnimation = nil
  self.animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  return
CaptionAnimationHelper._jinit = (self, captionAnimation, captionDx, captionDy, dx, dy) ->
  java_super_init(CaptionAnimationHelperBase, self)
  CaptionAnimationHelper._init_fields(self)
  self.captionAnimation = CaptionAnimation.new(captionAnimation, self.textAnimation, captionDx, captionDy, dx, dy)
  return self
CaptionAnimationHelper.new = (...) ->
  self = setmetatable({}, CaptionAnimationHelper)
  CaptionAnimationHelper._jinit(self, ...)
  return self
CaptionAnimationHelper.isShowing = =>
  if rawequal(self.animation, self.captionAnimation)
    return true
  else
    return false
  return
java_overload(CaptionAnimationHelper, 'isShowing', 0)
CaptionAnimationHelper.tick = =>
  if self.timeHelper\isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)
    self.animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  return
java_overload(CaptionAnimationHelper, 'tick', 0)
CaptionAnimationHelper.update = (message, basicColor) =>
  self.textAnimation\setBasicColorP(basicColor)
  self.textAnimation\setText(message)
  self.animation = self.captionAnimation
  self.timeHelper\setStartTimeTNT()
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'BasicColor'))
  java_overload(CaptionAnimationHelper, 'update', 2, jm_fn_3)
CaptionAnimationHelper.paintXY = (graphics, x, y) =>
  self.animation\paintXY(graphics, x, y)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CaptionAnimationHelper, 'paintXY', 3, jm_fn_4)
return CaptionAnimationHelper

