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
-- package admin.taghelpers
MultipartRequestParamForwardHelper = {}
package.loaded['admin.taghelpers.MultipartRequestParamForwardHelper'] = MultipartRequestParamForwardHelper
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
RequestMapInterface = java_lazy('org.allbinary.logic.communication.http.request.RequestMapInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
HelperTag = java_lazy('tags.HelperTag')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
InventoryItemViewParentTagHelper = java_lazy('admin.taghelpers.InventoryItemViewParentTagHelper')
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
MultipartRequestParamForwardHelper.__index = MultipartRequestParamForwardHelper
MultipartRequestParamForwardHelper.className = 'MultipartRequestParamForwardHelper'
MultipartRequestParamForwardHelper.javaClassName = 'admin.taghelpers.MultipartRequestParamForwardHelper'
MultipartRequestParamForwardHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.pageContext == nil
    self.pageContext = nil
  if self.requestMapInterface == nil
    self.requestMapInterface = nil
  if self.page == nil
    self.page = nil
  if self.command == nil
    self.command = nil
  if self.paramVector == nil
    self.paramVector = nil
  return
MultipartRequestParamForwardHelper._jinit = (self, parentHelperTag, page, command, paramVector, pageContext) ->
  MultipartRequestParamForwardHelper._init_fields(self)
  self.pageContext = pageContext
  self.page = page
  self.command = command
  self.paramVector = paramVector
  self.requestMapInterface = InventoryItemViewParentTagHelper.getInstance()\getRequestMapInterface(parentHelperTag)
  return self
MultipartRequestParamForwardHelper.new = (...) ->
  self = setmetatable({}, MultipartRequestParamForwardHelper)
  MultipartRequestParamForwardHelper._jinit(self, ...)
  return self
MultipartRequestParamForwardHelper.forward = =>
  jm_fn_3 = ->
    if self\shouldForward()
      params = self\getParams()
      stringBuffer = StringMaker.new()
      stringBuffer\append(self.page)
      stringBuffer\append(params)
      self.pageContext\forward(tostring(stringBuffer))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, 'forward()', e)
  return
MultipartRequestParamForwardHelper.getParams = =>
  commonSeps = CommonSeps.getInstance()
  AMP = commonSeps.AMPERSAND
  QUESTION = commonSeps.QUESTION
  EQUALS = commonSeps.EQUALS
  hashMap = self.requestMapInterface\getRequestHashMap()
  stringBuffer = StringMaker.new()
  size = self.paramVector\size()
  for index = 0, size - 1
    key = self.paramVector\get(index)
    value = hashMap\get(key)
    if not rawequal(index, 0)
      stringBuffer\append(AMP)
    else
      stringBuffer\append(QUESTION)
    stringBuffer\append(key)
    stringBuffer\append(EQUALS)
    stringBuffer\append(value)
  return tostring(stringBuffer)
MultipartRequestParamForwardHelper.shouldForward = =>
  hashMap = self.requestMapInterface\getRequestHashMap()
  requestCommand = hashMap\get(GLOBALS2.ADMINCOMMAND)
  if StringValidationUtil.getInstance()\isEmpty(self.command) or ((not (StringValidationUtil.getInstance()\isEmpty(requestCommand))) and rawequal(((self.command < requestCommand and (-1)) or (self.command > requestCommand and 1) or 0), 0))
    return true
  return false
return MultipartRequestParamForwardHelper

