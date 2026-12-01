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
-- package org.allbinary.logic.visual.dhtml.html.head.meta
HtmlMetaAttributeDataFactory = {}
package.loaded['org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory'] = HtmlMetaAttributeDataFactory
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
HtmlMetaAttributeData = java_lazy('org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData')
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
HtmlMetaAttributeDataFactory.__index = HtmlMetaAttributeDataFactory
HtmlMetaAttributeDataFactory.className = 'HtmlMetaAttributeDataFactory'
HtmlMetaAttributeDataFactory.javaClassName = 'org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory'
HtmlMetaAttributeDataFactory._init_fields = =>
  self.NAME = HtmlMetaAttributeData.new(0, 'HTMLMETA_ATTRIBUTE_NAME')
  self.HTTP_EQUIV = HtmlMetaAttributeData.new(1, 'HTMLMETA_ATTRIBUTE_HTTPEQUIV')
  self.CONTENT = HtmlMetaAttributeData.new(2, 'HTMLMETA_ATTRIBUTE_CONTENT')
  return
HtmlMetaAttributeDataFactory.getInstance = ->
  return HtmlMetaAttributeDataFactory.instance_f
HtmlMetaAttributeDataFactory._jinit = (self) ->
  HtmlMetaAttributeDataFactory._init_fields(self)
  return self
HtmlMetaAttributeDataFactory.new = (...) ->
  self = setmetatable({}, HtmlMetaAttributeDataFactory)
  HtmlMetaAttributeDataFactory._jinit(self, ...)
  return self
HtmlMetaAttributeDataFactory.instance_f = HtmlMetaAttributeDataFactory.new()
return HtmlMetaAttributeDataFactory

