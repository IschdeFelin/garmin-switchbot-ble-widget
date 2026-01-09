import Toybox.Lang;

using Toybox.BluetoothLowEnergy as Ble;

(:glance)
class BleHandler extends Ble.BleDelegate {
    private var _notifyView = null;
    private var _temperature = null;
    private var _humidity = null;

    function initialize() {
        BleDelegate.initialize();
    }

    function onScanResults(scanResults as Ble.Iterator) as Void {
        for (
            var res = scanResults.next() as Ble.ScanResult?;
            res != null;
            res = scanResults.next() as Ble.ScanResult?
        ) {
            var sensorMac = Application.Properties.getValue("macAddress") as Lang.String;
            // sensorMac = "D0:C8:42:46:32:1C";
            if (sensorMac != null && sensorMac.length() == 17) {
                if (!res.hasAddress(sensorMac)) {
                    continue;
                }
            }

            // System.println("Found SwitchBot Meter: " + res.getRawData());
            var data = res.getManufacturerSpecificData(0x0969);
            if (data == null || data.size() != 12) {
                continue;
            }

            // process humidity
            _humidity = data[10] & 0x7F;

            // process temperature
            var tempRaw = ((data[8] & 0x0F) * 0.1) + (data[9] & 0x7F);
            if ((data[9] & 0x80) > 0) {
                tempRaw *= 1;   // positive
            } else {
                tempRaw *= -1;  // negative
            }
            _temperature = tempRaw;
            System.println("Parsed data - Temp: " + _temperature + ", Hum: " + _humidity);

            // Notify the view about the new data
            if (_notifyView != null) {
                _notifyView.onBleDataUpdate(_temperature, _humidity);
            }
        }
    }

    function setNotifyView(viewInstance) as Void {
        _notifyView = viewInstance; // ToDo: weak reference?
    }
}