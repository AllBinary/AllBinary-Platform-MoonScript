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
-- package org.allbinary.logic.io
BufferedWriterUtil = {}
package.loaded['org.allbinary.logic.io.BufferedWriterUtil'] = BufferedWriterUtil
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
BufferedWriter = java_lazy('java.io.BufferedWriter')
FileWriter = java_lazy('java.io.FileWriter')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbFileNativeUtil = java_lazy('org.allbinary.logic.io.file.AbFileNativeUtil')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
BufferedWriterUtil.__index = BufferedWriterUtil
BufferedWriterUtil.className = 'BufferedWriterUtil'
BufferedWriterUtil.javaClassName = 'org.allbinary.logic.io.BufferedWriterUtil'
BufferedWriterUtil._init_fields = =>
  self.logUtil_pBufferedWriterUtil = LogUtil.getInstance()
  self.commonStrings_pBufferedWriterUtil = CommonStrings.getInstance()
  self.commonLabels_pBufferedWriterUtil = CommonLabels.getInstance()
  self.REMOVING_OLD_pBufferedWriterUtil = 'Remove old for overwriting: '
  return
BufferedWriterUtil._jinit = (self) ->
  BufferedWriterUtil._init_fields(self)
  return self
BufferedWriterUtil.new = ->
  return BufferedWriterUtil._jinit(setmetatable({}, BufferedWriterUtil))
BufferedWriterUtil.getInstance = ->
  return BufferedWriterUtil.instance_f
BufferedWriterUtil.overwrite_j2_1 = (path, data) =>
  abFile = AbFile.createAbFile(path)
  if abFile\exists()
    self.logUtil_pBufferedWriterUtil\putF(require('allbinary_java').to_string(self.REMOVING_OLD_pBufferedWriterUtil) .. require('allbinary_java').to_string(path), self, self.commonStrings_pBufferedWriterUtil.CREATE)
    abFile\delete()
  else
    name = AbPathData.getInstance()\removeNameFromPath(path)
    abFileDirectory = AbFile.createAbFile(name)
    if abFileDirectory\exists()
      nil
    else
      stringBuilder = StringMaker.new()
      self.logUtil_pBufferedWriterUtil\putF(require('allbinary_java').to_string(stringBuilder\append(self.commonStrings_pBufferedWriterUtil.CREATE)\append(self.commonLabels_pBufferedWriterUtil.COLON_SEP)\append(name)), self, self.commonStrings_pBufferedWriterUtil.CREATE)
      result = abFileDirectory\mkdirs()
      stringBuilder\delete(0, stringBuilder\length())
      self.logUtil_pBufferedWriterUtil\putF(require('allbinary_java').to_string(stringBuilder\append(self.commonLabels_pBufferedWriterUtil.RESULT_)\appendboolean(result)), self, self.commonStrings_pBufferedWriterUtil.CREATE)
  self\write(abFile, data)
  return
BufferedWriterUtil.overwrite_j2_2 = (abFile, data) =>
  if abFile\exists()
    self.logUtil_pBufferedWriterUtil\putF(require('allbinary_java').to_string(self.REMOVING_OLD_pBufferedWriterUtil) .. require('allbinary_java').to_string(abFile\getPath()), self, self.commonStrings_pBufferedWriterUtil.CREATE)
    abFile\delete()
  else
    name = AbPathData.getInstance()\removeNameFromPath(abFile\getAbsolutePath())
    abFileDirectory = AbFile.createAbFile(name)
    if abFileDirectory\exists()
      nil
    else
      stringBuilder = StringMaker.new()
      self.logUtil_pBufferedWriterUtil\putF(require('allbinary_java').to_string(stringBuilder\append(self.commonStrings_pBufferedWriterUtil.CREATE)\append(self.commonLabels_pBufferedWriterUtil.COLON_SEP)\append(name)), self, self.commonStrings_pBufferedWriterUtil.CREATE)
      result = abFileDirectory\mkdirs()
      stringBuilder\delete(0, stringBuilder\length())
      self.logUtil_pBufferedWriterUtil\putF(require('allbinary_java').to_string(stringBuilder\append(self.commonLabels_pBufferedWriterUtil.RESULT_)\appendboolean(result)), self, self.commonStrings_pBufferedWriterUtil.CREATE)
  self\write(abFile, data)
  return
BufferedWriterUtil.overwrite = (...) =>
  count = select('#', ...)
  if count == 2
    return self\overwrite_j2(...)
  error('No method overwrite takes ' .. count .. ' arguments')
  return
BufferedWriterUtil.overwrite__jdispatcher = BufferedWriterUtil.overwrite
BufferedWriterUtil.overwrite_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
    return BufferedWriterUtil.overwrite_j2_1(self, ...)
  return BufferedWriterUtil.overwrite_j2_2(self, ...)
BufferedWriterUtil.write = (abFile, data) =>
  fileOut = BufferedWriter.new(FileWriter.new(AbFileNativeUtil.get(abFile)))
  fileOut\write(data, 0, #data)
  fileOut\newLine()
  fileOut\flush()
  return
BufferedWriterUtil.instance_f = BufferedWriterUtil.new()
return BufferedWriterUtil

