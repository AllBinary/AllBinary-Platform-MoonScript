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
-- package org.allbinary.game.part
MakeCountedPartsSingletonArrayFactory = {}
package.loaded['org.allbinary.game.part.MakeCountedPartsSingletonArrayFactory'] = MakeCountedPartsSingletonArrayFactory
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
CountedPickedUpLayerInterfaceFactory = java_lazy('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory')
CountedPickedUpLayerInterfaceFactoryPool = java_lazy('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
CountedLayerInterfaceFactoryPart = java_lazy('org.allbinary.game.part.CountedLayerInterfaceFactoryPart')
PartInterface = java_lazy('org.allbinary.game.part.PartInterface')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
MakeCountedPartsSingletonArrayFactory.__index = MakeCountedPartsSingletonArrayFactory
MakeCountedPartsSingletonArrayFactory.className = 'MakeCountedPartsSingletonArrayFactory'
MakeCountedPartsSingletonArrayFactory.javaClassName = 'org.allbinary.game.part.MakeCountedPartsSingletonArrayFactory'
MakeCountedPartsSingletonArrayFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.list_pMakeCountedPartsSingletonArrayFactory = BasicArrayListUtil.getInstance()\getImmutableInstance()
  return
MakeCountedPartsSingletonArrayFactory._jinit = (self) ->
  MakeCountedPartsSingletonArrayFactory._init_fields(self)
  return self
MakeCountedPartsSingletonArrayFactory.new = ->
  return MakeCountedPartsSingletonArrayFactory._jinit(setmetatable({}, MakeCountedPartsSingletonArrayFactory))
MakeCountedPartsSingletonArrayFactory.getInstance = ->
  return MakeCountedPartsSingletonArrayFactory.instance_f
MakeCountedPartsSingletonArrayFactory.getUpdated = (partInterfaceArray) =>
  self.list_pMakeCountedPartsSingletonArrayFactory = BasicArrayListD.new()
  for index = 0, (partInterfaceArray.n or (#partInterfaceArray)) - 1
    self.list_pMakeCountedPartsSingletonArrayFactory\add(partInterfaceArray[index + 1])
  countedBasicArrayList = CountedPickedUpLayerInterfaceFactoryPool.getInstance()\getList()
  layerInterfaceFactoryInterface = nil
  size = countedBasicArrayList\size()
  for index = 0, size - 1
    layerInterfaceFactoryInterface = countedBasicArrayList.objectArray[index + 1]
    self.list_pMakeCountedPartsSingletonArrayFactory\add(CountedLayerInterfaceFactoryPart.new(0, layerInterfaceFactoryInterface))
  stringBuffer = StringMaker.new()
  stringBuffer\append('Total Parts: ')
  stringBuffer\appendint(self.list_pMakeCountedPartsSingletonArrayFactory\size())
  stringBuffer\append(' Counted: ')
  stringBuffer\appendint(countedBasicArrayList\size())
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, commonStrings.GET_INSTANCE)
  newPartInterfaceArray = java_new_array(nil, self.list_pMakeCountedPartsSingletonArrayFactory\size())
  newSize = (newPartInterfaceArray.n or (#newPartInterfaceArray))
  for index = 0, newSize - 1
    newPartInterfaceArray[index + 1] = self.list_pMakeCountedPartsSingletonArrayFactory\get(index)
  return newPartInterfaceArray
MakeCountedPartsSingletonArrayFactory.instance_f = MakeCountedPartsSingletonArrayFactory.new()
return MakeCountedPartsSingletonArrayFactory

