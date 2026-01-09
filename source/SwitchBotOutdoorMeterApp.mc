import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

using Toybox.BluetoothLowEnergy as Ble;

(:glance)
class SwitchBotOutdoorMeterApp extends Application.AppBase {
    private var _bleHander = null;

    function initialize() {
        AppBase.initialize();
        _bleHander = new BleHandler();
        Ble.setDelegate(_bleHander);
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
        System.println("Start scanning...");
        Ble.setScanState(Ble.SCAN_STATE_SCANNING);
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
        Ble.setScanState(Ble.SCAN_STATE_OFF);
        System.println("Scanning stopped!");
    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        System.println("Getting initial view...");
        var view = new SwitchBotOutdoorMeterView();
        _bleHander.setNotifyView(view);
        return [ view ];
    }

    function getGlanceView() as [ GlanceView ] or [ GlanceView, GlanceViewDelegate ] or Null {
        System.println("Getting glance view...");
        var view = new SwitchBotOutdoorMeterGlanceView();
        _bleHander.setNotifyView(view);
        return [ view ];
    }

}

function getApp() as SwitchBotOutdoorMeterApp {
    return Application.getApp() as SwitchBotOutdoorMeterApp;
}