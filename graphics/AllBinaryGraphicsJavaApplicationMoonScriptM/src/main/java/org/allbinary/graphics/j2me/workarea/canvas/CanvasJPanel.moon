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
-- package org.allbinary.graphics.j2me.workarea.canvas
CanvasJPanel = {}
package.loaded['org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel'] = CanvasJPanel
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
Color = java_lazy('java.awt.Color')
Dimension = java_lazy('java.awt.Dimension')
Graphics = java_lazy('java.awt.Graphics')
HashMap = java_lazy('java.util.HashMap')
DefaultMutableTreeNode = java_lazy('javax.swing.tree.DefaultMutableTreeNode')
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
VectorExplosionGenerator = java_lazy('org.allbinary.animation.VectorExplosionGenerator')
VectorMirrorGenerator = java_lazy('org.allbinary.animation.VectorMirrorGenerator')
VectorCenterGenerator = java_lazy('org.allbinary.animation.vector.VectorCenterGenerator')
GameInputStrings = java_lazy('org.allbinary.game.input.GameInputStrings')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
GraphicsException = java_lazy('org.allbinary.graphics.j2me.GraphicsException')
StatusFactory = java_lazy('org.allbinary.graphics.j2me.StatusFactory')
WorkAreaJTreeJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel')
GraphicItemFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory')
GraphicItemInterface = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
MouseStrings = java_lazy('org.allbinary.graphics.j2me.workarea.tools.MouseStrings')
Points = java_lazy('org.allbinary.graphics.j2me.workarea.tools.Points')
ToolFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.ToolFactory')
MyGraphicItemEvent = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent')
MyGraphicItemEventListener = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener')
MyGraphicItemEventService = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService')
RandomRotationFactory = java_lazy('org.allbinary.graphics.pipeline.RandomRotationFactory')
LOGGING = java_lazy('org.allbinary.log.LOGGING')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
GuiLog = java_lazy('org.allbinary.logic.communication.log.GuiLog')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Node = java_lazy('org.w3c.dom.Node')
GridLayout = java_lazy('java.awt.GridLayout')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
KeyListener = java_lazy('java.awt.event.KeyListener')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
MouseListener = java_lazy('java.awt.event.MouseListener')
MouseMotionListener = java_lazy('java.awt.event.MouseMotionListener')
JPanel = java_lazy('javax.swing.JPanel')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
CanvasTreeLabel = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel')
Grid = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.Grid')
IntegerDimension = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension')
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
CanvasJPanel.__index = CanvasJPanel
CanvasJPanel.className = 'CanvasJPanel'
CanvasJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel'
setmetatable(CanvasJPanel, {__index: JPanel})
CanvasJPanel.java_implements = ' MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener '
CanvasJPanel.java_interfaces = ->
  return {MouseListener, MouseMotionListener, KeyListener, MyGraphicItemEventListener}
CanvasJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.guiLog_pCanvasJPanel = GuiLog.getInstance()
  self.gameInputStrings_pCanvasJPanel = GameInputStrings.getInstance()
  self.selectedTool_pCanvasJPanel = nil
  if self.graphicItemHashMap_pCanvasJPanel == nil
    self.graphicItemHashMap_pCanvasJPanel = nil
  if self.canvasDimension_pCanvasJPanel == nil
    self.canvasDimension_pCanvasJPanel = nil
  self.angle_pCanvasJPanel = 0.0
  if self.canvasTreeNode_pCanvasJPanel == nil
    self.canvasTreeNode_pCanvasJPanel = nil
  if self.frameLabel_pCanvasJPanel == nil
    self.frameLabel_pCanvasJPanel = nil
  if self.workAreaJTreeJPanel_pCanvasJPanel == nil
    self.workAreaJTreeJPanel_pCanvasJPanel = nil
  if self.grid_pCanvasJPanel == nil
    self.grid_pCanvasJPanel = nil
  return
CanvasJPanel._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 4
    return CanvasJPanel._new4(self, ...)
  elseif count == 3
    return CanvasJPanel._new3(self, ...)
  error('No constructor of CanvasJPanel takes ' .. count .. ' arguments')
  return
CanvasJPanel.new = (...) ->
  self = setmetatable({}, CanvasJPanel)
  CanvasJPanel._jinit(self, ...)
  return self
CanvasJPanel._new4 = (self, workAreaJTreeJPanel, dimension, x, y) ->
  java_super_init(JPanel, self)
  CanvasJPanel._init_fields(self)
  self.grid_pCanvasJPanel = Grid.new()
  jm_fn_3 = ->
    self.workAreaJTreeJPanel_pCanvasJPanel = workAreaJTreeJPanel
    self\initComponents()
    self\initMyComponents()
    self\setSize(dimension)
    self\setCanvasSize(x, y)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LOGGING.contains(LOGGING.GRAPHICSCREATION)
        self.guiLog_pCanvasJPanel\put('Constructor Error', self, 'contructor', e)
  if not try_ok
    error(try_error, 0)
  return self
CanvasJPanel._new3 = (self, workAreaJTreeJPanel, dimension, canvasDom) ->
  java_super_init(JPanel, self)
  CanvasJPanel._init_fields(self)
  self.grid_pCanvasJPanel = Grid.new(canvasDom\getGrid())
  jm_fn_4 = ->
    self.workAreaJTreeJPanel_pCanvasJPanel = workAreaJTreeJPanel
    self\initComponents()
    self\initMyComponents()
    self\setSize(dimension)
    self\setCanvasSize(canvasDom\getDimension()\getWidth(), canvasDom\getDimension()\getHeight())
    self.graphicItemHashMap_pCanvasJPanel = canvasDom\getGraphicItemHashMap()
    graphicItemArray = self.graphicItemHashMap_pCanvasJPanel\keySet()\toArray()
    size = (graphicItemArray.n or (#graphicItemArray))
    for index = 0, size - 1
      graphicItemTreeNode = graphicItemArray[index + 1]
      self.canvasTreeNode_pCanvasJPanel\add(graphicItemTreeNode)
    self\repaint()
    self\setAngle(canvasDom\getAngle())
    self.workAreaJTreeJPanel_pCanvasJPanel\updateTree()
    self.workAreaJTreeJPanel_pCanvasJPanel\expand()
    self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LOGGING.contains(LOGGING.GRAPHICSCREATION)
        self.guiLog_pCanvasJPanel\put('Constructor Error', self, 'contructor', e)
  if not try_ok
    error(try_error, 0)
  return self
CanvasJPanel.initMyComponents = =>
  self.frameLabel_pCanvasJPanel = CanvasTreeLabel.new('FrameLabel' .. require('allbinary_java').to_string(require('allbinary_java').to_string(CanvasJPanel.frame)))
  self.canvasTreeNode_pCanvasJPanel = DefaultMutableTreeNode.new(self.frameLabel_pCanvasJPanel)
  CanvasJPanel.frame = (((CanvasJPanel.frame + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.workAreaJTreeJPanel_pCanvasJPanel\add(self\getTreeNode())
  self.graphicItemHashMap_pCanvasJPanel = StdUtil.getInstance()\createHashMap()
  self.grid_pCanvasJPanel.grid = PointFactory.getInstance()\createXY(0, 0)
  self\setCanvasDimension(IntegerDimension.new(0, 0))
  self.selectedTool_pCanvasJPanel = nil
  self\addKeyListener(self)
  self\addMouseListener(self)
  self\addMouseMotionListener(self)
  MyGraphicItemEventService.addListener(self)
  return
java_overload(CanvasJPanel, 'initMyComponents', 0, nil, '')
CanvasJPanel.getTreeNode = =>
  return self.canvasTreeNode_pCanvasJPanel
java_overload(CanvasJPanel, 'getTreeNode', 0, nil, '')
CanvasJPanel.initComponents = =>
  self\setLayout(GridLayout.new(1, 1))
  return
java_overload(CanvasJPanel, 'initComponents', 0, nil, '')
CanvasJPanel.setCanvasSize = (x, y) =>
  self.grid_pCanvasJPanel.isGridPossible_f = true
  if x <= 0
    self.grid_pCanvasJPanel.isGridPossible_f = false
    error(GraphicsException.new('X Size Error: ' .. require('allbinary_java').to_string(x), self, 'setWorkAreaSize'), 0)
  if y <= 0
    self.grid_pCanvasJPanel.isGridPossible_f = false
    error(GraphicsException.new('Y Size Error: ' .. require('allbinary_java').to_string(y), self, 'setWorkAreaSize'), 0)
  if x > self\getWidth()
    self.grid_pCanvasJPanel.isGridPossible_f = false
  if y > self\getHeight()
    self.grid_pCanvasJPanel.isGridPossible_f = false
  self\setCanvasDimension(IntegerDimension.new(x, y))
  self.grid_pCanvasJPanel.isChanged = true
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CanvasJPanel, 'setCanvasSize', 2, jm_fn_5, 'INT:,INT:')
CanvasJPanel.setGrid_j1 = (point) =>
  self\setGrid(point\getX(), point\getY())
  return
CanvasJPanel.setGrid_j2 = (xSize, ySize) =>
  jm_fn_6 = ->
    if xSize >= java_idiv(self\getCanvasDimension()\getWidth(), 2) or xSize < 1
      error(GraphicsException.new('X Size Error: ' .. require('allbinary_java').to_string(xSize) .. ' WorkArea X: ' .. require('allbinary_java').to_string(self\getCanvasDimension()\getWidth()), self, 'setGrid'), 0)
    if ySize >= java_idiv(self\getCanvasDimension()\getHeight(), 2) or ySize < 1
      error(GraphicsException.new('Y Size Error' .. require('allbinary_java').to_string(ySize) .. ' WorkArea Y: ' .. require('allbinary_java').to_string(self\getCanvasDimension()\getHeight()), self, 'setGrid'), 0)
    self.grid_pCanvasJPanel.grid = PointFactory.getInstance()\createXY(xSize, ySize)
    self.grid_pCanvasJPanel.isChanged = true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
  if not try_ok
    error(try_error, 0)
  return
CanvasJPanel.setGrid = (...) =>
  count = select('#', ...)
  if count == 1
    return self\setGrid_j1(...)
  if count == 2
    return self\setGrid_j2(...)
  parent = getmetatable(CanvasJPanel).__index
  if parent.setGrid
    return parent.setGrid(self, ...)
  error('No method setGrid takes ' .. count .. ' arguments')
  return
CanvasJPanel.setGrid__jdispatcher = CanvasJPanel.setGrid
CanvasJPanel.setDefaultGrid = =>
  xPixelsPerWorkAreaPixel = java_ldiv(self\getWidth(), self\getCanvasDimension()\getWidth())
  yPixelsPerWorkAreaPixel = java_ldiv(self\getHeight(), self\getCanvasDimension()\getHeight())
  self\setGrid(1, 1)
  self.grid_pCanvasJPanel.isChanged = true
  return
java_overload(CanvasJPanel, 'setDefaultGrid', 0, nil, '')
CanvasJPanel.getAngle = =>
  return self.angle_pCanvasJPanel
java_overload(CanvasJPanel, 'getAngle', 0, nil, '')
CanvasJPanel.setAngle = (angle) =>
  angle = angle + 0.0
  self.angle_pCanvasJPanel = angle
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CanvasJPanel, 'setAngle', 1, jm_fn_7, 'DOUBLE:')
CanvasJPanel.addAngle = (angle) =>
  angle = angle + 0.0
  self\setAngle(self.angle_pCanvasJPanel + angle)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CanvasJPanel, 'addAngle', 1, jm_fn_8, 'DOUBLE:')
CanvasJPanel.explodeAll = =>
  newPoints = BasicArrayListD.new()
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    graphicItemNode = graphicItemArray[index + 1]
    graphicItem = self\getGraphicItemHashMap()\get(graphicItemNode)
    if rawequal(graphicItem\getName(), LinesGraphicItem.getStaticName())
      while graphicItem\getPointsInterface()\getSize() > 2
        newGraphicItem = GraphicItemFactory.getInstance()\getInstance(graphicItem\getName())\getInstance(self)
        pointOne = GPoint.getInstance(graphicItem\removePoint())
        pointTwo = GPoint.getInstance(graphicItem\removePoint())
        if (not rawequal(pointOne, nil)) and (not rawequal(pointTwo, nil))
          newGraphicItem\addPoint(pointOne)
          newGraphicItem\addPoint(pointTwo)
        newPoints\add(newGraphicItem)
  size2 = newPoints\size()
  for index = 0, size2 - 1
    newGraphicItem = newPoints\get(index)
    self.canvasTreeNode_pCanvasJPanel\add(newGraphicItem\getTreeNode())
    self\getGraphicItemHashMap()\put(newGraphicItem\getTreeNode(), newGraphicItem)
  self.workAreaJTreeJPanel_pCanvasJPanel\updateTree()
  self.workAreaJTreeJPanel_pCanvasJPanel\expand()
  self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
  return
java_overload(CanvasJPanel, 'explodeAll', 0, nil, '')
CanvasJPanel.explode = (howMuch, explosionType) =>
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = self\getGraphicItemHashMap()\get(graphicItemArray[index + 1])
    basicArrayList = VectorExplosionGenerator.getInstance()\createList(item\getPointsInterface()\getPoints(), howMuch, VectorExplosionGenerator.getInstance().RANDOM)
    newPoints = Points.new()
    newPoints\addPoints(basicArrayList)
    item\setPointsInterface(newPoints)
    angleDelta = RandomRotationFactory.getInstance()\getNextRandomAngle(howMuch)
    item\setAngle(angleDelta)
  self\repaint()
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CanvasJPanel, 'explode', 2, jm_fn_9, 'INT:,INT:')
CanvasJPanel.mirror = =>
  width = self\getCanvasDimension()\getWidth()
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = self\getGraphicItemHashMap()\get(graphicItemArray[index + 1])
    basicArrayList = VectorMirrorGenerator.getInstance()\getInstance(item\getPointsInterface()\getPoints(), width)
    newPoints = Points.new()
    newPoints\addPoints(basicArrayList)
    item\setPointsInterface(newPoints)
  self\repaint()
  return
java_overload(CanvasJPanel, 'mirror', 0, nil, '')
CanvasJPanel.center = =>
  VectorCenterGenerator.new()\transform(self\getGraphicItemHashMap())
  self\repaint()
  return
java_overload(CanvasJPanel, 'center', 0, nil, '')
CanvasJPanel.setNewTool = =>
  jm_fn_10 = ->
    StatusFactory.getInstance()\setStatus('Tool Selected')
    self.selectedTool_pCanvasJPanel = ToolFactory.getInstance()\getSelectedToolFactory()\getInstance(self)
    newNode = self.selectedTool_pCanvasJPanel\getTreeNode()
    self\getGraphicItemHashMap()\put(newNode, self.selectedTool_pCanvasJPanel)
    self.canvasTreeNode_pCanvasJPanel\add(newNode)
    if rawequal(self\getSelectedTool(), nil)
      error(GraphicsException.new('No Tool Selected', self, 'setSelectedTool'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
  if not try_ok
    error(try_error, 0)
  return
java_overload(CanvasJPanel, 'setNewTool', 0, nil, '')
CanvasJPanel.duplicateGraphicItem = (graphicItem) =>
  graphicItemClone = graphicItem\duplicate()
  self\getGraphicItemHashMap()\put(graphicItemClone\getTreeNode(), graphicItemClone)
  self.canvasTreeNode_pCanvasJPanel\add(graphicItemClone\getTreeNode())
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GraphicItemInterface'))
  java_overload(CanvasJPanel, 'duplicateGraphicItem', 1, jm_fn_11, 'ClassOrInterfaceType:GraphicItemInterface')
CanvasJPanel.duplicateGraphicItemHashMap = (hashMap) =>
  mutableTreeNodeArray = hashMap\keySet()\toArray()
  size = (mutableTreeNodeArray.n or (#mutableTreeNodeArray))
  for index = 0, size - 1
    treeNode = mutableTreeNodeArray[index + 1]
    graphicItem = hashMap\get(treeNode)
    self\duplicateGraphicItem(graphicItem)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(CanvasJPanel, 'duplicateGraphicItemHashMap', 1, jm_fn_12, 'ClassOrInterfaceType:HashMap')
CanvasJPanel.getGraphicItemHashMap = =>
  return self.graphicItemHashMap_pCanvasJPanel
java_overload(CanvasJPanel, 'getGraphicItemHashMap', 0, nil, '')
CanvasJPanel.getXPixelsPerWorkAreaPixel = =>
  x = java_ldiv(self\getGrid().grid\getX() * (self\getWidth() - 10), self\getCanvasDimension()\getWidth())
  if rawequal(self\getGrid()\getZoom(), 1)
    return 1
  else
    return x
  return
java_overload(CanvasJPanel, 'getXPixelsPerWorkAreaPixel', 0, nil, '')
CanvasJPanel.getYPixelsPerWorkAreaPixel = =>
  y = java_ldiv(self\getGrid().grid\getY() * (self\getHeight() - 10), self\getCanvasDimension()\getHeight())
  if rawequal(self\getGrid()\getZoom(), 1)
    return 1
  else
    return y
  return
java_overload(CanvasJPanel, 'getYPixelsPerWorkAreaPixel', 0, nil, '')
CanvasJPanel.getSelectedTool = =>
  return self.selectedTool_pCanvasJPanel
java_overload(CanvasJPanel, 'getSelectedTool', 0, nil, '')
CanvasJPanel.drawItems = (graphics) =>
  angleDouble = self.angle_pCanvasJPanel
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = self\getGraphicItemHashMap()\get(graphicItemArray[index + 1])
    item\paint(graphics, angleDouble, self\getCanvasDimension(), self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CanvasJPanel, 'drawItems', 1, jm_fn_13, 'ClassOrInterfaceType:Graphics')
CanvasJPanel.drawGrid = (graphics) =>
  xAdjust = java_ldiv((java_irem(self\getWidth(), self\getXPixelsPerWorkAreaPixel())), 2)
  yAdjust = java_ldiv((java_irem(self\getHeight(), self\getYPixelsPerWorkAreaPixel())), 2)
  xLeft = xAdjust
  yUpper = yAdjust
  xRight = (((self\getWidth() - xAdjust) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  yLower = (((self\getHeight() - yAdjust) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  graphics\setColor(CanvasJPanel.gridColor)
  do
    value = yAdjust
    while value <= self\getHeight() - yAdjust
      graphics\drawLine(xLeft, value, xRight, value)
      value = (((value + (self\getYPixelsPerWorkAreaPixel())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  do
    value = xAdjust
    while value <= self\getWidth() - xAdjust
      graphics\drawLine(value, yUpper, value, yLower)
      value = (((value + (self\getYPixelsPerWorkAreaPixel())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CanvasJPanel, 'drawGrid', 1, jm_fn_14, 'ClassOrInterfaceType:Graphics')
CanvasJPanel.paint = (graphics) =>
  jm_fn_15 = ->
    if self\getGrid().isChanged
      graphics\setColor(CanvasJPanel.backgroundColor)
      graphics\fillRect(0, 0, self\getWidth(), self\getHeight())
      if self\getGrid()\getZoom() > 2 and self\getGrid().isGridOn_f and self\getGrid().isGridPossible_f
        self\setDefaultGrid()
        self\drawGrid(graphics)
      self\drawItems(graphics)
      graphics\drawString(require('allbinary_java').to_string(self\getAngle()), self\getWidth() - 75, self\getHeight() - 15)
      self.grid_pCanvasJPanel.isChanged = false
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CanvasJPanel, 'paint', 1, jm_fn_16, 'ClassOrInterfaceType:Graphics')
CanvasJPanel.repaint = =>
  if not rawequal(self.grid_pCanvasJPanel, nil)
    self.grid_pCanvasJPanel.isChanged = true
  java_super(JPanel, 'repaint', 0)(self)
  return
java_overload(CanvasJPanel, 'repaint', 0, nil, '')
CanvasJPanel.toDom = =>
  return CanvasDom.new(self)\toDom()
java_overload(CanvasJPanel, 'toDom', 0, nil, '')
CanvasJPanel.changed = =>
  self.grid_pCanvasJPanel.isChanged = true
  return
java_overload(CanvasJPanel, 'changed', 0, nil, '')
CanvasJPanel.mouseClicked = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_CLICKED_LABEL + self\logMouseEvent(mouseEvent))
  if (not rawequal(self\getSelectedTool(), nil)) and self\getSelectedTool()\isActive()
    graphicItem = self\getSelectedTool()
    graphicItem\mouseClicked(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  else
    self\setNewTool()
    graphicItem = self\getSelectedTool()
    if not rawequal(graphicItem, nil)
      graphicItem\mouseClicked(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self.grid_pCanvasJPanel.isChanged = true
  self\repaint()
  self.workAreaJTreeJPanel_pCanvasJPanel\updateTree()
  self.workAreaJTreeJPanel_pCanvasJPanel\expand()
  self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseClicked', 1, jm_fn_17, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.mouseEntered = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(self\logMouseEvent(mouseEvent))
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseEntered', 1, jm_fn_18, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.mouseExited = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(self\logMouseEvent(mouseEvent))
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseExited', 1, jm_fn_19, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.mousePressed = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_PRESSED_LABEL + self\logMouseEvent(mouseEvent))
  if not rawequal(self\getSelectedTool(), nil)
    graphicItem = self\getSelectedTool()
    graphicItem\mousePressed(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid_pCanvasJPanel.isChanged = true
  self\repaint()
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mousePressed', 1, jm_fn_20, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.mouseReleased = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_RELEASED_LABEL + self\logMouseEvent(mouseEvent))
  graphicItem = self\getSelectedTool()
  if not rawequal(graphicItem, nil)
    graphicItem\mouseReleased(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid_pCanvasJPanel.isChanged = true
  self\repaint()
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseReleased', 1, jm_fn_21, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.mouseDragged = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_DRAGGED_LABEL + self\logMouseEvent(mouseEvent))
  graphicItem = self\getSelectedTool()
  if not rawequal(graphicItem, nil)
    graphicItem\mouseDragged(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid_pCanvasJPanel.isChanged = true
  self\repaint()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseDragged', 1, jm_fn_22, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.mouseMoved = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_MOVED_LABEL + self\logMouseEvent(mouseEvent))
  if (not rawequal(self\getSelectedTool(), nil)) and self\getSelectedTool()\isActive()
    graphicItem = self\getSelectedTool()
    graphicItem\mouseMoved(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid_pCanvasJPanel.isChanged = true
  self\repaint()
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseMoved', 1, jm_fn_23, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.logMouseEvent = (mouseEvent) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(PositionStrings.getInstance().X_LABEL)
  stringBuffer\appendint(java_int(java_div(mouseEvent\getX(), self\getXPixelsPerWorkAreaPixel())))
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(PositionStrings.getInstance().Y_LABEL)
  stringBuffer\appendint(java_int(java_div(mouseEvent\getY(), self\getYPixelsPerWorkAreaPixel())))
  return require('allbinary_java').to_string(stringBuffer)
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'logMouseEvent', 1, jm_fn_24, 'ClassOrInterfaceType:MouseEvent')
CanvasJPanel.keyPressed = (keyEvent) =>
  StatusFactory.getInstance()\setStatus('Key Pressed')
  jm_fn_25 = ->
    graphicItemArray = self.graphicItemHashMap_pCanvasJPanel\keySet()\toArray()
    size = (graphicItemArray.n or (#graphicItemArray))
    for index = 0, size - 1
      graphicItemInterface = self.graphicItemHashMap_pCanvasJPanel\get(graphicItemArray[index + 1])
      keyCode = keyEvent\getKeyCode()
      if graphicItemInterface\isActive()
        if rawequal(keyCode, keyEvent.VK_UP)
          graphicItemInterface\translate(0, -(1))
        elseif rawequal(keyCode, keyEvent.VK_DOWN)
          graphicItemInterface\translate(0, 1)
        elseif rawequal(keyCode, keyEvent.VK_LEFT)
          graphicItemInterface\translate(-(1), 0)
        elseif rawequal(keyCode, keyEvent.VK_RIGHT)
          graphicItemInterface\translate(1, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_25)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, self.gameInputStrings_pCanvasJPanel.KEY_PRESSED, e)
  if not try_ok
    error(try_error, 0)
  if (not rawequal(self\getSelectedTool(), nil)) and self\getSelectedTool()\isActive()
    StatusFactory.getInstance()\setStatus('Key Pressed for Tool')
    graphicItem = self\getSelectedTool()
    graphicItem\keyPressed(keyEvent)
  else
    self\setNewTool()
  self.grid_pCanvasJPanel.isChanged = true
  self\repaint()
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(CanvasJPanel, 'keyPressed', 1, jm_fn_26, 'ClassOrInterfaceType:KeyEvent')
CanvasJPanel.keyReleased = (keyEvent) =>
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(CanvasJPanel, 'keyReleased', 1, jm_fn_27, 'ClassOrInterfaceType:KeyEvent')
CanvasJPanel.keyTyped = (keyEvent) =>
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(CanvasJPanel, 'keyTyped', 1, jm_fn_28, 'ClassOrInterfaceType:KeyEvent')
CanvasJPanel.delete = (evt) =>
  self\getGraphicItemHashMap()\remove(evt\getTreeNode())
  self.workAreaJTreeJPanel_pCanvasJPanel\updateTree()
  self.workAreaJTreeJPanel_pCanvasJPanel\expand()
  self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'delete', 1, jm_fn_29, 'ClassOrInterfaceType:MyGraphicItemEvent')
CanvasJPanel.deselect = (evt) =>
  graphicItemInterface = self\getGraphicItemHashMap()\get(evt\getTreeNode())
  if not rawequal(graphicItemInterface, nil)
    graphicItemInterface\setColor(Color.WHITE)
    graphicItemInterface\deactivate()
    self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'deselect', 1, jm_fn_30, 'ClassOrInterfaceType:MyGraphicItemEvent')
CanvasJPanel.highlight = (evt) =>
  graphicItemInterface = self\getGraphicItemHashMap()\get(evt\getTreeNode())
  if not rawequal(graphicItemInterface, nil)
    graphicItemInterface\setColor(Color.YELLOW)
    graphicItemInterface\activate()
    self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'highlight', 1, jm_fn_31, 'ClassOrInterfaceType:MyGraphicItemEvent')
CanvasJPanel.duplicate_j0 = =>
  newCanvasJPanel = CanvasJPanel.new(self.workAreaJTreeJPanel_pCanvasJPanel, self\getSize(), self\getCanvasDimension()\getWidth(), self\getCanvasDimension()\getHeight())
  newCanvasJPanel\setGrid(self\getGrid()\getGrid())
  newCanvasJPanel\setAngle(self\getAngle())
  newCanvasJPanel\duplicateGraphicItemHashMap(self\getGraphicItemHashMap())
  self.workAreaJTreeJPanel_pCanvasJPanel\updateTree()
  self.workAreaJTreeJPanel_pCanvasJPanel\expand()
  self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
  return newCanvasJPanel
CanvasJPanel.duplicate_j1 = (event) =>
  treeNode = event\getTreeNode()
  graphicItem = self\getGraphicItemHashMap()\get(treeNode)
  if not rawequal(graphicItem, nil)
    self\duplicateGraphicItem(graphicItem)
    self.workAreaJTreeJPanel_pCanvasJPanel\updateTree()
    self.workAreaJTreeJPanel_pCanvasJPanel\expand()
    self.workAreaJTreeJPanel_pCanvasJPanel\repaint()
  return
CanvasJPanel.duplicate = (...) =>
  count = select('#', ...)
  if count == 0
    return self\duplicate_j0(...)
  if count == 1
    return self\duplicate_j1(...)
  parent = getmetatable(CanvasJPanel).__index
  if parent.duplicate
    return parent.duplicate(self, ...)
  error('No method duplicate takes ' .. count .. ' arguments')
  return
CanvasJPanel.duplicate__jdispatcher = CanvasJPanel.duplicate
CanvasJPanel.rotate = (event) =>
  treeNode = event\getTreeNode()
  graphicItem = self\getGraphicItemHashMap()\get(treeNode)
  if not rawequal(graphicItem, nil)
    graphicItem\addAngle(event\getAngle())
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'rotate', 1, jm_fn_32, 'ClassOrInterfaceType:MyGraphicItemEvent')
CanvasJPanel.getCanvasDimension = =>
  return self.canvasDimension_pCanvasJPanel
java_overload(CanvasJPanel, 'getCanvasDimension', 0, nil, '')
CanvasJPanel.setCanvasDimension = (canvasDimension) =>
  self.canvasDimension_pCanvasJPanel = canvasDimension
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'IntegerDimension'))
  java_overload(CanvasJPanel, 'setCanvasDimension', 1, jm_fn_33, 'ClassOrInterfaceType:IntegerDimension')
CanvasJPanel.getGrid = =>
  return self.grid_pCanvasJPanel
java_overload(CanvasJPanel, 'getGrid', 0, nil, '')
CanvasJPanel.frame = 0
CanvasJPanel.gridColor = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().WHITE, 'intValue'))
CanvasJPanel.backgroundColor = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().CLEAR_COLOR, 'intValue'))
return CanvasJPanel

