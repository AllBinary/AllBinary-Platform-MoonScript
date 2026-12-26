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
-- package org.allbinary.logic.system.os
SystemProperties = {}
package.loaded['org.allbinary.logic.system.os.SystemProperties'] = SystemProperties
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
SystemProperties.__index = SystemProperties
SystemProperties.className = 'SystemProperties'
SystemProperties.javaClassName = 'org.allbinary.logic.system.os.SystemProperties'
SystemProperties._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.OS_NAME_pSystemProperties = 'os.name'
  self.OS_ARCH_pSystemProperties = 'os.arch'
  self.OS_VERSION_pSystemProperties = 'os.version'
  self.USER_HOME_pSystemProperties = 'user.home'
  return
SystemProperties.getInstance = ->
  return SystemProperties.instance_f
SystemProperties._jinit = (self) ->
  SystemProperties._init_fields(self)
  return self
SystemProperties.new = (...) ->
  self = setmetatable({}, SystemProperties)
  SystemProperties._jinit(self, ...)
  return self
SystemProperties.getName = =>
  return require('java.lang.System').getProperty(self.OS_NAME_pSystemProperties)
SystemProperties.getArch = =>
  return require('java.lang.System').getProperty(self.OS_ARCH_pSystemProperties)
SystemProperties.getVersion = =>
  return require('java.lang.System').getProperty(self.OS_VERSION_pSystemProperties)
SystemProperties.getUserHomePath = =>
  return require('java.lang.System').getProperty(self.USER_HOME_pSystemProperties)
SystemProperties.getJavaHome = =>
  jm_fn_3 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('java.java.home')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'getJavaHome()', e)
      return StringUtil.getInstance().NULL_STRING
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SystemProperties.getTempDir = =>
  jm_fn_4 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('java.io.tmpdir')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'getTempDir()', e)
      return StringUtil.getInstance().NULL_STRING
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SystemProperties.getLibraryPath = =>
  jm_fn_5 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('java.library.path')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'getLibraryPath()', e)
      return StringUtil.getInstance().NULL_STRING
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SystemProperties.getClassPath = =>
  jm_fn_6 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('java.class.path')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'getClassPath()', e)
      return StringUtil.getInstance().NULL_STRING
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SystemProperties.getUserHome = =>
  jm_fn_7 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('user.home')
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'getUserHome()', e)
      return StringUtil.getInstance().NULL_STRING
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SystemProperties.getUserDir = =>
  jm_fn_8 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('user.dir')
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'getUserDir()', e)
      return StringUtil.getInstance().NULL_STRING
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SystemProperties.printUsage = (anyType) =>
  print(require('allbinary_java').to_string(StringMaker.new()\append('Usage: java -cp ')\append(self\getClassPath())\append(CommonSeps.getInstance().SPACE)\append((require('allbinary_java').get_class(anyType).javaClassName or require('allbinary_java').get_class(anyType).className))))
  return
SystemProperties.instance_f = SystemProperties.new()
return SystemProperties

