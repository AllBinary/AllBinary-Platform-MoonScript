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
TransformTemplateCustomizerUtil.__index = TransformTemplateCustomizerUtil
TransformTemplateCustomizerUtil.className = 'TransformTemplateCustomizerUtil'
TransformTemplateCustomizerUtil.javaClassName = 'org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil'
TransformTemplateCustomizerUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil == nil
    self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil = nil
  if self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil == nil
    self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil = nil
  if self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil == nil
    self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil = nil
  if self.GLOBALS_NEW_pTransformTemplateCustomizerUtil == nil
    self.GLOBALS_NEW_pTransformTemplateCustomizerUtil = nil
  if self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil == nil
    self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil = nil
  if self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil == nil
    self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil = nil
  if self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil == nil
    self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil = nil
  if self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil == nil
    self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil = nil
  return
TransformTemplateCustomizerUtil.getInstance = ->
  return TransformTemplateCustomizerUtil.instance_f
TransformTemplateCustomizerUtil._jinit = (self) ->
  TransformTemplateCustomizerUtil._init_fields(self)
  commonStrings = CommonStrings.getInstance()
  SPACE = CommonSeps.getInstance().SPACE
  self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(SPACE) .. require('allbinary_java').to_string(CustomizerTransformInfoData.NAME)
  self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(SPACE) .. require('allbinary_java').to_string(BodyData.getInstance().VIEWNAMEKEY)
  self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(SPACE) .. require('allbinary_java').to_string(TitleData.getInstance().VIEWNAMEKEY)
  self.GLOBALS_NEW_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(GLOBALS2.NEW) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(commonStrings.INSERT) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(commonStrings.DELETE) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(GLOBALS2.EDIT) .. require('allbinary_java').to_string(SPACE)
  self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil = require('allbinary_java').to_string(commonStrings.UPDATE) .. require('allbinary_java').to_string(SPACE)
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
  hashMap\put({self.CUSTOMIZER_NAME_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.BODY_VIEWNAMEKEY_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.TITLE_VIEWNAMEKEY_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_NEW_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_INSERT_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_DELETE_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_EDIT_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  hashMap\put({self.GLOBALS_UPDATE_pTransformTemplateCustomizerUtil}, ONE_EMPTY_STRING_ARRAY)
  replace = nil
  rootViewName = replace\all(viewName)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('RootViewName for ObjectConfig: ' .. require('allbinary_java').to_string(rootViewName), self, 'getPageNameHack')
  return rootViewName
TransformTemplateCustomizerUtil.instance_f = TransformTemplateCustomizerUtil.new()
return TransformTemplateCustomizerUtil

