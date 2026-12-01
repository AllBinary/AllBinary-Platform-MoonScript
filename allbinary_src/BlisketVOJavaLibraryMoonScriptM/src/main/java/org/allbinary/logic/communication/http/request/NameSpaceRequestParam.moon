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
NameSpaceRequestParam.__index = NameSpaceRequestParam
NameSpaceRequestParam.className = 'NameSpaceRequestParam'
NameSpaceRequestParam.javaClassName = 'org.allbinary.logic.communication.http.request.NameSpaceRequestParam'
NameSpaceRequestParam._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.nameSpaceVector == nil
    self.nameSpaceVector = nil
  if self.nameSpacePropertiesHashMap == nil
    self.nameSpacePropertiesHashMap = nil
  if self.value == nil
    self.value = nil
  return
NameSpaceRequestParam._jinit = (self, nameSpace, value) ->
  NameSpaceRequestParam._init_fields(self)
  self.nameSpaceVector = BasicArrayListD.new()
  self.nameSpacePropertiesHashMap = StdUtil.getInstance()\createHashMap()
  self.value = value
  beginIndex = ((string.find(nameSpace, NameSpaceRequestParamData.NAME, 1, true) or 0) - 1)
  if beginIndex < 0
    error(require('java.lang.Exception').new('Not a NameSpaceRequest'), 0)
  packages = string.sub(nameSpace, (beginIndex + NameSpaceRequestParamData.NAME\length() + NameSpaceRequestParamData.SEP\length()) + 1)
  sepTokenizer = Tokenizer.new(NameSpaceRequestParamData.SEP)
  nameSpaceWithPropertiesVector = sepTokenizer\getTokensFromString(packages, BasicArrayListD.new())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF(require('allbinary_java').to_string('\nSep Tokens: ') .. require('allbinary_java').to_string(tostring(nameSpaceWithPropertiesVector)), self, 'NameSpaceRequestParam()')
  nameSpaceAndPropertiesTokenizer = Tokenizer.new(NameSpaceRequestParamData.PROPERTIES)
  packageIndex = 0
  list = BasicArrayListD.new()
  index = 0
  size = nameSpaceWithPropertiesVector\size()
  while index < size
    jm_fn_4 = ->
      value_jm5 = index
      index = value_jm5 + 1
      return value_jm5
    nameSpaceWithProperties = nameSpaceWithPropertiesVector\get((jm_fn_4)())
    list\clear()
    nameSpaceAndPropertiesVector = nameSpaceAndPropertiesTokenizer\getTokensFromString(nameSpaceWithProperties, list)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF(require('allbinary_java').to_string('\nPackageName and PackageName Properties Tokens: ') .. require('allbinary_java').to_string(tostring(nameSpaceAndPropertiesVector)), self, 'NameSpaceRequestParam()')
    if nameSpaceAndPropertiesVector\size() > 0
      packageName = nameSpaceAndPropertiesVector\get(0)
      if rawequal(packageName, nil)
        error(require('java.lang.Exception').new('Package Name Is Null'), 0)
      self.nameSpaceVector\add(packageName)
      if nameSpaceAndPropertiesVector\size() > 1
        properties = nameSpaceAndPropertiesVector\get(1)
        packagePropertiesHashMap = self\generatePackagePropertiesHashMap(properties)
        self.nameSpacePropertiesHashMap\put(tostring(packageIndex), packagePropertiesHashMap)
      packageIndex = packageIndex + 1
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF(require('allbinary_java').to_string('NameSpace: ') .. require('allbinary_java').to_string(tostring(self.nameSpaceVector)), self, 'NameSpaceRequestParam()')
  return self
NameSpaceRequestParam.new = (...) ->
  self = setmetatable({}, NameSpaceRequestParam)
  NameSpaceRequestParam._jinit(self, ...)
  return self
NameSpaceRequestParam.getPackages = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF(require('allbinary_java').to_string('NameSpace: ') .. require('allbinary_java').to_string(tostring(self.nameSpaceVector)), self, 'getPackages()')
  return self.nameSpaceVector
NameSpaceRequestParam.getPackageProperties = (packageIndex) =>
  packagePropertiesHashMap = self.nameSpacePropertiesHashMap\get(tostring(packageIndex))
  if rawequal(packagePropertiesHashMap, nil)
    packagePropertiesHashMap = StdUtil.getInstance()\createHashMap()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF(require('allbinary_java').to_string('Package Properties: ') .. require('allbinary_java').to_string(tostring(packagePropertiesHashMap)), self, 'getPackagesProperties()')
  return packagePropertiesHashMap
NameSpaceRequestParam.getValue = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF(require('allbinary_java').to_string('\nValue: ') .. require('allbinary_java').to_string(self.value), self, 'getValue()')
  return self.value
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
      jm_fn_6 = ->
        value = index2
        index2 = value + 1
        return value
      propertyName = propertyNameValueVector\get((jm_fn_6)())
      if propertyNameValueVector\size() > 1
        jm_fn_7 = ->
          value = index2
          index2 = value + 1
          return value
        propertyValue = propertyNameValueVector\get((jm_fn_7)())
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
          self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('\nProperty Name: ') .. require('allbinary_java').to_string(propertyName)) .. require('allbinary_java').to_string('\nProperty Value: ')) .. require('allbinary_java').to_string(propertyValue), self, 'generatePackagePropertiesHashMap()')
        packagePropertiesHashMap\put(propertyName, propertyValue)
      else
        packagePropertiesHashMap\put(propertyName, StringUtil.getInstance().EMPTY_STRING)
  return packagePropertiesHashMap
return NameSpaceRequestParam

