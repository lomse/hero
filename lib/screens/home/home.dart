import 'package:flutter/material.dart';
import 'package:heroes/screens/create/create.dart';
import 'package:heroes/screens/home/character_card.dart';
import 'package:heroes/services/character_store.dart';
import 'package:heroes/shared/styled_button.dart';
import 'package:heroes/shared/styled_text.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    context.read<CharacterStore>().fetchCharactersOnce();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Your Characters'), centerTitle: true),
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // list here
            Expanded(
              child: Consumer<CharacterStore>(
                builder: (context, value, child) => ListView.builder(
                  itemCount: value.characters.length,
                  itemBuilder: (_, index) {
                    return Dismissible(
                      key: ValueKey(value.characters[index].id),
                      onDismissed: (direction) {
                        context.read<CharacterStore>().removeCharacter(
                          value.characters[index],
                        );
                      },
                      child: CharacterCard(character: value.characters[index]),
                    );
                  },
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: StyledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CreateScreen()),
                  );
                },
                child: StyledHeading(text: 'Add Character'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
