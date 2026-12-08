const _sharedBranches = {
  'qunfudhah': 'القنفذة',
  'lith': 'الليث',
  'jumum': 'الجموم',
  'adham': 'أضم',
};

// gender -> url key -> Arabic name
const branches = {
  'male': {
    'abidiyah': 'مكة المكرمة - العابدية',
    'azizyah': 'مكة المكرمة - العزيزية',
    ..._sharedBranches,
  },
  'female': {
    'zaher': 'مكة المكرمة - الزاهر',
    'reedhakher': 'مكة المكرمة - ريع ذاخر',
    ..._sharedBranches,
  },
};
