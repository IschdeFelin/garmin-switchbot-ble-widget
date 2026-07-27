import Toybox.Application;
import Toybox.System;
import Toybox.Lang;

/**
 * Function to determine if the user prefers Fahrenheit or Celsius.
 * Returns true if Fahrenheit is preferred, false for Celsius.
 */
(:glance)
function isUsingFahrenheit() as Lang.Boolean {
    var unitPref = Application.Properties.getValue("temperatureUnit") as Lang.Number;
    var useFahrenheit = false; // default to Celsius

    // Check the preference value
    if (unitPref == 2) {
        // Fahrenheit
        useFahrenheit = true;
    } else if (unitPref == 1) {
        // Celsius
        useFahrenheit = false;
    } else { // Catch default (0) or any other unexpected value
        try {
            // Use device default
            var deviceUnit = System.getDeviceSettings().temperatureUnits;
            if (deviceUnit == System.UNIT_STATUTE) {
                useFahrenheit = true;
            }
        } catch (e) {
            // If unable to get device unit, default to Celsius
            useFahrenheit = false;
        }
    }
    return useFahrenheit;
}

(:glance)
function convertCelsiusToFahrenheit(celsius as Lang.Float) as Lang.Float {
    return (celsius * 9.0 / 5.0) + 32.0;
}