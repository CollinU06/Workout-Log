import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/player.dart';
import 'package:to_dont_list/objects/team.dart';
import 'package:to_dont_list/widgets/player_table.dart';
import 'package:to_dont_list/widgets/player_tile.dart';
import 'package:to_dont_list/widgets/to_do_dialog.dart';

void main() {
  runApp(const MaterialApp(
    title: 'Pickup Roster',
    home: ToDoList(),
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
  final Team redTeam = Team(name: 'Red', color: Colors.red);
  final Team blueTeam = Team(name: 'Blue', color: Colors.blue);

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
      appBar: AppBar(title: const Text('Pickup Roster')),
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
                TextButton(
                  onPressed: () => setState(() => showTable = !showTable),
                  child: const Text('Teams'),
                ),
              ],
            ),
          ),
          Text(
            '${redTeam.name}: ${redTeam.players.length}   ${blueTeam.name}: ${blueTeam.players.length}',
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
          Padding(
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                onPressed: _splitTeams,
                icon: const Icon(Icons.shuffle),
                label: const Text('Split teams'),
              ),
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
        child: const Icon(Icons.add),
      ),
    );
  }
}
