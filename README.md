# B4X Theme Creator

A powerful theme creator and editor for the B4X IDE Suite (B4A, B4J, B4i) that allows you to create custom color schemes for your development environment.

## Features

- **Visual Color Picker**: Easy-to-use color picker interface for selecting colors
- **Live Preview**: Real-time preview of your theme with syntax highlighting
- **Preset Themes**: Built-in themes (Vibrant Ink, Dark, Light) to get you started
- **Custom Themes**: Create and save your own custom themes
- **B4X IDE Compatible**: Generates `.vssettings` files that work directly with B4X IDE
- **Multiple Color Elements**: Customize all aspects of your editor:
  - Background color
  - Text color
  - Line numbers color and background
  - Comment color
  - Keyword color
  - String color
  - Number color
  - Type color
  - Identifier color
  - Operator color

## How It Works

The B4X Theme Creator uses the correct **BGR (Blue-Green-Red) color format** that the B4X IDE expects, ensuring that the colors you select are exactly what you see in the IDE.

### Color Format
- **Input**: Standard RGB color picker
- **Output**: B4X IDE compatible `0x00BBGGRR` format
- **Compatibility**: Works with all B4X IDE versions

## Usage

1. **Launch the Application**: Run the B4X Theme Creator
2. **Choose a Preset**: Start with one of the built-in themes (Vibrant Ink, Dark, Light)
3. **Customize Colors**: Use the color pickers to modify individual elements
4. **Preview**: See your changes in real-time in the preview panel
5. **Save Theme**: Click "Save Theme" to generate a `.vssettings` file
6. **Import to B4X IDE**: Load the saved theme file in your B4X IDE

## Installation

1. Clone or download this repository
2. Open the project in B4J IDE
3. Run the application
4. Start creating your custom themes!

## Technical Details

### Color Conversion
The application handles color conversion from JavaFX Color objects to B4X IDE format:
- Extracts RGB values from JavaFX Color objects
- Converts to BGR format required by B4X IDE
- Generates proper hex color codes with alpha channel

### File Format
Generated theme files are in Visual Studio `.vssettings` format, which is compatible with the B4X IDE.

## Requirements

- B4J IDE (for running the theme creator)
- JavaFX support
- Windows, macOS, or Linux

## Contributing

Feel free to contribute to this project by:
- Adding new preset themes
- Improving the UI
- Adding new color customization options
- Reporting bugs or suggesting features

## License

This project is open source and available under the MIT License.

## Support

If you encounter any issues or have questions, please open an issue in the repository.

---

**Note**: This theme creator specifically addresses the color format requirements of the B4X IDE, ensuring that your selected colors appear exactly as intended in your development environment.
