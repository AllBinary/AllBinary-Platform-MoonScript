-- Generated Code Do Not Modify
-- package org.allbinary.layer
LayerManager = {}
package.loaded['org.allbinary.layer.LayerManager'] = LayerManager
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
TsUtil = java_lazy('org.allbinary.TsUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SynchObject = java_lazy('org.allbinary.thread.SynchObject')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ABSystemWrapper = java_lazy('org.allbinary.logic.ABSystemWrapper')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
Layer = java_lazy('org.allbinary.layer.Layer')
LayerManagerLoggingBase = java_lazy('org.allbinary.layer.LayerManagerLoggingBase')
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
LayerManager.__index = LayerManager
LayerManager.className = 'LayerManager'
LayerManager.javaClassName = 'org.allbinary.layer.LayerManager'
LayerManager._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.systemWrapper = ABSystemWrapper.getInstance()
  self.tsUtil = TsUtil.getInstance()
  if self.layerManagerLogging == nil
    self.layerManagerLogging = nil
  self.list = BasicArrayListD.new()
  self.anyType = SynchObject.new()
  return
LayerManager._jinit = (self, layerManagerLogging) ->
  LayerManager._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self.layerManagerLogging = layerManagerLogging
  return self
LayerManager.new = (...) ->
  self = setmetatable({}, LayerManager)
  LayerManager._jinit(self, ...)
  return self
LayerManager.contains = (layerInterface) =>
  return self.list\contains(layerInterface)
LayerManager.update = (layerInterface) =>
  had = self.list\remove(layerInterface)
  if had
    nextLayerInterface = nil
    size = self.list\size()
    for index = 0, size - 1
      nextLayerInterface = self.list\get(index)
      if layerInterface\getZP() > nextLayerInterface\getZP()
        self.list\addAt(index, layerInterface)
        return
    self.list\add(layerInterface)
  return
LayerManager.insert = (layerInterface) =>
  nextLayerInterface = nil
  size = self.list\size()
  for index = 0, size - 1
    nextLayerInterface = self.list\get(index)
    if layerInterface\getZP() > nextLayerInterface\getZP()
      self\appendAt(layerInterface, index)
      return
  self\append(layerInterface)
  return
LayerManager.append = (layerInterface) =>
  self.layerManagerLogging\append(layerInterface)
  self.list\add(layerInterface)
  return
LayerManager.appendAt = (layerInterface, index) =>
  self.layerManagerLogging\appendAt(layerInterface, index)
  self.list\addAt(index, layerInterface)
  return
LayerManager.remove = (layerInterface) =>
  do
    self.layerManagerLogging\remove(layerInterface)
    result = self.list\remove(layerInterface)
    self.layerManagerLogging\removeResult(self, layerInterface, result)
  return
LayerManager.getLayerAt = (index) =>
  return self.list.objectArray[index + 1]
LayerManager.getSize = =>
  return self.list\size()
LayerManager.cleanup = =>
  do
    self.list\clear()
    self.layerManagerLogging\clear()
    self.tsUtil\gc()
    self.tsUtil\gc()
  return
LayerManager.paint = (g, x, y) =>
  do
    comp = nil
    do
      index = self.list\size()
      jm_fn_3 = ->
        index = index - 1
        return index
      while (jm_fn_3)() >= 0
        comp = self.list.objectArray[index + 1]
        if (not rawequal(comp, nil)) and comp\isVisible()
          comp\paint(g)
  return
return LayerManager

