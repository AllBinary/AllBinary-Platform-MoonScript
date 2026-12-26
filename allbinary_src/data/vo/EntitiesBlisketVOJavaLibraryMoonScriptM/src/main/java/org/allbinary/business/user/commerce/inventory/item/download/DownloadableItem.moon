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
DownloadableItem = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem'] = DownloadableItem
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
Calendar = java_lazy('java.util.Calendar')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
ProductIdGenerator = java_lazy('org.allbinary.data.generator.ProductIdGenerator')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TimeUtil = java_lazy('org.allbinary.time.TimeUtil')
DownloadItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData')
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
DownloadableItem.__index = DownloadableItem
DownloadableItem.className = 'DownloadableItem'
DownloadableItem.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem'
DownloadableItem._init_fields = =>
  if self.id_pDownloadableItem == nil
    self.id_pDownloadableItem = nil
  if self.basicItemId_pDownloadableItem == nil
    self.basicItemId_pDownloadableItem = nil
  if self.enabled_pDownloadableItem == nil
    self.enabled_pDownloadableItem = nil
  if self.system_pDownloadableItem == nil
    self.system_pDownloadableItem = nil
  if self.platform_pDownloadableItem == nil
    self.platform_pDownloadableItem = nil
  if self.specialName_pDownloadableItem == nil
    self.specialName_pDownloadableItem = nil
  if self.version_pDownloadableItem == nil
    self.version_pDownloadableItem = nil
  if self.changes_pDownloadableItem == nil
    self.changes_pDownloadableItem = nil
  if self.licenseFile_pDownloadableItem == nil
    self.licenseFile_pDownloadableItem = nil
  if self.file_pDownloadableItem == nil
    self.file_pDownloadableItem = nil
  if self.size_f_pDownloadableItem == nil
    self.size_f_pDownloadableItem = nil
  if self.validTime_pDownloadableItem == nil
    self.validTime_pDownloadableItem = nil
  if self.retries_pDownloadableItem == nil
    self.retries_pDownloadableItem = nil
  return
DownloadableItem._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return DownloadableItem._new1(self, ...)
  error('No constructor of DownloadableItem takes ' .. count .. ' arguments')
  return
DownloadableItem.new = (...) ->
  self = setmetatable({}, DownloadableItem)
  DownloadableItem._jinit(self, ...)
  return self
DownloadableItem._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string')
    return DownloadableItem._new1_1(self, ...)
  return DownloadableItem._new1_2(self, ...)
DownloadableItem._new1_1 = (self, id) ->
  DownloadableItem._init_fields(self)
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  self.id_pDownloadableItem = ProductIdGenerator.new()\getNext()
  self.basicItemId_pDownloadableItem = id
  self.enabled_pDownloadableItem = EntryData.getInstance().YES
  self.system_pDownloadableItem = 'Java'
  self.platform_pDownloadableItem = 'Android'
  self.specialName_pDownloadableItem = EMPTY_STRING
  self.version_pDownloadableItem = EMPTY_STRING
  self.changes_pDownloadableItem = EMPTY_STRING
  self.licenseFile_pDownloadableItem = EMPTY_STRING
  self.file_pDownloadableItem = EMPTY_STRING
  self.size_f_pDownloadableItem = require('java.lang.Long').valueOf(0)
  self.validTime_pDownloadableItem = require('java.lang.Long').valueOf(0)
  self.retries_pDownloadableItem = EMPTY_STRING
  return self
DownloadableItem._new1_2 = (self, hashMap) ->
  DownloadableItem._init_fields(self)
  self.id_pDownloadableItem = hashMap\get(DownloadItemData.ID)
  self.basicItemId_pDownloadableItem = hashMap\get(BasicItemData.getInstance().ID)
  self.enabled_pDownloadableItem = hashMap\get(EntryData.getInstance().ENABLE)
  self.system_pDownloadableItem = hashMap\get(DownloadItemData.SYSTEM)
  self.platform_pDownloadableItem = hashMap\get(DownloadItemData.PLATFORM)
  self.specialName_pDownloadableItem = hashMap\get(DownloadItemData.SPECIAL_NAME)
  self.version_pDownloadableItem = hashMap\get(DownloadItemData.VERSION)
  self.changes_pDownloadableItem = hashMap\get(DownloadItemData.CHANGES)
  self.licenseFile_pDownloadableItem = hashMap\get(DownloadItemData.LICENSE_FILE)
  self.file_pDownloadableItem = hashMap\get(DownloadItemData.FILE)
  value = hashMap\get(DownloadItemData.SIZE)
  if not (StringValidationUtil.getInstance()\isEmpty(value))
    self.size_f_pDownloadableItem = require('java.lang.Long').valueOf(value)
  else
    self.size_f_pDownloadableItem = 0
  validTime = hashMap\get(DownloadItemData.VALID_TIME)
  if not (StringValidationUtil.getInstance()\isEmpty(validTime))
    self.validTime_pDownloadableItem = require('java.lang.Long').valueOf(validTime)
  else
    totalYears = hashMap\get(DownloadItemData.VALID_TIME_YEARS)
    totalMonths = hashMap\get(DownloadItemData.VALID_TIME_MONTHS)
    totalDays = hashMap\get(DownloadItemData.VALID_TIME_DAYS)
    totalHours = hashMap\get(DownloadItemData.VALID_TIME_HOURS)
    totalMinutes = hashMap\get(DownloadItemData.VALID_TIME_MINUTES)
    totalSeconds = hashMap\get(DownloadItemData.VALID_TIME_SECONDS)
    totalTime = TimeUtil.getInstance()\getTotalTime(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds)
    self.validTime_pDownloadableItem = totalTime
  self.retries_pDownloadableItem = hashMap\get(DownloadItemData.RETRIES)
  return self
DownloadableItem.toVector = =>
  calendar = Calendar.getInstance()
  time = require('allbinary_java').to_string(calendar\getTimeInMillis())
  values = BasicArrayListD.new()
  values\add(self\getId())
  values\add(self.basicItemId_pDownloadableItem)
  values\add(self.enabled_pDownloadableItem)
  values\add(self\getSpecialName())
  values\add(self\getVersion())
  values\add(self\getChanges())
  values\add(self\getSystem())
  values\add(self\getPlatform())
  values\add(self\getLicenseFile())
  values\add(self\getFile())
  values\add(require('allbinary_java').to_string(self\getSize()))
  values\add(require('allbinary_java').to_string(self\getValidTime()))
  values\add(self\getRetries())
  values\add(time)
  values\add(time)
  return values
DownloadableItem.toHashMap = =>
  values = StdUtil.getInstance()\createHashMap()
  values\put(DownloadItemData.ID, self\getId())
  values\put(BasicItemData.getInstance().ID, self.basicItemId_pDownloadableItem)
  values\put(EntryData.getInstance().ENABLE, self.enabled_pDownloadableItem)
  values\put(DownloadItemData.SYSTEM, self\getSystem())
  values\put(DownloadItemData.PLATFORM, self\getPlatform())
  values\put(DownloadItemData.SPECIAL_NAME, self\getSpecialName())
  values\put(DownloadItemData.VERSION, self\getVersion())
  values\put(DownloadItemData.CHANGES, self\getChanges())
  values\put(DownloadItemData.LICENSE_FILE, self\getLicenseFile())
  values\put(DownloadItemData.FILE, self\getFile())
  values\put(DownloadItemData.SIZE, require('allbinary_java').to_string(self\getSize()))
  values\put(DownloadItemData.VALID_TIME, require('allbinary_java').to_string(self\getValidTime()))
  values\put(DownloadItemData.RETRIES, self\getRetries())
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
DownloadableItem.getId = =>
  return self.id_pDownloadableItem
DownloadableItem.getSystem = =>
  return self.system_pDownloadableItem
DownloadableItem.getPlatform = =>
  return self.platform_pDownloadableItem
DownloadableItem.getSpecialName = =>
  return self.specialName_pDownloadableItem
DownloadableItem.getVersion = =>
  return self.version_pDownloadableItem
DownloadableItem.getChanges = =>
  return self.changes_pDownloadableItem
DownloadableItem.getLicenseFile = =>
  return self.licenseFile_pDownloadableItem
DownloadableItem.getFile = =>
  return self.file_pDownloadableItem
DownloadableItem.getSize = =>
  return self.size_f_pDownloadableItem
DownloadableItem.getValidTime = =>
  return self.validTime_pDownloadableItem
DownloadableItem.getRetries = =>
  return self.retries_pDownloadableItem
return DownloadableItem

