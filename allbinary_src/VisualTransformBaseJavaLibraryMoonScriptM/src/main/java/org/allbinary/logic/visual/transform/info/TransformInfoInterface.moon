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
-- package org.allbinary.logic.visual.transform.info
TransformInfoInterface = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoInterface'] = TransformInfoInterface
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
HashMap = java_lazy('java.util.HashMap')
TableMappingInterface = require('org.allbinary.data.tables.TableMappingInterface')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
Document = java_lazy('org.w3c.dom.Document')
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
TransformInfoInterface.__index = TransformInfoInterface
TransformInfoInterface.className = 'TransformInfoInterface'
TransformInfoInterface.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoInterface'
setmetatable(TransformInfoInterface, {__index: TableMappingInterface})
TransformInfoInterface.java_interfaces = ->
  return {TableMappingInterface}
TransformInfoInterface.log = =>
  error('abstract method log')
  return
TransformInfoInterface.override = (hashMap) =>
  error('abstract method override')
  return
TransformInfoInterface.getName = =>
  error('abstract method getName')
  return
TransformInfoInterface.setStoreName = (value) =>
  error('abstract method setStoreName')
  return
TransformInfoInterface.getStoreName = =>
  error('abstract method getStoreName')
  return
TransformInfoInterface.getObjectFile = =>
  error('abstract method getObjectFile')
  return
TransformInfoInterface.getObject = =>
  error('abstract method getObject')
  return
TransformInfoInterface.getTemplateFilePath = =>
  error('abstract method getTemplateFilePath')
  return
TransformInfoInterface.getTemplateFile = =>
  error('abstract method getTemplateFile')
  return
TransformInfoInterface.getTemplate = =>
  error('abstract method getTemplate')
  return
TransformInfoInterface.getDataFilePath = =>
  error('abstract method getDataFilePath')
  return
TransformInfoInterface.getDataFile = =>
  error('abstract method getDataFile')
  return
TransformInfoInterface.getDataDocument = =>
  error('abstract method getDataDocument')
  return
TransformInfoInterface.setName = (value) =>
  error('abstract method setName')
  return
TransformInfoInterface.setObjectFile = (value) =>
  error('abstract method setObjectFile')
  return
TransformInfoInterface.setObject = (anyType) =>
  error('abstract method setObject')
  return
TransformInfoInterface.setObjectConfigInterface = (transformInfoObjectConfigInterface) =>
  error('abstract method setObjectConfigInterface')
  return
TransformInfoInterface.getObjectConfigInterface = =>
  error('abstract method getObjectConfigInterface')
  return
TransformInfoInterface.setTemplateFile = (value) =>
  error('abstract method setTemplateFile')
  return
TransformInfoInterface.setTemplate = (value) =>
  error('abstract method setTemplate')
  return
TransformInfoInterface.setDataFile = (value) =>
  error('abstract method setDataFile')
  return
TransformInfoInterface.setData = (value) =>
  error('abstract method setData')
  return
TransformInfoInterface.setChild = =>
  error('abstract method setChild')
  return
TransformInfoInterface.isChild = =>
  error('abstract method isChild')
  return
return TransformInfoInterface

