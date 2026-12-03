import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/player.dart';
import 'package:to_dont_list/objects/team.dart';
import 'package:to_dont_list/theme.dart';
import 'package:to_dont_list/widgets/player_table.dart';
import 'package:to_dont_list/widgets/player_tile.dart';
import 'package:to_dont_list/widgets/to_do_dialog.dart';

void main() {
  runApp(MaterialApp(
    title: 'Pickup Roster',
    theme: buildRosterTheme(),
    home: const ToDoList(),
  )); // MateriaApp
}

class ToDoList extends StatefulWidget {
  // StatefulWidget because the list of players can change
  const ToDoList({super.key});

  @override
  State<ToDoList> createState() =>
      _ToDoListState(); // Create the state for the ToDoList widget
}

class _ToDoListState extends State<ToDoList> {
  // State class for the ToDoList widget
  final List<Player> players = [];
  bool showConfirmedOnly = false;
  bool showTable = false;
  final Team redTeam = Team(name: 'Red', color: RosterColors.red);
  final Team blueTeam = Team(name: 'Blue', color: RosterColors.blue);

  void _handleNewPlayer(
    // Callback function to handle adding a new player
    String name,
    TextEditingController textController,
  ) {
    if (name.trim().isEmpty) return;

    setState(() {
      players.insert(0, Player(name: name.trim()));
      textController.clear();
    });
  }

  void _togglePlayer(Player player) {
    // Callback function to toggle the confirmed status of a player
    setState(() {
      player.toggleConfirmed();
    });
  }

  void _removePlayer(Player player) {
    // Callback function to remove a player from the list
    setState(() {
      players.remove(player);
      redTeam.players.remove(player);
      blueTeam.players.remove(player);
    });
  }

  void _toggleFilter() {
    // Callback function to toggle the filter for showing only confirmed players
    setState(() {
      showConfirmedOnly = !showConfirmedOnly;
    });
  }

  void _splitTeams() {
    // Callback function to split the confirmed players into two teams
    setState(() {
      redTeam.players.clear();
      blueTeam.players.clear();

      final confirmedPlayers =
          players.where((player) => player.confirmed).toList();
      confirmedPlayers.shuffle();

      for (int i = 0; i < confirmedPlayers.length; i++) {
        if (i % 2 == 0) {
          redTeam.players.add(confirmedPlayers[i]);
        } else {
          blueTeam.players.add(confirmedPlayers[i]);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final confirmedCount = players.where((player) => player.confirmed).length;

    final visiblePlayers = showConfirmedOnly
        ? players.where((player) => player.confirmed).toList()
        : players;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pickup Roster'),
        actions: [
          TextButton.icon(
            onPressed: () => setState(() => showTable = !showTable),
            icon: const Icon(Icons.groups),
            label: const Text('Teams'),
            style: TextButton.styleFrom(foregroundColor: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Confirmed: $confirmedCount / ${players.length}',
                  ),
                ),
                TextButton(
                  onPressed: _toggleFilter,
                  child: Text(
                    showConfirmedOnly ? 'Show all' : 'Confirmed only',
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  '${redTeam.name}: ${redTeam.players.length}',
                  style: TextStyle(
                    color: redTeam.color,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ElevatedButton.icon(
                      onPressed: _splitTeams,
                      icon: const Icon(Icons.shuffle),
                      label: const Text('Split teams'),
                    ),
                  ),
                ),
                Text(
                  '${blueTeam.name}: ${blueTeam.players.length}',
                  style: TextStyle(
                    color: blueTeam.color,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          if (showTable)
            Expanded(
              child: PlayerTable(teams: [redTeam, blueTeam]),
            ),
          if (!showTable)
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: visiblePlayers.map((player) {
                  return PlayerTile(
                    player: player,
                    onToggle: () => _togglePlayer(player),
                    onRemove: () => _removePlayer(player),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add player',
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => ToDoDialog(
              onListAdded: _handleNewPlayer,
            ),
          );
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }
}
