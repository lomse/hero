import 'package:flutter/material.dart';
import 'package:heroes/models/character.dart';
import 'package:heroes/screens/profile/profile.dart';
import 'package:heroes/shared/styled_text.dart';
import 'package:heroes/theme.dart';

class CharacterCard extends StatelessWidget {
  const CharacterCard({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Hero(
              tag: character.id.toString(),
              child: Image.asset(
                'assets/img/vocations/${character.vocation.image}',
                width: 80,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StyledHeading(text: character.name),
                  Text(character.vocation.title),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Profile(character: character),
                  ),
                );
              },
              icon: Icon(Icons.arrow_forward_ios),
              color: AppColors.textColor,
            ),
          ],
        ),
      ),
    );
  }
}
