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
-- package org.allbinary.input.motion.button
TouchButtonsMappingPaintable = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonsMappingPaintable'] = TouchButtonsMappingPaintable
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
CellPositionFactory = java_lazy('org.allbinary.graphics.CellPositionFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
Paintable = require('org.allbinary.graphics.paint.Paintable')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicTouchInputFactory = java_lazy('org.allbinary.input.motion.button.BasicTouchInputFactory')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
TouchButton = java_lazy('org.allbinary.input.motion.button.TouchButton')
TouchButtonBlankResource = java_lazy('org.allbinary.input.motion.button.TouchButtonBlankResource')
TouchButtonLocationHelper = java_lazy('org.allbinary.input.motion.button.TouchButtonLocationHelper')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
TouchButtonsMappingPaintable.__index = TouchButtonsMappingPaintable
TouchButtonsMappingPaintable.className = 'TouchButtonsMappingPaintable'
TouchButtonsMappingPaintable.javaClassName = 'org.allbinary.input.motion.button.TouchButtonsMappingPaintable'
setmetatable(TouchButtonsMappingPaintable, {__index: Paintable})
TouchButtonsMappingPaintable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.foregroundColor == nil
    self.foregroundColor = 0
  self.paintableTable = java_new_array(nil, 0, 0)
  self.touchButtonLocationHelper = TouchButtonLocationHelper.new()
  return
TouchButtonsMappingPaintable._jinit = (self, basicColor) ->
  java_super_init(Paintable, self)
  TouchButtonsMappingPaintable._init_fields(self)
  self.foregroundColor = require('allbinary_java').number_value(basicColor, 'intValue')
  self\init()
  return self
TouchButtonsMappingPaintable.new = (...) ->
  self = setmetatable({}, TouchButtonsMappingPaintable)
  TouchButtonsMappingPaintable._jinit(self, ...)
  return self
TouchButtonsMappingPaintable.init = =>
  jm_fn_3 = ->
    self.paintableTable = self\createPaintableTable()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'updateRectangle', e)
  return
java_overload(TouchButtonsMappingPaintable, 'init', 0)
TouchButtonsMappingPaintable.createPaintableTable = =>
  totalColumns = self.touchButtonLocationHelper\getTotalColumns()
  totalRows = self.touchButtonLocationHelper\getTotalRows()
  paintableTable = java_new_array(nil, totalColumns, totalRows)
  cellPositionFactory = CellPositionFactory.getInstance()
  commonButtons = CommonButtons.getInstance()
  for index = totalColumns - 1, 0, -1
    for rowIndex = totalRows - 1, 0, -1
      self.paintableTable[index + 1][rowIndex + 1] = TouchButton.createButton(BasicTouchInputFactory.getInstance().NONE, TouchButtonBlankResource.getInstance(), commonButtons.NORMAL_BUTTON, cellPositionFactory\getInstanceColRow(index, rowIndex), self.touchButtonLocationHelper\getColumnsRemainderHalf(), self.touchButtonLocationHelper\getRowsRemainderHalf())
  return paintableTable
java_overload(TouchButtonsMappingPaintable, 'createPaintableTable', 0)
TouchButtonsMappingPaintable.paint = (graphics) =>
  totalColumns = self.touchButtonLocationHelper\getTotalColumns()
  totalRows = self.touchButtonLocationHelper\getTotalRows()
  for index = totalColumns - 1, 0, -1
    for rowIndex = totalRows - 1, 0, -1
      self.paintableTable[index + 1][rowIndex + 1]\paint(graphics)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TouchButtonsMappingPaintable, 'paint', 1, jm_fn_4)
return TouchButtonsMappingPaintable

