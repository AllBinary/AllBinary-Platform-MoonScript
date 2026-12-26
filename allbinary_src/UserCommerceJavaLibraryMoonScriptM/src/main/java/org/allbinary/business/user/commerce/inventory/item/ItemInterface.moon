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
-- package org.allbinary.business.user.commerce.inventory.item
ItemInterface = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.ItemInterface'] = ItemInterface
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
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
TableMappingInterface = require('org.allbinary.data.tables.TableMappingInterface')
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
ItemInterface.__index = ItemInterface
ItemInterface.className = 'ItemInterface'
ItemInterface.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.ItemInterface'
setmetatable(ItemInterface, {__index: TableMappingInterface})
ItemInterface.java_interfaces = ->
  return {TableMappingInterface}
ItemInterface.setId = (itemId) =>
  error('abstract method setId')
  return
ItemInterface.setNumber = (number) =>
  error('abstract method setNumber')
  return
ItemInterface.setInBaskets = (value) =>
  error('abstract method setInBaskets')
  return
ItemInterface.setWeight = (value) =>
  error('abstract method setWeight')
  return
ItemInterface.setEnabled = (value) =>
  error('abstract method setEnabled')
  return
ItemInterface.setNewOrUsed = (value) =>
  error('abstract method setNewOrUsed')
  return
ItemInterface.setSummary = (value) =>
  error('abstract method setSummary')
  return
ItemInterface.setDistributor = (value) =>
  error('abstract method setDistributor')
  return
ItemInterface.setIdUsedByDistributor = (value) =>
  error('abstract method setIdUsedByDistributor')
  return
ItemInterface.setProducedBy = (value) =>
  error('abstract method setProducedBy')
  return
ItemInterface.setProductionDate = (value) =>
  error('abstract method setProductionDate')
  return
ItemInterface.setStartProductionDate = (value) =>
  error('abstract method setStartProductionDate')
  return
ItemInterface.setDescription = (value) =>
  error('abstract method setDescription')
  return
ItemInterface.setKeywords = (value) =>
  error('abstract method setKeywords')
  return
ItemInterface.setCategory = (value) =>
  error('abstract method setCategory')
  return
ItemInterface.setType = (value) =>
  error('abstract method setType')
  return
ItemInterface.setSmallImage = (value) =>
  error('abstract method setSmallImage')
  return
ItemInterface.setMediumImage = (value) =>
  error('abstract method setMediumImage')
  return
ItemInterface.setLargeImage = (value) =>
  error('abstract method setLargeImage')
  return
ItemInterface.setTimeEntered = (value) =>
  error('abstract method setTimeEntered')
  return
ItemInterface.setLastModified = (value) =>
  error('abstract method setLastModified')
  return
ItemInterface.setPrice = (value) =>
  error('abstract method setPrice')
  return
ItemInterface.setComment = (value) =>
  error('abstract method setComment')
  return
ItemInterface.setCustoms = (value) =>
  error('abstract method setCustoms')
  return
ItemInterface.setDownloads = (value) =>
  error('abstract method setDownloads')
  return
ItemInterface.setGroups = (value) =>
  error('abstract method setGroups')
  return
ItemInterface.setOptions = (value) =>
  error('abstract method setOptions')
  return
ItemInterface.setPermissions = (value) =>
  error('abstract method setPermissions')
  return
ItemInterface.setSpecials = (value) =>
  error('abstract method setSpecials')
  return
ItemInterface.getId = =>
  error('abstract method getId')
  return
ItemInterface.getNumber = =>
  error('abstract method getNumber')
  return
ItemInterface.getInBaskets = =>
  error('abstract method getInBaskets')
  return
ItemInterface.getWeight = =>
  error('abstract method getWeight')
  return
ItemInterface.getEnabled = =>
  error('abstract method getEnabled')
  return
ItemInterface.getNewOrUsed = =>
  error('abstract method getNewOrUsed')
  return
ItemInterface.getSummary = =>
  error('abstract method getSummary')
  return
ItemInterface.getDistributor = =>
  error('abstract method getDistributor')
  return
ItemInterface.getIdUsedByDistributor = =>
  error('abstract method getIdUsedByDistributor')
  return
ItemInterface.getProducedBy = =>
  error('abstract method getProducedBy')
  return
ItemInterface.getProductionDate = =>
  error('abstract method getProductionDate')
  return
ItemInterface.getStartProductionDate = =>
  error('abstract method getStartProductionDate')
  return
ItemInterface.getDescription = =>
  error('abstract method getDescription')
  return
ItemInterface.getKeywords = =>
  error('abstract method getKeywords')
  return
ItemInterface.getCategory = =>
  error('abstract method getCategory')
  return
ItemInterface.getType = =>
  error('abstract method getType')
  return
ItemInterface.getSmallImage = =>
  error('abstract method getSmallImage')
  return
ItemInterface.getMediumImage = =>
  error('abstract method getMediumImage')
  return
ItemInterface.getLargeImage = =>
  error('abstract method getLargeImage')
  return
ItemInterface.getTimeEntered = =>
  error('abstract method getTimeEntered')
  return
ItemInterface.getLastModified = =>
  error('abstract method getLastModified')
  return
ItemInterface.getPrice = =>
  error('abstract method getPrice')
  return
ItemInterface.getComment = =>
  error('abstract method getComment')
  return
ItemInterface.getCustoms = =>
  error('abstract method getCustoms')
  return
ItemInterface.getDownloads = =>
  error('abstract method getDownloads')
  return
ItemInterface.getGroups = =>
  error('abstract method getGroups')
  return
ItemInterface.getOptions = =>
  error('abstract method getOptions')
  return
ItemInterface.getPermissions = =>
  error('abstract method getPermissions')
  return
ItemInterface.getSpecials = =>
  error('abstract method getSpecials')
  return
ItemInterface.getTotal = =>
  error('abstract method getTotal')
  return
return ItemInterface

