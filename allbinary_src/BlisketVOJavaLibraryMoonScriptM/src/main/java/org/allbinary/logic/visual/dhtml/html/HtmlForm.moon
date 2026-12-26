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
-- package org.allbinary.logic.visual.dhtml.html
HtmlForm = {}
package.loaded['org.allbinary.logic.visual.dhtml.html.HtmlForm'] = HtmlForm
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
HtmlInput = java_lazy('org.allbinary.logic.visual.dhtml.html.input.HtmlInput')
HtmlTable = java_lazy('org.allbinary.logic.visual.dhtml.html.table.HtmlTable')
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
HtmlForm.__index = HtmlForm
HtmlForm.className = 'HtmlForm'
HtmlForm.javaClassName = 'org.allbinary.logic.visual.dhtml.html.HtmlForm'
HtmlForm._init_fields = =>
  self.FORMBEGIN_pHtmlForm = '<form '
  self.END_pHtmlForm = '>'
  self.FORMEND_pHtmlForm = '</form>'
  self.ACTION_pHtmlForm = 'ACTION=\"'
  self.GET_pHtmlForm = 'GET\"'
  self.POST_pHtmlForm = 'POST\"'
  self.METHODS_pHtmlForm = {self.GET_pHtmlForm, self.POST_pHtmlForm}
  self.METHOD_pHtmlForm = 'METHOD=\"'
  if self.method_f_pHtmlForm == nil
    self.method_f_pHtmlForm = nil
  if self.action_pHtmlForm == nil
    self.action_pHtmlForm = nil
  if self.inputs == nil
    self.inputs = nil
  return
HtmlForm._jinit = (self, action) ->
  HtmlForm._init_fields(self)
  self.action_pHtmlForm = action
  self.inputs = BasicArrayListD.new()
  return self
HtmlForm.new = (...) ->
  self = setmetatable({}, HtmlForm)
  HtmlForm._jinit(self, ...)
  return self
HtmlForm.setPost = =>
  self.method_f_pHtmlForm = self.POST_pHtmlForm
  return
HtmlForm.setGet = =>
  self.method_f_pHtmlForm = self.GET_pHtmlForm
  return
HtmlForm.addInput = (htmlInput) =>
  self.inputs\add(htmlInput)
  return
HtmlForm.addTable = (htmlTable) =>
  self.inputs\add(htmlTable)
  return
HtmlForm.toString = =>
  stringUtil = StringUtil.getInstance()
  result = stringUtil.EMPTY_STRING
  inputArray = self.inputs\toArray()
  inputSize = (inputArray.n or (#inputArray))
  result = self.FORMBEGIN_pHtmlForm
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.METHOD_pHtmlForm))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.method_f_pHtmlForm))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string(('\" '))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.ACTION_pHtmlForm))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.action_pHtmlForm))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string(('\" '))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.END_pHtmlForm))
  for i = 0, inputSize - 1
    result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((require('allbinary_java').to_string(inputArray[i + 1])))
    result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((' '))
  result = require('allbinary_java').to_string(result) .. require('allbinary_java').to_string((self.FORMEND_pHtmlForm))
  return result
HtmlForm.__tostring = (self) ->
  return self\toString()
return HtmlForm

