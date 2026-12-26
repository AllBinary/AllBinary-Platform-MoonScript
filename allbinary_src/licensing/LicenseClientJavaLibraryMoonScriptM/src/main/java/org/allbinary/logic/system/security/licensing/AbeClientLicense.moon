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
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
AbeClientLicense.__index = AbeClientLicense
AbeClientLicense.className = 'AbeClientLicense'
AbeClientLicense.javaClassName = 'org.allbinary.logic.system.security.licensing.AbeClientLicense'
AbeClientLicense.java_implements = ' AbeLicenseInterface '
AbeClientLicense.java_interfaces = ->
  return {AbeLicenseInterface}
AbeClientLicense._init_fields = =>
  if self.hashtable_pAbeClientLicense == nil
    self.hashtable_pAbeClientLicense = nil
  if self.id_pAbeClientLicense == nil
    self.id_pAbeClientLicense = nil
  if self.servers_pAbeClientLicense == nil
    self.servers_pAbeClientLicense = nil
  if self.special_pAbeClientLicense == nil
    self.special_pAbeClientLicense = nil
  if self.licenseType_pAbeClientLicense == nil
    self.licenseType_pAbeClientLicense = nil
  return
AbeClientLicense._jinit = (self, hashtable) ->
  AbeClientLicense._init_fields(self)
  self.hashtable_pAbeClientLicense = StdUtil.getInstance()\createHashtable()
  abeClientInformationData = AbeClientInformationData.getInstance()
  keyValue = hashtable\get(abeClientInformationData.KEY)
  if not rawequal(keyValue, nil)
    if (type(keyValue) == 'string')
      self.hashtable_pAbeClientLicense\put(abeClientInformationData.KEY, keyValue)
  self.id_pAbeClientLicense = hashtable\get(abeClientInformationData.LICENSEID)
  vector = hashtable\get(abeClientInformationData.LICENSESERVERS)
  self.servers_pAbeClientLicense = BasicArrayListD.new()
  size = vector\size()
  for index = 0, size - 1
    self.servers_pAbeClientLicense\add(vector\get(index))
  stringUtil = StringUtil.getInstance()
  self\setSpecial(stringUtil\getNonNull(hashtable\get(abeClientInformationData.SPECIAL)))
  licenseTypeString = stringUtil\getNonNull(hashtable\get(abeClientInformationData.LICENSE_TYPE))
  self.licenseType_pAbeClientLicense = LicenseTypeFactory.getInstance()\getInstance(licenseTypeString)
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
  return self.hashtable_pAbeClientLicense\get(keyName)
AbeClientLicense.getLicenseId = =>
  return self.id_pAbeClientLicense
AbeClientLicense.getServers = =>
  return self.servers_pAbeClientLicense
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
  stringBuffer\append(require('allbinary_java').to_string(self.hashtable_pAbeClientLicense))
  stringBuffer\append(BREAK)
  serverVector = self\getServers()
  size = serverVector\size()
  for index = 0, size - 1
    nextServerString = serverVector\get(index)
    stringBuffer\append('Server: ')
    stringBuffer\append(nextServerString)
    stringBuffer\append(BREAK)
  return require('allbinary_java').to_string(stringBuffer)
AbeClientLicense.__tostring = (self) ->
  return self\toString()
AbeClientLicense.setSpecial = (special) =>
  self.special_pAbeClientLicense = special
  return
AbeClientLicense.getSpecial = =>
  return self.special_pAbeClientLicense
AbeClientLicense.getLicenseType = =>
  return self.licenseType_pAbeClientLicense
return AbeClientLicense

