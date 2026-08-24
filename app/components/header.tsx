export default function Header() {
    return (
        <header className="border-b">
            <div className="mx-auto flex max-w-7xl items-center justify-between px-6 py-4">
                <h1 className="text-xl font-bold">Time Tracker</h1>

                <span className="text-sm text-gray-500">
                    Dashboard
                </span>
            </div>
        </header>
    );
}