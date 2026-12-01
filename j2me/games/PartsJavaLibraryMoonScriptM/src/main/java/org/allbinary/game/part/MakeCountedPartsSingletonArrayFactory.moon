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
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
MakeCountedPartsSingletonArrayFactory.__index = MakeCountedPartsSingletonArrayFactory
MakeCountedPartsSingletonArrayFactory.className = 'MakeCountedPartsSingletonArrayFactory'
MakeCountedPartsSingletonArrayFactory.javaClassName = 'org.allbinary.game.part.MakeCountedPartsSingletonArrayFactory'
MakeCountedPartsSingletonArrayFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.list = BasicArrayListUtil.getInstance()\getImmutableInstance()
  return
MakeCountedPartsSingletonArrayFactory._jinit = (self) ->
  MakeCountedPartsSingletonArrayFactory._init_fields(self)
  return self
MakeCountedPartsSingletonArrayFactory.new = ->
  return MakeCountedPartsSingletonArrayFactory._jinit(setmetatable({}, MakeCountedPartsSingletonArrayFactory))
MakeCountedPartsSingletonArrayFactory.getInstance = ->
  return MakeCountedPartsSingletonArrayFactory.instance_f
MakeCountedPartsSingletonArrayFactory.getUpdated = (partInterfaceArray) =>
  self.list = BasicArrayListD.new()
  for index = 0, (partInterfaceArray.n or (#partInterfaceArray)) - 1
    self.list\add(partInterfaceArray[index + 1])
  countedBasicArrayList = CountedPickedUpLayerInterfaceFactoryPool.getInstance()\getList()
  layerInterfaceFactoryInterface = nil
  size = countedBasicArrayList\size()
  for index = 0, size - 1
    layerInterfaceFactoryInterface = countedBasicArrayList.objectArray[index + 1]
    self.list\add(CountedLayerInterfaceFactoryPart.new(0, layerInterfaceFactoryInterface))
  stringBuffer = StringMaker.new()
  stringBuffer\append('Total Parts: ')
  stringBuffer\appendint(self.list\size())
  stringBuffer\append(' Counted: ')
  stringBuffer\appendint(countedBasicArrayList\size())
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(tostring(stringBuffer), self, commonStrings.GET_INSTANCE)
  newPartInterfaceArray = java_new_array(nil, self.list\size())
  newSize = (newPartInterfaceArray.n or (#newPartInterfaceArray))
  for index = 0, newSize - 1
    newPartInterfaceArray[index + 1] = self.list\get(index)
  return newPartInterfaceArray
MakeCountedPartsSingletonArrayFactory.instance_f = MakeCountedPartsSingletonArrayFactory.new()
return MakeCountedPartsSingletonArrayFactory

