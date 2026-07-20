'use client';

import { useParams } from 'next/navigation';
import { useTheme } from '@/components/ThemeProvider';
import styles from './dashboard.module.css';

export default function DashboardPage() {
  const params = useParams();
  const unitSlug = params.unitSlug as string;
  const { theme, toggleTheme } = useTheme();

  const unitName = unitSlug
    .split('-')
    .map((w) => w.charAt(0).toUpperCase() + w.slice(1))
    .join(' ');

  return (
    <div className={styles.layout}>
      <header className={styles.header}>
        <div>
          <p className={styles.breadcrumb}>UTI OS / {unitName}</p>
          <h1 className={styles.title}>Dashboard</h1>
        </div>
        <div className={styles.actions}>
          <button className={styles.themeBtn} onClick={toggleTheme}>
            {theme === 'dark' ? '☀️' : '🌙'}
          </button>
          <button className={styles.backBtn} onClick={() => window.location.href = '/'}>
            Trocar unidade
          </button>
        </div>
      </header>

      <div className={styles.placeholder}>
        <p className={styles.placeholderTitle}>Dashboard em construção</p>
        <p className={styles.placeholderText}>
          Etapa 4 trará widgets em tempo real: pacientes críticos, VM, hemodiálise,
          noradrenalina, antibióticos, culturas, alertas, curativos, NAS e ocupação.
        </p>
        <div className={styles.stats}>
          <div className={styles.statCard}>
            <span className={styles.statValue}>—</span>
            <span className={styles.statLabel}>Pacientes</span>
          </div>
          <div className={styles.statCard}>
            <span className={styles.statValue}>—</span>
            <span className={styles.statLabel}>Ocupação</span>
          </div>
          <div className={styles.statCard}>
            <span className={styles.statValue}>—</span>
            <span className={styles.statLabel}>NAS médio</span>
          </div>
          <div className={styles.statCard}>
            <span className={styles.statValue}>—</span>
            <span className={styles.statLabel}>Alertas</span>
          </div>
        </div>
      </div>
    </div>
  );
}
