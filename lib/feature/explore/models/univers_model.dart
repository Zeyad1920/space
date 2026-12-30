import 'package:space_assim/core/styles/app_asset.dart';

class Planet {
  const Planet(this.name, this.image,  this.subtitle,
     this.about,
     this.facts,);

  final String name;
  final String image;
   final String subtitle;
  final String about;
  final Map<String, String> facts;

  
}

    
const planets = [
  Planet(
    'Mercury',
    AppAsset.mercury,
    'Mercury: The Swift Planet',
    'Mercury is the smallest planet in the Solar System and the closest to '
        'the Sun. It has almost no atmosphere, so temperatures swing from '
        'extreme heat by day to extreme cold by night.',
    {
      'Distance from Sun (km)': '57909000',
      'Length of Day (hours)': '1407.6',
      'Orbital Period (Earth years)': '0.24',
      'Radius (km)': '2440',
      'Mass (kg)': '3.30 × 10²³',
      'Gravity (m/s²)': '3.7',
      'Surface Area (km²)': '7.48 × 10⁷',
    },
  ),
  Planet(
    'Earth',
    AppAsset.earth,
    'Earth: Our Blue Marble',
    'Earth is the only known planet that supports life. It has liquid water, '
        'a breathable atmosphere and a magnetic field that protects it from '
        'harmful solar radiation.',
    {
      'Distance from Sun (km)': '149598026',
      'Length of Day (hours)': '23.93',
      'Orbital Period (Earth years)': '1',
      'Radius (km)': '6371',
      'Mass (kg)': '5.972 × 10²⁴',
      'Gravity (m/s²)': '9.81',
      'Surface Area (km²)': '5.10 × 10⁸',
    },
  ),
  Planet(
    'Jupiter',
    AppAsset.jupiter,
    'Jupiter: The Gas Giant',
    'Jupiter is the largest planet in the Solar System. It is made mostly of '
        'hydrogen and helium, and its Great Red Spot is a giant storm that '
        'has lasted for centuries.',
    {
      'Distance from Sun (km)': '778500000',
      'Length of Day (hours)': '9.93',
      'Orbital Period (Earth years)': '11.86',
      'Radius (km)': '69911',
      'Mass (kg)': '1.898 × 10²⁷',
      'Gravity (m/s²)': '24.79',
      'Surface Area (km²)': '6.14 × 10¹⁰',
    },
  ),
];