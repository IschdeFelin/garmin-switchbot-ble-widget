import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Lang;

(:glance)
class SwitchBotOutdoorMeterGlanceView extends WatchUi.GlanceView {
    private var _temperature = null;
    private var _humidity = null;

    function initialize() {
        GlanceView.initialize();
    }

    // Update the glance view
    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);

        // get dimensions for centering
        var startX = dc.getWidth() * 0.075;
        var centerY = dc.getHeight() / 2;

        // get the temperature unit from the user preferences
        var useFahrenheit = isUsingFahrenheit();

        // prepare default string to draw
        var glanceStr = "--.-°C | --%";
        if (useFahrenheit) {
            glanceStr = "--.-°F | --%";
        }

        // update glance string if data is available
        if (_temperature != null && _humidity != null) {
            var displayTemp = _temperature;
            var tempUnit = "°C";
            if (useFahrenheit) {
                displayTemp = convertCelsiusToFahrenheit(_temperature);
                tempUnit = "°F";
            }
            glanceStr = displayTemp.format("%.1f") + tempUnit + " | " + _humidity.format("%d") + "%";
        }

        // draw the text vertically centered
        dc.drawText(startX, centerY, Graphics.FONT_GLANCE, glanceStr, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    // Called when BLE data is updated
    function onBleDataUpdate(temperature as Lang.Float or Null, humidity as Lang.Integer or Null) as Void {
        _temperature = temperature;
        _humidity = humidity;
        
        // Trigger a view update to reflect new data
        WatchUi.requestUpdate();
    }
}