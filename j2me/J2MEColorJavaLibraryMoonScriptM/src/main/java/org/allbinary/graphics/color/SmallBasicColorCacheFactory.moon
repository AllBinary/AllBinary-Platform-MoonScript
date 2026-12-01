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
-- package org.allbinary.graphics.color
SmallBasicColorCacheFactory = {}
package.loaded['org.allbinary.graphics.color.SmallBasicColorCacheFactory'] = SmallBasicColorCacheFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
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
SmallBasicColorCacheFactory.__index = SmallBasicColorCacheFactory
SmallBasicColorCacheFactory.className = 'SmallBasicColorCacheFactory'
SmallBasicColorCacheFactory.javaClassName = 'org.allbinary.graphics.color.SmallBasicColorCacheFactory'
SmallBasicColorCacheFactory._init_fields = =>
  self.SIZE = 255
  self.INDEX_TO_COLOR = java_typed_array('I', java_new_array(0, self.SIZE))
  self.BASIC_COLOR_ARRAY = java_new_array(nil, self.SIZE)
  self.colorIndex = 0
  return
SmallBasicColorCacheFactory.getInstance = ->
  return SmallBasicColorCacheFactory.instance_f
SmallBasicColorCacheFactory._jinit = (self) ->
  SmallBasicColorCacheFactory._init_fields(self)
  return self
SmallBasicColorCacheFactory.new = (...) ->
  self = setmetatable({}, SmallBasicColorCacheFactory)
  SmallBasicColorCacheFactory._jinit(self, ...)
  return self
SmallBasicColorCacheFactory.add = (basicDefaultColor) =>
  self.BASIC_COLOR_ARRAY[self.colorIndex + 1] = basicDefaultColor
  self.INDEX_TO_COLOR[self.colorIndex + 1] = require('allbinary_java').number_value(basicDefaultColor, 'intValue')
  self.colorIndex = self.colorIndex + 1
  return
SmallBasicColorCacheFactory.getAndOrCreate = (colorAsInt) =>
  basicColor = nil
  for index = 0, self.SIZE - 1
    if rawequal(self.INDEX_TO_COLOR[index + 1], colorAsInt)
      return self.BASIC_COLOR_ARRAY[index + 1]
  ALPHA_MASK = (0xFF000000 - 0x100000000)
  basicColor = BasicColorFactory.getInstance()\createInstanceAN(colorAsInt & ALPHA_MASK, colorAsInt & 0x00FFFFFF, StringUtil.getInstance().EMPTY_STRING)
  self\add(basicColor)
  return basicColor
SmallBasicColorCacheFactory.instance_f = SmallBasicColorCacheFactory.new()
return SmallBasicColorCacheFactory

