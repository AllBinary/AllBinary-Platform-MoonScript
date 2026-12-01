-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form.item
ABCustomItem = {}
package.loaded['org.allbinary.graphics.form.item.ABCustomItem'] = ABCustomItem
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
Screen = java_lazy('javax.microedition.lcdui.Screen')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
  return
ABCustomItem.getMinimumWidth = =>
  return 0
ABCustomItem.getMinimumHeight = =>
  return 0
ABCustomItem.preMeasurement = (graphics) =>
  return
ABCustomItem.NULL_CUSTOM_ITEM = NullUtil.getInstance().NULL_OBJECT
return ABCustomItem

