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
-- package org.allbinary.logic.io.file
AbFileInterface = {}
package.loaded['org.allbinary.logic.io.file.AbFileInterface'] = AbFileInterface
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
FilenameFilter = java_lazy('java.io.FilenameFilter')
IOException = java_lazy('java.io.IOException')
URI = java_lazy('java.net.URI')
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
AbFileInterface.__index = AbFileInterface
AbFileInterface.className = 'AbFileInterface'
AbFileInterface.javaClassName = 'org.allbinary.logic.io.file.AbFileInterface'
AbFileInterface.canRead = =>
  error('abstract method canRead')
  return
AbFileInterface.canWrite = =>
  error('abstract method canWrite')
  return
AbFileInterface.createNewFile = =>
  error('abstract method createNewFile')
  return
AbFileInterface.delete = =>
  error('abstract method delete')
  return
AbFileInterface.deleteOnExit = =>
  error('abstract method deleteOnExit')
  return
AbFileInterface.exists = =>
  error('abstract method exists')
  return
AbFileInterface.getAbsolutePath = =>
  error('abstract method getAbsolutePath')
  return
AbFileInterface.getCanonicalPath = =>
  error('abstract method getCanonicalPath')
  return
AbFileInterface.getParent = =>
  error('abstract method getParent')
  return
AbFileInterface.getPath = =>
  error('abstract method getPath')
  return
AbFileInterface.isAbsolute = =>
  error('abstract method isAbsolute')
  return
AbFileInterface.isDirectory = =>
  error('abstract method isDirectory')
  return
AbFileInterface.isFile = =>
  error('abstract method isFile')
  return
AbFileInterface.isHidden = =>
  error('abstract method isHidden')
  return
AbFileInterface.lastModified = =>
  error('abstract method lastModified')
  return
AbFileInterface.length = =>
  error('abstract method length')
  return
AbFileInterface.list = =>
  error('abstract method list')
  return
AbFileInterface.listWithFilter = (filter) =>
  error('abstract method listWithFilter')
  return
AbFileInterface.mkdir = =>
  error('abstract method mkdir')
  return
AbFileInterface.mkdirs = =>
  error('abstract method mkdirs')
  return
AbFileInterface.setLastModified = (time) =>
  error('abstract method setLastModified')
  return
AbFileInterface.setReadOnly = =>
  error('abstract method setReadOnly')
  return
AbFileInterface.toString = =>
  error('abstract method toString')
  return
AbFileInterface.__tostring = (self) ->
  return self\toString()
AbFileInterface.toURI = =>
  error('abstract method toURI')
  return
return AbFileInterface

