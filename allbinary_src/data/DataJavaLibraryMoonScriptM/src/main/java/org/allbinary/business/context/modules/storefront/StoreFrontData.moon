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
StoreFrontData = {}
package.loaded['org.allbinary.business.context.modules.storefront.StoreFrontData'] = StoreFrontData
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
StoreFrontData.__index = StoreFrontData
StoreFrontData.className = 'StoreFrontData'
StoreFrontData.javaClassName = 'org.allbinary.business.context.modules.storefront.StoreFrontData'
StoreFrontData._init_fields = =>
  self.CANCEL = 'Cancel Store Front'
  self.SELECT = 'Select Store Front'
  self.INSTALL = 'Install Store Front'
  self.INSTALL_COMPLETE = 'Install Store Front Complete'
  self.NAME = 'STOREFRONT_NAME'
  self.CURRENTHOSTNAME = 'STOREFRONT_CURRENTHOSTNAME'
  self.CURRENTHOSTNAMEPATH = 'STOREFRONT_CURRENTHOSTNAMEPATH'
  self.CURRENTHOMEHOSTNAME = 'STOREFRONT_CURRENTHOMEHOSTNAME'
  self.CURRENTHOMEHOSTNAMEPATH = 'STOREFRONT_CURRENTHOMEHOSTNAMEPATH'
  self.HOMEHOSTNAME = 'STOREFRONT_HOMEHOSTNAME'
  self.HOMEHOSTNAMEPATH = 'STOREFRONT_HOMEHOSTNAMEPATH'
  self.HOSTNAME = 'STOREFRONT_HOSTNAME'
  self.HOSTNAMEPATH = 'STOREFRONT_HOSTNAMEPATH'
  self.TESTHOMEHOSTNAME = 'STOREFRONT_TESTHOMEHOSTNAME'
  self.TESTHOMEHOSTNAMEPATH = 'STOREFRONT_TESTHOMEHOSTNAMEPATH'
  self.TESTHOSTNAME = 'STOREFRONT_TESTHOSTNAME'
  self.TESTHOSTNAMEPATH = 'STOREFRONT_TESTHOSTNAMEPATH'
  self.IMAGEPATH = 'STOREFRONT_IMAGEPATH'
  self.STATICPATH = 'STOREFRONT_STATICPATH'
  self.CATEGORYPATH = 'STOREFRONT_CATEGORYPATH'
  self.INVENTORYCONTROL = 'STOREFRONT_INVENTORYCONTROL'
  self.CONFIGURATION = 'STOREFRONT_CONFIGURATION'
  self.SUBSTORES = 'STOREFRONT_SUBSTORES'
  self.TAGLOCATION = 'STOREFRONT_TAGLOCATION'
  self.PACKAGELOCATION = 'STOREFRONT_PACKAGELOCATION'
  self.FTP = 'STOREFRONT_FTP'
  self.FTPPATH = 'STOREFRONT_FTPPATH'
  self.FTPUSERNAME = 'STOREFRONT_FTPUSERNAME'
  self.FTPPASSWORD = 'STOREFRONT_FTPPASSWORD'
  self.TESTFTP = 'STOREFRONT_TESTFTP'
  self.TESTFTPPATH = 'STOREFRONT_TESTFTPPATH'
  self.TESTFTPUSERNAME = 'STOREFRONT_TESTFTPUSERNAME'
  self.TESTFTPPASSWORD = 'STOREFRONT_TESTFTPPASSWORD'
  self.SELECTSTORENAME = 'STOREFRONT_SELECTSTORENAME'
  return
StoreFrontData._jinit = (self) ->
  StoreFrontData._init_fields(self)
  return self
StoreFrontData.new = ->
  return StoreFrontData._jinit(setmetatable({}, StoreFrontData))
StoreFrontData.getInstance = ->
  return StoreFrontData.instance_f
StoreFrontData.instance_f = StoreFrontData.new()
return StoreFrontData

