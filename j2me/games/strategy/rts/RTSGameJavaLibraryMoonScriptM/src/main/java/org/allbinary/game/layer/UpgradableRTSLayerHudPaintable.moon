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
UpgradableRTSLayerHudPaintable = {}
package.loaded['org.allbinary.game.layer.UpgradableRTSLayerHudPaintable'] = UpgradableRTSLayerHudPaintable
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
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
CharArrayFactory = java_lazy('org.allbinary.logic.java.character.CharArrayFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
SelectionHudPaintable = require('org.allbinary.game.layer.SelectionHudPaintable')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSLayerCompositePaintable = java_lazy('org.allbinary.game.layer.RTSLayerCompositePaintable')
UpgradableWideRTSLayerPaintable = java_lazy('org.allbinary.game.layer.UpgradableWideRTSLayerPaintable')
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
UpgradableRTSLayerHudPaintable.__index = UpgradableRTSLayerHudPaintable
UpgradableRTSLayerHudPaintable.className = 'UpgradableRTSLayerHudPaintable'
UpgradableRTSLayerHudPaintable.javaClassName = 'org.allbinary.game.layer.UpgradableRTSLayerHudPaintable'
setmetatable(UpgradableRTSLayerHudPaintable, {__index: SelectionHudPaintable})
UpgradableRTSLayerHudPaintable._init_fields = =>
  self.PERCENT = '%'
  self.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
  if self.costY == nil
    self.costY = 0
  if self.costY1 == nil
    self.costY1 = 0
  if self.percentCompleteX2 == nil
    self.percentCompleteX2 = 0
  if self.rtsLayerCompositePaintableLateInit == nil
    self.rtsLayerCompositePaintableLateInit = nil
  if self.charHeight == nil
    self.charHeight = 0
  if self.charWidth == nil
    self.charWidth = 0
  if self.percentComplete == nil
    self.percentComplete = 0
  if self.percentCompleteX == nil
    self.percentCompleteX = 0
  self.percentCompleteArray = CharArrayFactory.getInstance()\getZeroCharArray()
  if self.currentTotalDigits == nil
    self.currentTotalDigits = 0
  return
UpgradableRTSLayerHudPaintable.getInstance = ->
  return UpgradableRTSLayerHudPaintable.instance_f
UpgradableRTSLayerHudPaintable._jinit = (self) ->
  java_super_init(SelectionHudPaintable, self)
  UpgradableRTSLayerHudPaintable._init_fields(self)
  return self
UpgradableRTSLayerHudPaintable.new = (...) ->
  self = setmetatable({}, UpgradableRTSLayerHudPaintable)
  UpgradableRTSLayerHudPaintable._jinit(self, ...)
  return self
UpgradableRTSLayerHudPaintable.updateMeasurement = (graphics) =>
  java_super(SelectionHudPaintable, 'updateMeasurement', 1)(self, graphics)
  font = graphics\getFont()
  self.charHeight = font\getHeight()
  self.charWidth = MyFontProcessor.defaultCharWidth(font)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(UpgradableRTSLayerHudPaintable, 'updateMeasurement', 1, jm_fn_3)
UpgradableRTSLayerHudPaintable.update = =>
  java_super(SelectionHudPaintable, 'update', 0)(self)
  commonButtons = CommonButtons.getInstance()
  self.costY = (self.y + commonButtons.STANDARD_BUTTON_SIZE)
  self.costY1 = (self.y + commonButtons.STANDARD_BUTTON_SIZE - self.charHeight)
  self.percentCompleteX2 = self.imageX + commonButtons.STANDARD_BUTTON_SIZE - self.charWidth
  displayInfoSingleton = DisplayInfoSingleton.getInstance()
  if displayInfoSingleton\getLastWidth() > 320
    self.rtsLayerCompositePaintableLateInit = UpgradableWideRTSLayerPaintable.new(self)
  else
    self.rtsLayerCompositePaintableLateInit = RTSLayerCompositePaintable.new(self)
  return
java_overload(UpgradableRTSLayerHudPaintable, 'update', 0)
UpgradableRTSLayerHudPaintable.updateSelectionInfo = =>
  rtsLayer = self\getRtsLayer()
  self.rtsLayerCompositePaintableLateInit\update(rtsLayer)
  self\setAnimationInterface(rtsLayer\getVerticleBuildAnimationInterface())
  self\setName(rtsLayer\getName())
  return
java_overload(UpgradableRTSLayerHudPaintable, 'updateSelectionInfo', 0)
UpgradableRTSLayerHudPaintable.updateInfo = =>
  rtsLayer = self\getRtsLayer()
  self.percentComplete = rtsLayer\getPercentComplete()
  if self.percentComplete < 10
    self.percentCompleteX = 32
  elseif self.percentComplete < 100
    self.percentCompleteX = 24
  else
    self.percentCompleteX = 16
  self.percentCompleteArray = self\getPrimitiveLongUtil()\getCharArray(self.percentComplete)
  self.currentTotalDigits = self\getPrimitiveLongUtil()\getCurrentTotalDigits()
  return
java_overload(UpgradableRTSLayerHudPaintable, 'updateInfo', 0)
UpgradableRTSLayerHudPaintable.paint = (graphics) =>
  java_super(SelectionHudPaintable, 'paint', 1)(self, graphics)
  self.rtsLayerCompositePaintableLateInit\paint(graphics)
  graphics\drawChars(self.percentCompleteArray, 0, self.currentTotalDigits, self.imageX + self.percentCompleteX, self.costY, 0)
  graphics\drawString(self.PERCENT, self.percentCompleteX2, self.costY, 0)
  self\getAnimationInterface()\paintXY(graphics, self.imageX, self.y)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(UpgradableRTSLayerHudPaintable, 'paint', 1, jm_fn_4)
UpgradableRTSLayerHudPaintable.setRtsLayer = (rtsLayer) =>
  self.rtsLayer = rtsLayer
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(UpgradableRTSLayerHudPaintable, 'setRtsLayer', 1, jm_fn_5)
UpgradableRTSLayerHudPaintable.getRtsLayer = =>
  return self.rtsLayer
java_overload(UpgradableRTSLayerHudPaintable, 'getRtsLayer', 0)
UpgradableRTSLayerHudPaintable.instance_f = UpgradableRTSLayerHudPaintable.new()
return UpgradableRTSLayerHudPaintable

