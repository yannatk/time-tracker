type ActivityItemProps = {
    project: string;
    description: string;
    duration: string;
};

export default function ActivityItem({
    project,
    description,
    duration,
}: ActivityItemProps) {
    return (
        <div className="grid grid-cols-3 border-b py-4 last:border-b-0">
            <span className="font-medium">{project}</span>

            <span className="text-gray-500">{description}</span>

            <span className="text-right font-medium">{duration}</span>
        </div>
    );
}