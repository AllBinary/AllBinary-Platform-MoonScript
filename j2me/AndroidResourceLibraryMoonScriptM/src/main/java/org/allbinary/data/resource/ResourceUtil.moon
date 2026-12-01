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
ResourceUtil.__index = ResourceUtil
ResourceUtil.className = 'ResourceUtil'
ResourceUtil.javaClassName = 'org.allbinary.data.resource.ResourceUtil'
ResourceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.context = NullUtil.getInstance().NULL_OBJECT
  self.resources = NullUtil.getInstance().NULL_OBJECT
  self.hashMap = StdUtil.getInstance()\createHashtable()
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
  return self.context
ResourceUtil.setContextFromActivity = (activity) =>
  self.context = activity
  return
ResourceUtil.setContext = (aContext) =>
  self.context = aContext
  return
ResourceUtil.getResourceId = (resource) =>
  value = self.hashMap\get(resource)
  if not rawequal(DebugFactory.getInstance(), NoDebug.getInstance())
    PreLogUtil.put(tostring(StringMaker.new()\append(resource)\append(CommonSeps.getInstance().COLON)\append(tostring(value))), self, 'getResourceId')
  return value
ResourceUtil.addResource = (resource, value) =>
  if not rawequal(DebugFactory.getInstance(), NoDebug.getInstance())
    PreLogUtil.put(tostring(StringMaker.new()\append(resource)\append(CommonSeps.getInstance().COLON)\append(tostring(value))), self, 'addResource')
    if self\containsDuplicate(resource, value)
      ForcedLogUtil.log(tostring(StringMaker.new()\append('Found Duplicate Resource: ')\append(resource)), self)
  self.hashMap\put(resource, value)
  return
ResourceUtil.containsDuplicate = (resource, value) =>
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(self.hashMap)
  do
    index = (objectArray.n or (#objectArray))
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      integer = self.hashMap\get(objectArray[index + 1])
      if not rawequal(resource, objectArray[index + 1])
        if not rawequal(value, integer)
          if rawequal(require('allbinary_java').number_value(value, 'intValue'), require('allbinary_java').number_value(integer, 'intValue'))
            return true
  return false
ResourceUtil.setResources = (resources) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('Resource Loader: ')\append((getmetatable(resources).javaClassName or getmetatable(resources).className))), self, 'setResources')
  self.resources = resources
  return
ResourceUtil.getResourceAsStream = (resource) =>
  integer = self.hashMap\get(resource)
  id = require('allbinary_java').number_value(integer, 'intValue')
  resources = (self.resources)
  inputStream = resources\openRawResource(id)
  if not rawequal(inputStream, nil)
    return inputStream
  return inputStream
ResourceUtil.instance_f = ResourceUtil.new()
return ResourceUtil

