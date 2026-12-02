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
-- package org.allbinary.input.automation
InputAutomationJFrame = {}
package.loaded['org.allbinary.input.automation.InputAutomationJFrame'] = InputAutomationJFrame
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
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
URI = java_lazy('java.net.URI')
URL = java_lazy('java.net.URL')
Desktop = java_lazy('java.awt.Desktop')
List = java_lazy('java.util.List')
ImageIcon = java_lazy('javax.swing.ImageIcon')
JDialog = java_lazy('javax.swing.JDialog')
HelpSet = java_lazy('javax.help.HelpSet')
HelpSetEvent = java_lazy('javax.help.event.HelpSetEvent')
HelpSetListener = java_lazy('javax.help.event.HelpSetListener')
InputAutomationBundleActivatorListenerInterface = java_lazy('bundle.input.automation.InputAutomationBundleActivatorListenerInterface')
InputAutomationConfigurationModuleChangeListener = java_lazy('bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener')
InputAutomationRobotChangeListener = java_lazy('bundle.input.automation.robot.InputAutomationRobotChangeListener')
AppUrlGlobals = java_lazy('org.allbinary.globals.AppUrlGlobals')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
BasicTextJDialog = java_lazy('org.allbinary.gui.dialog.BasicTextJDialog')
JListSwingWorker = java_lazy('org.allbinary.gui.swing.workers.JListSwingWorker')
InputAutomationConfiguration = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfiguration')
InputAutomationConfigurationFactory = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory')
InputAutomationConfigurationModuleChangeEvent = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent')
InputAutomationModuleFactoryFactory = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory')
InputAutomationModuleFactoryInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface')
InputAutomationModuleConfiguration = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration')
InputAutomationModuleConfigurations = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations')
DesktopBundle = java_lazy('org.allbinary.input.automation.osgi.DesktopBundle')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
InputAutomationRobotChangeEvent = java_lazy('org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
JavaHelpUtil = java_lazy('org.allbinary.logic.java.help.JavaHelpUtil')
WebappClassLoaderInfo = java_lazy('org.allbinary.logic.system.loader.WebappClassLoaderInfo')
InputAutomationClientInformationFactory = java_lazy('org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
RunnableInterface = java_lazy('org.allbinary.thread.RunnableInterface')
Dimension = java_lazy('java.awt.Dimension')
EventQueue = java_lazy('java.awt.EventQueue')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
FocusAdapter = java_lazy('java.awt.event.FocusAdapter')
FocusEvent = java_lazy('java.awt.event.FocusEvent')
WindowEvent = java_lazy('java.awt.event.WindowEvent')
WindowFocusListener = java_lazy('java.awt.event.WindowFocusListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JCheckBoxMenuItem = java_lazy('javax.swing.JCheckBoxMenuItem')
JFrame = java_lazy('javax.swing.JFrame')
JLabel = java_lazy('javax.swing.JLabel')
JList = java_lazy('javax.swing.JList')
JMenu = java_lazy('javax.swing.JMenu')
JMenuBar = java_lazy('javax.swing.JMenuBar')
JMenuItem = java_lazy('javax.swing.JMenuItem')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTabbedPane = java_lazy('javax.swing.JTabbedPane')
WindowConstants = java_lazy('javax.swing.WindowConstants')
ListSelectionEvent = java_lazy('javax.swing.event.ListSelectionEvent')
ListSelectionListener = java_lazy('javax.swing.event.ListSelectionListener')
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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
InputAutomationJFrame.__index = InputAutomationJFrame
InputAutomationJFrame.className = 'InputAutomationJFrame'
InputAutomationJFrame.javaClassName = 'org.allbinary.input.automation.InputAutomationJFrame'
setmetatable(InputAutomationJFrame, {__index: JFrame})
InputAutomationJFrame.java_implements = ' InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener '
InputAutomationJFrame.java_interfaces = ->
  return {InputAutomationConfigurationModuleChangeListener, InputAutomationRobotChangeListener, HelpSetListener}
InputAutomationJFrame._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.new()
  if self.inputAutomationModuleFactory == nil
    self.inputAutomationModuleFactory = nil
  if self.inputAutomationModuleInterface == nil
    self.inputAutomationModuleInterface = nil
  if self.runnableInterface == nil
    self.runnableInterface = nil
  if self.thread == nil
    self.thread = nil
  if self.helpSet == nil
    self.helpSet = nil
  self.uri = URI.new('http://geocities.com/allbinary/')
  if self.aboutJMenuItem == nil
    self.aboutJMenuItem = nil
  if self.automationModuleConfigurationJPanel == nil
    self.automationModuleConfigurationJPanel = nil
  if self.gameRobotJTabbedPane == nil
    self.gameRobotJTabbedPane = nil
  if self.helpJMenuItem == nil
    self.helpJMenuItem = nil
  if self.inputAutomationModuleJList == nil
    self.inputAutomationModuleJList = nil
  if self.inputAutomationModuleJPanel == nil
    self.inputAutomationModuleJPanel = nil
  if self.jScrollPane1 == nil
    self.jScrollPane1 = nil
  if self.mainJMenuBar == nil
    self.mainJMenuBar = nil
  if self.modulesJMenuItem == nil
    self.modulesJMenuItem = nil
  if self.noModuleSelectedJDialog == nil
    self.noModuleSelectedJDialog = nil
  if self.noModuleSelectedJLabel == nil
    self.noModuleSelectedJLabel = nil
  if self.optionsJMenu == nil
    self.optionsJMenu = nil
  if self.processingJMenu == nil
    self.processingJMenu = nil
  if self.startJMenuItem == nil
    self.startJMenuItem = nil
  if self.stopJMenuItem == nil
    self.stopJMenuItem = nil
  if self.stopOnFocusJCheckBoxMenuItem == nil
    self.stopOnFocusJCheckBoxMenuItem = nil
  if self.subscriptionJMenuItem == nil
    self.subscriptionJMenuItem = nil
  if self.toolsJMenu == nil
    self.toolsJMenu = nil
  if self.updatesJMenuItem == nil
    self.updatesJMenuItem = nil
  return
InputAutomationJFrame._jinit = (self) ->
  java_super_init(JFrame, self)
  InputAutomationJFrame._init_fields(self)
  self\initComponents()
  url = require('java.lang.ClassLoader').classResource(getmetatable(self), '/help/Help.hs', false)
  self.logUtil\putF(require('allbinary_java').to_string('URL: ') .. require('allbinary_java').to_string(url), self, self.commonStrings.CONSTRUCTOR)
  self.helpSet = JavaHelpUtil.getInstance()\getHelpSet(url)
  url = require('java.lang.ClassLoader').classResource(getmetatable(self), '/resources/allbinaryicon8bit.jpg', false)
  imageIcon = ImageIcon.new(url)
  self\setIconImage(imageIcon\getImage())
  self\init()
  return self
InputAutomationJFrame.new = (...) ->
  self = setmetatable({}, InputAutomationJFrame)
  InputAutomationJFrame._jinit(self, ...)
  return self
InputAutomationJFrame.helpSetAdded = (helpSetEvent) =>
  self.helpSet\add(helpSetEvent\getHelpSet())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HelpSetEvent'))
  java_overload(InputAutomationJFrame, 'helpSetAdded', 1, jm_fn_4)
InputAutomationJFrame.helpSetRemoved = (helpSetEvent) =>
  self.helpSet\remove(helpSetEvent\getHelpSet())
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HelpSetEvent'))
  java_overload(InputAutomationJFrame, 'helpSetRemoved', 1, jm_fn_5)
InputAutomationJFrame.init = =>
  inputAutomationConfigurationFactory = InputAutomationConfigurationFactory.getInstance()
  inputAutomationConfigurationFactory\init(InputAutomationClientInformationFactory.getInstance())
  inputAutomationModuleConfigurationList = inputAutomationConfigurationFactory.inputAutomationConfiguration\getInputAutomationModuleConfigurationList()
  if rawequal(inputAutomationModuleConfigurationList, nil)
    nil
  else
    self.inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.new(inputAutomationModuleConfigurationList)
  self.inputAutomationModuleFactory = InputAutomationModuleFactoryFactory.new(self.inputAutomationModuleConfigurations, self)
  (JListSwingWorker.new(self.inputAutomationModuleJList, self.inputAutomationModuleFactory\getListModel()))\execute()
  self.gameRobotJTabbedPane\setEnabledAt(1, false)
  self.gameRobotJTabbedPane\setSelectedIndex(0)
  return
java_overload(InputAutomationJFrame, 'init', 0)
InputAutomationJFrame.initComponents = =>
  self.noModuleSelectedJDialog = JDialog.new()
  self.noModuleSelectedJLabel = JLabel.new()
  self.gameRobotJTabbedPane = JTabbedPane.new()
  self.inputAutomationModuleJPanel = JPanel.new()
  self.jScrollPane1 = JScrollPane.new()
  self.inputAutomationModuleJList = JList.new()
  self.automationModuleConfigurationJPanel = JPanel.new()
  self.mainJMenuBar = JMenuBar.new()
  self.processingJMenu = JMenu.new()
  self.startJMenuItem = JMenuItem.new()
  self.stopJMenuItem = JMenuItem.new()
  self.optionsJMenu = JMenu.new()
  self.stopOnFocusJCheckBoxMenuItem = JCheckBoxMenuItem.new()
  self.toolsJMenu = JMenu.new()
  self.helpJMenuItem = JMenuItem.new()
  self.updatesJMenuItem = JMenuItem.new()
  self.subscriptionJMenuItem = JMenuItem.new()
  self.modulesJMenuItem = JMenuItem.new()
  self.aboutJMenuItem = JMenuItem.new()
  self.noModuleSelectedJDialog\setMinimumSize(Dimension.new(200, 100))
  self.noModuleSelectedJLabel\setText('Please Select A Module')
  noModuleSelectedJDialogLayout = GroupLayout.new(self.noModuleSelectedJDialog\getContentPane())
  self.noModuleSelectedJDialog\getContentPane()\setLayout(noModuleSelectedJDialogLayout)
  noModuleSelectedJDialogLayout\setHorizontalGroup(noModuleSelectedJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(noModuleSelectedJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.noModuleSelectedJLabel)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  noModuleSelectedJDialogLayout\setVerticalGroup(noModuleSelectedJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.noModuleSelectedJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 48, require('java.lang.Short').MAX_VALUE))
  self\setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE)
  self\setMinimumSize(Dimension.new(325, 215))
  self\setResizable(false)
  jm_fn_6 = ->
    java_outer_self = self
    o = WindowFocusListener.new and WindowFocusListener.new() or setmetatable({}, {__index: WindowFocusListener})
    o.windowGainedFocus = (evt) =>
      (self.formWindowGainedFocus and self or java_outer_self)\formWindowGainedFocus(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
    java_overload(o, 'windowGainedFocus', 1, jm_fn_7)
    o.windowLostFocus = (evt) =>
      (self.formWindowLostFocus and self or java_outer_self)\formWindowLostFocus(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
    java_overload(o, 'windowLostFocus', 1, jm_fn_8)
    return o
  self\addWindowFocusListener((jm_fn_6)())
  jm_fn_9 = ->
    java_outer_self = self
    o = FocusAdapter.new and FocusAdapter.new() or setmetatable({}, {__index: FocusAdapter})
    o.focusGained = (evt) =>
      (self.formFocusGained and self or java_outer_self)\formFocusGained(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
    java_overload(o, 'focusGained', 1, jm_fn_10)
    o.focusLost = (evt) =>
      (self.formFocusLost and self or java_outer_self)\formFocusLost(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
    java_overload(o, 'focusLost', 1, jm_fn_11)
    return o
  self\addFocusListener((jm_fn_9)())
  self.gameRobotJTabbedPane\setMinimumSize(Dimension.new(320, 200))
  self.inputAutomationModuleJList\setMinimumSize(Dimension.new(200, 0))
  jm_fn_12 = ->
    java_outer_self = self
    o = ListSelectionListener.new and ListSelectionListener.new() or setmetatable({}, {__index: ListSelectionListener})
    o.valueChanged = (evt) =>
      (self.inputAutomationModuleJListValueChanged and self or java_outer_self)\inputAutomationModuleJListValueChanged(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
    java_overload(o, 'valueChanged', 1, jm_fn_13)
    return o
  self.inputAutomationModuleJList\addListSelectionListener((jm_fn_12)())
  self.jScrollPane1\setViewportView(self.inputAutomationModuleJList)
  inputAutomationModuleJPanelLayout = GroupLayout.new(self.inputAutomationModuleJPanel)
  self.inputAutomationModuleJPanel\setLayout(inputAutomationModuleJPanelLayout)
  inputAutomationModuleJPanelLayout\setHorizontalGroup(inputAutomationModuleJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(inputAutomationModuleJPanelLayout\createSequentialGroup()\addComponent(self.jScrollPane1, GroupLayout.PREFERRED_SIZE, 199, GroupLayout.PREFERRED_SIZE)\addContainerGap(367, require('java.lang.Short').MAX_VALUE)))
  inputAutomationModuleJPanelLayout\setVerticalGroup(inputAutomationModuleJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(inputAutomationModuleJPanelLayout\createSequentialGroup()\addComponent(self.jScrollPane1, GroupLayout.PREFERRED_SIZE, 330, GroupLayout.PREFERRED_SIZE)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  self.gameRobotJTabbedPane\addTab('Modules', self.inputAutomationModuleJPanel)
  automationModuleConfigurationJPanelLayout = GroupLayout.new(self.automationModuleConfigurationJPanel)
  self.automationModuleConfigurationJPanel\setLayout(automationModuleConfigurationJPanelLayout)
  automationModuleConfigurationJPanelLayout\setHorizontalGroup(automationModuleConfigurationJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 566, require('java.lang.Short').MAX_VALUE))
  automationModuleConfigurationJPanelLayout\setVerticalGroup(automationModuleConfigurationJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 334, require('java.lang.Short').MAX_VALUE))
  self.gameRobotJTabbedPane\addTab('Configuration', self.automationModuleConfigurationJPanel)
  self.processingJMenu\setText('Processing')
  self.processingJMenu\setToolTipText('Set module processing state')
  self.startJMenuItem\setText(self.commonStrings.START)
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.startJMenuItemActionPerformed and self or java_outer_self)\startJMenuItemActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15)
    return o
  self.startJMenuItem\addActionListener((jm_fn_14)())
  self.processingJMenu\add(self.startJMenuItem)
  self.stopJMenuItem\setText('Stop')
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.stopJMenuItemActionPerformed and self or java_outer_self)\stopJMenuItemActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17)
    return o
  self.stopJMenuItem\addActionListener((jm_fn_16)())
  self.processingJMenu\add(self.stopJMenuItem)
  self.mainJMenuBar\add(self.processingJMenu)
  self.optionsJMenu\setText('Options')
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.optionsJMenuActionPerformed and self or java_outer_self)\optionsJMenuActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19)
    return o
  self.optionsJMenu\addActionListener((jm_fn_18)())
  self.stopOnFocusJCheckBoxMenuItem\setSelected(true)
  self.stopOnFocusJCheckBoxMenuItem\setEnabled(false)
  self.stopOnFocusJCheckBoxMenuItem\setLabel('Stop Module On Focus')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.stopOnFocusJCheckBoxMenuItemActionPerformed and self or java_outer_self)\stopOnFocusJCheckBoxMenuItemActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21)
    return o
  self.stopOnFocusJCheckBoxMenuItem\addActionListener((jm_fn_20)())
  self.optionsJMenu\add(self.stopOnFocusJCheckBoxMenuItem)
  self.mainJMenuBar\add(self.optionsJMenu)
  self.toolsJMenu\setText('Help')
  self.helpJMenuItem\setText('Help')
  jm_fn_22 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.helpJMenuItemActionPerformed and self or java_outer_self)\helpJMenuItemActionPerformed(evt)
      return
    jm_fn_23 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_23)
    return o
  self.helpJMenuItem\addActionListener((jm_fn_22)())
  self.toolsJMenu\add(self.helpJMenuItem)
  self.updatesJMenuItem\setText('Updates')
  jm_fn_24 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.updatesJMenuItemActionPerformed and self or java_outer_self)\updatesJMenuItemActionPerformed(evt)
      return
    jm_fn_25 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_25)
    return o
  self.updatesJMenuItem\addActionListener((jm_fn_24)())
  self.toolsJMenu\add(self.updatesJMenuItem)
  self.subscriptionJMenuItem\setText('Subscription')
  jm_fn_26 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.subscriptionJMenuItemActionPerformed and self or java_outer_self)\subscriptionJMenuItemActionPerformed(evt)
      return
    jm_fn_27 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_27)
    return o
  self.subscriptionJMenuItem\addActionListener((jm_fn_26)())
  self.toolsJMenu\add(self.subscriptionJMenuItem)
  self.modulesJMenuItem\setText('Module Manager')
  jm_fn_28 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.modulesJMenuItemActionPerformed and self or java_outer_self)\modulesJMenuItemActionPerformed(evt)
      return
    jm_fn_29 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_29)
    return o
  self.modulesJMenuItem\addActionListener((jm_fn_28)())
  self.toolsJMenu\add(self.modulesJMenuItem)
  self.aboutJMenuItem\setText('About')
  jm_fn_30 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.aboutJMenuItemActionPerformed and self or java_outer_self)\aboutJMenuItemActionPerformed(evt)
      return
    jm_fn_31 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_31)
    return o
  self.aboutJMenuItem\addActionListener((jm_fn_30)())
  self.toolsJMenu\add(self.aboutJMenuItem)
  self.mainJMenuBar\add(self.toolsJMenu)
  self\setJMenuBar(self.mainJMenuBar)
  layout = GroupLayout.new(self\getContentPane())
  self\getContentPane()\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 571, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 359, require('java.lang.Short').MAX_VALUE))
  self\pack()
  return
java_overload(InputAutomationJFrame, 'initComponents', 0)
InputAutomationJFrame.subscriptionJMenuItemActionPerformed = (evt) =>
  jm_fn_32 = ->
    Desktop.getDesktop()\browse(self.uri)
    return
  try_ok, try_error, try_value = pcall(jm_fn_32)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'subscriptionJMenuItemActionPerformed', e)
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'subscriptionJMenuItemActionPerformed', 1, jm_fn_33)
InputAutomationJFrame.updatesJMenuItemActionPerformed = (evt) =>
  jm_fn_34 = ->
    Desktop.getDesktop()\browse(self.uri)
    return
  try_ok, try_error, try_value = pcall(jm_fn_34)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'updatesJMenuItemActionPerformed', e)
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'updatesJMenuItemActionPerformed', 1, jm_fn_35)
InputAutomationJFrame.aboutJMenuItemActionPerformed = (evt) =>
  textJDialog = BasicTextJDialog.new('Copyright (c) 2002-2007 AllBinary')
  textJDialog\setVisible(true)
  textJDialog\setLocationRelativeTo(self)
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'aboutJMenuItemActionPerformed', 1, jm_fn_36)
InputAutomationJFrame.modulesJMenuItemActionPerformed = (evt) =>
  jm_fn_37 = ->
    DesktopBundle.new()\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_37)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'modulesJMenuItemActionPerformed', e)
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'modulesJMenuItemActionPerformed', 1, jm_fn_38)
InputAutomationJFrame.helpJMenuItemActionPerformed = (evt) =>
  JavaHelpUtil.getInstance()\show(self.helpSet)
  return
do
  jm_fn_39 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'helpJMenuItemActionPerformed', 1, jm_fn_39)
InputAutomationJFrame.stopOnFocusJCheckBoxMenuItemActionPerformed = (evt) =>
  return
do
  jm_fn_40 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'stopOnFocusJCheckBoxMenuItemActionPerformed', 1, jm_fn_40)
InputAutomationJFrame.optionsJMenuActionPerformed = (evt) =>
  return
do
  jm_fn_41 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'optionsJMenuActionPerformed', 1, jm_fn_41)
InputAutomationJFrame.formWindowLostFocus = (evt) =>
  self.logUtil\putF('Nothing', self, 'focusLost')
  return
do
  jm_fn_42 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
  java_overload(InputAutomationJFrame, 'formWindowLostFocus', 1, jm_fn_42)
InputAutomationJFrame.formWindowGainedFocus = (evt) =>
  if self.stopOnFocusJCheckBoxMenuItem\isSelected()
    self.logUtil\putF('Stopping', self, 'focusGained')
    if not rawequal(self.runnableInterface, nil)
      self.runnableInterface\setRunning(false)
  return
do
  jm_fn_43 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
  java_overload(InputAutomationJFrame, 'formWindowGainedFocus', 1, jm_fn_43)
InputAutomationJFrame.formFocusLost = (evt) =>
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
  java_overload(InputAutomationJFrame, 'formFocusLost', 1, jm_fn_44)
InputAutomationJFrame.formFocusGained = (evt) =>
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'FocusEvent'))
  java_overload(InputAutomationJFrame, 'formFocusGained', 1, jm_fn_45)
InputAutomationJFrame.inputAutomationModuleJListValueChanged = (evt) =>
  jm_fn_46 = ->
    gameAutomationRobotModuleNameString = self.inputAutomationModuleJList\getSelectedValue()
    if not rawequal(gameAutomationRobotModuleNameString, nil)
      self.inputAutomationModuleInterface = self.inputAutomationModuleFactory\getInstance(gameAutomationRobotModuleNameString)
      self\getAutomationModuleConfigurationJPanel()\removeAll()
      layout = self\getAutomationModuleConfigurationJPanel()\getLayout()
      layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(self.inputAutomationModuleInterface\getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
      layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(self.inputAutomationModuleInterface\getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
      self.gameRobotJTabbedPane\setEnabledAt(1, true)
      self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string('Setting Module: ') .. require('allbinary_java').to_string(gameAutomationRobotModuleNameString)) .. require('allbinary_java').to_string(' and Configuration JPanel'), self, 'gameAutomationRobotModuleJListValueChanged')
    else
      self.logUtil\putF('Module name was null', self, 'gameAutomationRobotModuleJListValueChanged')
      self.gameRobotJTabbedPane\setEnabledAt(1, false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_46)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'gameAutomationRobotModuleJListValueChanged', e)
  return
do
  jm_fn_47 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
  java_overload(InputAutomationJFrame, 'inputAutomationModuleJListValueChanged', 1, jm_fn_47)
InputAutomationJFrame.stopJMenuItemActionPerformed = (evt) =>
  if not rawequal(self.runnableInterface, nil)
    self.runnableInterface\setRunning(false)
  else
    self.noModuleSelectedJDialog\setVisible(true)
    self.noModuleSelectedJDialog\setLocationRelativeTo(self)
  return
do
  jm_fn_48 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'stopJMenuItemActionPerformed', 1, jm_fn_48)
InputAutomationJFrame.startJMenuItemActionPerformed = (evt) =>
  jm_fn_49 = ->
    self.logUtil\putF('Starting', self, 'startJMenuItemActionPerformed')
    if not rawequal(self.inputAutomationModuleInterface, nil)
      self.runnableInterface = self.inputAutomationModuleInterface\getInstance()
      if not rawequal(self.runnableInterface, nil)
        self.thread = require('java.lang.Thread').new(self.runnableInterface)
        self.thread\setPriority(require('java.lang.Thread').MIN_PRIORITY + 1)
        self.thread\start()
      else
        self.logUtil\putF('Runnnable was null', self, 'startJMenuItemActionPerformed')
        self.noModuleSelectedJDialog\setVisible(true)
        self.noModuleSelectedJDialog\setLocationRelativeTo(self)
    else
      self.logUtil\putF('InputAutomationModuleInterface was null', self, 'startJMenuItemActionPerformed')
      self.noModuleSelectedJDialog\setVisible(true)
      self.noModuleSelectedJDialog\setLocationRelativeTo(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_49)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'startJMenuItemActionPerformed', e)
  return
do
  jm_fn_50 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(InputAutomationJFrame, 'startJMenuItemActionPerformed', 1, jm_fn_50)
InputAutomationJFrame.getInstance = ->
  return InputAutomationJFrame.INPUTAUTOMATION_JFRAME
InputAutomationJFrame.destroy = ->
  InputAutomationJFrame.INPUTAUTOMATION_JFRAME\setVisible(false)
  return
InputAutomationJFrame.create = (inputAutomationBundleActivatorListenerInterface) ->
  LogConfigTypeFactory.getInstance()
  appUrlGlobals = AppUrlGlobals.new()
  appUrlGlobals\setWebappPath('G:/mnt/bc/mydev/work_automation/automation/run/')
  URLGLOBALS.init(appUrlGlobals)
  WebappClassLoaderInfo.setLoader(require('java.lang.ClassLoader').getSystemClassLoader())
  jm_fn_51 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      logUtil = LogUtil.getInstance()
      commonStrings = CommonStrings.getInstance()
      jm_fn_52 = ->
        logUtil\putF('Running', self, commonStrings.RUN)
        InputAutomationJFrame.INPUTAUTOMATION_JFRAME = InputAutomationJFrame.new()
        InputRobotFactory.getInstance()\addListener(InputAutomationJFrame.getInstance())
        if not rawequal(inputAutomationBundleActivatorListenerInterface, nil)
          inputAutomationBundleActivatorListenerInterface\registerAsService()
          inputAutomationBundleActivatorListenerInterface\useServices()
        InputAutomationJFrame.INPUTAUTOMATION_JFRAME\setVisible(true)
        return
      try_ok, try_error, try_value = pcall(jm_fn_52)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
      return
    java_overload(o, 'run', 0)
    return o
  EventQueue.invokeLater((jm_fn_51)())
  return
InputAutomationJFrame.main = (args) ->
  InputAutomationJFrame.create(nil)
  return
InputAutomationJFrame.getAutomationModuleConfigurationJPanel = =>
  return self.automationModuleConfigurationJPanel
java_overload(InputAutomationJFrame, 'getAutomationModuleConfigurationJPanel', 0)
InputAutomationJFrame.setAutomationModuleConfigurationJPanel = (automationModuleConfigurationJPanel) =>
  self.automationModuleConfigurationJPanel = automationModuleConfigurationJPanel
  return
do
  jm_fn_53 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(InputAutomationJFrame, 'setAutomationModuleConfigurationJPanel', 1, jm_fn_53)
InputAutomationJFrame.onAdd_j1_1 = (inputAutomationRobotChangeEvent) =>
  jm_fn_54 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onAdd')
    InputRobotFactory.getInstance()\add(inputAutomationRobotChangeEvent\getInputAutomationRobotInterfaceWrapper()\getInputRobotInterface())
    return
  try_ok, try_error, try_value = pcall(jm_fn_54)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onAdd', e)
  return
InputAutomationJFrame.onRemove_j1_1 = (inputAutomationRobotChangeEvent) =>
  jm_fn_55 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onRemove')
    InputRobotFactory.getInstance()\add(inputAutomationRobotChangeEvent\getInputAutomationRobotInterfaceWrapper()\getInputRobotInterface())
    return
  try_ok, try_error, try_value = pcall(jm_fn_55)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onRemove', e)
  return
InputAutomationJFrame.onAdd_j1_2 = (inputAutomationConfigurationChangeEvent) =>
  jm_fn_56 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onAdd')
    self.inputAutomationModuleConfigurations\add(inputAutomationConfigurationChangeEvent\getInputAutomationModuleConfiguration())
    self\init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_56)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onAdd', e)
  return
InputAutomationJFrame.onAdd = (...) =>
  count = select('#', ...)
  if count == 1
    return self\onAdd_j1(...)
  parent = getmetatable(InputAutomationJFrame).__index
  if parent.onAdd
    return parent.onAdd(self, ...)
  error('No method onAdd takes ' .. count .. ' arguments')
  return
InputAutomationJFrame.onAdd__jdispatcher = InputAutomationJFrame.onAdd
InputAutomationJFrame.onAdd_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'InputAutomationRobotChangeEvent'))
    return InputAutomationJFrame.onAdd_j1_1(self, ...)
  return InputAutomationJFrame.onAdd_j1_2(self, ...)
InputAutomationJFrame.onRemove_j1_2 = (inputAutomationConfigurationChangeEvent) =>
  jm_fn_57 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onRemove')
    inputAutomationConfiguration = InputAutomationConfigurationFactory.getInstance().inputAutomationConfiguration
    inputAutomationModuleConfigurationList = inputAutomationConfiguration\getInputAutomationModuleConfigurationList()
    if rawequal(inputAutomationModuleConfigurationList, nil)
      logUtil = LogUtil.getInstance()
      commonStrings = CommonStrings.getInstance()
      logUtil\putF(require('allbinary_java').to_string('inputAutomationModuleConfigurationList: ') .. require('allbinary_java').to_string(inputAutomationModuleConfigurationList), self, commonStrings.INIT)
      error(require('java.lang.Exception').new(), 0)
    inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.new(inputAutomationConfiguration\getInputAutomationModuleConfigurationList())
    inputAutomationModuleConfigurations\remove(inputAutomationConfigurationChangeEvent\getInputAutomationModuleConfiguration())
    self\init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_57)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onRemove', e)
  return
InputAutomationJFrame.onRemove = (...) =>
  count = select('#', ...)
  if count == 1
    return self\onRemove_j1(...)
  parent = getmetatable(InputAutomationJFrame).__index
  if parent.onRemove
    return parent.onRemove(self, ...)
  error('No method onRemove takes ' .. count .. ' arguments')
  return
InputAutomationJFrame.onRemove__jdispatcher = InputAutomationJFrame.onRemove
InputAutomationJFrame.onRemove_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'InputAutomationRobotChangeEvent'))
    return InputAutomationJFrame.onRemove_j1_1(self, ...)
  return InputAutomationJFrame.onRemove_j1_2(self, ...)
InputAutomationJFrame.INPUTAUTOMATION_JFRAME = nil
return InputAutomationJFrame

