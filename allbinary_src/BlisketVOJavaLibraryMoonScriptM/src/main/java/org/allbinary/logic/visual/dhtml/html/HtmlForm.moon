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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
HtmlInput = java_lazy('org.allbinary.logic.visual.dhtml.html.input.HtmlInput')
HtmlTable = java_lazy('org.allbinary.logic.visual.dhtml.html.table.HtmlTable')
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
HtmlForm.__index = HtmlForm
HtmlForm.className = 'HtmlForm'
HtmlForm.javaClassName = 'org.allbinary.logic.visual.dhtml.html.HtmlForm'
HtmlForm._init_fields = =>
  self.FORMBEGIN = '<form '
  self.END = '>'
  self.FORMEND = '</form>'
  self.ACTION = 'ACTION=\"'
  self.GET = 'GET\"'
  self.POST = 'POST\"'
  self.METHODS = {self.GET, self.POST}
  self.METHOD = 'METHOD=\"'
  if self.method_f == nil
    self.method_f = nil
  if self.action == nil
    self.action = nil
  if self.inputs == nil
    self.inputs = nil
  return
HtmlForm._jinit = (self, action) ->
  HtmlForm._init_fields(self)
  self.action = action
  self.inputs = BasicArrayListD.new()
  return self
HtmlForm.new = (...) ->
  self = setmetatable({}, HtmlForm)
  HtmlForm._jinit(self, ...)
  return self
HtmlForm.setPost = =>
  self.method_f = self.POST
  return
HtmlForm.setGet = =>
  self.method_f = self.GET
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
  result = self.FORMBEGIN
  result = result .. tostring(self.METHOD)
  result = result .. tostring(self.method_f)
  result = result .. tostring('\" ')
  result = result .. tostring(self.ACTION)
  result = result .. tostring(self.action)
  result = result .. tostring('\" ')
  result = result .. tostring(self.END)
  for i = 0, inputSize - 1
    result = result .. tostring(tostring(inputArray[i + 1]))
    result = result .. tostring(' ')
  result = result .. tostring(self.FORMEND)
  return result
HtmlForm.__tostring = (self) ->
  return self\toString()
return HtmlForm

