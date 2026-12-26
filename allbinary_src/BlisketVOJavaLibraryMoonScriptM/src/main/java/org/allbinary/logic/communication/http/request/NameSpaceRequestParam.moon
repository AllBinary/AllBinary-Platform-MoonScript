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
-- package org.allbinary.logic.communication.http.request
NameSpaceRequestParam = {}
package.loaded['org.allbinary.logic.communication.http.request.NameSpaceRequestParam'] = NameSpaceRequestParam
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
HtmlNameMathData = java_lazy('org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
NameSpaceRequestParamData = java_lazy('org.allbinary.logic.communication.http.request.NameSpaceRequestParamData')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
NameSpaceRequestParam.__index = NameSpaceRequestParam
NameSpaceRequestParam.className = 'NameSpaceRequestParam'
NameSpaceRequestParam.javaClassName = 'org.allbinary.logic.communication.http.request.NameSpaceRequestParam'
NameSpaceRequestParam._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.nameSpaceVector_pNameSpaceRequestParam == nil
    self.nameSpaceVector_pNameSpaceRequestParam = nil
  if self.nameSpacePropertiesHashMap_pNameSpaceRequestParam == nil
    self.nameSpacePropertiesHashMap_pNameSpaceRequestParam = nil
  if self.value_pNameSpaceRequestParam == nil
    self.value_pNameSpaceRequestParam = nil
  return
NameSpaceRequestParam._jinit = (self, nameSpace, value) ->
  NameSpaceRequestParam._init_fields(self)
  self.nameSpaceVector_pNameSpaceRequestParam = BasicArrayListD.new()
  self.nameSpacePropertiesHashMap_pNameSpaceRequestParam = StdUtil.getInstance()\createHashMap()
  self.value_pNameSpaceRequestParam = value
  beginIndex = ((string.find(nameSpace, NameSpaceRequestParamData.NAME, 1, true) or 0) - 1)
  if beginIndex < 0
    error(require('java.lang.Exception').new('Not a NameSpaceRequest'), 0)
  packages = string.sub(nameSpace, ((((beginIndex + (#NameSpaceRequestParamData.NAME) + (#NameSpaceRequestParamData.SEP)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
  sepTokenizer = Tokenizer.new(NameSpaceRequestParamData.SEP)
  nameSpaceWithPropertiesVector = sepTokenizer\getTokensFromString(packages, BasicArrayListD.new())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('\nSep Tokens: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(nameSpaceWithPropertiesVector)), self, 'NameSpaceRequestParam()')
  nameSpaceAndPropertiesTokenizer = Tokenizer.new(NameSpaceRequestParamData.PROPERTIES)
  packageIndex = 0
  list = BasicArrayListD.new()
  index = 0
  size = nameSpaceWithPropertiesVector\size()
  while index < size
    jm_fn_4 = ->
      java_v = index
      index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    nameSpaceWithProperties = nameSpaceWithPropertiesVector\get((jm_fn_4)())
    list\clear()
    nameSpaceAndPropertiesVector = nameSpaceAndPropertiesTokenizer\getTokensFromString(nameSpaceWithProperties, list)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF('\nPackageName and PackageName Properties Tokens: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(nameSpaceAndPropertiesVector)), self, 'NameSpaceRequestParam()')
    if nameSpaceAndPropertiesVector\size() > 0
      packageName = nameSpaceAndPropertiesVector\get(0)
      if rawequal(packageName, nil)
        error(require('java.lang.Exception').new('Package Name Is Null'), 0)
      self.nameSpaceVector_pNameSpaceRequestParam\add(packageName)
      if nameSpaceAndPropertiesVector\size() > 1
        properties = nameSpaceAndPropertiesVector\get(1)
        packagePropertiesHashMap = self\generatePackagePropertiesHashMap(properties)
        self.nameSpacePropertiesHashMap_pNameSpaceRequestParam\put(require('java.lang.Integer').toString(packageIndex), packagePropertiesHashMap)
      packageIndex = (((packageIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('NameSpace: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self.nameSpaceVector_pNameSpaceRequestParam)), self, 'NameSpaceRequestParam()')
  return self
NameSpaceRequestParam.new = (...) ->
  self = setmetatable({}, NameSpaceRequestParam)
  NameSpaceRequestParam._jinit(self, ...)
  return self
NameSpaceRequestParam.getPackages = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('NameSpace: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self.nameSpaceVector_pNameSpaceRequestParam)), self, 'getPackages()')
  return self.nameSpaceVector_pNameSpaceRequestParam
NameSpaceRequestParam.getPackageProperties = (packageIndex) =>
  packagePropertiesHashMap = self.nameSpacePropertiesHashMap_pNameSpaceRequestParam\get(require('java.lang.Integer').toString(packageIndex))
  if rawequal(packagePropertiesHashMap, nil)
    packagePropertiesHashMap = StdUtil.getInstance()\createHashMap()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('Package Properties: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(packagePropertiesHashMap)), self, 'getPackagesProperties()')
  return packagePropertiesHashMap
NameSpaceRequestParam.getValue = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('\nValue: ' .. require('allbinary_java').to_string(self.value_pNameSpaceRequestParam), self, 'getValue()')
  return self.value_pNameSpaceRequestParam
NameSpaceRequestParam.generatePackagePropertiesHashMap = (properties) =>
  propertiesTokenizer = Tokenizer.new(NameSpaceRequestParamData.PROPERTIESSEPARATOR)
  packagePropertiesHashMap = StdUtil.getInstance()\createHashMap()
  propertyVector = propertiesTokenizer\getTokensFromString(properties, BasicArrayListD.new())
  list = BasicArrayListD.new()
  propertyTokenizer = Tokenizer.new(HtmlNameMathData.getInstance().EQUALS)
  index = 0
  size = propertyVector\size()
  while index < size
    property = propertyVector\get(index)
    list\clear()
    propertyNameValueVector = propertyTokenizer\getTokensFromString(property, list)
    index2 = 0
    while index2 < propertyNameValueVector\size()
      jm_fn_5 = ->
        java_v = index2
        index2 = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      propertyName = propertyNameValueVector\get((jm_fn_5)())
      if propertyNameValueVector\size() > 1
        jm_fn_6 = ->
          java_v = index2
          index2 = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          return java_v
        propertyValue = propertyNameValueVector\get((jm_fn_6)())
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
          self.logUtil\putF('\nProperty Name: ' .. require('allbinary_java').to_string(propertyName) .. '\nProperty Value: ' .. require('allbinary_java').to_string(propertyValue), self, 'generatePackagePropertiesHashMap()')
        packagePropertiesHashMap\put(propertyName, propertyValue)
      else
        packagePropertiesHashMap\put(propertyName, StringUtil.getInstance().EMPTY_STRING)
  return packagePropertiesHashMap
return NameSpaceRequestParam

