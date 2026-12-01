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
-- package org.allbinary.graphics.form
FormTypeFactory = {}
package.loaded['org.allbinary.graphics.form.FormTypeFactory'] = FormTypeFactory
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
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
FormType = java_lazy('org.allbinary.graphics.form.FormType')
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
FormTypeFactory.__index = FormTypeFactory
FormTypeFactory.className = 'FormTypeFactory'
FormTypeFactory.javaClassName = 'org.allbinary.graphics.form.FormTypeFactory'
FormTypeFactory._init_fields = =>
  self.UNK = 'Unknown FormType'
  self.NULL_FORM_TYPE = FormType.new(StringUtil.getInstance().NULL_STRING)
  self.TEMP_HORIZONTAL_FORM = FormType.new('TempHorizontal')
  self.HORIZONTAL_FORM = FormType.new('Horizontal')
  self.VERTICAL_CENTER_FORM = FormType.new('Vertical')
  return
FormTypeFactory._jinit = (self) ->
  FormTypeFactory._init_fields(self)
  return self
FormTypeFactory.new = ->
  return FormTypeFactory._jinit(setmetatable({}, FormTypeFactory))
FormTypeFactory.getInstance = ->
  return FormTypeFactory.instance_f
FormTypeFactory.getFormType = =>
  displayInfo = DisplayInfoSingleton.getInstance()
  formType = nil
  if displayInfo\isPortrait()
    formType = self.VERTICAL_CENTER_FORM
  else
    formType = self.HORIZONTAL_FORM
  return formType
FormTypeFactory.instance_f = FormTypeFactory.new()
return FormTypeFactory

