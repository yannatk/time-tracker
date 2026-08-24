type StatsCardProps = {
    label: string;
    value: string;
};

export default function StatsCard({
    label,
    value,
}: StatsCardProps) {
    return (
        <div className="rounded-xl border bg-white p-6 shadow-sm">
            <p className="text-sm text-gray-500">{label}</p>

            <p className="mt-2 text-3xl font-bold">
                {value}
            </p>
        </div>
    );
}