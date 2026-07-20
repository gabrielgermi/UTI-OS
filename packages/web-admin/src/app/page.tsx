import { DEFAULT_UNITS, APP_NAME } from '@uti-os/shared';
import { UnitSelector } from '@/components/UnitSelector';
import styles from './page.module.css';

export default function HomePage() {
  return (
    <main className={styles.main}>
      <header className={styles.header}>
        <div className={styles.logo}>
          <span className={styles.logoIcon}>+</span>
          <h1 className={styles.title}>{APP_NAME}</h1>
        </div>
        <p className={styles.subtitle}>Selecione a unidade para continuar</p>
      </header>

      <UnitSelector units={DEFAULT_UNITS} />

      <footer className={styles.footer}>
        <p>Sistema Operacional Inteligente para Gestão de UTI</p>
        <p className={styles.version}>v0.1.0 — Etapa 1</p>
      </footer>
    </main>
  );
}
