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
-- package org.allbinary.animation.image
ImageSegmentAnimation = {}
package.loaded['org.allbinary.animation.image.ImageSegmentAnimation'] = ImageSegmentAnimation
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
Image = java_lazy('javax.microedition.lcdui.Image')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
ImageAnimation = require('org.allbinary.animation.image.ImageAnimation')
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
ImageSegmentAnimation.__index = ImageSegmentAnimation
ImageSegmentAnimation.className = 'ImageSegmentAnimation'
ImageSegmentAnimation.javaClassName = 'org.allbinary.animation.image.ImageSegmentAnimation'
setmetatable(ImageSegmentAnimation, {__index: ImageAnimation})
ImageSegmentAnimation._init_fields = =>
  if self.startX == nil
    self.startX = 0
  if self.startY == nil
    self.startY = 0
  if self.drawWidth == nil
    self.drawWidth = 0
  if self.drawHeight == nil
    self.drawHeight = 0
  if self.circularIndexUtil == nil
    self.circularIndexUtil = nil
  if self.sequenceArray == nil
    self.sequenceArray = nil
  return
ImageSegmentAnimation._jinit = (self, image, sequenceArray, animationBehavior) ->
  java_super_init(ImageAnimation, self, image, animationBehavior)
  ImageSegmentAnimation._init_fields(self)
  self.startX = 0
  self.startY = 0
  self.drawWidth = self\getImage()\getWidth()
  self.drawHeight = self\getImage()\getHeight()
  self.circularIndexUtil = CircularIndexUtil.createInstance(self.drawHeight)
  self.sequenceArray = sequenceArray
  return self
ImageSegmentAnimation.new = (...) ->
  self = setmetatable({}, ImageSegmentAnimation)
  ImageSegmentAnimation._jinit(self, ...)
  return self
ImageSegmentAnimation.nextFrame = =>
  self.circularIndexUtil\next()
  return
java_overload(ImageSegmentAnimation, 'nextFrame', 0)
ImageSegmentAnimation.previousFrame = =>
  self.circularIndexUtil\previous()
  return
java_overload(ImageSegmentAnimation, 'previousFrame', 0)
ImageSegmentAnimation.setFrame = (index) =>
  self.circularIndexUtil\setIndex(index)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ImageSegmentAnimation, 'setFrame', 1, jm_fn_3)
ImageSegmentAnimation.getFrame = =>
  return self.circularIndexUtil\getIndex()
java_overload(ImageSegmentAnimation, 'getFrame', 0)
ImageSegmentAnimation.getSize = =>
  return self.circularIndexUtil\getSize()
java_overload(ImageSegmentAnimation, 'getSize', 0)
ImageSegmentAnimation.setSequence = (sequenceArray) =>
  self.sequenceArray = sequenceArray
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(ImageSegmentAnimation, 'setSequence', 1, jm_fn_4)
ImageSegmentAnimation.getSequence = =>
  return self.sequenceArray
java_overload(ImageSegmentAnimation, 'getSequence', 0)
ImageSegmentAnimation.paintXY = (graphics, x, y) =>
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(ImageSegmentAnimation, 'paintXY', 3, jm_fn_5)
ImageSegmentAnimation.getStartX = =>
  return self.startX
java_overload(ImageSegmentAnimation, 'getStartX', 0)
ImageSegmentAnimation.setStartX = (startX) =>
  self.startX = startX
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ImageSegmentAnimation, 'setStartX', 1, jm_fn_6)
ImageSegmentAnimation.getStartY = =>
  return self.startY
java_overload(ImageSegmentAnimation, 'getStartY', 0)
ImageSegmentAnimation.setStartY = (startY) =>
  self.startY = startY
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ImageSegmentAnimation, 'setStartY', 1, jm_fn_7)
ImageSegmentAnimation.getDrawWidth = =>
  return self.drawWidth
java_overload(ImageSegmentAnimation, 'getDrawWidth', 0)
ImageSegmentAnimation.setDrawWidth = (drawWidth) =>
  self.drawWidth = drawWidth
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ImageSegmentAnimation, 'setDrawWidth', 1, jm_fn_8)
ImageSegmentAnimation.getDrawHeight = =>
  return self.drawHeight
java_overload(ImageSegmentAnimation, 'getDrawHeight', 0)
ImageSegmentAnimation.setDrawHeight = (drawHeight) =>
  self.drawHeight = drawHeight
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ImageSegmentAnimation, 'setDrawHeight', 1, jm_fn_9)
return ImageSegmentAnimation

