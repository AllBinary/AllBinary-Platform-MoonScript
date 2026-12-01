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
-- package org.allbinary.logic.visual.transform.template.util
TransformTemplateCustomizerUtil = {}
package.loaded['org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil'] = TransformTemplateCustomizerUtil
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
HashMap = java_lazy('java.util.HashMap')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
CustomizerTransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData')
BodyData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData')
TitleData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
TransformTemplateCustomizerUtil.__index = TransformTemplateCustomizerUtil
TransformTemplateCustomizerUtil.className = 'TransformTemplateCustomizerUtil'
TransformTemplateCustomizerUtil.javaClassName = 'org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil'
TransformTemplateCustomizerUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.CUSTOMIZER_NAME == nil
    self.CUSTOMIZER_NAME = nil
  if self.BODY_VIEWNAMEKEY == nil
    self.BODY_VIEWNAMEKEY = nil
  if self.TITLE_VIEWNAMEKEY == nil
    self.TITLE_VIEWNAMEKEY = nil
  if self.GLOBALS_NEW == nil
    self.GLOBALS_NEW = nil
  if self.GLOBALS_INSERT == nil
    self.GLOBALS_INSERT = nil
  if self.GLOBALS_DELETE == nil
    self.GLOBALS_DELETE = nil
  if self.GLOBALS_EDIT == nil
    self.GLOBALS_EDIT = nil
  if self.GLOBALS_UPDATE == nil
    self.GLOBALS_UPDATE = nil
  return
TransformTemplateCustomizerUtil.getInstance = ->
  return TransformTemplateCustomizerUtil.instance_f
TransformTemplateCustomizerUtil._jinit = (self) ->
  TransformTemplateCustomizerUtil._init_fields(self)
  commonStrings = CommonStrings.getInstance()
  SPACE = CommonSeps.getInstance().SPACE
  self.CUSTOMIZER_NAME = require('allbinary_java').to_string(SPACE) .. require('allbinary_java').to_string(CustomizerTransformInfoData.NAME)
  self.BODY_VIEWNAMEKEY = require('allbinary_java').to_string(SPACE) .. require('allbinary_java').to_string(BodyData.getInstance().VIEWNAMEKEY)
  self.TITLE_VIEWNAMEKEY = require('allbinary_java').to_string(SPACE) .. require('allbinary_java').to_string(TitleData.getInstance().VIEWNAMEKEY)
  self.GLOBALS_NEW = require('allbinary_java').to_string(GLOBALS2.NEW) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_INSERT = require('allbinary_java').to_string(commonStrings.INSERT) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_DELETE = require('allbinary_java').to_string(commonStrings.DELETE) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_EDIT = require('allbinary_java').to_string(GLOBALS2.EDIT) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_UPDATE = require('allbinary_java').to_string(commonStrings.UPDATE) .. require('allbinary_java').to_string(SPACE)
  return self
TransformTemplateCustomizerUtil.new = (...) ->
  self = setmetatable({}, TransformTemplateCustomizerUtil)
  TransformTemplateCustomizerUtil._jinit(self, ...)
  return self
TransformTemplateCustomizerUtil.getPageNameHack = (viewName, storeName) =>
  SPACE = CommonSeps.getInstance().SPACE
  ONE_EMPTY_STRING_ARRAY = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put({require('allbinary_java').to_string(viewName) .. require('allbinary_java').to_string(SPACE)}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({require('allbinary_java').to_string(storeName) .. require('allbinary_java').to_string(SPACE)}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.CUSTOMIZER_NAME}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.BODY_VIEWNAMEKEY}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.TITLE_VIEWNAMEKEY}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_NEW}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_INSERT}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_DELETE}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_EDIT}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_UPDATE}, ONE_EMPTY_STRING_ARRAY)
  replace = nil
  rootViewName = replace\all(viewName)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('RootViewName for ObjectConfig: ') .. require('allbinary_java').to_string(rootViewName), self, 'getPageNameHack')
  return rootViewName
TransformTemplateCustomizerUtil.instance_f = TransformTemplateCustomizerUtil.new()
return TransformTemplateCustomizerUtil

