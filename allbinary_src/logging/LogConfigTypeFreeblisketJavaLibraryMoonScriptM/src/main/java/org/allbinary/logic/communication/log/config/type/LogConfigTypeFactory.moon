-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.logic.communication.log.config.type
LogConfigTypeFactory = {}
package.loaded['org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory'] = LogConfigTypeFactory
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigType = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigType')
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
LogConfigTypeFactory.__index = LogConfigTypeFactory
LogConfigTypeFactory.className = 'LogConfigTypeFactory'
LogConfigTypeFactory.javaClassName = 'org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory'
LogConfigTypeFactory._init_fields = =>
  self.NO_DESCRIPTION_pLogConfigTypeFactory = 'No Description'
  self.AUTHENTICATION = LogConfigType.new('Authentication', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.AUTHENTICATIONERROR = LogConfigType.new('Authentication Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.CATEGORY = LogConfigType.new('Category', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.CATEGORYERROR = LogConfigType.new('Category Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.CRYPT = LogConfigType.new('Crypt', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.CRYPTERROR = LogConfigType.new('Crypt Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.EMAILLOGGING = LogConfigType.new('Email', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.EMAILLOGGINGERROR = LogConfigType.new('Email Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.ENTITYFACTORYERROR = LogConfigType.new('Entity Factory Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.NETBEANS_MODULE = LogConfigType.new('NetBeans Module', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.NETBEANS_MODULE_ERROR = LogConfigType.new('NetBeans Module Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.FACTORYERROR = LogConfigType.new('General Factory Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.FILE = LogConfigType.new('File', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.FILEERROR = LogConfigType.new('File Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.HTTP = LogConfigType.new('HTTP', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.HTTPERROR = LogConfigType.new('HTTP Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.HTTPREQUEST = LogConfigType.new('Http Request', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.HTTPREQUESTERROR = LogConfigType.new('Http Request Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.IDLOGGING = LogConfigType.new('ID Logging', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.JSPEXTRAOUTPUT = LogConfigType.new('JSP Extra Output', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.JSPTAGEXTRAOUTPUT = LogConfigType.new('JSP Tag Extra Output', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.JSPTAG = LogConfigType.new('JSP Tag', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.JSPTAGERROR = LogConfigType.new('JSP Tag Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.LICENSING = LogConfigType.new('Licensing', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.LICENSINGERROR = LogConfigType.new('Licensing Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.LOADER = LogConfigType.new('Loader', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.LOADERERROR = LogConfigType.new('Loader Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.OS = LogConfigType.new('OS', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.OSERROR = LogConfigType.new('OS Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.PAYMENT = LogConfigType.new('Payment', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.PAYMENTERROR = LogConfigType.new('Payment Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.PRELOADER = LogConfigType.new('PreLoader', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.PRELOADERERROR = LogConfigType.new('PreLoader Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.PRODUCTSEARCHLOGGING = LogConfigType.new('Product Search Logging', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.PRODUCTSEARCHLOGGINGERROR = LogConfigType.new('Product Search Logging Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SERVLET = LogConfigType.new('Servlet', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SERVLETERROR = LogConfigType.new('Servlet Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SHIPPINGERROR = LogConfigType.new('Shipping Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SQLLOGGINGERROR = LogConfigType.new('SQL Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SQLLOGGING = LogConfigType.new('SQL Logging', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SQLTAGS = LogConfigType.new('SQL Tag Logging', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SQLTAGSERROR = LogConfigType.new('SQL Tag Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.STYLE = LogConfigType.new('Style', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.STYLEERROR = LogConfigType.new('Style Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.TAGHELPER = LogConfigType.new('Tag Helper', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.TAGHELPERERROR = LogConfigType.new('Tag Helper Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.TAGHELPERFACTORY = LogConfigType.new('Tag Helper Factory', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.TAGHELPERFACTORYERROR = LogConfigType.new('Tag Helper Factory Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.TAX = LogConfigType.new('Tax', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.TAXERROR = LogConfigType.new('Tax Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.VALIDATION = LogConfigType.new('Validation', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.VALIDATIONERROR = LogConfigType.new('Validation Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.VIEW = LogConfigType.new('View', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.VIEWERROR = LogConfigType.new('View Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.VIEWFACTORYERROR = LogConfigType.new('View Factory Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.WORKFLOW = LogConfigType.new('Workflow', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.WORKFLOWERROR = LogConfigType.new('Workflow Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.XMLLOGGING = LogConfigType.new('XML Logging', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.XMLLOGGINGERROR = LogConfigType.new('XML Logging Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.XSLLOGGING = LogConfigType.new('XSL Logging', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.XSLLOGGINGERROR = LogConfigType.new('XSL Logging Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.REPLACE = LogConfigType.new('Replace', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.REPLACE_INFO = LogConfigType.new('Replace Info', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.REPLACEERROR = LogConfigType.new('Replace Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SQLLOGGINGPOOL = LogConfigType.new('SQL Pool', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.SQLLOGGINGPOOLERROR = LogConfigType.new('SQL Pool Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.STATICPAGEGENERATIONLOGGING = LogConfigType.new('Static Page Generation Logging', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  self.STATICPAGEGENERATIONLOGGINGERROR = LogConfigType.new('Static Page Generation Logging Error', self.NO_DESCRIPTION_pLogConfigTypeFactory)
  return
LogConfigTypeFactory.getInstance = ->
  return LogConfigTypeFactory.instance_f
LogConfigTypeFactory._jinit = (self) ->
  LogConfigTypeFactory._init_fields(self)
  PreLogUtil.put('FreeBlisket', self, CommonStrings.getInstance().CONSTRUCTOR)
  return self
LogConfigTypeFactory.new = (...) ->
  self = setmetatable({}, LogConfigTypeFactory)
  LogConfigTypeFactory._jinit(self, ...)
  return self
LogConfigTypeFactory.instance_f = LogConfigTypeFactory.new()
return LogConfigTypeFactory

