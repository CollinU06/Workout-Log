import 'package:flutter/material.dart';
import 'player.dart';

class Team {
  Team({required this.name, required this.color});

  final String name; //name of the team
  final Color color; //color of the team
  final List<Player> players = []; //players on the team
}
