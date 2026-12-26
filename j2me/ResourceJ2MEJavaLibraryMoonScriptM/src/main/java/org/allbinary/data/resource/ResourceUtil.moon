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
  inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resource, true)
  if rawequal(inputStream, nil)
    inputStream = self\getResourceAsStreamAtStart(resource, 2)
    if rawequal(inputStream, nil)
      inputStream = self\getResourceAsStreamAtStart(resource, 1)
      if rawequal(inputStream, nil)
        stringMaker = StringMaker.new()
        index = resource\lastIndexOf('/')
        resourcePath = string.sub(resource, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
        inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
        if rawequal(inputStream, nil)
          resourcePath = string.sub(resource, (index) + 1)
          inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
          if rawequal(inputStream, nil)
            RES = 'res'
            resourcePath = require('allbinary_java').to_string(stringMaker\append(RES)\append(string.sub(resource, (index) + 1)))
            inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
            if rawequal(inputStream, nil)
              stringMaker\delete(0, stringMaker\length())
              resourcePath = require('allbinary_java').to_string(stringMaker\append('/')\append(RES)\append(string.sub(resource, (index) + 1)))
              inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
              COLON = CommonSeps.getInstance().COLON
              if rawequal(inputStream, nil)
                stringMaker\delete(0, stringMaker\length())
                resourcePath = require('allbinary_java').to_string(stringMaker\append(RES)\append(COLON)\append(string.sub(resource, (index) + 1)))
                inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
                if rawequal(inputStream, nil)
                  stringMaker\delete(0, stringMaker\length())
                  resourcePath = require('allbinary_java').to_string(stringMaker\append(RES)\append(COLON)\append(string.sub(resource, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                  inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
                  if rawequal(inputStream, nil)
                    RESOURCE_STRING = 'resource'
                    stringMaker\delete(0, stringMaker\length())
                    resourcePath = require('allbinary_java').to_string(stringMaker\append(RESOURCE_STRING)\append(COLON)\append(string.sub(resource, (index) + 1)))
                    inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
                    if rawequal(inputStream, nil)
                      stringMaker\delete(0, stringMaker\length())
                      resourcePath = require('allbinary_java').to_string(stringMaker\append(RESOURCE_STRING)\append(COLON)\append(string.sub(resource, ((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)))
                      inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
                      if rawequal(inputStream, nil)
                        stringMaker\delete(0, stringMaker\length())
                        error(require('java.lang.Exception').new(require('allbinary_java').to_string(stringMaker\append('Unable to obtain: ')\append(resource))), 0)
  return inputStream
ResourceUtil.getResourceAsStreamAtStart = (resource, startIndex) =>
  stringMaker = StringMaker.new()
  index = ((string.find(resource, CommonSeps.getInstance().COLON, 1, true) or 0) - 1)
  resourcePath = string.sub(resource, ((((index + startIndex) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
  inputStream = require('java.lang.ClassLoader').classResource(require('allbinary_java').get_class(resource), resourcePath, true)
  if not rawequal(inputStream, nil)
    return inputStream
  return inputStream
ResourceUtil.addResource = (resource, value) =>
  return
ResourceUtil.instance_f = ResourceUtil.new()
return ResourceUtil

