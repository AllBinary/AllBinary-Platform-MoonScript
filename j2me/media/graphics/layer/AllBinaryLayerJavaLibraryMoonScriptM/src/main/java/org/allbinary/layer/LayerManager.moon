-- Generated Code Do Not Modify
-- package org.allbinary.layer
LayerManager = {}
package.loaded['org.allbinary.layer.LayerManager'] = LayerManager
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
LayerManager.__index = LayerManager
LayerManager.className = 'LayerManager'
LayerManager.javaClassName = 'org.allbinary.layer.LayerManager'
LayerManager._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.systemWrapper_pLayerManager = ABSystemWrapper.getInstance()
  self.tsUtil_pLayerManager = TsUtil.getInstance()
  if self.layerManagerLogging_pLayerManager == nil
    self.layerManagerLogging_pLayerManager = nil
  self.list_pLayerManager = BasicArrayListD.new()
  self.anyType_pLayerManager = SynchObject.new()
  return
LayerManager._jinit = (self, layerManagerLogging) ->
  LayerManager._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self.layerManagerLogging_pLayerManager = layerManagerLogging
  return self
LayerManager.new = (...) ->
  self = setmetatable({}, LayerManager)
  LayerManager._jinit(self, ...)
  return self
LayerManager.contains = (layerInterface) =>
  return self.list_pLayerManager\contains(layerInterface)
LayerManager.update = (layerInterface) =>
  had = self.list_pLayerManager\remove(layerInterface)
  if had
    nextLayerInterface = nil
    size = self.list_pLayerManager\size()
    for index = 0, size - 1
      nextLayerInterface = self.list_pLayerManager\get(index)
      if layerInterface\getZP() > nextLayerInterface\getZP()
        self.list_pLayerManager\addAt(index, layerInterface)
        return
    self.list_pLayerManager\add(layerInterface)
  return
LayerManager.insert = (layerInterface) =>
  nextLayerInterface = nil
  size = self.list_pLayerManager\size()
  for index = 0, size - 1
    nextLayerInterface = self.list_pLayerManager\get(index)
    if layerInterface\getZP() > nextLayerInterface\getZP()
      self\appendAt(layerInterface, index)
      return
  self\append(layerInterface)
  return
LayerManager.append = (layerInterface) =>
  self.layerManagerLogging_pLayerManager\append(layerInterface)
  self.list_pLayerManager\add(layerInterface)
  return
LayerManager.appendAt = (layerInterface, index) =>
  self.layerManagerLogging_pLayerManager\appendAt(layerInterface, index)
  self.list_pLayerManager\addAt(index, layerInterface)
  return
LayerManager.remove = (layerInterface) =>
  do
    self.layerManagerLogging_pLayerManager\remove(layerInterface)
    result = self.list_pLayerManager\remove(layerInterface)
    self.layerManagerLogging_pLayerManager\removeResult(self, layerInterface, result)
  return
LayerManager.getLayerAt = (index) =>
  return self.list_pLayerManager.objectArray[index + 1]
LayerManager.getSize = =>
  return self.list_pLayerManager\size()
LayerManager.cleanup = =>
  do
    self.list_pLayerManager\clear()
    self.layerManagerLogging_pLayerManager\clear()
    self.tsUtil_pLayerManager\gc()
    self.tsUtil_pLayerManager\gc()
  return
LayerManager.paint = (g, x, y) =>
  do
    comp = nil
    do
      index = self.list_pLayerManager\size()
      jm_fn_3 = ->
        java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        index = java_v
        return java_v
      while (jm_fn_3)() >= 0
        comp = self.list_pLayerManager.objectArray[index + 1]
        if (not rawequal(comp, nil)) and comp\isVisible()
          comp\paint(g)
  return
return LayerManager

