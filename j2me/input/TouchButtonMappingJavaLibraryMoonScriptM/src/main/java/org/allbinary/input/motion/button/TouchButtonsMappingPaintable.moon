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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
TouchButtonsMappingPaintable.__index = TouchButtonsMappingPaintable
TouchButtonsMappingPaintable.className = 'TouchButtonsMappingPaintable'
TouchButtonsMappingPaintable.javaClassName = 'org.allbinary.input.motion.button.TouchButtonsMappingPaintable'
setmetatable(TouchButtonsMappingPaintable, {__index: Paintable})
TouchButtonsMappingPaintable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.foregroundColor == nil
    self.foregroundColor = 0
  self.paintableTable_pTouchButtonsMappingPaintable = java_new_array(nil, 0, 0)
  self.touchButtonLocationHelper_pTouchButtonsMappingPaintable = TouchButtonLocationHelper.new()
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
    self.paintableTable_pTouchButtonsMappingPaintable = self\createPaintableTable()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'updateRectangle', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(TouchButtonsMappingPaintable, 'init', 0, nil, '')
TouchButtonsMappingPaintable.createPaintableTable = =>
  totalColumns = self.touchButtonLocationHelper_pTouchButtonsMappingPaintable\getTotalColumns()
  totalRows = self.touchButtonLocationHelper_pTouchButtonsMappingPaintable\getTotalRows()
  paintableTable = java_new_array(nil, totalColumns, totalRows)
  cellPositionFactory = CellPositionFactory.getInstance()
  commonButtons = CommonButtons.getInstance()
  for index = (((totalColumns - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
    for rowIndex = (((totalRows - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
      self.paintableTable_pTouchButtonsMappingPaintable[index + 1][rowIndex + 1] = TouchButton.createButton(BasicTouchInputFactory.getInstance().NONE, TouchButtonBlankResource.getInstance(), commonButtons.NORMAL_BUTTON, cellPositionFactory\getInstanceColRow(index, rowIndex), self.touchButtonLocationHelper_pTouchButtonsMappingPaintable\getColumnsRemainderHalf(), self.touchButtonLocationHelper_pTouchButtonsMappingPaintable\getRowsRemainderHalf())
  return paintableTable
java_overload(TouchButtonsMappingPaintable, 'createPaintableTable', 0, nil, '')
TouchButtonsMappingPaintable.paint = (graphics) =>
  totalColumns = self.touchButtonLocationHelper_pTouchButtonsMappingPaintable\getTotalColumns()
  totalRows = self.touchButtonLocationHelper_pTouchButtonsMappingPaintable\getTotalRows()
  for index = (((totalColumns - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
    for rowIndex = (((totalRows - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
      self.paintableTable_pTouchButtonsMappingPaintable[index + 1][rowIndex + 1]\paint(graphics)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TouchButtonsMappingPaintable, 'paint', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
return TouchButtonsMappingPaintable

