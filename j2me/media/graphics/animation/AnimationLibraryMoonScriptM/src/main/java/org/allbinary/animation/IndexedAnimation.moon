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
-- package org.allbinary.animation
IndexedAnimation = {}
package.loaded['org.allbinary.animation.IndexedAnimation'] = IndexedAnimation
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Animation = require('org.allbinary.animation.Animation')
IndexedAnimationInterface = require('org.allbinary.animation.IndexedAnimationInterface')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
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
IndexedAnimation.__index = IndexedAnimation
IndexedAnimation.className = 'IndexedAnimation'
IndexedAnimation.javaClassName = 'org.allbinary.animation.IndexedAnimation'
setmetatable(IndexedAnimation, {__index: Animation})
IndexedAnimation.java_implements = ' IndexedAnimationInterface '
IndexedAnimation.java_interfaces = ->
  return {IndexedAnimationInterface}
IndexedAnimation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.animationBehaviorP == nil
    self.animationBehaviorP = nil
  return
IndexedAnimation._jinit = (self, animationBehavior) ->
  java_super_init(Animation, self)
  IndexedAnimation._init_fields(self)
  self.animationBehaviorP = animationBehavior
  return self
IndexedAnimation.new = (...) ->
  self = setmetatable({}, IndexedAnimation)
  IndexedAnimation._jinit(self, ...)
  return self
IndexedAnimation.getAnimationBehavior = =>
  return self.animationBehaviorP
java_overload(IndexedAnimation, 'getAnimationBehavior', 0)
IndexedAnimation.reset = =>
  self.animationBehaviorP\reset()
  self\setFrame(0)
  return
java_overload(IndexedAnimation, 'reset', 0)
IndexedAnimation.setFrame = (index) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(IndexedAnimation, 'setFrame', 1, jm_fn_4)
IndexedAnimation.getFrame = =>
  return 0
java_overload(IndexedAnimation, 'getFrame', 0)
IndexedAnimation.getAnimationSize = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(IndexedAnimation, 'getAnimationSize', 0)
IndexedAnimation.getSize = =>
  return 0
java_overload(IndexedAnimation, 'getSize', 0)
IndexedAnimation.previousFrame = =>
  return
java_overload(IndexedAnimation, 'previousFrame', 0)
IndexedAnimation.isLastFrame = =>
  if rawequal(self\getFrame(), self\getSize() - 1)
    return true
  else
    return false
  return
java_overload(IndexedAnimation, 'isLastFrame', 0)
IndexedAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(IndexedAnimation, 'setSequence', 1, jm_fn_5)
IndexedAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(IndexedAnimation, 'getSequence', 0)
IndexedAnimation.setState = (indexedAnimation) =>
  self\setFrame(indexedAnimation\getFrame())
  self\setDx(indexedAnimation\getDx())
  self\setDy(indexedAnimation\getDy())
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'IndexedAnimation'))
  java_overload(IndexedAnimation, 'setState', 1, jm_fn_6)
IndexedAnimation.getWidth = =>
  return 0
java_overload(IndexedAnimation, 'getWidth', 0)
IndexedAnimation.getHeight = =>
  return 0
java_overload(IndexedAnimation, 'getHeight', 0)
return IndexedAnimation

