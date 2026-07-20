'use client';

import { useRouter } from 'next/navigation';
import { UNIT_COLORS } from '@uti-os/shared';
import styles from './UnitSelector.module.css';

interface UnitItem {
  name: string;
  slug: string;
  type: string;
  displayOrder: number;
}

interface UnitSelectorProps {
  units: UnitItem[];
}

const UNIT_ICONS: Record<string, string> = {
  uti: '🏥',
  uco: '💊',
  enfermaria: '🛏️',
};

export function UnitSelector({ units }: UnitSelectorProps) {
  const router = useRouter();

  const handleSelect = (unit: UnitItem) => {
    sessionStorage.setItem('uti-os-unit', JSON.stringify({ slug: unit.slug, name: unit.name }));
    router.push(`/dashboard/${unit.slug}`);
  };

  return (
    <div className={styles.grid}>
      {units.map((unit) => (
        <button
          key={unit.slug}
          className={styles.card}
          onClick={() => handleSelect(unit)}
          style={{ '--unit-color': UNIT_COLORS[unit.slug] ?? '#0EA5E9' } as React.CSSProperties}
        >
          <span className={styles.icon}>{UNIT_ICONS[unit.type] ?? '🏥'}</span>
          <span className={styles.name}>{unit.name}</span>
          <span className={styles.type}>{unit.type.toUpperCase()}</span>
          <span className={styles.arrow}>→</span>
        </button>
      ))}
    </div>
  );
}
