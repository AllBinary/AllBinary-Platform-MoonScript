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
-- package org.allbinary.business.user.commerce.inventory.item.download
DownloadItemData = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData'] = DownloadItemData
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
DownloadItemData.__index = DownloadItemData
DownloadItemData.className = 'DownloadItemData'
DownloadItemData.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData'
DownloadItemData._jinit = (self) ->
  return self
DownloadItemData.new = ->
  return DownloadItemData._jinit(setmetatable({}, DownloadItemData))
DownloadItemData.NAME = 'DOWNLOADITEM_NAME'
DownloadItemData.ID = 'DOWNLOADITEM_ID'
DownloadItemData.SYSTEM = 'DOWNLOADITEM_SYSTEM'
DownloadItemData.PLATFORM = 'DOWNLOADITEM_PLATFORM'
DownloadItemData.SPECIAL_NAME = 'DOWNLOADITEM_SPECIAL_NAME'
DownloadItemData.VERSION = 'DOWNLOADITEM_VERSION'
DownloadItemData.CHANGES = 'DOWNLOADITEM_CHANGES'
DownloadItemData.LICENSE_FILE = 'DOWNLOADITEM_LICENSE_FILE'
DownloadItemData.FILE = 'DOWNLOADITEM_FILE'
DownloadItemData.EXTRA_FILES = 'DOWNLOADITEM_EXTRA_FILES'
DownloadItemData.SIZE = 'DOWNLOADITEM_SIZE'
DownloadItemData.VALID_TIME = 'DOWNLOADITEM_VALID_TIME'
DownloadItemData.VALID_TIME_YEARS = 'DOWNLOADITEM_VALID_TIME_YEAR'
DownloadItemData.VALID_TIME_MONTHS = 'DOWNLOADITEM_VALID_TIME_MONTH'
DownloadItemData.VALID_TIME_DAYS = 'DOWNLOADITEM_VALID_TIME_DAY'
DownloadItemData.VALID_TIME_HOURS = 'DOWNLOADITEM_VALID_TIME_HOUR'
DownloadItemData.VALID_TIME_MINUTES = 'DOWNLOADITEM_VALID_TIME_MINUTES'
DownloadItemData.VALID_TIME_SECONDS = 'DOWNLOADITEM_VALID_TIME_SECONDS'
DownloadItemData.RETRIES = 'DOWNLOADITEM_RETRIES'
return DownloadItemData

