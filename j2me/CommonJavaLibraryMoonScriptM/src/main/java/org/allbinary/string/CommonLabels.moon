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
-- package org.allbinary.string
CommonLabels = {}
package.loaded['org.allbinary.string.CommonLabels'] = CommonLabels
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
JsType = java_lazy('jsinterop.annotations.JsType')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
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
CommonLabels.__index = CommonLabels
CommonLabels.className = 'CommonLabels'
CommonLabels.javaClassName = 'org.allbinary.string.CommonLabels'
CommonLabels._init_fields = =>
  self.WIDTH_LABEL = ' Width: '
  self.HEIGHT_LABEL = ' Height: '
  self.END_LABEL = 'End: '
  self.TOTAL_LABEL = 'Total: '
  self.INDEX_LABEL = 'index: '
  self.START_LABEL = 'Start: '
  self.COMMAND_LABEL = 'Command: '
  self.NAME_LABEL = 'Name: '
  self.START = self.START_LABEL
  self.ELAPSED = ' Elapsed: '
  self.CURRENT = ' Current: '
  self.NEXT = 'Next'
  self.ITEM_LABEL = 'Item: '
  self.RESULT_ = 'Result: '
  self.COLON_SEP = ': '
  return
CommonLabels._jinit = (self) ->
  CommonLabels._init_fields(self)
  return self
CommonLabels.new = ->
  return CommonLabels._jinit(setmetatable({}, CommonLabels))
CommonLabels.getInstance = ->
  return CommonLabels.instance_f
CommonLabels.instance_f = CommonLabels.new()
return CommonLabels

