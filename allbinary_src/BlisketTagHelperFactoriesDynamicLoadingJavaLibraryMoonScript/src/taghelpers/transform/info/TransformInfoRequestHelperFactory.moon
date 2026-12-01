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
-- package taghelpers.transform.info
TransformInfoRequestHelperFactory = {}
package.loaded['taghelpers.transform.info.TransformInfoRequestHelperFactory'] = TransformInfoRequestHelperFactory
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
PageContext = java_lazy('javax.servlet.jsp.PageContext')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
TagHelperFactoryInterface = java_lazy('admin.taghelpers.TagHelperFactoryInterface')
HelperFactory = java_lazy('admin.taghelpers.HelperFactory')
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
TransformInfoRequestHelperFactory.__index = TransformInfoRequestHelperFactory
TransformInfoRequestHelperFactory.className = 'TransformInfoRequestHelperFactory'
TransformInfoRequestHelperFactory.javaClassName = 'taghelpers.transform.info.TransformInfoRequestHelperFactory'
TransformInfoRequestHelperFactory.java_implements = ' TagHelperFactoryInterface '
TransformInfoRequestHelperFactory.java_interfaces = ->
  return {TagHelperFactoryInterface}
TransformInfoRequestHelperFactory._jinit = (self) ->
  return self
TransformInfoRequestHelperFactory.new = (...) ->
  self = setmetatable({}, TransformInfoRequestHelperFactory)
  TransformInfoRequestHelperFactory._jinit(self, ...)
  return self
TransformInfoRequestHelperFactory.getInstance = (hashMap, pageContext) =>
  return HelperFactory.getInstance(TransformInfoRequestHelperFactory.FACTORYNAME, TransformInfoRequestHelperFactory.CLASSNAME, hashMap, pageContext)
TransformInfoRequestHelperFactory.CLASSNAME = 'taghelpers.transform.info.TransformInfoRequestHelper'
TransformInfoRequestHelperFactory.FACTORYNAME = 'TransformInfoRequestHelperFactory'
return TransformInfoRequestHelperFactory

