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
-- package org.allbinary.data.resource
ResourceUtil = {}
package.loaded['org.allbinary.data.resource.ResourceUtil'] = ResourceUtil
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
IOException = java_lazy('java.io.IOException')
InputStream = java_lazy('java.io.InputStream')
Activity = java_lazy('android.app.Activity')
Context = java_lazy('android.content.Context')
Resources = java_lazy('android.content.res.Resources')
DebugFactory = java_lazy('org.allbinary.debug.DebugFactory')
NoDebug = java_lazy('org.allbinary.debug.NoDebug')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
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
ResourceUtil.__index = ResourceUtil
ResourceUtil.className = 'ResourceUtil'
ResourceUtil.javaClassName = 'org.allbinary.data.resource.ResourceUtil'
ResourceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.context_pResourceUtil = NullUtil.getInstance().NULL_OBJECT
  self.resources_pResourceUtil = NullUtil.getInstance().NULL_OBJECT
  self.hashMap_pResourceUtil = StdUtil.getInstance()\createHashtable()
  return
ResourceUtil.getInstance = ->
  return ResourceUtil.instance_f
ResourceUtil._jinit = (self) ->
  ResourceUtil._init_fields(self)
  return self
ResourceUtil.new = (...) ->
  self = setmetatable({}, ResourceUtil)
  ResourceUtil._jinit(self, ...)
  return self
ResourceUtil.setLoadingPaths = (path, ext) =>
  self.logUtil\putF(CommonStrings.getInstance().NOT_IMPLEMENTED, self, 'setLoadingPaths')
  return
ResourceUtil.getContext = =>
  return self.context_pResourceUtil
ResourceUtil.setContextFromActivity = (activity) =>
  self.context_pResourceUtil = activity
  return
ResourceUtil.setContext = (aContext) =>
  self.context_pResourceUtil = aContext
  return
ResourceUtil.getResourceId = (resource) =>
  value = self.hashMap_pResourceUtil\get(resource)
  if not rawequal(DebugFactory.getInstance(), NoDebug.getInstance())
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(resource)\append(CommonSeps.getInstance().COLON)\append(require('allbinary_java').to_string(value))), self, 'getResourceId')
  return value
ResourceUtil.addResource = (resource, value) =>
  if not rawequal(DebugFactory.getInstance(), NoDebug.getInstance())
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(resource)\append(CommonSeps.getInstance().COLON)\append(require('allbinary_java').to_string(value))), self, 'addResource')
    if self\containsDuplicate(resource, value)
      ForcedLogUtil.log(require('allbinary_java').to_string(StringMaker.new()\append('Found Duplicate Resource: ')\append(resource)), self)
  self.hashMap_pResourceUtil\put(resource, value)
  return
ResourceUtil.containsDuplicate = (resource, value) =>
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(self.hashMap_pResourceUtil)
  do
    index = (objectArray.n or (#objectArray))
    jm_fn_4 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_4)() >= 0
      integer = self.hashMap_pResourceUtil\get(objectArray[index + 1])
      if not rawequal(resource, objectArray[index + 1])
        if not rawequal(value, integer)
          if rawequal(require('allbinary_java').number_value(value, 'intValue'), require('allbinary_java').number_value(integer, 'intValue'))
            return true
  return false
ResourceUtil.setResources = (resources) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Resource Loader: ')\append((require('allbinary_java').get_class(resources).javaClassName or require('allbinary_java').get_class(resources).className))), self, 'setResources')
  self.resources_pResourceUtil = resources
  return
ResourceUtil.getId = (resource) =>
  if self.hashMap_pResourceUtil\containsKey(resource)
    return require('allbinary_java').number_value((self.hashMap_pResourceUtil\get(resource)), 'intValue')
  start = (((resource\lastIndexOf('/') + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  dot = ((string.find(resource, '.', (start) + 1, true) or 0) - 1)
  jm_fn_5 = ->
    if dot < 0
      return string.sub(resource, (start) + 1)
    else
      return string.sub(resource, (start) + 1, dot)
    return
  name = (jm_fn_5)()
  resources = (self.resources_pResourceUtil)
  packageName = self\getContext()\getPackageName()
  jm_fn_6 = ->
    if dot < 0
      return ResourceUtil.RAW_FIRST
    else
      return ResourceUtil.DRAWABLE_FIRST
    return
  typeArray = (jm_fn_6)()
  id = resources\getIdentifier(name, typeArray[1], packageName)
  if rawequal(id, 0)
    id = resources\getIdentifier(name, typeArray[2], packageName)
  if rawequal(id, 0)
    error(java_exception('IOException', require('allbinary_java').to_string(StringMaker.new()\append('No resource: ')\append(resource))), 0)
  return id
ResourceUtil.getResourceAsStream = (resource) =>
  id = self\getId(resource)
  resources = (self.resources_pResourceUtil)
  inputStream = resources\openRawResource(id)
  if not rawequal(inputStream, nil)
    return inputStream
  return inputStream
ResourceUtil.RAW_FIRST = {'raw', 'drawable'}
ResourceUtil.DRAWABLE_FIRST = {'drawable', 'raw'}
ResourceUtil.instance_f = ResourceUtil.new()
return ResourceUtil

