import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Lang;

class SwitchBotOutdoorMeterView extends WatchUi.View {
    private var _temperature = null;
    private var _humidity = null;

    function initialize() {
        View.initialize();
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();

        // get dimensions for centering
        var centerX = dc.getWidth() / 2;
        var centerY = dc.getHeight() / 2;

        // calculate font height for vertical centering
        var font = Graphics.FONT_LARGE;
        var fontHeight = dc.getFontHeight(font);

        // get the temperature unit from the user preferences
        var useFahrenheit = isUsingFahrenheit();

        // prepare default temperature string to draw
        var tempStr = "--.- °C";
        if (useFahrenheit) {
            tempStr = "--.- °F";
        }

        // prepare default humidity string to draw
        var humStr = "-- %";

        // update temperature string if data is available
        if (_temperature != null) {
            var displayTemp = _temperature;
            var tempUnit = "°C";

            if (useFahrenheit) {
                displayTemp = convertCelsiusToFahrenheit(_temperature);
                tempUnit = "°F";
            }
            tempStr = displayTemp.format("%.1f") + " " + tempUnit;
        }

        // update humidity string if data is available
        if (_humidity != null) {
            humStr = _humidity.format("%d") + " %";
        }

        // draw the text centered
        dc.drawText(centerX, centerY - fontHeight, font, tempStr, Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(centerX, centerY, font, humStr, Graphics.TEXT_JUSTIFY_CENTER);
    }

    // Called when BLE data is updated
    function onBleDataUpdate(temperature as Lang.Float or Null, humidity as Lang.Integer or Null) as Void {
        _temperature = temperature;
        _humidity = humidity;
        
        // Trigger a view update to reflect new data
        WatchUi.requestUpdate();
    }
}