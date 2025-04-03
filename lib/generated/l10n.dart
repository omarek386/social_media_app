// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Sign In`
  String get signIn {
    return Intl.message('Sign In', name: 'signIn', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Enter your email`
  String get hintEmail {
    return Intl.message(
      'Enter your email',
      name: 'hintEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Enter your password`
  String get hintPassword {
    return Intl.message(
      'Enter your password',
      name: 'hintPassword',
      desc: '',
      args: [],
    );
  }

  /// `Sign up`
  String get signUp {
    return Intl.message('Sign up', name: 'signUp', desc: '', args: []);
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Enter your name`
  String get enterName {
    return Intl.message(
      'Enter your name',
      name: 'enterName',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password again`
  String get hintConfirmPassword {
    return Intl.message(
      'Enter your password again',
      name: 'hintConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get labelPhone {
    return Intl.message('Phone', name: 'labelPhone', desc: '', args: []);
  }

  /// `Enter your phone number`
  String get hintPhone {
    return Intl.message(
      'Enter your phone number',
      name: 'hintPhone',
      desc: '',
      args: [],
    );
  }

  /// `Student`
  String get student {
    return Intl.message('Student', name: 'student', desc: '', args: []);
  }

  /// `Instructor`
  String get instructor {
    return Intl.message('Instructor', name: 'instructor', desc: '', args: []);
  }

  /// `Graduated`
  String get graduated {
    return Intl.message('Graduated', name: 'graduated', desc: '', args: []);
  }

  /// `Please select a user type`
  String get selectUserError {
    return Intl.message(
      'Please select a user type',
      name: 'selectUserError',
      desc: '',
      args: [],
    );
  }

  /// `Please select an image`
  String get selectImageError {
    return Intl.message(
      'Please select an image',
      name: 'selectImageError',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get success {
    return Intl.message('Success', name: 'success', desc: '', args: []);
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Please enter a valid email`
  String get emailError {
    return Intl.message(
      'Please enter a valid email',
      name: 'emailError',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters`
  String get passwordError {
    return Intl.message(
      'Password must be at least 6 characters',
      name: 'passwordError',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully signed in`
  String get signInSuccess {
    return Intl.message(
      'You have successfully signed in',
      name: 'signInSuccess',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully signed up Please verify your email`
  String get signUpSuccess {
    return Intl.message(
      'You have successfully signed up Please verify your email',
      name: 'signUpSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Oops!`
  String get oops {
    return Intl.message('Oops!', name: 'oops', desc: '', args: []);
  }

  /// `Something went wrong`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Please try again`
  String get pleaseTryAgain {
    return Intl.message(
      'Please try again',
      name: 'pleaseTryAgain',
      desc: '',
      args: [],
    );
  }

  /// `Please verify your email`
  String get verifyEmail {
    return Intl.message(
      'Please verify your email',
      name: 'verifyEmail',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with`
  String get signInWith {
    return Intl.message('Sign in with', name: 'signInWith', desc: '', args: []);
  }

  /// `Learn & Connect with Ease!`
  String get onBoardingTitle1 {
    return Intl.message(
      'Learn & Connect with Ease!',
      name: 'onBoardingTitle1',
      desc: '',
      args: [],
    );
  }

  /// `Share Your Knowledge!`
  String get onBoardingTitle2 {
    return Intl.message(
      'Share Your Knowledge!',
      name: 'onBoardingTitle2',
      desc: '',
      args: [],
    );
  }

  /// `Learn from Experts!`
  String get onBoardingTitle3 {
    return Intl.message(
      'Learn from Experts!',
      name: 'onBoardingTitle3',
      desc: '',
      args: [],
    );
  }

  /// `Join Khalifa Learn Academy community and stay connected with fellow students and experts in fields like Flutter, Full Stack, Cybersecurity, Frontend, Backend, and more.`
  String get onBoardingDescription1 {
    return Intl.message(
      'Join Khalifa Learn Academy community and stay connected with fellow students and experts in fields like Flutter, Full Stack, Cybersecurity, Frontend, Backend, and more.',
      name: 'onBoardingDescription1',
      desc: '',
      args: [],
    );
  }

  /// `Connect with your peers through posts and chats, and stay updated with the latest news and courses.`
  String get onBoardingDescription2 {
    return Intl.message(
      'Connect with your peers through posts and chats, and stay updated with the latest news and courses.',
      name: 'onBoardingDescription2',
      desc: '',
      args: [],
    );
  }

  /// `Access premium educational content, join courses, and participate in workshops to enhance your skills in the latest technologies.`
  String get onBoardingDescription3 {
    return Intl.message(
      'Access premium educational content, join courses, and participate in workshops to enhance your skills in the latest technologies.',
      name: 'onBoardingDescription3',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get onBoardingButton {
    return Intl.message(
      'Get Started',
      name: 'onBoardingButton',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Update Profile`
  String get updateProfile {
    return Intl.message(
      'Update Profile',
      name: 'updateProfile',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully updated your profile`
  String get updateProfileSuccess {
    return Intl.message(
      'You have successfully updated your profile',
      name: 'updateProfileSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get enterPhoneNumber {
    return Intl.message(
      'Enter your phone number',
      name: 'enterPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Old Password`
  String get oldPassword {
    return Intl.message(
      'Old Password',
      name: 'oldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your old password`
  String get hintOldPassword {
    return Intl.message(
      'Enter your old password',
      name: 'hintOldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Add a Comment`
  String get addComment {
    return Intl.message(
      'Add a Comment',
      name: 'addComment',
      desc: '',
      args: [],
    );
  }

  /// `Comment added successfully`
  String get addCommentSuccess {
    return Intl.message(
      'Comment added successfully',
      name: 'addCommentSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Create New Post`
  String get createNewPost {
    return Intl.message(
      'Create New Post',
      name: 'createNewPost',
      desc: '',
      args: [],
    );
  }

  /// `Post uploaded successfully`
  String get uploadedPostSuccess {
    return Intl.message(
      'Post uploaded successfully',
      name: 'uploadedPostSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get share {
    return Intl.message('Share', name: 'share', desc: '', args: []);
  }

  /// `Home Screen`
  String get homeScreen {
    return Intl.message('Home Screen', name: 'homeScreen', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Chats`
  String get chats {
    return Intl.message('Chats', name: 'chats', desc: '', args: []);
  }

  /// `Comments :`
  String get comments {
    return Intl.message('Comments :', name: 'comments', desc: '', args: []);
  }

  /// `Select Image`
  String get selectImage {
    return Intl.message(
      'Select Image',
      name: 'selectImage',
      desc: '',
      args: [],
    );
  }

  /// `What's on your mind?`
  String get whatIsOnYourMind {
    return Intl.message(
      'What\'s on your mind?',
      name: 'whatIsOnYourMind',
      desc: '',
      args: [],
    );
  }

  /// `Please enter some content`
  String get enterContent {
    return Intl.message(
      'Please enter some content',
      name: 'enterContent',
      desc: '',
      args: [],
    );
  }

  /// `write the first comment xD `
  String get writeFirstComment {
    return Intl.message(
      'write the first comment xD ',
      name: 'writeFirstComment',
      desc: '',
      args: [],
    );
  }

  /// `added on`
  String get addedOn {
    return Intl.message('added on', name: 'addedOn', desc: '', args: []);
  }

  /// `Theme changed`
  String get themeChanged {
    return Intl.message(
      'Theme changed',
      name: 'themeChanged',
      desc: '',
      args: [],
    );
  }

  /// `you need to restart the app for changes to take effect`
  String get needToRestart {
    return Intl.message(
      'you need to restart the app for changes to take effect',
      name: 'needToRestart',
      desc: '',
      args: [],
    );
  }

  /// `change Theme`
  String get changeTheme {
    return Intl.message(
      'change Theme',
      name: 'changeTheme',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `User Name`
  String get userName {
    return Intl.message('User Name', name: 'userName', desc: '', args: []);
  }

  /// `Posted on`
  String get postedOn {
    return Intl.message('Posted on', name: 'postedOn', desc: '', args: []);
  }

  /// `No messages`
  String get noMessages {
    return Intl.message('No messages', name: 'noMessages', desc: '', args: []);
  }

  /// `Users`
  String get users {
    return Intl.message('Users', name: 'users', desc: '', args: []);
  }

  /// `Type a message`
  String get typeMessage {
    return Intl.message(
      'Type a message',
      name: 'typeMessage',
      desc: '',
      args: [],
    );
  }

  /// `change Language`
  String get changeLanguage {
    return Intl.message(
      'change Language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Language changed`
  String get languageChanged {
    return Intl.message(
      'Language changed',
      name: 'languageChanged',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
