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
-- package org.allbinary.layer
LayerInterfaceFactory = {}
package.loaded['org.allbinary.layer.LayerInterfaceFactory'] = LayerInterfaceFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
Layer = java_lazy('org.allbinary.layer.Layer')
LayerInterfaceFactoryInterface = java_lazy('org.allbinary.layer.LayerInterfaceFactoryInterface')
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
LayerInterfaceFactory.__index = LayerInterfaceFactory
LayerInterfaceFactory.className = 'LayerInterfaceFactory'
LayerInterfaceFactory.javaClassName = 'org.allbinary.layer.LayerInterfaceFactory'
LayerInterfaceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.list = BasicArrayListUtil.getInstance()\getImmutableInstance()
  self.HASHTABLE_LABEL = 'Hashtable: '
  return
LayerInterfaceFactory._jinit = (self) ->
  LayerInterfaceFactory._init_fields(self)
  return self
LayerInterfaceFactory.new = ->
  return LayerInterfaceFactory._jinit(setmetatable({}, LayerInterfaceFactory))
LayerInterfaceFactory.getInstance = ->
  return LayerInterfaceFactory.SINGLETON
LayerInterfaceFactory.init = =>
  self.list = BasicArrayListD.new()
  return
LayerInterfaceFactory.getNexInstance = (hashtable, x, y, z) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(tostring(StringMaker.new()\append(self.HASHTABLE_LABEL)\append(StringUtil.getInstance()\toString(hashtable))), self, commonStrings.GET_INSTANCE)
  typeInteger = hashtable\get(Layer.ID)
  layerInterfaceFactoryInterface = self.list.objectArray[require('allbinary_java').number_value(typeInteger, 'intValue') - 1 + 1]
  return layerInterfaceFactoryInterface\getNextInstance(hashtable, x, y, z)
LayerInterfaceFactory.add = (layerInterfaceFactoryInterface) =>
  self.list\add(layerInterfaceFactoryInterface)
  return
LayerInterfaceFactory.SINGLETON = LayerInterfaceFactory.new()
return LayerInterfaceFactory

