import 'package:flutter/material.dart';
import 'package:heroes/models/character.dart';
import 'package:heroes/screens/profile/heart.dart';
import 'package:heroes/screens/profile/skills_list.dart';
import 'package:heroes/screens/profile/stats_table.dart';
import 'package:heroes/services/character_store.dart';
import 'package:heroes/shared/styled_button.dart';
import 'package:heroes/shared/styled_text.dart';
import 'package:heroes/theme.dart';
import 'package:provider/provider.dart';

class Profile extends StatelessWidget {
  const Profile({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: StyledTitle(text: character.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // basic info - image, vocation, description
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: AppColors.secondary.withValues(alpha: 0.3),
                  child: Row(
                    children: [
                      Hero(
                        tag: character.id.toString(),
                        child: Image.asset(
                          'assets/img/vocations/${character.vocation.image}',
                          width: 140,
                          height: 140,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StyledHeading(text: character.vocation.title),
                            StyledText(text: character.vocation.description),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Heart(character: character),
                ),
              ],
            ),

            // heart

            // weapon and ability
            const SizedBox(height: 20),
            Center(child: Icon(Icons.code, color: AppColors.primary)),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: AppColors.secondary.withValues(alpha: 0.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const StyledHeading(text: 'Slogan'),
                    StyledText(text: character.slogan),
                    const SizedBox(height: 10),
                    const StyledHeading(text: 'Weapon of Choice'),
                    StyledText(text: character.vocation.weapon),
                    const SizedBox(height: 10),
                    const StyledHeading(text: 'Unique Ability'),
                    StyledText(text: character.vocation.ability),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            // stats & skills
            Container(
              alignment: Alignment.center,
              child: Column(
                children: [StatsTable(character), SkillList(character)],
              ),
            ),

            // save button
            StyledButton(
              onPressed: () {
                // update in db
                Provider.of<CharacterStore>(
                  context,
                  listen: false,
                ).saveCharacter(character);

                // show snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const StyledHeading(text: 'Character saved.'),
                    showCloseIcon: true,
                    backgroundColor: AppColors.secondary,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: const StyledHeading(text: 'save character'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
