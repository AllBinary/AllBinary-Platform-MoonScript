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
-- package org.allbinary.game.layer.special
CollidableDestroyableDamageableLayer = {}
package.loaded['org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer'] = CollidableDestroyableDamageableLayer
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
CollidableNeverCollideBehaviorFactory = java_lazy('org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory')
DamageableInterface = java_lazy('org.allbinary.game.combat.damage.DamageableInterface')
DestroyableInterface = java_lazy('org.allbinary.game.combat.destroy.DestroyableInterface')
DestroyedEvent = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEvent')
BasicGroupFactory = java_lazy('org.allbinary.game.identification.BasicGroupFactory')
Group = java_lazy('org.allbinary.game.identification.Group')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
CollidableCompositeLayer = require('org.allbinary.game.layer.CollidableCompositeLayer')
PickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface')
PickupBehavior = java_lazy('org.allbinary.game.layer.pickup.PickupBehavior')
PickupCompositeInterface = java_lazy('org.allbinary.game.layer.pickup.PickupCompositeInterface')
PartInterface = java_lazy('org.allbinary.game.part.PartInterface')
PartInterfaceUtil = java_lazy('org.allbinary.game.part.PartInterfaceUtil')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
SpecialGameInputInterface = require('org.allbinary.game.layer.special.SpecialGameInputInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
CollidableDestroyableDamageableLayer.__index = CollidableDestroyableDamageableLayer
CollidableDestroyableDamageableLayer.className = 'CollidableDestroyableDamageableLayer'
CollidableDestroyableDamageableLayer.javaClassName = 'org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer'
setmetatable(CollidableDestroyableDamageableLayer, {__index: CollidableCompositeLayer})
CollidableDestroyableDamageableLayer.java_implements = ' DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface '
CollidableDestroyableDamageableLayer.java_interfaces = ->
  return {DestroyableInterface, DamageableInterface, PickupCompositeInterface, SpecialGameInputInterface}
CollidableDestroyableDamageableLayer._init_fields = =>
  if self.groupInterface_pCollidableDestroyableDamageableLayer == nil
    self.groupInterface_pCollidableDestroyableDamageableLayer = nil
  if self.readyForExplosion_pCollidableDestroyableDamageableLayer == nil
    self.readyForExplosion_pCollidableDestroyableDamageableLayer = false
  if self.initWidth_pCollidableDestroyableDamageableLayer == nil
    self.initWidth_pCollidableDestroyableDamageableLayer = 0
  if self.initHeight_pCollidableDestroyableDamageableLayer == nil
    self.initHeight_pCollidableDestroyableDamageableLayer = 0
  if self.initX_pCollidableDestroyableDamageableLayer == nil
    self.initX_pCollidableDestroyableDamageableLayer = 0
  if self.initY_pCollidableDestroyableDamageableLayer == nil
    self.initY_pCollidableDestroyableDamageableLayer = 0
  if self.initZ_pCollidableDestroyableDamageableLayer == nil
    self.initZ_pCollidableDestroyableDamageableLayer = 0
  self.partInterfaceArrayP = PartInterfaceUtil.getZeroArray()
  if self.pickupBehavior_pCollidableDestroyableDamageableLayer == nil
    self.pickupBehavior_pCollidableDestroyableDamageableLayer = nil
  self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
  self.isDraggable = false
  self.isDragged = false
  self.isDropped = false
  return
CollidableDestroyableDamageableLayer.getNullInstance = ->
  if rawequal(CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, NullUtil.getInstance().NULL_OBJECT)
    CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = CollidableDestroyableDamageableLayer.new(BasicGroupFactory.getInstance().NONE_ARRAY, StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION)
  return CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER
CollidableDestroyableDamageableLayer._jinit = (self, groupInterface, name, layerInfo, viewPosition) ->
  java_super_init(CollidableCompositeLayer, self, name, layerInfo, viewPosition, CollidableNeverCollideBehaviorFactory.getInstance())
  CollidableDestroyableDamageableLayer._init_fields(self)
  self.initWidth_pCollidableDestroyableDamageableLayer = layerInfo\getWidth()
  self.initHeight_pCollidableDestroyableDamageableLayer = layerInfo\getHeight()
  self.groupInterface_pCollidableDestroyableDamageableLayer = groupInterface
  self.pickupBehavior_pCollidableDestroyableDamageableLayer = PickupBehavior.getNullInstance()
  return self
CollidableDestroyableDamageableLayer.new = (...) ->
  self = setmetatable({}, CollidableDestroyableDamageableLayer)
  CollidableDestroyableDamageableLayer._jinit(self, ...)
  return self
CollidableDestroyableDamageableLayer.initPosition = =>
  self\setPosition(self.initX_pCollidableDestroyableDamageableLayer, self.initY_pCollidableDestroyableDamageableLayer, self.initZ_pCollidableDestroyableDamageableLayer)
  return
java_overload(CollidableDestroyableDamageableLayer, 'initPosition', 0, nil, '')
CollidableDestroyableDamageableLayer.initPositionXYZ = (x, y, z) =>
  self.initX_pCollidableDestroyableDamageableLayer = x
  self.initY_pCollidableDestroyableDamageableLayer = y
  self.initZ_pCollidableDestroyableDamageableLayer = z
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'initPositionXYZ', 3, jm_fn_4, 'INT:,INT:,INT:')
CollidableDestroyableDamageableLayer.paint = (graphics) =>
  java_super(CollidableCompositeLayer, 'paint', 1)(self, graphics)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CollidableDestroyableDamageableLayer, 'paint', 1, jm_fn_5, 'ClassOrInterfaceType:Graphics')
CollidableDestroyableDamageableLayer.damage = (damage, damageType) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'damage', 2, jm_fn_6, 'INT:,INT:')
CollidableDestroyableDamageableLayer.getDamage = (damageType) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'getDamage', 1, jm_fn_7, 'INT:')
CollidableDestroyableDamageableLayer.isDestroyed = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(CollidableDestroyableDamageableLayer, 'isDestroyed', 0, nil, '')
CollidableDestroyableDamageableLayer.getGroupInterface = =>
  return self.groupInterface_pCollidableDestroyableDamageableLayer
java_overload(CollidableDestroyableDamageableLayer, 'getGroupInterface', 0, nil, '')
CollidableDestroyableDamageableLayer.setGroupInterface = (teamInterface) =>
  self.groupInterface_pCollidableDestroyableDamageableLayer = teamInterface
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(CollidableDestroyableDamageableLayer, 'setGroupInterface', 1, jm_fn_8, 'ArrayType:[ClassOrInterfaceType:Group')
CollidableDestroyableDamageableLayer.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  self.allBinaryGameLayerManagerP = allBinaryGameLayerManager
  if rawequal(self.allBinaryGameLayerManagerP, nil)
    error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(CollidableDestroyableDamageableLayer, 'setAllBinaryGameLayerManager', 1, jm_fn_9, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
CollidableDestroyableDamageableLayer.isReadyForExplosion = =>
  return self.readyForExplosion_pCollidableDestroyableDamageableLayer
java_overload(CollidableDestroyableDamageableLayer, 'isReadyForExplosion', 0, nil, '')
CollidableDestroyableDamageableLayer.setReadyForExplosion = (isReadyForExplosion) =>
  self.readyForExplosion_pCollidableDestroyableDamageableLayer = isReadyForExplosion
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(CollidableDestroyableDamageableLayer, 'setReadyForExplosion', 1, jm_fn_10, 'BOOLEAN:')
CollidableDestroyableDamageableLayer.getInitWidth = =>
  return self.initWidth_pCollidableDestroyableDamageableLayer
java_overload(CollidableDestroyableDamageableLayer, 'getInitWidth', 0, nil, '')
CollidableDestroyableDamageableLayer.getInitHeight = =>
  return self.initHeight_pCollidableDestroyableDamageableLayer
java_overload(CollidableDestroyableDamageableLayer, 'getInitHeight', 0, nil, '')
CollidableDestroyableDamageableLayer.getInitX = =>
  return self.initX_pCollidableDestroyableDamageableLayer
java_overload(CollidableDestroyableDamageableLayer, 'getInitX', 0, nil, '')
CollidableDestroyableDamageableLayer.getInitY = =>
  return self.initY_pCollidableDestroyableDamageableLayer
java_overload(CollidableDestroyableDamageableLayer, 'getInitY', 0, nil, '')
CollidableDestroyableDamageableLayer.up = =>
  return
java_overload(CollidableDestroyableDamageableLayer, 'up', 0, nil, '')
CollidableDestroyableDamageableLayer.down = =>
  return
java_overload(CollidableDestroyableDamageableLayer, 'down', 0, nil, '')
CollidableDestroyableDamageableLayer.right = =>
  return
java_overload(CollidableDestroyableDamageableLayer, 'right', 0, nil, '')
CollidableDestroyableDamageableLayer.left = =>
  return
java_overload(CollidableDestroyableDamageableLayer, 'left', 0, nil, '')
CollidableDestroyableDamageableLayer.strafeLeft = =>
  return
java_overload(CollidableDestroyableDamageableLayer, 'strafeLeft', 0, nil, '')
CollidableDestroyableDamageableLayer.strafeRight = =>
  return
java_overload(CollidableDestroyableDamageableLayer, 'strafeRight', 0, nil, '')
CollidableDestroyableDamageableLayer.fire = (layerManager, gameKeyEvent) =>
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
  java_overload(CollidableDestroyableDamageableLayer, 'fire', 2, jm_fn_11, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
CollidableDestroyableDamageableLayer.special1 = (layerManager, gameKeyEvent) =>
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
  java_overload(CollidableDestroyableDamageableLayer, 'special1', 2, jm_fn_12, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
CollidableDestroyableDamageableLayer.special2 = (layerManager, gameKeyEvent) =>
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
  java_overload(CollidableDestroyableDamageableLayer, 'special2', 2, jm_fn_13, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
CollidableDestroyableDamageableLayer.special3 = (layerManager, gameKeyEvent) =>
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
  java_overload(CollidableDestroyableDamageableLayer, 'special3', 2, jm_fn_14, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
CollidableDestroyableDamageableLayer.special4 = (layerManager, gameKeyEvent) =>
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
  java_overload(CollidableDestroyableDamageableLayer, 'special4', 2, jm_fn_15, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
CollidableDestroyableDamageableLayer.special5 = (layerManager, gameKeyEvent) =>
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
  java_overload(CollidableDestroyableDamageableLayer, 'special5', 2, jm_fn_16, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
CollidableDestroyableDamageableLayer.upAnalog = (yAnalogValue) =>
  return
do
  jm_fn_17 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'upAnalog', 1, jm_fn_17, 'INT:')
CollidableDestroyableDamageableLayer.downAnalog = (yAnalogValue) =>
  return
do
  jm_fn_18 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'downAnalog', 1, jm_fn_18, 'INT:')
CollidableDestroyableDamageableLayer.rightAnalog = (xAnalogValue) =>
  return
do
  jm_fn_19 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'rightAnalog', 1, jm_fn_19, 'INT:')
CollidableDestroyableDamageableLayer.leftAnalog = (xAnalogValue) =>
  return
do
  jm_fn_20 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'leftAnalog', 1, jm_fn_20, 'INT:')
CollidableDestroyableDamageableLayer.rightTrigger = (layerManager, gameKeyEvent, xAnalogValue) =>
  return
do
  jm_fn_21 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent')) and type(java_a3) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'rightTrigger', 3, jm_fn_21, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent,INT:')
CollidableDestroyableDamageableLayer.leftTrigger = (layerManager, gameKeyEvent, xAnalogValue) =>
  return
do
  jm_fn_22 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent')) and type(java_a3) == 'number'
  java_overload(CollidableDestroyableDamageableLayer, 'leftTrigger', 3, jm_fn_22, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent,INT:')
CollidableDestroyableDamageableLayer.onDestroyed = (destroyedEvent) =>
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DestroyedEvent'))
  java_overload(CollidableDestroyableDamageableLayer, 'onDestroyed', 1, jm_fn_23, 'ClassOrInterfaceType:DestroyedEvent')
CollidableDestroyableDamageableLayer.getPickupBehavior = =>
  return self.pickupBehavior_pCollidableDestroyableDamageableLayer
java_overload(CollidableDestroyableDamageableLayer, 'getPickupBehavior', 0, nil, '')
CollidableDestroyableDamageableLayer.setPickupBehavior = (pickupBehavior) =>
  self.pickupBehavior_pCollidableDestroyableDamageableLayer = pickupBehavior
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PickupBehavior'))
  java_overload(CollidableDestroyableDamageableLayer, 'setPickupBehavior', 1, jm_fn_24, 'ClassOrInterfaceType:PickupBehavior')
CollidableDestroyableDamageableLayer.addPart = (pickedUpLayerInterfaceFactoryInterface) =>
  return
do
  jm_fn_25 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PickedUpLayerInterfaceFactoryInterface'))
  java_overload(CollidableDestroyableDamageableLayer, 'addPart', 1, jm_fn_25, 'ClassOrInterfaceType:PickedUpLayerInterfaceFactoryInterface')
CollidableDestroyableDamageableLayer.setPartInterfaceArray = (partInterfaceArray) =>
  self.partInterfaceArrayP = partInterfaceArray
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(CollidableDestroyableDamageableLayer, 'setPartInterfaceArray', 1, jm_fn_26, 'ArrayType:[ClassOrInterfaceType:PartInterface')
CollidableDestroyableDamageableLayer.getPartInterfaceArray = =>
  return self.partInterfaceArrayP
java_overload(CollidableDestroyableDamageableLayer, 'getPartInterfaceArray', 0, nil, '')
CollidableDestroyableDamageableLayer.toStringAppend = (stringBuffer) =>
  commonSeps = CommonSeps.getInstance()
  positionStrings = PositionStrings.getInstance()
  java_super(CollidableCompositeLayer, 'toStringAppend', 1)(self, stringBuffer)
  stringBuffer\append(commonSeps.NEW_LINE)
  groupInterfaceArray = self\getGroupInterface()
  size = (groupInterfaceArray.n or (#groupInterfaceArray))
  for index = 0, size - 1
    stringBuffer\append(require('allbinary_java').to_string(groupInterfaceArray[index + 1]))
    stringBuffer\append(commonSeps.COMMA)
  pickupBehavior = self\getPickupBehavior()
  if not rawequal(pickupBehavior, nil)
    stringBuffer\append(commonSeps.NEW_LINE)
    stringBuffer\append(require('allbinary_java').to_string(pickupBehavior))
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(CollidableDestroyableDamageableLayer.READYFOREXPLOSION)
  stringBuffer\appendboolean(self.readyForExplosion_pCollidableDestroyableDamageableLayer)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(self.commonStrings.INIT)
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.X_LABEL)
  stringBuffer\appendint(self.initX_pCollidableDestroyableDamageableLayer)
  stringBuffer\append(positionStrings.Y_LABEL)
  stringBuffer\appendint(self.initX_pCollidableDestroyableDamageableLayer)
  stringBuffer\append(positionStrings.Z_LABEL)
  stringBuffer\appendint(self.initZ_pCollidableDestroyableDamageableLayer)
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StringMaker'))
  java_overload(CollidableDestroyableDamageableLayer, 'toStringAppend', 1, jm_fn_27, 'ClassOrInterfaceType:StringMaker')
CollidableDestroyableDamageableLayer.toString = =>
  stringBuffer = StringMaker.new()
  self\toStringAppend(stringBuffer)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(CollidableDestroyableDamageableLayer, 'toString', 0, nil, '')
CollidableDestroyableDamageableLayer.__tostring = (self) ->
  return self\toString()
CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = NullUtil.getInstance().NULL_OBJECT
CollidableDestroyableDamageableLayer.READYFOREXPLOSION = 'ReadyForExplosion: '
return CollidableDestroyableDamageableLayer

