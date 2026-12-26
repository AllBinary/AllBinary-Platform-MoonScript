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
      self.pageContext\forward(require('allbinary_java').to_string(stringBuffer))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(commonStrings.EXCEPTION, self, 'forward()', e)
  if not try_ok
    error(try_error, 0)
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
  return require('allbinary_java').to_string(stringBuffer)
MultipartRequestParamForwardHelper.shouldForward = =>
  hashMap = self.requestMapInterface\getRequestHashMap()
  requestCommand = hashMap\get(GLOBALS2.ADMINCOMMAND)
  if StringValidationUtil.getInstance()\isEmpty(self.command) or ((not (StringValidationUtil.getInstance()\isEmpty(requestCommand))) and rawequal(((self.command < requestCommand and (-1)) or (self.command > requestCommand and 1) or 0), 0))
    return true
  return false
return MultipartRequestParamForwardHelper

