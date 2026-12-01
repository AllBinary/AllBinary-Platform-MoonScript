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
-- package org.allbinary.logic.system.security.licensing
AbeClientLicense = {}
package.loaded['org.allbinary.logic.system.security.licensing.AbeClientLicense'] = AbeClientLicense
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AbeLicenseInterface = require('org.allbinary.logic.system.security.licensing.AbeLicenseInterface')
AbeClientInformationData = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationData')
LicenseType = java_lazy('org.allbinary.logic.system.security.licensing.LicenseType')
LicenseTypeFactory = java_lazy('org.allbinary.logic.system.security.licensing.LicenseTypeFactory')
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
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
AbeClientLicense.__index = AbeClientLicense
AbeClientLicense.className = 'AbeClientLicense'
AbeClientLicense.javaClassName = 'org.allbinary.logic.system.security.licensing.AbeClientLicense'
AbeClientLicense.java_implements = ' AbeLicenseInterface '
AbeClientLicense.java_interfaces = ->
  return {AbeLicenseInterface}
AbeClientLicense._init_fields = =>
  if self.hashtable == nil
    self.hashtable = nil
  if self.id == nil
    self.id = nil
  if self.servers == nil
    self.servers = nil
  if self.special == nil
    self.special = nil
  if self.licenseType == nil
    self.licenseType = nil
  return
AbeClientLicense._jinit = (self, hashtable) ->
  AbeClientLicense._init_fields(self)
  self.hashtable = StdUtil.getInstance()\createHashtable()
  abeClientInformationData = AbeClientInformationData.getInstance()
  keyValue = hashtable\get(abeClientInformationData.KEY)
  if not rawequal(keyValue, nil)
    if java_instanceof(keyValue, String)
      self.hashtable\put(abeClientInformationData.KEY, keyValue)
  self.id = hashtable\get(abeClientInformationData.LICENSEID)
  vector = hashtable\get(abeClientInformationData.LICENSESERVERS)
  self.servers = BasicArrayListD.new()
  size = vector\size()
  for index = 0, size - 1
    self.servers\add(vector\get(index))
  stringUtil = StringUtil.getInstance()
  self\setSpecial(stringUtil\getNonNull(hashtable\get(abeClientInformationData.SPECIAL)))
  licenseTypeString = stringUtil\getNonNull(hashtable\get(abeClientInformationData.LICENSE_TYPE))
  self.licenseType = LicenseTypeFactory.getInstance()\getInstance(licenseTypeString)
  return self
AbeClientLicense.new = (...) ->
  self = setmetatable({}, AbeClientLicense)
  AbeClientLicense._jinit(self, ...)
  return self
AbeClientLicense.hasRequiredKeys = (resultHashtable) ->
  abeClientInformationData = AbeClientInformationData.getInstance()
  if resultHashtable\containsKey(abeClientInformationData.LICENSEID) and resultHashtable\containsKey(abeClientInformationData.LICENSESERVERS) and resultHashtable\containsKey(abeClientInformationData.KEY) and resultHashtable\containsKey(abeClientInformationData.LICENSE_TYPE)
    return true
  else
    return false
  return
AbeClientLicense.hasKey = =>
  return self\isValid()
AbeClientLicense.getKey = (keyName) =>
  return self.hashtable\get(keyName)
AbeClientLicense.getLicenseId = =>
  return self.id
AbeClientLicense.getServers = =>
  return self.servers
AbeClientLicense.isValid = =>
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isEmpty(self\getKey(AbeClientInformationData.getInstance().KEY)))
    return true
  return false
AbeClientLicense.toString = =>
  stringBuffer = StringMaker.new()
  BREAK = '<br/>'
  stringBuffer\append('License Id: ')
  stringBuffer\append(self\getLicenseId())
  stringBuffer\append(BREAK)
  stringBuffer\append('Is Valid: ')
  stringBuffer\appendboolean(self\isValid())
  stringBuffer\append(BREAK)
  stringBuffer\append('Keys: ')
  stringBuffer\append(tostring(self.hashtable))
  stringBuffer\append(BREAK)
  serverVector = self\getServers()
  size = serverVector\size()
  for index = 0, size - 1
    nextServerString = serverVector\get(index)
    stringBuffer\append('Server: ')
    stringBuffer\append(nextServerString)
    stringBuffer\append(BREAK)
  return tostring(stringBuffer)
AbeClientLicense.__tostring = (self) ->
  return self\toString()
AbeClientLicense.setSpecial = (special) =>
  self.special = special
  return
AbeClientLicense.getSpecial = =>
  return self.special
AbeClientLicense.getLicenseType = =>
  return self.licenseType
return AbeClientLicense

