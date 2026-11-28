import 'models.dart';

const samples = <Sample>[
  (title: 'Garden stems', image: 'assets/garden.png'),
  (title: 'Tea break', image: 'assets/tea.png'),
  (title: 'Field notes', image: 'assets/journal.png'),
];
const seedPosts = [
  Post(
    'garden',
    'Maryam',
    'A handful of stems from our community garden. The little white flowers opened this morning.',
    'assets/garden.png',
    12,
    authorId: 'maryam',
  ),
  Post(
    'tea',
    'Hana',
    'Cardamom tea and a spare chair for a friend. What are you brewing today?',
    'assets/tea.png',
    8,
    authorId: 'hana',
  ),
  Post(
    'journal',
    'Safiya',
    'Starting a fresh notebook with one observation from each walk.',
    'assets/journal.png',
    5,
    authorId: 'safiya',
  ),
];
const friends = ['Maryam', 'Hana', 'Safiya'];
const shorts = <Short>[
  (
    title: 'TikTok 1',
    poster: 'assets/tiktok_samples/ssstik.io_1795880293832.jpg',
    video: 'assets/tiktok_samples/ssstik.io_1795880293832.mp4',
  ),
  (
    title: 'TikTok 2',
    poster: 'assets/tiktok_samples/ssstik.io_1795880341110.jpg',
    video: 'assets/tiktok_samples/ssstik.io_1795880341110.mp4',
  ),
  (
    title: 'TikTok 3',
    poster: 'assets/tiktok_samples/ssstik.io_1795880385506.jpg',
    video: 'assets/tiktok_samples/ssstik.io_1795880385506.mp4',
  ),
  (
    title: 'TikTok 4',
    poster: 'assets/tiktok_samples/ssstik.io_1795880427381.jpg',
    video: 'assets/tiktok_samples/ssstik.io_1795880427381.mp4',
  ),
  (
    title: 'TikTok 5',
    poster: 'assets/tiktok_samples/ssstik.io_1795880458301.jpg',
    video: 'assets/tiktok_samples/ssstik.io_1795880458301.mp4',
  ),
];
const products = <Product>[
  (
    title: 'Bud vase',
    image: 'assets/garden.png',
    price: '£18',
    detail: 'A small stoneware vase with a rounded base and space for a few garden stems.',
  ),
  (
    title: 'Everyday cup',
    image: 'assets/tea.png',
    price: '£12',
    detail: 'A generous handled cup for slow mornings and shared tea breaks.',
  ),
  (
    title: 'Pocket notebook',
    image: 'assets/journal.png',
    price: '£6',
    detail: 'A soft-cover pocket journal with unlined pages for sketches and field notes.',
  ),
];
const articles = <Article>[
  (
    title: 'A garden on the windowsill',
    author: 'Maryam',
    body: 'Our growing space started with a pot of mint by the kitchen sink. Each time someone came to make tea, they could see what had changed. A new leaf became an easy way to start a conversation.\n\nWe keep a small notebook beside the pot. One person draws a leaf, another writes down the first day a shoot appeared. On Fridays we open the window, turn the pots and read the week back to each other.',
  ),
  (
    title: 'Making room for tea',
    author: 'Hana',
    body: 'When my friend first came over, I spent an hour straightening the room. She went straight to the kitchen and asked if she could crush the cardamom. That became our ritual.\n\nNow I set out two cups and leave the pods whole. One of us puts the kettle on while the other opens the window. The tea takes a few minutes. The conversation usually takes the afternoon.',
  ),
  (
    title: 'What I keep in my field notes',
    author: 'Safiya',
    body: 'I used to wait for something remarkable before opening my notebook. These days I draw the same corner of the park each week. The bench stays put, but the shadows and the people change.\n\nFor a first entry, choose one thing you pass regularly. Write where you stood and what caught your eye. Next time you pass, take a second look.',
  ),
];
