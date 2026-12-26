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
-- package org.allbinary.logic.visual.transform
TransformFactory = {}
package.loaded['org.allbinary.logic.visual.transform.TransformFactory'] = TransformFactory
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
PageContext = java_lazy('javax.servlet.jsp.PageContext')
TransformInfoEntity = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntity')
TransformInfoEntityBuilder = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoHttpFactory = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory')
TransformInfoHttpInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectFactory = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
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
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
TransformFactory.__index = TransformFactory
TransformFactory.className = 'TransformFactory'
TransformFactory.javaClassName = 'org.allbinary.logic.visual.transform.TransformFactory'
TransformFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
TransformFactory.getInstance = ->
  return TransformFactory.instance_f
TransformFactory.getInstance__static = TransformFactory.getInstance
TransformFactory._jinit = (self) ->
  TransformFactory._init_fields(self)
  return self
TransformFactory.new = (...) ->
  self = setmetatable({}, TransformFactory)
  TransformFactory._jinit(self, ...)
  return self
TransformFactory.getInstance_j3_1 = (abeClientInformation, viewName, ownerTransformInfoInterface) =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF('Creating Transform: ' .. require('allbinary_java').to_string(viewName), self, self.commonStrings.GET_INSTANCE)
    ownerTransformInfoHttpInterface = ownerTransformInfoInterface
    transformInfoEntity = TransformInfoEntityBuilder.getInstance()
    transformInfoInterface = transformInfoEntity\get(viewName, ownerTransformInfoHttpInterface\getPropertiesHashMap(), ownerTransformInfoHttpInterface\getPageContext())
    if rawequal(transformInfoInterface, nil)
      error(require('java.lang.Exception').new('No Such View In DB: ' .. require('allbinary_java').to_string(viewName)), 0)
    transformInfoInterface\setChild()
    anyType = TransformInfoObjectFactory.getInstance()\getInstance(abeClientInformation, transformInfoInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF('Created Transform: ' .. require('allbinary_java').to_string(viewName), self, self.commonStrings.GET_INSTANCE)
    do
      return '__jreturn', anyType
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformFactory.getInstance_j3_2 = (abeClientInformation, propertiesHashMap, pageContext) =>
  jm_fn_5 = ->
    transformInfoData = TransformInfoData.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF('Creating Transform: ' .. require('allbinary_java').to_string(propertiesHashMap\get(transformInfoData.NAME)), self, self.commonStrings.GET_INSTANCE)
    transformInfoEntity = TransformInfoEntityBuilder.getInstance()
    transformInfoInterface = transformInfoEntity\get(propertiesHashMap\get(transformInfoData.NAME), propertiesHashMap, pageContext)
    if not rawequal(transformInfoInterface, nil)
      transformInfoInterface\override(propertiesHashMap)
    else
      transformInfoInterface = TransformInfoHttpFactory.getInstance(propertiesHashMap, pageContext)
    anyType = TransformInfoObjectFactory.getInstance()\getInstance(abeClientInformation, transformInfoInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF('Created Transform: ' .. require('allbinary_java').to_string(propertiesHashMap\get(transformInfoData.NAME)), self, self.commonStrings.GET_INSTANCE)
    do
      return '__jreturn', anyType
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Failed To Get Instance: ')
        stringBuffer\append(propertiesHashMap\get(TransformInfoData.getInstance().NAME))
        stringBuffer\append('->TransformFactory')
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings.GET_INSTANCE, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformFactory.getInstance_j2 = (abeClientInformation, transformInfoInterface) =>
  jm_fn_6 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF('Creating Transform: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'getInstance(TransformInfoInterface)')
    anyType = TransformInfoObjectFactory.getInstance()\getInstance(abeClientInformation, transformInfoInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      self.logUtil\putF('Created Transform: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'getInstance(TransformInfoInterface)')
    do
      return '__jreturn', anyType
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getInstance(TransformInfoInterface)', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 3
    return self\getInstance_j3(...)
  if count == 2
    return self\getInstance_j2(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
TransformFactory.getInstance__jdispatcher = TransformFactory.getInstance
TransformFactory.getInstance_j3 = (...) =>
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'TransformInfoInterface'))
    return TransformFactory.getInstance_j3_1(self, ...)
  return TransformFactory.getInstance_j3_2(self, ...)
TransformFactory.getInstance__instance = TransformFactory.getInstance
TransformFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return TransformFactory.getInstance__static()
  return TransformFactory.getInstance__instance(...)
TransformFactory.instance_f = TransformFactory.new()
return TransformFactory

