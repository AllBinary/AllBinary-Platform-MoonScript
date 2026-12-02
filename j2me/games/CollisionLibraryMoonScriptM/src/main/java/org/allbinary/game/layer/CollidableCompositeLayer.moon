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
-- package org.allbinary.game.layer
CollidableCompositeLayer = {}
package.loaded['org.allbinary.game.layer.CollidableCompositeLayer'] = CollidableCompositeLayer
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
ArtificialIntelligence = java_lazy('org.allbinary.ai.ArtificialIntelligence')
ArtificialIntelligenceInterface = java_lazy('org.allbinary.ai.ArtificialIntelligenceInterface')
CollidableBaseBehavior = java_lazy('org.allbinary.game.collision.CollidableBaseBehavior')
CollidableBaseBehaviorFactory = java_lazy('org.allbinary.game.collision.CollidableBaseBehaviorFactory')
CollidableInterfaceCompositeInterface = java_lazy('org.allbinary.game.collision.CollidableInterfaceCompositeInterface')
CollidableNeverCollideBehaviorFactory = java_lazy('org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
AllBinaryGameLayer = require('org.allbinary.game.layer.AllBinaryGameLayer')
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
CollidableCompositeLayer.__index = CollidableCompositeLayer
CollidableCompositeLayer.className = 'CollidableCompositeLayer'
CollidableCompositeLayer.javaClassName = 'org.allbinary.game.layer.CollidableCompositeLayer'
setmetatable(CollidableCompositeLayer, {__index: AllBinaryGameLayer})
CollidableCompositeLayer.java_implements = ' CollidableInterfaceCompositeInterface '
CollidableCompositeLayer.java_interfaces = ->
  return {CollidableInterfaceCompositeInterface}
CollidableCompositeLayer._init_fields = =>
  self.collidableInferface = CollidableNeverCollideBehaviorFactory.getInstance()\createBehavior()
  return
CollidableCompositeLayer.getNullInstance = ->
  if rawequal(CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER, NullUtil.getInstance().NULL_OBJECT)
    CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = CollidableCompositeLayer.new(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory.getInstance())
  return CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER
CollidableCompositeLayer._jinit = (self, name, layerInfo, viewPosition, collidableBaseBehaviorFactory) ->
  java_super_init(AllBinaryGameLayer, self, name, layerInfo, viewPosition)
  CollidableCompositeLayer._init_fields(self)
  if not rawequal(collidableBaseBehaviorFactory, CollidableNeverCollideBehaviorFactory.getInstance())
    self\setCollidableInferface(collidableBaseBehaviorFactory\createBehavior())
  return self
CollidableCompositeLayer.new = (...) ->
  self = setmetatable({}, CollidableCompositeLayer)
  CollidableCompositeLayer._jinit(self, ...)
  return self
CollidableCompositeLayer.getArtificialIntelligenceInterface = =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return ArtificialIntelligence.getInstance()
java_overload(CollidableCompositeLayer, 'getArtificialIntelligenceInterface', 0)
CollidableCompositeLayer.getCollidableInferface = =>
  return self.collidableInferface
java_overload(CollidableCompositeLayer, 'getCollidableInferface', 0)
CollidableCompositeLayer.setCollidableInferface = (collidableInferface) =>
  self.collidableInferface = collidableInferface
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableBaseBehavior'))
  java_overload(CollidableCompositeLayer, 'setCollidableInferface', 1, jm_fn_3)
CollidableCompositeLayer.implmentsCollidableInterface = =>
  return true
java_overload(CollidableCompositeLayer, 'implmentsCollidableInterface', 0)
CollidableCompositeLayer.toStringAppend = (stringBuffer) =>
  commonSeps = CommonSeps.getInstance()
  java_super(AllBinaryGameLayer, 'toStringAppend', 1)(self, stringBuffer)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(tostring(self\getCollidableInferface()))
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StringMaker'))
  java_overload(CollidableCompositeLayer, 'toStringAppend', 1, jm_fn_4)
CollidableCompositeLayer.toString = =>
  stringBuffer = StringMaker.new()
  self\toStringAppend(stringBuffer)
  return tostring(stringBuffer)
java_overload(CollidableCompositeLayer, 'toString', 0)
CollidableCompositeLayer.__tostring = (self) ->
  return self\toString()
CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = NullUtil.getInstance().NULL_OBJECT
return CollidableCompositeLayer

