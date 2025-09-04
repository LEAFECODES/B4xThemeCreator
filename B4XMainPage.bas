B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=9.85
@EndOfDesignText@
#Region Shared Files
#CustomBuildAction: folders ready, %WINDIR%\System32\Robocopy.exe,"..\..\Shared Files" "..\Files"
'Ctrl + click to sync files: ide://run?file=%WINDIR%\System32\Robocopy.exe&args=..\..\Shared+Files&args=..\Files&FilesSync=True
#End Region

'GitHub Desktop ide://run?file=%WINDIR%\System32\cmd.exe&Args=/c&Args=github&Args=..\..\
'Export as zip: ide://run?File=%B4X%\Zipper.jar&Args=%PROJECT_NAME%.zip

Sub Class_Globals
	Private Root As B4XView
	Private xui As XUI
	Private fx As JFX
	Private MainForm As Form
	Private xui As XUI
	Private ColorPickers As Map
	Private PreviewWebView As WebView
	Private lblStatus As B4XView
	Private tfThemeName As B4XView
	
	' Color preset maps
	Private VibrantInkPreset As Map
	Private DarkPreset As Map
	Private LightPreset As Map
	Private cpTextColor As ColorPicker
	Private cpLineNumbersColor As ColorPicker
	Private cpLineNumbersBg As ColorPicker
	Private cpCommentColor As ColorPicker
	Private cpKeywordColor As ColorPicker
	Private cpStringColor As ColorPicker
	Private cpNumberColor As ColorPicker
	Private cpTypeColor As ColorPicker
	Private cpIdentifierColor As ColorPicker
	Private cpOperatorColor As ColorPicker
	Private cpBgColor As ColorPicker
End Sub

Public Sub Initialize
	' Initialize the application
End Sub

'This event will be called once, before the page becomes visible.
Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
	Root.LoadLayout("MainPage")
	B4XPages.SetTitle(Me, "B4X Theme Creator")
	
	InitializeColorPresets
	InitializeUIFixed
	LoadPreset("vibrantink")
	
	' Test color conversion for debugging
	TestColorConversion
End Sub

'You can see the list of page related events in the B4XPagesManager object. The event name is B4XPage.



Sub btnVibrantInk_Click
	LoadPreset("vibrantink")
End Sub

Sub btnDark_Click
	LoadPreset("dark")
End Sub

Sub btnLight_Click
	LoadPreset("light")
End Sub

Sub btnSaveTheme_Click
	Dim themeName As String = tfThemeName.Text
	If themeName.Trim = "" Then
		themeName = "MyTheme"
	End If
	
	SaveThemeFile(themeName)
End Sub


Sub InitializeColorPresets
	' Vibrant Ink Preset
	VibrantInkPreset.Initialize
	VibrantInkPreset.Put("bg-color", 0xFF000000)
	VibrantInkPreset.Put("text-color", 0xFFFFFFFF)
	VibrantInkPreset.Put("line-numbers-color", 0xFFAF912B)
	VibrantInkPreset.Put("line-numbers-bg", 0xFF1E1E1E)
	VibrantInkPreset.Put("comment-color", 0xFF008000)
	VibrantInkPreset.Put("keyword-color", 0xFF0080FF)
	VibrantInkPreset.Put("string-color", 0xFF00FF00)
	VibrantInkPreset.Put("number-color", 0xFFFFFFFF)
	VibrantInkPreset.Put("mytype-color", 0xFFB18C67)
	VibrantInkPreset.Put("identifier-color", 0xFFFFFFFF)
	VibrantInkPreset.Put("operator-color", 0xFFFFFFFF)
	
	' Dark Preset
	DarkPreset.Initialize
	DarkPreset.Put("bg-color", 0xFF1E1E1E)
	DarkPreset.Put("text-color", 0xFFD4D4D4)
	DarkPreset.Put("line-numbers-color", 0xFF858585)
	DarkPreset.Put("line-numbers-bg", 0xFF1E1E1E)
	DarkPreset.Put("comment-color", 0xFF6A9955)
	DarkPreset.Put("keyword-color", 0xFF569CD6)
	DarkPreset.Put("string-color", 0xFFCE9178)
	DarkPreset.Put("number-color", 0xFFB5CEA8)
	DarkPreset.Put("mytype-color", 0xFF4EC9B0)
	DarkPreset.Put("identifier-color", 0xFF9CDCFE)
	DarkPreset.Put("operator-color", 0xFFD4D4D4)
	
	' Light Preset
	LightPreset.Initialize
	LightPreset.Put("bg-color", 0xFFFFFFFF)
	LightPreset.Put("text-color", 0xFF000000)
	LightPreset.Put("line-numbers-color", 0xFF2B91AF)
	LightPreset.Put("line-numbers-bg", 0xFFF5F5F5)
	LightPreset.Put("comment-color", 0xFF008000)
	LightPreset.Put("keyword-color", 0xFF0000FF)
	LightPreset.Put("string-color", 0xFFA31515)
	LightPreset.Put("number-color", 0xFF098658)
	LightPreset.Put("mytype-color", 0xFF2B91AF)
	LightPreset.Put("identifier-color", 0xFF000000)
	LightPreset.Put("operator-color", 0xFF000000)
End Sub

' Option 1: Fixed LoadPreset function with direct ColorPicker object mapping
Sub LoadPreset(presetName As String)
	Dim preset As Map
	Select presetName.ToLowerCase
		Case "vibrantink"
			preset = VibrantInkPreset
		Case "dark"
			preset = DarkPreset
		Case "light"
			preset = LightPreset
		Case Else
			Return
	End Select
	
	' Direct mapping between preset keys and ColorPicker objects
	SetColorPickerColor(cpBgColor, preset.Get("bg-color"))
	SetColorPickerColor(cpTextColor, preset.Get("text-color"))
	SetColorPickerColor(cpLineNumbersColor, preset.Get("line-numbers-color"))
	SetColorPickerColor(cpLineNumbersBg, preset.Get("line-numbers-bg"))
	SetColorPickerColor(cpCommentColor, preset.Get("comment-color"))
	SetColorPickerColor(cpKeywordColor, preset.Get("keyword-color"))
	SetColorPickerColor(cpStringColor, preset.Get("string-color"))
	SetColorPickerColor(cpNumberColor, preset.Get("number-color"))
	SetColorPickerColor(cpTypeColor, preset.Get("mytype-color"))
	SetColorPickerColor(cpIdentifierColor, preset.Get("identifier-color"))
	SetColorPickerColor(cpOperatorColor, preset.Get("operator-color"))
	
	UpdatePreview
End Sub









' Option 3: Fix your existing ColorPickers Map to use the correct mapping
Sub InitializeUIFixed
	ColorPickers.Initialize
	
	' Map preset keys to actual ColorPicker objects
	ColorPickers.Put("bg-color", cpBgColor.SelectedColor)
	ColorPickers.Put("text-color", cpTextColor.SelectedColor)
	ColorPickers.Put("line-numbers-color", cpLineNumbersColor.SelectedColor)
	ColorPickers.Put("line-numbers-bg", cpLineNumbersBg.SelectedColor)
	ColorPickers.Put("comment-color", cpCommentColor.SelectedColor)
	ColorPickers.Put("keyword-color", cpKeywordColor.SelectedColor)
	ColorPickers.Put("string-color", cpStringColor.SelectedColor)
	ColorPickers.Put("number-color", cpNumberColor.SelectedColor)
	ColorPickers.Put("mytype-color", cpTypeColor.SelectedColor)
	ColorPickers.Put("identifier-color", cpIdentifierColor.SelectedColor)
	ColorPickers.Put("operator-color", cpOperatorColor.SelectedColor)
	
	' Set initial preview
	UpdatePreview
	
	' Add event handlers for color pickers - set Tag to the preset key for easier identification
	cpBgColor.Tag = "bg-color"
	cpTextColor.Tag = "text-color"
	cpLineNumbersColor.Tag = "line-numbers-color"
	cpLineNumbersBg.Tag = "line-numbers-bg"
	cpCommentColor.Tag = "comment-color"
	cpKeywordColor.Tag = "keyword-color"
	cpStringColor.Tag = "string-color"
	cpNumberColor.Tag = "number-color"
	cpTypeColor.Tag = "mytype-color"
	cpIdentifierColor.Tag = "identifier-color"
	cpOperatorColor.Tag = "operator-color"
End Sub





Private Sub ColorPicker_ValueChanged (Value As Paint)
	Try
		Dim cp As ColorPicker = Sender
		
		' Debug: Log background color specifically
		If cp = cpBgColor Then
			Log("Background color changed!")
			Dim bgColorInt As Int = GetColorPickerValue(cpBgColor)
			Log("Background color integer: 0x" & IntToHex32(bgColorInt))
			Dim bgColorB4X As String = ColorToB4X(bgColorInt)
			Log("Background color B4X format: " & bgColorB4X)
		End If
		
		' Update the preview when any color changes
		UpdatePreview
		
	Catch
		Log("Error in ColorPicker_ValueChanged: " & LastException.Message)
	End Try
End Sub




Sub UpdatePreview
	Try
		' Get color values with proper type handling
		Dim bgColorInt As Int = GetColorPickerValue(cpBgColor)
		Dim textColorInt As Int = GetColorPickerValue(cpTextColor)
		Dim lineNumbersColorInt As Int = GetColorPickerValue(cpLineNumbersColor)
		Dim lineNumbersBgInt As Int = GetColorPickerValue(cpLineNumbersBg)
		Dim commentColorInt As Int = GetColorPickerValue(cpCommentColor)
		Dim keywordColorInt As Int = GetColorPickerValue(cpKeywordColor)
		Dim stringColorInt As Int = GetColorPickerValue(cpStringColor)
		Dim numberColorInt As Int = GetColorPickerValue(cpNumberColor)
		Dim typeColorInt As Int = GetColorPickerValue(cpTypeColor)
		Dim identifierColorInt As Int = GetColorPickerValue(cpIdentifierColor)
		Dim operatorColorInt As Int = GetColorPickerValue(cpOperatorColor)
		
		' Convert to hex strings
		Dim bgColor As String = ColorToHex(bgColorInt)
		Dim textColor As String = ColorToHex(textColorInt)
		Dim lineNumbersColor As String = ColorToHex(lineNumbersColorInt)
		Dim lineNumbersBg As String = ColorToHex(lineNumbersBgInt)
		Dim commentColor As String = ColorToHex(commentColorInt)
		Dim keywordColor As String = ColorToHex(keywordColorInt)
		Dim stringColor As String = ColorToHex(stringColorInt)
		Dim numberColor As String = ColorToHex(numberColorInt)
		Dim typeColor As String = ColorToHex(typeColorInt)
		Dim identifierColor As String = ColorToHex(identifierColorInt)
		Dim operatorColor As String = ColorToHex(operatorColorInt)
		
		' Log the values to debug
		'Log("BgColor hex: " & bgColor)
		
		' Create HTML content with syntax highlighting
		Dim htmlContent As String = $"<!DOCTYPE html>
<html>
<head>
    <style>
        body {
            margin: 0;
            padding: 20px;
            background-color: ${bgColor};
            color: ${textColor};
            font-family: 'Consolas', 'Courier New', monospace;
            font-size: 14px;
            line-height: 1.5;
        }
        .code-container {
            display: flex;
            border: 1px solid #404040;
            border-radius: 4px;
            overflow: hidden;
        }
        .line-numbers {
            background-color: ${lineNumbersBg};
            color: ${lineNumbersColor};
            padding: 15px 10px;
            text-align: right;
            user-select: none;
            min-width: 50px;
            border-right: 1px solid ${lineNumbersColor};
        }
        .code-content {
            flex: 1;
            padding: 15px;
            overflow-x: auto;
            white-space: pre-wrap;
        }
        .comment { color: ${commentColor}; }
        .keyword { color: ${keywordColor}; font-weight: bold; }
        .string { color: ${stringColor}; }
        .number { color: ${numberColor}; }
        .type { color: ${typeColor}; }
        .identifier { color: ${identifierColor}; }
        .operator { color: ${operatorColor}; }
    </style>
</head>
<body>
    <div class="code-container">
        <div class="line-numbers">1<br>2<br>3<br>4<br>5<br>6<br>7<br>8<br>9<br>10<br>11<br>12<br>13<br>14<br>15<br>16<br>17<br>18<br>19<br>20</div>
        <div class="code-content"><span class="comment">' B4X Code Preview</span>
<span class="keyword">Sub</span> <span class="identifier">Activity_Create</span>(<span class="identifier">FirstTime</span> <span class="keyword">As</span> <span class="type">Boolean</span>)
    <span class="comment">' Initialize the activity</span>
    <span class="keyword">Dim</span> <span class="identifier">lblHello</span> <span class="keyword">As</span> <span class="type">Label</span>
    <span class="identifier">lblHello</span>.<span class="identifier">Initialize</span>(<span class="string">"lblHello"</span>)
    <span class="identifier">lblHello</span>.<span class="identifier">Text</span> <span class="operator">=</span> <span class="string">"Hello World!"</span>
    <span class="identifier">lblHello</span>.<span class="identifier">TextSize</span> <span class="operator">=</span> <span class="number">20</span>
    <span class="identifier">Activity</span>.<span class="identifier">AddView</span>(<span class="identifier">lblHello</span>, <span class="number">10dip</span>, <span class="number">10dip</span>, <span class="number">300dip</span>, <span class="number">50dip</span>)
<span class="keyword">End Sub</span>

<span class="keyword">Sub</span> <span class="identifier">Process_Globals</span>
    <span class="comment">' These global variables will be declared once when the application starts.</span>
    <span class="keyword">Dim</span> <span class="identifier">isInitialized</span> <span class="keyword">As</span> <span class="type">Boolean</span> <span class="operator">=</span> <span class="keyword">False</span>
    <span class="keyword">Dim</span> <span class="identifier">counter</span> <span class="keyword">As</span> <span class="type">Int</span> <span class="operator">=</span> <span class="number">0</span>
<span class="keyword">End Sub</span>

<span class="keyword">Private Sub</span> <span class="identifier">Button1_Click</span>
    <span class="identifier">counter</span> <span class="operator">=</span> <span class="identifier">counter</span> <span class="operator">+</span> <span class="number">1</span>
    <span class="identifier">Log</span>(<span class="string">"Button clicked: "</span> <span class="operator">&</span> <span class="identifier">counter</span>)
<span class="keyword">End Sub</span></div>
    </div>
</body>
</html>"$
		
		' Only load HTML if WebView is available
		If PreviewWebView <> Null Then
			PreviewWebView.LoadHtml(htmlContent)
		End If
		
	Catch
		Log("Error in UpdatePreview: " & LastException.Message)
		If lblStatus <> Null Then
			lblStatus.Text = "Preview update error: " & LastException.Message
			lblStatus.TextColor = fx.Colors.Red
		End If
	End Try
End Sub




' Fixed GetColorPickerValue function to properly handle JavaFX Color objects
Sub GetColorPickerValue(cp As ColorPicker) As Int
	Try
		Dim fxColor As Object = cp.SelectedColor
		
		' Convert JavaFX Color to integer
		Dim jo As JavaObject = fxColor
		
		' Get RGB values (0-1 range)
		Dim red As Double = jo.RunMethod("getRed", Null)
		Dim green As Double = jo.RunMethod("getGreen", Null)
		Dim blue As Double = jo.RunMethod("getBlue", Null)
		Dim opacity As Double = jo.RunMethod("getOpacity", Null)
		
		' Debug logging
		Log("Raw color values - R:" & red & " G:" & green & " B:" & blue & " A:" & opacity)
		
		' Convert to 0-255 range and combine into ARGB integer
		Dim r As Int = red * 255
		Dim g As Int = green * 255
		Dim b As Int = blue * 255
		Dim a As Int = opacity * 255
		
		' Debug logging
		Log("Converted color values - R:" & r & " G:" & g & " B:" & b & " A:" & a)
		
		' Combine ARGB values into single integer
		Dim colorInt As Int = Bit.Or(Bit.ShiftLeft(a, 24), Bit.Or(Bit.ShiftLeft(r, 16), Bit.Or(Bit.ShiftLeft(g, 8), b)))
		
		Log("Final color integer: 0x" & IntToHex32(colorInt))
		
		Return colorInt
		
	Catch
		Log("Error getting color from picker: " & LastException.Message)
		Return 0xFF000000 ' Default to black
	End Try
End Sub


' Fixed SetColorPickerColor function with correct JavaFX Color.rgb method signature
Sub SetColorPickerColor(cp As ColorPicker, colorInt As Int)
	Try
		' Extract RGB components from the integer (0-255 range)
		Dim red As Int = Bit.And(0xFF, Bit.UnsignedShiftRight(colorInt, 16))
		Dim green As Int = Bit.And(0xFF, Bit.UnsignedShiftRight(colorInt, 8))
		Dim blue As Int = Bit.And(0xFF, colorInt)
		
		' Create JavaFX Color object using correct method signature (integers 0-255)
		Dim jo As JavaObject
		jo.InitializeStatic("javafx.scene.paint.Color")
		Dim fxColor As Object = jo.RunMethod("rgb", Array As Object(red, green, blue))
		
		' Set the ColorPicker color
		cp.SelectedColor = fxColor
		
	Catch
		Log("Error setting ColorPicker color: " & LastException.Message)
		' Fallback: try setting to white
		Try
			Dim jo As JavaObject
			jo.InitializeStatic("javafx.scene.paint.Color")
			cp.SelectedColor = jo.GetField("WHITE")
		Catch
			Log("Could not set fallback color")
		End Try
	End Try
End Sub




' Updated ColorToHex function (this one was already correct)
Sub ColorToHex(clr As Int) As String
	Try
		' Extract RGB components (ignore alpha for CSS)
		Dim red As Int = Bit.And(0xFF, Bit.UnsignedShiftRight(clr, 16))
		Dim green As Int = Bit.And(0xFF, Bit.UnsignedShiftRight(clr, 8))
		Dim blue As Int = Bit.And(0xFF, clr)
		
		' Convert to hex string manually
		Dim hexR As String = IntToHex(red)
		Dim hexG As String = IntToHex(green)
		Dim hexB As String = IntToHex(blue)
		
		' Pad with zeros if needed
		If hexR.Length = 1 Then hexR = "0" & hexR
		If hexG.Length = 1 Then hexG = "0" & hexG
		If hexB.Length = 1 Then hexB = "0" & hexB
		
		Return "#" & hexR & hexG & hexB
		
	Catch
		Log("Error in ColorToHex for color: " & clr & " - " & LastException.Message)
		Return "#FFFFFF" ' Default to white on error
	End Try
End Sub



' Helper function to convert integer to 2-digit hex string
Sub IntToHex(value As Int) As String
	Dim hexChars As String = "0123456789ABCDEF"
	Dim high As Int = Bit.And(0xF, Bit.UnsignedShiftRight(value, 4))
	Dim low As Int = Bit.And(0xF, value)
	Return hexChars.SubString2(high, high + 1) & hexChars.SubString2(low, low + 1)
End Sub

' Helper function to convert full 32-bit integer to 8-digit hex string
Sub IntToHex32(value As Int) As String
	Dim hexChars As String = "0123456789ABCDEF"
	Dim result As String = ""
	
	' Convert each byte (8 bits) to 2 hex digits
	For i = 3 To 0 Step -1
		Dim byteValue As Int = Bit.And(0xFF, Bit.UnsignedShiftRight(value, i * 8))
		Dim high As Int = Bit.And(0xF, Bit.UnsignedShiftRight(byteValue, 4))
		Dim low As Int = Bit.And(0xF, byteValue)
		result = result & hexChars.SubString2(high, high + 1) & hexChars.SubString2(low, low + 1)
	Next
	
	Return result
End Sub

' Debug function to test color conversion
Sub TestColorConversion
	' Test with yellow color (0xFFFFFF00)
	Dim yellowInt As Int = 0xFFFFFF00
	Dim yellowB4X As String = ColorToB4X(yellowInt)
	Log("Yellow test - Original: 0x" & IntToHex32(yellowInt) & ", B4X: " & yellowB4X)
	
	' Test with red color (0xFFFF0000)
	Dim redInt As Int = 0xFFFF0000
	Dim redB4X As String = ColorToB4X(redInt)
	Log("Red test - Original: 0x" & IntToHex32(redInt) & ", B4X: " & redB4X)
	
	' Test with green color (0xFF00FF00)
	Dim greenInt As Int = 0xFF00FF00
	Dim greenB4X As String = ColorToB4X(greenInt)
	Log("Green test - Original: 0x" & IntToHex32(greenInt) & ", B4X: " & greenB4X)
	
	' Test with blue color (0xFF0000FF)
	Dim blueInt As Int = 0xFF0000FF
	Dim blueB4X As String = ColorToB4X(blueInt)
	Log("Blue test - Original: 0x" & IntToHex32(blueInt) & ", B4X: " & blueB4X)
	
	' Test with the specific blue color from your example (R:26, G:51, B:153)
	Dim testBlueInt As Int = 0xFF1A3399
	Dim testBlueB4X As String = ColorToB4X(testBlueInt)
	Log("Test Blue (1A3399) - Original: 0x" & IntToHex32(testBlueInt) & ", B4X: " & testBlueB4X)
	
	' Test with original theme colors to verify format
	Dim originalYellowInt As Int = 0xFFAF912B
	Dim originalYellowB4X As String = ColorToB4X(originalYellowInt)
	Log("Original Yellow (AF912B) - Original: 0x" & IntToHex32(originalYellowInt) & ", B4X: " & originalYellowB4X)
	
	' Test with teal color (0xFF008080) to verify it works
	Dim tealInt As Int = 0xFF008080
	Dim tealB4X As String = ColorToB4X(tealInt)
	Log("Teal test (008080) - Original: 0x" & IntToHex32(tealInt) & ", B4X: " & tealB4X)
End Sub



' Updated ColorToB4X function to handle the conversion properly
Sub ColorToB4X(colorInt As Int) As String
	Try
		' Extract RGB components from ARGB integer (GetColorPickerValue returns ARGB format)
		' The colorInt is in format: AAAAAAAA RRRRRRRR GGGGGGGG BBBBBBBB
		Dim red As Int = Bit.And(0xFF, Bit.UnsignedShiftRight(colorInt, 16))
		Dim green As Int = Bit.And(0xFF, Bit.UnsignedShiftRight(colorInt, 8))
		Dim blue As Int = Bit.And(0xFF, colorInt)
		
		' Convert to B4X color format - B4X IDE expects BGR format (Blue-Green-Red)
		' Format: 0x00BBGGRR (Blue-Green-Red order, not RGB)
		Dim hexB As String = IntToHex(blue)
		Dim hexG As String = IntToHex(green)
		Dim hexR As String = IntToHex(red)
		
		' Pad with zeros if needed
		If hexB.Length = 1 Then hexB = "0" & hexB
		If hexG.Length = 1 Then hexG = "0" & hexG
		If hexR.Length = 1 Then hexR = "0" & hexR
		
		' Use BGR format: 0x00BBGGRR (this is what the IDE expects)
		Return "0x00" & hexB & hexG & hexR
		
	Catch
		Log("Error in ColorToB4X: " & LastException.Message)
		Return "0x00FFFFFF"
	End Try
End Sub




' Fixed SaveThemeFile method
Sub SaveThemeFile(themeName As String)

	Try
		Dim colors As Map
		colors.Initialize
		
		' Get colors from the actual ColorPicker objects
		For Each key As String In ColorPickers.Keys
			Select key
				Case "bg-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpBgColor)))
				Case "text-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpTextColor)))
				Case "line-numbers-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpLineNumbersColor)))
				Case "line-numbers-bg"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpLineNumbersBg)))
				Case "comment-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpCommentColor)))
				Case "keyword-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpKeywordColor)))
				Case "string-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpStringColor)))
				Case "number-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpNumberColor)))
				Case "mytype-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpTypeColor)))
				Case "identifier-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpIdentifierColor)))
				Case "operator-color"
					colors.Put(key,ColorToB4X(GetColorPickerValue(cpOperatorColor)))
			End Select
		Next
		
		Dim xmlContent As String = $"<UserSettings>
	<ApplicationIdentity version="10.0"/>
	<ToolsOptions>
		<ToolsOptionsCategory name="Environment" RegisteredName="Environment"/>
	</ToolsOptions>
	<Category name="Environment_Group" RegisteredName="Environment_Group">
		<Category name="Environment_FontsAndColors" Category="{1EDA5DD4-927A-43a7-810E-7FD247D0DA1D}" Package="{DA9FB551-C724-11d0-AE1F-00A0C90FFFC3}" RegisteredName="Environment_FontsAndColors" PackageName="Visual Studio Environment Package">
			<PropertyValue name="Version">2</PropertyValue>
			<FontsAndColors Version="2.0">
				<Categories>
					<Category GUID="{A27B4E24-A735-4D1D-B8E7-9716E1E3D8E0}" FontIsDefault="Yes">
						<Items>
							<Item Name="Line Numbers" Foreground="${colors.Get("line-numbers-color")}" Background="${colors.Get("line-numbers-bg")}" BoldFont="No"/>
							<Item Name="Plain Text" Foreground="${colors.Get("text-color")}" Background="${colors.Get("bg-color")}" BoldFont="No"/>
							<Item Name="Comment" Foreground="${colors.Get("comment-color")}" Background="0x02000000" BoldFont="No"/>
							<Item Name="Identifier" Foreground="${colors.Get("identifier-color")}" Background="0x02000000" BoldFont="No"/>
							<Item Name="Number" Foreground="${colors.Get("number-color")}" Background="0x02000000" BoldFont="No"/>
							<Item Name="Operator" Foreground="${colors.Get("operator-color")}" Background="0x02000000" BoldFont="No"/>
							<Item Name="String" Foreground="${colors.Get("string-color")}" Background="0x02000000" BoldFont="No"/>
							<Item Name="Keyword" Foreground="${colors.Get("keyword-color")}" Background="0x02000000" BoldFont="No"/>
							<Item Name="Type" Foreground="${colors.Get("mytype-color")}" Background="0x02000000" BoldFont="No"/>
						</Items>
					</Category>
				</Categories>
			</FontsAndColors>
		</Category>
	</Category>
</UserSettings>"$
		
		' Use DirectoryChooser for save dialog
		Dim d As DirectoryChooser
		d.Initialize
		Dim username As String = GetSystemProperty("user.name", "default")
		d.InitialDirectory = $"C:\Users\${username}\Desktop"$
		Dim result As Object = d.Show(MainForm)
		
		Log(result)
		
		If result <> Null Then
		
			
			Dim selectedPath As String = result
			File.WriteString(selectedPath, themeName & ".vssettings", xmlContent)
		
			lblStatus.Text = "Theme '" & themeName & " saved successfully!"
			lblStatus.TextColor = xui.Color_Green
		
		Else
		
			lblStatus.Text = "Save cancelled"
			lblStatus.TextColor = xui.Color_red
		
		End If
		
	Catch
		lblStatus.Text = "Error saving theme: " & LastException.Message
		lblStatus.TextColor = xui.Color_red
		Log("Error saving theme: " & LastException.Message)
	End Try

End Sub

