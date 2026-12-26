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
-- package org.allbinary.logic.system.loader
AbeFactory = {}
package.loaded['org.allbinary.logic.system.loader.AbeFactory'] = AbeFactory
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
Constructor = java_lazy('java.lang.reflect.Constructor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ConstructorUtil = java_lazy('org.allbinary.logic.java.anyType.ConstructorUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbKeys = java_lazy('org.allbinary.logic.system.security.AbKeys')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbeClassLoader = java_lazy('org.allbinary.logic.system.loader.AbeClassLoader')
WebappClassLoaderInfo = java_lazy('org.allbinary.logic.system.loader.WebappClassLoaderInfo')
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
AbeFactory.__index = AbeFactory
AbeFactory.className = 'AbeFactory'
AbeFactory.javaClassName = 'org.allbinary.logic.system.loader.AbeFactory'
AbeFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.useCustomLoader_pAbeFactory = false
  return
AbeFactory.getInstance = ->
  return AbeFactory.instance_f
AbeFactory.getInstance__static = AbeFactory.getInstance
AbeFactory._jinit = (self) ->
  AbeFactory._init_fields(self)
  return self
AbeFactory.new = (...) ->
  self = setmetatable({}, AbeFactory)
  AbeFactory._jinit(self, ...)
  return self
AbeFactory.getInstance_j2 = (abeClientInformation, className) =>
  jm_fn_3 = ->
    do
      return '__jreturn', self\getClass(abeClientInformation, className).new()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\put('Failure for: ' .. require('allbinary_java').to_string(className), self, 'getInstance(classname)', e)
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\put('Failure for: ' .. require('allbinary_java').to_string(className), self, 'getInstance(classname)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbeFactory.getInstance_j4 = (abeClientInformation, className, classes, params) =>
  constructor = nil
  jm_fn_4 = ->
    parent = WebappClassLoaderInfo.getLoader()
    if self.useCustomLoader_pAbeFactory
      loader = AbeClassLoader.new(parent, AbKeys.getInstance()\getKey(abeClientInformation, className))
      myClass = loader\loadClass(className)
      constructor = myClass\getConstructor(classes)
      do
        return '__jreturn', constructor\newInstance(params)
    else
      myClass = parent\loadClass(className)
      constructor = myClass\getConstructor(classes)
      do
        return '__jreturn', constructor\newInstance(params)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Failure for: ')
        stringBuffer\append(className)
        stringBuffer\append(CommonSeps.getInstance().SPACE)
        stringBuffer\append(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE))
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), self, 'getInstance(className,params)', e)
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Failure for: ')
        stringBuffer\append(className)
        stringBuffer\append(CommonSeps.getInstance().SPACE)
        stringBuffer\append(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE))
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), self, 'getInstance(className,params)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbeFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 2
    return self\getInstance_j2(...)
  if count == 4
    return self\getInstance_j4(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
AbeFactory.getInstance__jdispatcher = AbeFactory.getInstance
AbeFactory.getInstance__instance = AbeFactory.getInstance
AbeFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return AbeFactory.getInstance__static()
  return AbeFactory.getInstance__instance(...)
AbeFactory.getClass = (abeClientInformation, className) =>
  jm_fn_5 = ->
    parent = WebappClassLoaderInfo.getLoader()
    if self.useCustomLoader_pAbeFactory
      loader = AbeClassLoader.new(parent, AbKeys.getInstance()\getKey(abeClientInformation, className))
      c = loader\loadClass(className)
      do
        return '__jreturn', c
    else
      c = parent\loadClass(className)
      do
        return '__jreturn', c
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\put('Failure for: ' .. require('allbinary_java').to_string(className), self, 'getClass(className)', e)
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LOADERERROR)
        self.logUtil\put('Failure for: ' .. require('allbinary_java').to_string(className), self, 'getClass(className)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbeFactory.instance_f = AbeFactory.new()
return AbeFactory

