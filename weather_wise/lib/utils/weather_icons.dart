
import 'package:flutter/material.dart';

class WeatherIcons {
  // Return the appropriate icon for a WeatherAPI condition code.
  static IconData getIcon(int code) {
    switch (code) {
    // Sunny and clear.
      case 1000:
        return Icons.wb_sunny_rounded;

    // Partly cloudy.
      case 1003:
        return Icons.wb_cloudy_rounded;

    // Cloudy and overcast.
      case 1006:
      case 1009:
        return Icons.cloud_rounded;

    // Mist and fog.
      case 1030:
      case 1135:
      case 1147:
        return Icons.foggy;

    // Light drizzle.
      case 1150:
      case 1153:
      case 1168:
      case 1171:
        return Icons.grain_rounded;

    // Rain.
      case 1180:
      case 1183:
      case 1186:
      case 1189:
      case 1192:
      case 1195:
      case 1198:
      case 1201:
      case 1240:
      case 1243:
      case 1246:
        return Icons.water_drop_rounded;

    // Snow and ice.
      case 1066:
      case 1069:
      case 1072:
      case 1114:
      case 1117:
      case 1204:
      case 1207:
      case 1210:
      case 1213:
      case 1216:
      case 1219:
      case 1222:
      case 1225:
      case 1237:
      case 1249:
      case 1252:
      case 1255:
      case 1258:
      case 1261:
      case 1264:
        return Icons.ac_unit_rounded;

    // Thunderstorms.
      case 1087:
      case 1273:
      case 1276:
      case 1279:
      case 1282:
        return Icons.thunderstorm_rounded;

    // Default icon.
      default:
        return Icons.cloud_queue_rounded;
    }
  }

  // Return a readable weather description.
  static String getDescription(int code) {
    switch (code) {
      case 1000:
        return 'Clear / Sunny';

      case 1003:
        return 'Partly Cloudy';

      case 1006:
        return 'Cloudy';

      case 1009:
        return 'Overcast';

      case 1030:
        return 'Mist';

      case 1135:
        return 'Fog';

      case 1147:
        return 'Freezing Fog';

      case 1150:
      case 1153:
        return 'Drizzle';

      case 1168:
      case 1171:
        return 'Freezing Drizzle';

      case 1180:
      case 1183:
      case 1186:
      case 1189:
      case 1192:
      case 1195:
      case 1198:
      case 1201:
        return 'Rain';

      case 1240:
      case 1243:
      case 1246:
        return 'Rain Showers';

      case 1087:
      case 1273:
      case 1276:
      case 1279:
      case 1282:
        return 'Thunderstorm';

      case 1066:
      case 1069:
      case 1072:
      case 1114:
      case 1117:
      case 1204:
      case 1207:
      case 1210:
      case 1213:
      case 1216:
      case 1219:
      case 1222:
      case 1225:
      case 1237:
      case 1249:
      case 1252:
      case 1255:
      case 1258:
      case 1261:
      case 1264:
        return 'Snow / Ice';

      default:
        return 'Weather Conditions';
    }
  }
}
