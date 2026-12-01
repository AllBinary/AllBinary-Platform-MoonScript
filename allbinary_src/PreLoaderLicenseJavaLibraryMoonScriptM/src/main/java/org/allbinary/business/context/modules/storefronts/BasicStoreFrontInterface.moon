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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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

