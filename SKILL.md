---
name: react-native-current-api-guardrails
description: Build, review, or update React Native code using APIs that are current for the project's installed React Native version. Use for React Native screens, tutorials, examples, refactors, dependency setup, safe-area handling, keyboard behavior, navigation, native modules, or when an API may be deprecated or version-sensitive.
---

# React Native Current API Guardrails

Use the project's installed versions and current official documentation as the source of truth. Do not rely on remembered React Native examples when an API may have changed.

## Establish the project version

Before writing or correcting version-sensitive code:

1. Inspect `package.json` and the lockfile.
2. Identify the installed React Native version and relevant library versions.
3. Inspect existing project conventions and native setup.
4. Check official documentation for that version when there is any reasonable chance an API, installation step, or recommendation changed.
5. Prefer React Native documentation and the relevant library's official documentation or repository over blogs and copied snippets.

When producing a tutorial without an application repository, state the assumed React Native version or describe the supported version range.

## Safe-area rule

React Native core `SafeAreaView` is deprecated. Do not write:

```ts
import { SafeAreaView } from 'react-native';
```

Use `react-native-safe-area-context` instead:

```bash
npm install react-native-safe-area-context
```

For iOS projects with CocoaPods, install pods and rebuild the native app after adding the dependency:

```bash
npx pod-install
```

Wrap the application near its root with `SafeAreaProvider`, then use the package's `SafeAreaView`:

```ts
import { StatusBar, StyleSheet } from 'react-native';
import {
  SafeAreaProvider,
  SafeAreaView,
} from 'react-native-safe-area-context';

export default function App() {
  return (
    <SafeAreaProvider>
      <SafeAreaView edges={['top', 'bottom']} style={styles.safeArea}>
        <StatusBar barStyle="dark-content" />
        <RootScreen />
      </SafeAreaView>
    </SafeAreaProvider>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
  },
});
```

Choose `edges` deliberately. Do not add every edge automatically when a navigation container, tab bar, modal, or parent already handles some insets.

Use `useSafeAreaInsets()` when a custom layout needs individual inset values rather than a wrapper:

```ts
import { useSafeAreaInsets } from 'react-native-safe-area-context';

function FloatingComposer() {
  const insets = useSafeAreaInsets();

  return (
    <View style={{ paddingBottom: Math.max(insets.bottom, 12) }}>
      <Composer />
    </View>
  );
}
```

Official reference: <https://reactnative.dev/docs/safeareaview>

## Deprecation review

For every React Native import in new tutorial or application code:

1. Confirm the symbol exists in the installed version.
2. Check whether its official documentation marks it deprecated.
3. Use the recommended replacement when practical.
4. Include required dependency installation, pod installation, and rebuild steps.
5. Explain why a replacement is used when learners may encounter the older API in existing tutorials.

Pay particular attention to:

- safe-area components;
- keyboard and input handling;
- navigation APIs;
- permissions;
- storage libraries;
- lists and performance props;
- image and media APIs;
- animation libraries;
- native module linking and architecture compatibility; and
- APIs that behave differently on Android and iOS.

Do not call an API deprecated without checking documentation for the relevant version. Do not silently modernize code in a way that changes behavior.

## Dependency and native-build checks

When adding a React Native library:

1. Read its official installation and compatibility instructions.
2. Check peer dependencies against the current project.
3. Determine whether it or any transitive dependency contains native code.
4. Ensure native libraries that require autolinking are direct application dependencies; do not assume transitive npm installation makes them visible to React Native autolinking.
5. Verify native discovery with `npx react-native config` when autolinking matters.
6. Include CocoaPods installation for iOS when required.
7. Tell the learner to rebuild the native application when a JavaScript refresh is insufficient.
8. Avoid claiming Expo Go compatibility unless the dependency and installed Expo SDK support it.
9. Avoid installing unnecessary peer packages merely because an old example included them.

## Tutorial-code checks

Before publishing React Native code:

- Confirm every import comes from the correct package.
- Confirm prop names and TypeScript signatures against installed types or official source.
- Keep `.ts` for files without JSX and `.tsx` for files containing JSX.
- If the documentation renderer does not highlight `tsx`, a `ts` Markdown fence may be used for display while the actual filename remains `.tsx`.
- Provide complete imports in copyable examples.
- Include loading, disabled, empty, and error behavior where relevant.
- Add accessibility roles and labels to custom interactive components.
- Verify Android and iOS differences instead of assuming parity.
- Separate implemented behavior from mocked or planned behavior.

## Verification

After making changes:

1. Run the project's type checker and linter when available.
2. Build or run the most relevant platform in proportion to the change.
3. Verify native dependency installation when imports cross the JavaScript/native boundary.
4. Render tutorial output and inspect the generated code block when documentation is being edited.
5. Search the changed files for the deprecated import or pattern that was replaced.

For the safe-area migration, verification must confirm that no changed example imports `SafeAreaView` from `react-native` and that `react-native-safe-area-context` is included in setup instructions.
