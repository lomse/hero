import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heroes/models/character.dart';
import 'package:heroes/models/vocation.dart';
import 'package:heroes/screens/create/vocation_card.dart';
import 'package:heroes/screens/home/home.dart';
import 'package:heroes/services/character_store.dart';
import 'package:heroes/shared/styled_button.dart';
import 'package:heroes/shared/styled_text.dart';
import 'package:heroes/theme.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

var uuid = const Uuid();

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateState();
}

class _CreateState extends State<CreateScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _sloganController = TextEditingController();
  Vocation? _selectedVocation = Vocation.junkie;

  @override
  void dispose() {
    _nameController.dispose();
    _sloganController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_nameController.text.isEmpty || _sloganController.text.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: StyledHeading(text: 'Required Fields'),
          content: StyledText(text: 'Please enter a name and slogan'),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            StyledButton(
              onPressed: () => Navigator.pop(context),
              child: StyledHeading(text: 'Close'),
            ),
          ],
        ),
      );

      return;
    } else {
      context.read<CharacterStore>().addCharacter(
        Character(
          id: uuid.v4(),
          name: _nameController.text.trim(),
          slogan: _sloganController.text.trim(),
          vocation: _selectedVocation!,
        ),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Home()),
        (route) => false,
      );
    }
  }

  void _updateVocation(Vocation vocation) {
    setState(() {
      _selectedVocation = vocation;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const StyledTitle(text: 'Create Character')),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Center(child: Icon(Icons.code, color: AppColors.primary)),
                    Center(child: StyledHeading(text: 'Welcome, new player')),
                    Center(
                      child: StyledText(
                        text: 'Create a name and slogan for your character',
                      ),
                    ),
                    SizedBox(height: 30),
                    TextField(
                      controller: _nameController,
                      cursorColor: AppColors.textColor,
                      style: GoogleFonts.kanit(
                        textStyle: Theme.of(context).textTheme.bodyMedium,
                      ),
                      decoration: InputDecoration(
                        label: StyledText(text: 'Character Name'),
                        prefixIcon: Icon(Icons.person_2),
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: _sloganController,
                      cursorColor: AppColors.textColor,
                      style: GoogleFonts.kanit(
                        textStyle: Theme.of(context).textTheme.bodyMedium,
                      ),
                      decoration: InputDecoration(
                        label: StyledText(text: 'Character Slogan'),
                        prefixIcon: Icon(Icons.chat),
                      ),
                    ),
                    const SizedBox(height: 30),

                    Center(child: Icon(Icons.code, color: AppColors.primary)),
                    Center(child: StyledHeading(text: 'Choose a vocation')),
                    Center(
                      child: StyledText(
                        text:
                            'This determines your character\'s abilities and weapons',
                      ),
                    ),

                    const SizedBox(height: 30),

                    VocationCard(
                      vocation: Vocation.junkie,
                      onSelected: _updateVocation,
                      isSelected: _selectedVocation == Vocation.junkie,
                    ),
                    VocationCard(
                      vocation: Vocation.ninja,
                      onSelected: _updateVocation,
                      isSelected: _selectedVocation == Vocation.ninja,
                    ),
                    VocationCard(
                      vocation: Vocation.raider,
                      onSelected: _updateVocation,
                      isSelected: _selectedVocation == Vocation.raider,
                    ),
                    VocationCard(
                      vocation: Vocation.wizard,
                      onSelected: _updateVocation,
                      isSelected: _selectedVocation == Vocation.wizard,
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            Center(
              child: StyledButton(
                onPressed: _handleSubmit,
                child: StyledHeading(text: 'Create Character'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
