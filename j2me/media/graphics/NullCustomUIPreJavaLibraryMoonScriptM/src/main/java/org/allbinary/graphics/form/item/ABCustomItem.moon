-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form.item
ABCustomItem = {}
package.loaded['org.allbinary.graphics.form.item.ABCustomItem'] = ABCustomItem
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
Screen = java_lazy('javax.microedition.lcdui.Screen')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
ABCustomItem.__index = ABCustomItem
ABCustomItem.className = 'ABCustomItem'
ABCustomItem.javaClassName = 'org.allbinary.graphics.form.item.ABCustomItem'
ABCustomItem.getNullInstance = ->
  if rawequal(ABCustomItem.NULL_CUSTOM_ITEM, NullUtil.getInstance().NULL_OBJECT)
    ABCustomItem.NULL_CUSTOM_ITEM = ABCustomItem.new(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
  return ABCustomItem.NULL_CUSTOM_ITEM
ABCustomItem._jinit = (self, label, backgroundBasicColor, foregroundBasicColor) ->
  return self
ABCustomItem.new = (...) ->
  self = setmetatable({}, ABCustomItem)
  ABCustomItem._jinit(self, ...)
  return self
ABCustomItem.setOwner = (owner) =>
  return
ABCustomItem.paintXY = (graphics, x, y) =>
  return
ABCustomItem.paintUnselected = (graphics, x, y) =>
  return
ABCustomItem.isFocusable = =>
  return false
ABCustomItem.getLabel = =>
  return StringUtil.getInstance().EMPTY_STRING
ABCustomItem.setLabel = (label) =>
  return
ABCustomItem.getHeight = =>
  return 0
ABCustomItem.setHeight = (height) =>
  return
ABCustomItem.getValue = =>
  return 0.0
ABCustomItem.setValue = (value) =>
  value = value + 0.0
  return
ABCustomItem.getMinimumWidth = =>
  return 0
ABCustomItem.getMinimumHeight = =>
  return 0
ABCustomItem.preMeasurement = (graphics) =>
  return
ABCustomItem.NULL_CUSTOM_ITEM = NullUtil.getInstance().NULL_OBJECT
return ABCustomItem

