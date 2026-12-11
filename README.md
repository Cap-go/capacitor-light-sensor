# @capgo/capacitor-light-sensor

Read the ambient light level from the device sensor in your Capacitor app, to adapt themes, brightness or camera hints to the room.

<a href="https://capgo.app/?ref=plugin_light_sensor"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-light-sensor" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_light_sensor">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_light_sensor) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-light-sensor` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-light-sensor to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_light_sensor) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_light_sensor)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-light-sensor/main/assets/github-social-preview.png" alt="@capgo/capacitor-light-sensor for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Live readings**: `start()` streams lux values through the `lightSensorChange` event.
- **Sampling control**: pass an update interval to `start()`.
- **Availability**: `isAvailable()` checks for a light sensor first.
- **Stop**: `stop()` ends updates to save battery.
- **Permissions**: `checkPermissions()` and `requestPermissions()` exist for API parity. Both always report `highSamplingRate` as granted.
- **Platforms**: Android. Android only. iOS has no public ambient light sensor API, and web is not available.

## Why Capacitor Light Sensor?

- **Real Ambient Light Data**: Get accurate light level readings in lux
- **Efficient Sensor Access**: Uses native Android sensor APIs for optimal performance
- **Configurable Update Intervals**: Control how often you receive sensor updates
- **Battery Conscious**: Start and stop the sensor as needed to conserve battery
- **TypeScript Support**: Full type definitions for a great developer experience

## Platform Support

| Platform | Support |
|----------|---------|
| Android  | ✅ Full support via TYPE_LIGHT sensor |
| iOS      | ❌ Not available (no public API) |
| Web      | ❌ Not available |

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-light-sensor` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-light-sensor@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Installation

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-light-sensor` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-light-sensor
npx cap sync
```

## Requirements

### Android
- Minimum SDK: 24 (Android 7.0)
- Target SDK: 36
- Device must have a light sensor (most Android phones do)

### High Sampling Rate (Android 12+)
For update intervals below 200ms on Android 12 and above, add this permission to your `AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.HIGH_SAMPLING_RATE_SENSORS" />
```

## Usage

```typescript
import { LightSensor } from '@capgo/capacitor-light-sensor';

// Check if sensor is available
const { available } = await LightSensor.isAvailable();

if (available) {
  // Start listening with 500ms update interval
  await LightSensor.start({ updateInterval: 500 });

  // Add listener for sensor data
  const handle = await LightSensor.addListener('lightSensorChange', (data) => {
    console.log(`Light level: ${data.illuminance} lux`);
    console.log(`Timestamp: ${data.timestamp}`);
  });

  // Later, stop the sensor
  await LightSensor.stop();
  await handle.remove();
}
```

## Light Level Reference

| Lux Value | Condition |
|-----------|-----------|
| 0.0001 | Moonless, overcast night |
| 0.27-1 | Full moon on a clear night |
| 3.4 | Dark limit of civil twilight |
| 50 | Family living room |
| 80 | Office hallway |
| 100 | Very dark overcast day |
| 400 | Sunrise/sunset on clear day |
| 1,000 | Overcast day |
| 10,000-25,000 | Full daylight (indirect) |
| 32,000-100,000 | Direct sunlight |

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/capacitor-device-info`](https://github.com/Cap-go/capacitor-device-info) ([docs](https://capgo.app/docs/plugins/device-info/)) — Need more than Reading Android ambient light illuminance (lux)? `@capgo/capacitor-device-info` includes this plus Cross-platform CPU, memory, GPU, storage, thermal, pressure, and proximity telemetry.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`isAvailable()`](#isavailable)
* [`start(...)`](#start)
* [`stop()`](#stop)
* [`addListener('lightSensorChange', ...)`](#addlistenerlightsensorchange-)
* [`removeAllListeners()`](#removealllisteners)
* [`checkPermissions()`](#checkpermissions)
* [`requestPermissions()`](#requestpermissions)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor plugin for accessing the device's ambient light sensor.

### isAvailable()

```typescript
isAvailable() => Promise<IsAvailableResult>
```

Check if the light sensor is available on the current device.
You should always check sensor availability before attempting to use it.

**Returns:** <code>Promise&lt;<a href="#isavailableresult">IsAvailableResult</a>&gt;</code>

**Since:** 0.0.1

--------------------


### start(...)

```typescript
start(options?: StartOptions | undefined) => Promise<void>
```

Start listening to light sensor updates.
This will begin sensor measurements at the specified interval.
Use `addListener` to receive the sensor data.

| Param         | Type                                                  | Description                            |
| ------------- | ----------------------------------------------------- | -------------------------------------- |
| **`options`** | <code><a href="#startoptions">StartOptions</a></code> | - Configuration options for the sensor |

**Since:** 0.0.1

--------------------


### stop()

```typescript
stop() => Promise<void>
```

Stop listening to light sensor updates.
This will stop the sensor and conserve battery.

**Since:** 0.0.1

--------------------


### addListener('lightSensorChange', ...)

```typescript
addListener(eventName: 'lightSensorChange', listenerFunc: LightSensorCallback) => Promise<PluginListenerHandle>
```

Add a listener for light sensor change events.
The listener will be called whenever new sensor data is available.

| Param              | Type                                                                | Description                                |
| ------------------ | ------------------------------------------------------------------- | ------------------------------------------ |
| **`eventName`**    | <code>'lightSensorChange'</code>                                    | - Must be 'lightSensorChange'              |
| **`listenerFunc`** | <code><a href="#lightsensorcallback">LightSensorCallback</a></code> | - Callback function to receive sensor data |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 0.0.1

--------------------


### removeAllListeners()

```typescript
removeAllListeners() => Promise<void>
```

Remove all listeners for light sensor events.

**Since:** 0.0.1

--------------------


### checkPermissions()

```typescript
checkPermissions() => Promise<PermissionStatus>
```

Check the current permission status for high sampling rate sensors.
On Android 12+, the HIGH_SAMPLING_RATE_SENSORS permission is required
for sensor update intervals below 200ms.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 0.0.1

--------------------


### requestPermissions()

```typescript
requestPermissions() => Promise<PermissionStatus>
```

Request permission for high sampling rate sensors.
On Android 12+, this requests the HIGH_SAMPLING_RATE_SENSORS permission.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 0.0.1

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<VersionResult>
```

Get the current version of the plugin.

**Returns:** <code>Promise&lt;<a href="#versionresult">VersionResult</a>&gt;</code>

**Since:** 0.0.1

--------------------


### Interfaces


#### IsAvailableResult

Result indicating whether the sensor is available.

| Prop            | Type                 | Description                                                                                                         | Since |
| --------------- | -------------------- | ------------------------------------------------------------------------------------------------------------------- | ----- |
| **`available`** | <code>boolean</code> | Whether the light sensor is available on this device. Always false on iOS as the light sensor API is not available. | 0.0.1 |


#### StartOptions

Options for starting the light sensor listener.

| Prop                 | Type                | Description                                                                                                                                                                    | Default          | Since |
| -------------------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------- | ----- |
| **`updateInterval`** | <code>number</code> | The desired interval between sensor updates in milliseconds. On Android 12+, there's a minimum interval of 200ms unless the app has the HIGH_SAMPLING_RATE_SENSORS permission. | <code>200</code> | 0.0.1 |


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


#### LightSensorMeasurement

A single light sensor measurement.

| Prop              | Type                | Description                                          | Since |
| ----------------- | ------------------- | ---------------------------------------------------- | ----- |
| **`illuminance`** | <code>number</code> | Ambient light level in lux (lx).                     | 0.0.1 |
| **`timestamp`**   | <code>number</code> | Timestamp of the measurement in seconds since epoch. | 0.0.1 |


#### PermissionStatus

Result of a permission request or check.

| Prop                   | Type                                                                      | Description                                                                                                                                | Since |
| ---------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ | ----- |
| **`highSamplingRate`** | <code>'prompt' \| 'prompt-with-rationale' \| 'granted' \| 'denied'</code> | Whether the high sampling rate sensor permission is granted. On Android 12+, this permission is required for update intervals below 200ms. | 0.0.1 |


#### VersionResult

Plugin version information.

| Prop          | Type                | Description                        | Since |
| ------------- | ------------------- | ---------------------------------- | ----- |
| **`version`** | <code>string</code> | The current version of the plugin. | 0.0.1 |


### Type Aliases


#### LightSensorCallback

Callback function for light sensor updates.

<code>(measurement: <a href="#lightsensormeasurement">LightSensorMeasurement</a>): void</code>

</docgen-api>

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md) for details on how to contribute to this plugin.

## License

[MPL-2.0](./LICENSE)

## Credits

This SDK has been inspired by [Expo light sensor](https://docs.expo.dev/versions/latest/sdk/light-sensor/).
