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
-- package org.allbinary.business.context.modules.storefront
StoreFrontInterface = {}
package.loaded['org.allbinary.business.context.modules.storefront.StoreFrontInterface'] = StoreFrontInterface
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
ContextConfigurationInterface = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationInterface')
TableMappingInterface = require('org.allbinary.data.tables.TableMappingInterface')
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
StoreFrontInterface.__index = StoreFrontInterface
StoreFrontInterface.className = 'StoreFrontInterface'
StoreFrontInterface.javaClassName = 'org.allbinary.business.context.modules.storefront.StoreFrontInterface'
setmetatable(StoreFrontInterface, {__index: TableMappingInterface})
StoreFrontInterface.java_interfaces = ->
  return {TableMappingInterface}
StoreFrontInterface.isNameValid = =>
  error('abstract method isNameValid')
  return
StoreFrontInterface.isValid = =>
  error('abstract method isValid')
  return
StoreFrontInterface.nameValidationInfo = =>
  error('abstract method nameValidationInfo')
  return
StoreFrontInterface.validationInfo = =>
  error('abstract method validationInfo')
  return
StoreFrontInterface.getTestHtmlPath = =>
  error('abstract method getTestHtmlPath')
  return
StoreFrontInterface.getCurrentHostName = =>
  error('abstract method getCurrentHostName')
  return
StoreFrontInterface.getCurrentHostNamePath = =>
  error('abstract method getCurrentHostNamePath')
  return
StoreFrontInterface.getCurrentHomeHostName = =>
  error('abstract method getCurrentHomeHostName')
  return
StoreFrontInterface.getCurrentHomeHostNamePath = =>
  error('abstract method getCurrentHomeHostNamePath')
  return
StoreFrontInterface.getName = =>
  error('abstract method getName')
  return
StoreFrontInterface.getBasketName = =>
  error('abstract method getBasketName')
  return
StoreFrontInterface.getHomeHostName = =>
  error('abstract method getHomeHostName')
  return
StoreFrontInterface.getHomeHostNamePath = =>
  error('abstract method getHomeHostNamePath')
  return
StoreFrontInterface.getHostName = =>
  error('abstract method getHostName')
  return
StoreFrontInterface.getHostNamePath = =>
  error('abstract method getHostNamePath')
  return
StoreFrontInterface.getTestHomeHostName = =>
  error('abstract method getTestHomeHostName')
  return
StoreFrontInterface.getTestHomeHostNamePath = =>
  error('abstract method getTestHomeHostNamePath')
  return
StoreFrontInterface.getTestHostName = =>
  error('abstract method getTestHostName')
  return
StoreFrontInterface.getTestHostNamePath = =>
  error('abstract method getTestHostNamePath')
  return
StoreFrontInterface.getStaticPath = =>
  error('abstract method getStaticPath')
  return
StoreFrontInterface.getCategoryPath = =>
  error('abstract method getCategoryPath')
  return
StoreFrontInterface.getSubStores = =>
  error('abstract method getSubStores')
  return
StoreFrontInterface.getTagLocation = =>
  error('abstract method getTagLocation')
  return
StoreFrontInterface.getPackageLocation = =>
  error('abstract method getPackageLocation')
  return
StoreFrontInterface.getInventoryControl = =>
  error('abstract method getInventoryControl')
  return
StoreFrontInterface.getContextConfigurationInterface = =>
  error('abstract method getContextConfigurationInterface')
  return
StoreFrontInterface.setContextConfigurationInterface = (contextConfigurationInterface) =>
  error('abstract method setContextConfigurationInterface')
  return
StoreFrontInterface.getFtp = =>
  error('abstract method getFtp')
  return
StoreFrontInterface.getFtpPath = =>
  error('abstract method getFtpPath')
  return
StoreFrontInterface.getFtpUserName = =>
  error('abstract method getFtpUserName')
  return
StoreFrontInterface.getFtpPassword = =>
  error('abstract method getFtpPassword')
  return
StoreFrontInterface.getTestFtp = =>
  error('abstract method getTestFtp')
  return
StoreFrontInterface.getTestFtpPath = =>
  error('abstract method getTestFtpPath')
  return
StoreFrontInterface.getTestFtpUserName = =>
  error('abstract method getTestFtpUserName')
  return
StoreFrontInterface.getTestFtpPassword = =>
  error('abstract method getTestFtpPassword')
  return
StoreFrontInterface.getTimeCreated = =>
  error('abstract method getTimeCreated')
  return
StoreFrontInterface.getLastModified = =>
  error('abstract method getLastModified')
  return
StoreFrontInterface.setName = (value) =>
  error('abstract method setName')
  return
StoreFrontInterface.setBasketName = (value) =>
  error('abstract method setBasketName')
  return
StoreFrontInterface.setHomeHostName = (value) =>
  error('abstract method setHomeHostName')
  return
StoreFrontInterface.setHomeHostNamePath = (value) =>
  error('abstract method setHomeHostNamePath')
  return
StoreFrontInterface.setHostName = (value) =>
  error('abstract method setHostName')
  return
StoreFrontInterface.setHostNamePath = (value) =>
  error('abstract method setHostNamePath')
  return
StoreFrontInterface.setTestHomeHostName = (value) =>
  error('abstract method setTestHomeHostName')
  return
StoreFrontInterface.setTestHomeHostNamePath = (value) =>
  error('abstract method setTestHomeHostNamePath')
  return
StoreFrontInterface.setTestHostName = (value) =>
  error('abstract method setTestHostName')
  return
StoreFrontInterface.setTestHostNamePath = (value) =>
  error('abstract method setTestHostNamePath')
  return
StoreFrontInterface.setImagePath = (value) =>
  error('abstract method setImagePath')
  return
StoreFrontInterface.setStaticPath = (value) =>
  error('abstract method setStaticPath')
  return
StoreFrontInterface.setCategoryPath = (value) =>
  error('abstract method setCategoryPath')
  return
StoreFrontInterface.setPackageLocation = (value) =>
  error('abstract method setPackageLocation')
  return
StoreFrontInterface.setInventoryControl = (value) =>
  error('abstract method setInventoryControl')
  return
StoreFrontInterface.setFtp = (value) =>
  error('abstract method setFtp')
  return
StoreFrontInterface.setFtpPath = (value) =>
  error('abstract method setFtpPath')
  return
StoreFrontInterface.setFtpUserName = (value) =>
  error('abstract method setFtpUserName')
  return
StoreFrontInterface.setFtpPassword = (value) =>
  error('abstract method setFtpPassword')
  return
StoreFrontInterface.setTestFtp = (value) =>
  error('abstract method setTestFtp')
  return
StoreFrontInterface.setTestFtpPath = (value) =>
  error('abstract method setTestFtpPath')
  return
StoreFrontInterface.setTestFtpUserName = (value) =>
  error('abstract method setTestFtpUserName')
  return
StoreFrontInterface.setTestFtpPassword = (value) =>
  error('abstract method setTestFtpPassword')
  return
StoreFrontInterface.setTimeCreated = (value) =>
  error('abstract method setTimeCreated')
  return
StoreFrontInterface.setLastModified = (value) =>
  error('abstract method setLastModified')
  return
StoreFrontInterface.install = (current, total) =>
  error('abstract method install')
  return
return StoreFrontInterface

