import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mat_darkmode_toggle_button/mat_darkmode_toggle_button.dart';

void main() {
  group('MatDarkmodeController', () {
    test('uses the mode "system" as long as the user did not choose another one', () {
      final MatDarkmodeController controller = MatDarkmodeController(store: InMemoryThemeModeStore());
      addTearDown(controller.dispose);
      expect(controller.value, ThemeMode.system);
    });

    test('accepts every supported mode', () async {
      final MatDarkmodeController controller = MatDarkmodeController(store: InMemoryThemeModeStore());
      addTearDown(controller.dispose);
      for (final ThemeMode mode in ThemeMode.values) {
        await controller.setMode(mode);
        expect(controller.value, mode);
      }
    });

    test('declares exactly the three modes of the specification', () {
      expect(ThemeMode.values, <ThemeMode>[ThemeMode.system, ThemeMode.light, ThemeMode.dark]);
    });

    test('can be set to no chosen mode, which keeps nothing in the store', () async {
      final InMemoryThemeModeStore store = InMemoryThemeModeStore();
      final MatDarkmodeController controller = MatDarkmodeController(store: store);
      addTearDown(controller.dispose);
      await controller.setMode(ThemeMode.dark);

      await controller.setMode(null);

      expect(controller.value, isNull);
      expect(await store.load(), ThemeMode.system);
    });

    test('notifies its listeners when the mode changes', () async {
      final MatDarkmodeController controller = MatDarkmodeController(store: InMemoryThemeModeStore());
      addTearDown(controller.dispose);
      int amountOfNotifications = 0;
      controller.addListener(() => amountOfNotifications++);
      await controller.setMode(ThemeMode.dark);
      expect(amountOfNotifications, 1);
    });

    test('does not notify its listeners when the mode which is already set is set again', () async {
      final MatDarkmodeController controller = MatDarkmodeController(store: InMemoryThemeModeStore());
      addTearDown(controller.dispose);
      await controller.setMode(ThemeMode.dark);
      int amountOfNotifications = 0;
      controller.addListener(() => amountOfNotifications++);
      await controller.setMode(ThemeMode.dark);
      expect(amountOfNotifications, 0);
    });

    test('stores the chosen mode', () async {
      final InMemoryThemeModeStore store = InMemoryThemeModeStore();
      final MatDarkmodeController controller = MatDarkmodeController(store: store);
      addTearDown(controller.dispose);
      await controller.setMode(ThemeMode.light);
      expect(await store.load(), ThemeMode.light);
    });

    test('applies the mode which was stored by a previous run', () async {
      final MatDarkmodeController controller = MatDarkmodeController(store: InMemoryThemeModeStore(initialMode: ThemeMode.dark));
      addTearDown(controller.dispose);
      await controller.loadPersistedMode();
      expect(controller.value, ThemeMode.dark);
    });
  });
}
