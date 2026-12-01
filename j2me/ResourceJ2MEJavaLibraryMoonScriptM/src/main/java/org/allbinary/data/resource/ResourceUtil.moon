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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
ResourceUtil.__index = ResourceUtil
ResourceUtil.className = 'ResourceUtil'
ResourceUtil.javaClassName = 'org.allbinary.data.resource.ResourceUtil'
ResourceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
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
ResourceUtil.getResourceAsStream = (resource) =>
  inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resource, true)
  if rawequal(inputStream, nil)
    inputStream = self\getResourceAsStreamAtStart(resource, 2)
    if rawequal(inputStream, nil)
      inputStream = self\getResourceAsStreamAtStart(resource, 1)
      if rawequal(inputStream, nil)
        stringMaker = StringMaker.new()
        index = resource\lastIndexOf('/')
        resourcePath = string.sub(resource, (index + 1) + 1)
        inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
        if rawequal(inputStream, nil)
          resourcePath = string.sub(resource, (index) + 1)
          inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
          if rawequal(inputStream, nil)
            RES = 'res'
            resourcePath = tostring(stringMaker\append(RES)\append(string.sub(resource, (index) + 1)))
            inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
            if rawequal(inputStream, nil)
              stringMaker\delete(0, stringMaker\length())
              resourcePath = tostring(stringMaker\append('/')\append(RES)\append(string.sub(resource, (index) + 1)))
              inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
              COLON = CommonSeps.getInstance().COLON
              if rawequal(inputStream, nil)
                stringMaker\delete(0, stringMaker\length())
                resourcePath = tostring(stringMaker\append(RES)\append(COLON)\append(string.sub(resource, (index) + 1)))
                inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
                if rawequal(inputStream, nil)
                  stringMaker\delete(0, stringMaker\length())
                  resourcePath = tostring(stringMaker\append(RES)\append(COLON)\append(string.sub(resource, (index + 1) + 1)))
                  inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
                  if rawequal(inputStream, nil)
                    RESOURCE_STRING = 'resource'
                    stringMaker\delete(0, stringMaker\length())
                    resourcePath = tostring(stringMaker\append(RESOURCE_STRING)\append(COLON)\append(string.sub(resource, (index) + 1)))
                    inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
                    if rawequal(inputStream, nil)
                      stringMaker\delete(0, stringMaker\length())
                      resourcePath = tostring(stringMaker\append(RESOURCE_STRING)\append(COLON)\append(string.sub(resource, (index + 1) + 1)))
                      inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
                      if rawequal(inputStream, nil)
                        stringMaker\delete(0, stringMaker\length())
                        error(require('java.lang.Exception').new(tostring(stringMaker\append('Unable to obtain: ')\append(resource))), 0)
  return inputStream
ResourceUtil.getResourceAsStreamAtStart = (resource, startIndex) =>
  stringMaker = StringMaker.new()
  index = ((string.find(resource, CommonSeps.getInstance().COLON, 1, true) or 0) - 1)
  resourcePath = string.sub(resource, (index + startIndex) + 1)
  inputStream = require('java.lang.ClassLoader').classResource(getmetatable(resource), resourcePath, true)
  if not rawequal(inputStream, nil)
    return inputStream
  return inputStream
ResourceUtil.addResource = (resource, value) =>
  return
ResourceUtil.instance_f = ResourceUtil.new()
return ResourceUtil

