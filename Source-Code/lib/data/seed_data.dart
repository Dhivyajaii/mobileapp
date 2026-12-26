import '../models/directory_entry.dart';

const List<String> kWorkshopCategories = <String>[
  'Arts & Crafts',
  'Pottery & Ceramics',
  'Coding & Tech',
  'Cooking & Baking',
  'Gardening & Urban Farming',
  'Woodworking & DIY',
  'Music & Performing Arts',
  'Wellness & Yoga',
  'Photography',
  'Other',
];

const List<DirectoryEntry> kInitialDirectoryEntries = <DirectoryEntry>[
  DirectoryEntry(
    id: 'ws-001',
    name: 'Meera Nair — Clay & Wheel Studio',
    category: EntryCategory.workshopOrganizer,
    workshopCategory: 'Pottery & Ceramics',
    description:
        'Weekend beginner-friendly pottery and hand-building sessions for neighbours of all ages. Clay, glazes, and kiln firing are included.',
    schedule: 'Saturdays, 10:00 AM – 12:30 PM',
    location: 'Community Hall Room B, Maple Street',
    neighbourhood: 'Maple Heights',
    contactPhone: '+91 98401 22410',
    contactEmail: 'meera.claystudio@example.com',
    isSaved: true,
  ),
  DirectoryEntry(
    id: 'ws-002',
    name: 'Arjun Patel — Weekend Code Club',
    category: EntryCategory.workshopOrganizer,
    workshopCategory: 'Coding & Tech',
    description:
        'Practical introductory workshops on mobile apps, web basics, and digital safety for students and seniors.',
    schedule: 'Sundays, 3:00 PM – 5:00 PM',
    location: 'Library Annex, 2nd Floor',
    neighbourhood: 'Central Square',
    contactPhone: '+91 98402 55819',
    contactEmail: 'codeclub.neighbourhood@example.com',
  ),
  DirectoryEntry(
    id: 'svc-001',
    name: 'GreenLeaf Home Repair',
    category: EntryCategory.service,
    workshopCategory: 'Electrical & Plumbing',
    description:
        'Trusted local technicians for quick home electrical checks, faucet repairs, and fixture installations.',
    schedule: 'Mon – Sat, 8:30 AM – 7:00 PM',
    location: '14 Cedar Avenue',
    neighbourhood: 'Cedar Park',
    contactPhone: '+91 98403 11204',
    contactEmail: 'help@greenleafrepair.example.com',
  ),
  DirectoryEntry(
    id: 'grp-001',
    name: 'Oakwood Terrace Gardeners',
    category: EntryCategory.communityGroup,
    workshopCategory: 'Gardening & Urban Farming',
    description:
        'Neighbours sharing compost tips, heirloom seeds, and weekend terrace planting meetups.',
    schedule: '1st & 3rd Sundays, 7:30 AM – 9:00 AM',
    location: 'Park Pavilion, Oakwood Lane',
    neighbourhood: 'Oakwood',
    contactPhone: '+91 98404 66732',
    contactEmail: 'oakwood.gardeners@example.com',
  ),
  DirectoryEntry(
    id: 'biz-001',
    name: 'Corner Hearth Bakery',
    category: EntryCategory.localBusiness,
    workshopCategory: 'Cooking & Baking',
    description:
        'Neighbourhood sourdough bakery offering morning loaves, seasonal bakes, and occasional tasting afternoons.',
    schedule: 'Tue – Sun, 7:00 AM – 6:00 PM',
    location: '8 Parkview Plaza',
    neighbourhood: 'Parkview',
    contactPhone: '+91 98405 99310',
    contactEmail: 'hello@cornerhearth.example.com',
  ),
];
