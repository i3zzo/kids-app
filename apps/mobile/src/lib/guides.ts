// Which government guides fit a child. Egyptian families see the Egyptian and
// the general guides; foreign resident families (Arab or other nationality) see the
// resident and the general ones. If the nationality group isn't set, all show.
export type Audience = 'egyptian' | 'resident' | 'all';
export type NationalityGroup = 'egyptian' | 'arab' | 'other';

export function guideFits(audience: Audience, nationality: NationalityGroup | null | undefined): boolean {
  if (!nationality || audience === 'all') return true;
  return nationality === 'egyptian' ? audience === 'egyptian' : audience === 'resident';
}
