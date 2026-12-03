import 'package:flutter/material.dart';
import '../objects/team.dart';

class PlayerTable extends StatelessWidget {
  const PlayerTable({
    super.key,
    required this.teams, // The teams to show, one column each
  });

  final List<Team> teams;

  @override
  Widget build(BuildContext context) {
    // Find the biggest team so we know how many rows we need
    int rowCount = 0;
    for (Team team in teams) {
      if (team.players.length > rowCount) {
        rowCount = team.players.length;
      }
    }

    return SingleChildScrollView(
      child: DataTable(
        columns: teams.map((team) {
          return DataColumn(
            label: Text(team.name, style: TextStyle(color: team.color)),
          );
        }).toList(),
        rows: List.generate(rowCount, (i) {
          return DataRow(
            cells: teams.map((team) {
              if (i < team.players.length) {
                return DataCell(Text(team.players[i].name));
              }
              return const DataCell(Text(''));
            }).toList(),
          );
        }),
      ),
    );
  }
}
