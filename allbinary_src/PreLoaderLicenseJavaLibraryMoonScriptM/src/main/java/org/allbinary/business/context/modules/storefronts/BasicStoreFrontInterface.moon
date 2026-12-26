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
-- package org.allbinary.business.context.modules.storefronts
BasicStoreFrontInterface = {}
package.loaded['org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface'] = BasicStoreFrontInterface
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
BasicStoreFrontInterface.__index = BasicStoreFrontInterface
BasicStoreFrontInterface.className = 'BasicStoreFrontInterface'
BasicStoreFrontInterface.javaClassName = 'org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface'
BasicStoreFrontInterface.getTestHtmlPath = =>
  error('abstract method getTestHtmlPath')
  return
BasicStoreFrontInterface.getCurrentHostName = =>
  error('abstract method getCurrentHostName')
  return
BasicStoreFrontInterface.getCurrentHostNamePath = =>
  error('abstract method getCurrentHostNamePath')
  return
BasicStoreFrontInterface.getCurrentHomeHostName = =>
  error('abstract method getCurrentHomeHostName')
  return
BasicStoreFrontInterface.getCurrentHomeHostNamePath = =>
  error('abstract method getCurrentHomeHostNamePath')
  return
BasicStoreFrontInterface.getName = =>
  error('abstract method getName')
  return
BasicStoreFrontInterface.getUserName = =>
  error('abstract method getUserName')
  return
BasicStoreFrontInterface.getBasketName = =>
  error('abstract method getBasketName')
  return
BasicStoreFrontInterface.getHomeHostName = =>
  error('abstract method getHomeHostName')
  return
BasicStoreFrontInterface.getHomeHostNamePath = =>
  error('abstract method getHomeHostNamePath')
  return
BasicStoreFrontInterface.getHostName = =>
  error('abstract method getHostName')
  return
BasicStoreFrontInterface.getHostNamePath = =>
  error('abstract method getHostNamePath')
  return
BasicStoreFrontInterface.getTestHomeHostName = =>
  error('abstract method getTestHomeHostName')
  return
BasicStoreFrontInterface.getTestHomeHostNamePath = =>
  error('abstract method getTestHomeHostNamePath')
  return
BasicStoreFrontInterface.getTestHostName = =>
  error('abstract method getTestHostName')
  return
BasicStoreFrontInterface.getTestHostNamePath = =>
  error('abstract method getTestHostNamePath')
  return
BasicStoreFrontInterface.getStaticPath = =>
  error('abstract method getStaticPath')
  return
BasicStoreFrontInterface.getCategoryPath = =>
  error('abstract method getCategoryPath')
  return
BasicStoreFrontInterface.getSubStores = =>
  error('abstract method getSubStores')
  return
BasicStoreFrontInterface.getTagLocation = =>
  error('abstract method getTagLocation')
  return
BasicStoreFrontInterface.getPackageLocation = =>
  error('abstract method getPackageLocation')
  return
BasicStoreFrontInterface.getInventoryControl = =>
  error('abstract method getInventoryControl')
  return
BasicStoreFrontInterface.getFtp = =>
  error('abstract method getFtp')
  return
BasicStoreFrontInterface.getFtpPath = =>
  error('abstract method getFtpPath')
  return
BasicStoreFrontInterface.getFtpUserName = =>
  error('abstract method getFtpUserName')
  return
BasicStoreFrontInterface.getFtpPassword = =>
  error('abstract method getFtpPassword')
  return
BasicStoreFrontInterface.getTestFtp = =>
  error('abstract method getTestFtp')
  return
BasicStoreFrontInterface.getTestFtpPath = =>
  error('abstract method getTestFtpPath')
  return
BasicStoreFrontInterface.getTestFtpUserName = =>
  error('abstract method getTestFtpUserName')
  return
BasicStoreFrontInterface.getTestFtpPassword = =>
  error('abstract method getTestFtpPassword')
  return
BasicStoreFrontInterface.getTimeCreated = =>
  error('abstract method getTimeCreated')
  return
BasicStoreFrontInterface.getLastModified = =>
  error('abstract method getLastModified')
  return
return BasicStoreFrontInterface

