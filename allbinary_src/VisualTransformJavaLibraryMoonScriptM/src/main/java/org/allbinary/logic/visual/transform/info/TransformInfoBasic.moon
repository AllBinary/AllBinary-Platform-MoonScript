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
TransformInfoBasic = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoBasic'] = TransformInfoBasic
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
AbContext = require('org.allbinary.business.context.AbContext')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
Document = java_lazy('org.w3c.dom.Document')
WeblisketSessionInterface = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface')
TransformInfoHttpInterface = require('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
TransformInfoBasic.__index = TransformInfoBasic
TransformInfoBasic.className = 'TransformInfoBasic'
TransformInfoBasic.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoBasic'
setmetatable(TransformInfoBasic, {__index: AbContext})
TransformInfoBasic.java_implements = ' TransformInfoHttpInterface '
TransformInfoBasic.java_interfaces = ->
  return {TransformInfoHttpInterface}
TransformInfoBasic._init_fields = =>
  if self.storeFrontInterface_pTransformInfoBasic == nil
    self.storeFrontInterface_pTransformInfoBasic = nil
  return
TransformInfoBasic._jinit = (self, storeFrontInterface, propertiesHashMap, pageContext) ->
  java_super_init(AbContext, self, propertiesHashMap, pageContext)
  TransformInfoBasic._init_fields(self)
  self.storeFrontInterface_pTransformInfoBasic = storeFrontInterface
  return self
TransformInfoBasic.new = (...) ->
  self = setmetatable({}, TransformInfoBasic)
  TransformInfoBasic._jinit(self, ...)
  return self
TransformInfoBasic.getStoreName = =>
  return self.storeFrontInterface_pTransformInfoBasic\getName()
java_overload(TransformInfoBasic, 'getStoreName', 0, nil, '')
TransformInfoBasic.log = =>
  return self.commonStrings.NOT_IMPLEMENTED
java_overload(TransformInfoBasic, 'log', 0, nil, '')
TransformInfoBasic.override = (hashMap) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(TransformInfoBasic, 'override', 1, jm_fn_4, 'ClassOrInterfaceType:HashMap')
TransformInfoBasic.getName = =>
  return nil
java_overload(TransformInfoBasic, 'getName', 0, nil, '')
TransformInfoBasic.getObjectFile = =>
  return nil
java_overload(TransformInfoBasic, 'getObjectFile', 0, nil, '')
TransformInfoBasic.getObject = =>
  return nil
java_overload(TransformInfoBasic, 'getObject', 0, nil, '')
TransformInfoBasic.getObjectConfigInterface = =>
  return nil
java_overload(TransformInfoBasic, 'getObjectConfigInterface', 0, nil, '')
TransformInfoBasic.setObjectConfigInterface = (transformInfoObjectConfigInterface) =>
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TransformInfoObjectConfigInterface'))
  java_overload(TransformInfoBasic, 'setObjectConfigInterface', 1, jm_fn_5, 'ClassOrInterfaceType:TransformInfoObjectConfigInterface')
TransformInfoBasic.getTemplateFilePath = =>
  return nil
java_overload(TransformInfoBasic, 'getTemplateFilePath', 0, nil, '')
TransformInfoBasic.getTemplateFile = =>
  return nil
java_overload(TransformInfoBasic, 'getTemplateFile', 0, nil, '')
TransformInfoBasic.getTemplate = =>
  return nil
java_overload(TransformInfoBasic, 'getTemplate', 0, nil, '')
TransformInfoBasic.getDataFilePath = =>
  return nil
java_overload(TransformInfoBasic, 'getDataFilePath', 0, nil, '')
TransformInfoBasic.getDataFile = =>
  return nil
java_overload(TransformInfoBasic, 'getDataFile', 0, nil, '')
TransformInfoBasic.getDataDocument = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(TransformInfoBasic, 'getDataDocument', 0, nil, '')
TransformInfoBasic.setName = (value) =>
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setName', 1, jm_fn_6, 'ClassOrInterfaceType:String')
TransformInfoBasic.setStoreName = (value) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setStoreName', 1, jm_fn_7, 'ClassOrInterfaceType:String')
TransformInfoBasic.setObjectFile = (value) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setObjectFile', 1, jm_fn_8, 'ClassOrInterfaceType:String')
TransformInfoBasic.setObject = (anyType) =>
  return
java_overload(TransformInfoBasic, 'setObject', 1, nil, 'ClassOrInterfaceType:Any')
TransformInfoBasic.setObjectConfigFile = (value) =>
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setObjectConfigFile', 1, jm_fn_9, 'ClassOrInterfaceType:String')
TransformInfoBasic.setTemplateFile = (value) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setTemplateFile', 1, jm_fn_10, 'ClassOrInterfaceType:String')
TransformInfoBasic.setTemplate = (value) =>
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setTemplate', 1, jm_fn_11, 'ClassOrInterfaceType:String')
TransformInfoBasic.setDataFile = (value) =>
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setDataFile', 1, jm_fn_12, 'ClassOrInterfaceType:String')
TransformInfoBasic.setData = (value) =>
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setData', 1, jm_fn_13, 'ClassOrInterfaceType:String')
TransformInfoBasic.setChild = =>
  return
java_overload(TransformInfoBasic, 'setChild', 0, nil, '')
TransformInfoBasic.isChild = =>
  return true
java_overload(TransformInfoBasic, 'isChild', 0, nil, '')
TransformInfoBasic.getImportUriPath = =>
  return nil
java_overload(TransformInfoBasic, 'getImportUriPath', 0, nil, '')
TransformInfoBasic.setImportUriPath = (importUriPath) =>
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoBasic, 'setImportUriPath', 1, jm_fn_14, 'ClassOrInterfaceType:String')
TransformInfoBasic.getKey = =>
  return nil
java_overload(TransformInfoBasic, 'getKey', 0, nil, '')
TransformInfoBasic.toVector = =>
  return nil
java_overload(TransformInfoBasic, 'toVector', 0, nil, '')
TransformInfoBasic.toHashMap = =>
  return nil
java_overload(TransformInfoBasic, 'toHashMap', 0, nil, '')
TransformInfoBasic.getWeblisketSession = =>
  return java_super(AbContext, 'getWeblisketSession', 0)(self)
java_overload(TransformInfoBasic, 'getWeblisketSession', 0, nil, '')
TransformInfoBasic.getPageContext = =>
  return java_super(AbContext, 'getPageContext', 0)(self)
java_overload(TransformInfoBasic, 'getPageContext', 0, nil, '')
TransformInfoBasic.getPropertiesHashMap = =>
  return java_super(AbContext, 'getPropertiesHashMap', 0)(self)
java_overload(TransformInfoBasic, 'getPropertiesHashMap', 0, nil, '')
return TransformInfoBasic

