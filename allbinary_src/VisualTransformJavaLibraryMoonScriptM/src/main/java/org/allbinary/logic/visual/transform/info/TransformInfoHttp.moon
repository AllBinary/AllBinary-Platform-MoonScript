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
-- package org.allbinary.logic.visual.transform.info
TransformInfoHttp = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoHttp'] = TransformInfoHttp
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
AbContext = java_lazy('org.allbinary.business.context.AbContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
WeblisketSessionInterface = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlData = java_lazy('org.allbinary.logic.communication.sql.AbSqlData')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoObjectConfig = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfo = require('org.allbinary.logic.visual.transform.info.TransformInfo')
TransformInfoHttpInterface = require('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
TransformInfoHttp.__index = TransformInfoHttp
TransformInfoHttp.className = 'TransformInfoHttp'
TransformInfoHttp.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoHttp'
setmetatable(TransformInfoHttp, {__index: TransformInfo})
TransformInfoHttp.java_implements = ' TransformInfoHttpInterface '
TransformInfoHttp.java_interfaces = ->
  return {TransformInfoHttpInterface}
TransformInfoHttp._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.abContext_pTransformInfoHttp == nil
    self.abContext_pTransformInfoHttp = nil
  return
TransformInfoHttp._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 3
    return TransformInfoHttp._new3(self, ...)
  elseif count == 2
    return TransformInfoHttp._new2(self, ...)
  elseif count == 1
    return TransformInfoHttp._new1(self, ...)
  error('No constructor of TransformInfoHttp takes ' .. count .. ' arguments')
  return
TransformInfoHttp.new = (...) ->
  self = setmetatable({}, TransformInfoHttp)
  TransformInfoHttp._jinit(self, ...)
  return self
TransformInfoHttp._new3 = (self, ...) ->
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'PageContext')) and type(java_a3) == 'boolean'
    return TransformInfoHttp._new3_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HashMap')) and (java_a3 == nil or java_is(java_a3, 'PageContext'))
    return TransformInfoHttp._new3_2(self, ...)
  return TransformInfoHttp._new3_3(self, ...)
TransformInfoHttp._new3_1 = (self, propertiesHashMap, pageContext, crud) ->
  java_super_init(TransformInfo, self)
  TransformInfoHttp._init_fields(self)
  self.abContext_pTransformInfoHttp = AbContext.new(propertiesHashMap, pageContext)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Properties HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(propertiesHashMap)), self, 'Constructor(HashMap, PageContext, boolean)')
  self\override(propertiesHashMap)
  return self
TransformInfoHttp._new3_2 = (self, request, propertiesHashMap, pageContext) ->
  java_super_init(TransformInfo, self)
  TransformInfoHttp._init_fields(self)
  self.abContext_pTransformInfoHttp = AbContext.new(propertiesHashMap, pageContext)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Properties HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(propertiesHashMap)), self, 'Constructor(HttpServletRequest, HashMap, PageContext)')
  self\set(RequestParams.new(request)\toHashMap())
  self\override(propertiesHashMap)
  return self
TransformInfoHttp._new3_3 = (self, databaseHashMap, propertiesHashMap, pageContext) ->
  java_super_init(TransformInfo, self)
  TransformInfoHttp._init_fields(self)
  self.abContext_pTransformInfoHttp = AbContext.new(propertiesHashMap, pageContext)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Properties HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(propertiesHashMap)), self, 'Constructor(HashMap, HashMap, PageContext)')
  self\set(databaseHashMap)
  return self
TransformInfoHttp._new2 = (self, propertiesHashMap, pageContext) ->
  java_super_init(TransformInfo, self)
  TransformInfoHttp._init_fields(self)
  self.abContext_pTransformInfoHttp = AbContext.new(propertiesHashMap, pageContext)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Properties HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(propertiesHashMap)), self, 'Constructor(HashMap, PageContext)')
  self\set(propertiesHashMap)
  return self
TransformInfoHttp._new1 = (self, parentViewOfThisTransformInfoInterface) ->
  java_super_init(TransformInfo, self)
  TransformInfoHttp._init_fields(self)
  self.abContext_pTransformInfoHttp = AbContext.new(parentViewOfThisTransformInfoInterface\getPropertiesHashMap(), parentViewOfThisTransformInfoInterface\getPageContext())
  return self
TransformInfoHttp.set = (hashMap) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Properties HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)), self, 'set()')
  transformInfoData = TransformInfoData.getInstance()
  self\setName(hashMap\get(transformInfoData.NAME))
  self\setStoreName(hashMap\get(StoreFrontData.getInstance().NAME))
  self\setObjectFile(hashMap\get(transformInfoData.OBJECTFILENAME))
  self\setObject(hashMap\get(transformInfoData.OBJECT))
  stringValidationUtil = StringValidationUtil.getInstance()
  objectConfigString = hashMap\get(transformInfoData.OBJECTCONFIG)
  if stringValidationUtil\isValidRequired(objectConfigString, 10, AbSqlData.MAXBLOB)
    self\setObjectConfig(objectConfigString)
  else
    self\setObjectConfig(require('allbinary_java').to_string(TransformInfoObjectConfig.new(self)))
  if not (stringValidationUtil\isEmpty(hashMap\get(transformInfoData.OBJECTCONFIGFILENAME)))
    self\setObjectConfigFile(hashMap\get(transformInfoData.OBJECTCONFIGFILENAME))
  self\setTemplateFile(hashMap\get(transformInfoData.TEMPLATEFILENAME))
  self\setTemplate(hashMap\get(transformInfoData.TEMPLATE))
  self\setDataFile(hashMap\get(transformInfoData.DATAFILENAME))
  self\setData(hashMap\get(transformInfoData.DATA))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
    self.logUtil\putF(self\log(), self, 'set()')
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(TransformInfoHttp, 'set', 1, jm_fn_3, 'ClassOrInterfaceType:HashMap')
TransformInfoHttp.getWeblisketSession = =>
  return self.abContext_pTransformInfoHttp\getWeblisketSession()
java_overload(TransformInfoHttp, 'getWeblisketSession', 0, nil, '')
TransformInfoHttp.getPageContext = =>
  return self.abContext_pTransformInfoHttp\getPageContext()
java_overload(TransformInfoHttp, 'getPageContext', 0, nil, '')
TransformInfoHttp.getPropertiesHashMap = =>
  return self.abContext_pTransformInfoHttp\getPropertiesHashMap()
java_overload(TransformInfoHttp, 'getPropertiesHashMap', 0, nil, '')
TransformInfoHttp.getTemplateFilePath = =>
  return AbPath.new(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH, self\getTemplateFile())
java_overload(TransformInfoHttp, 'getTemplateFilePath', 0, nil, '')
TransformInfoHttp.getObjectConfigFilePath = =>
  return AbPath.new(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH, self\getObjectConfigFile())
java_overload(TransformInfoHttp, 'getObjectConfigFilePath', 0, nil, '')
TransformInfoHttp.getDataFilePath = =>
  return AbPath.new(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH, self\getDataFile())
java_overload(TransformInfoHttp, 'getDataFilePath', 0, nil, '')
return TransformInfoHttp

