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
DownloadableItem.__index = DownloadableItem
DownloadableItem.className = 'DownloadableItem'
DownloadableItem.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem'
DownloadableItem._init_fields = =>
  if self.id == nil
    self.id = nil
  if self.basicItemId == nil
    self.basicItemId = nil
  if self.enabled == nil
    self.enabled = nil
  if self.system == nil
    self.system = nil
  if self.platform == nil
    self.platform = nil
  if self.specialName == nil
    self.specialName = nil
  if self.version == nil
    self.version = nil
  if self.changes == nil
    self.changes = nil
  if self.licenseFile == nil
    self.licenseFile = nil
  if self.file == nil
    self.file = nil
  if self.size_f == nil
    self.size_f = nil
  if self.validTime == nil
    self.validTime = nil
  if self.retries == nil
    self.retries = nil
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
  self.id = ProductIdGenerator.new()\getNext()
  self.basicItemId = id
  self.enabled = EntryData.getInstance().YES
  self.system = 'Java'
  self.platform = 'Android'
  self.specialName = EMPTY_STRING
  self.version = EMPTY_STRING
  self.changes = EMPTY_STRING
  self.licenseFile = EMPTY_STRING
  self.file = EMPTY_STRING
  self.size_f = tostring(0)
  self.validTime = tostring(0)
  self.retries = EMPTY_STRING
  return self
DownloadableItem._new1_2 = (self, hashMap) ->
  DownloadableItem._init_fields(self)
  self.id = hashMap\get(DownloadItemData.ID)
  self.basicItemId = hashMap\get(BasicItemData.getInstance().ID)
  self.enabled = hashMap\get(EntryData.getInstance().ENABLE)
  self.system = hashMap\get(DownloadItemData.SYSTEM)
  self.platform = hashMap\get(DownloadItemData.PLATFORM)
  self.specialName = hashMap\get(DownloadItemData.SPECIAL_NAME)
  self.version = hashMap\get(DownloadItemData.VERSION)
  self.changes = hashMap\get(DownloadItemData.CHANGES)
  self.licenseFile = hashMap\get(DownloadItemData.LICENSE_FILE)
  self.file = hashMap\get(DownloadItemData.FILE)
  value = hashMap\get(DownloadItemData.SIZE)
  if not (StringValidationUtil.getInstance()\isEmpty(value))
    self.size_f = tostring(value)
  else
    self.size_f = 0
  validTime = hashMap\get(DownloadItemData.VALID_TIME)
  if not (StringValidationUtil.getInstance()\isEmpty(validTime))
    self.validTime = tostring(validTime)
  else
    totalYears = hashMap\get(DownloadItemData.VALID_TIME_YEARS)
    totalMonths = hashMap\get(DownloadItemData.VALID_TIME_MONTHS)
    totalDays = hashMap\get(DownloadItemData.VALID_TIME_DAYS)
    totalHours = hashMap\get(DownloadItemData.VALID_TIME_HOURS)
    totalMinutes = hashMap\get(DownloadItemData.VALID_TIME_MINUTES)
    totalSeconds = hashMap\get(DownloadItemData.VALID_TIME_SECONDS)
    totalTime = TimeUtil.getInstance()\getTotalTime(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds)
    self.validTime = totalTime
  self.retries = hashMap\get(DownloadItemData.RETRIES)
  return self
DownloadableItem.toVector = =>
  calendar = Calendar.getInstance()
  time = tostring(calendar\getTimeInMillis())
  values = BasicArrayListD.new()
  values\add(self\getId())
  values\add(self.basicItemId)
  values\add(self.enabled)
  values\add(self\getSpecialName())
  values\add(self\getVersion())
  values\add(self\getChanges())
  values\add(self\getSystem())
  values\add(self\getPlatform())
  values\add(self\getLicenseFile())
  values\add(self\getFile())
  values\add(tostring(self\getSize()))
  values\add(tostring(self\getValidTime()))
  values\add(self\getRetries())
  values\add(time)
  values\add(time)
  return values
DownloadableItem.toHashMap = =>
  values = StdUtil.getInstance()\createHashMap()
  values\put(DownloadItemData.ID, self\getId())
  values\put(BasicItemData.getInstance().ID, self.basicItemId)
  values\put(EntryData.getInstance().ENABLE, self.enabled)
  values\put(DownloadItemData.SYSTEM, self\getSystem())
  values\put(DownloadItemData.PLATFORM, self\getPlatform())
  values\put(DownloadItemData.SPECIAL_NAME, self\getSpecialName())
  values\put(DownloadItemData.VERSION, self\getVersion())
  values\put(DownloadItemData.CHANGES, self\getChanges())
  values\put(DownloadItemData.LICENSE_FILE, self\getLicenseFile())
  values\put(DownloadItemData.FILE, self\getFile())
  values\put(DownloadItemData.SIZE, tostring(self\getSize()))
  values\put(DownloadItemData.VALID_TIME, tostring(self\getValidTime()))
  values\put(DownloadItemData.RETRIES, self\getRetries())
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
DownloadableItem.getId = =>
  return self.id
DownloadableItem.getSystem = =>
  return self.system
DownloadableItem.getPlatform = =>
  return self.platform
DownloadableItem.getSpecialName = =>
  return self.specialName
DownloadableItem.getVersion = =>
  return self.version
DownloadableItem.getChanges = =>
  return self.changes
DownloadableItem.getLicenseFile = =>
  return self.licenseFile
DownloadableItem.getFile = =>
  return self.file
DownloadableItem.getSize = =>
  return self.size_f
DownloadableItem.getValidTime = =>
  return self.validTime
DownloadableItem.getRetries = =>
  return self.retries
return DownloadableItem

