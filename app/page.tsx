import ActivityItem from './components/ActivityItem';
import Header from './components/Header';
import StatsCard from './components/StatsCard';
import Timer from './components/Timer';



const stats = [
  {
    label: "Temps travaillé",
    value: "0h 00m",
  },
  {
    label: "Projets",
    value: "0",
  },
  {
    label: "À facturer",
    value: "0 €",
  },
  {
    label: "Jours travaillés",
    value: "0"
  }
];

const activities = [
  {
    project: "Bettalog",
    description: "Développement",
    duration: "2h 30m",
  },
  {
    project: "Diagnostic Equity",
    description: "API utilisateurs",
    duration: "1h 45m",
  },
  {
    project: "Bettalog",
    description: "Correction bug",
    duration: "45m",
  },
];

export default function Home() {
  return (
    <main>
      <Header />
      <Timer />
      <main className="mx-auto max-w-7xl px-6 py-10">
        <div>
          <h2 className="text-3xl font-bold">
            Dashboard
          </h2>

          <p className="mt-2 text-gray-500">
            Voici un aperçu de ton activité.
          </p>
        </div>

        <div className="mt-8 grid gap-6 md:grid-cols-3">
          {stats.map((stat) => (
            <StatsCard
              key={stat.label}
              label={stat.label}
              value={stat.value}
            />
          ))}
        </div>
        <section className="mt-10">
          <h3 className="text-xl font-semibold">
            Activité récente
          </h3>

          <div className="mt-4 rounded-xl border bg-white px-6">
            <div className="grid grid-cols-3 border-b py-4 text-sm font-medium text-gray-500">
              <span>Projet</span>
              <span>Activité</span>
              <span className="text-right">Durée</span>
            </div>

            {activities.map((activity) => (
              <ActivityItem
                key={`${activity.project}-${activity.description}`}
                project={activity.project}
                description={activity.description}
                duration={activity.duration}
              />
            ))}
          </div>
        </section>
      </main>
    </main>
  );
}