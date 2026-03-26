import React from "react";
import { ListChecks, DollarSign, Package, ChevronRight } from "lucide-react";

interface QuickInfoMetricProps {
  title: string;
  value: string | number;
  unit?: string;
  icon: React.ComponentType<{ size?: number; className?: string }>;
  colorClass?: string;
}

interface TaskOrderListProps {
    title: string;
    data: Array<{
        id: string;
        name: string;
        date: string;
        status: { label: string; class: string };
    }>;
    actionLabel: string;
}

// Quick Info Metric
const QuickInfoMetric = ({ title, value, unit, icon: Icon, colorClass }: QuickInfoMetricProps) => (
  <div className="bg-white p-4 rounded-lg shadow-md border-l-4 border-base-400 transition-shadow duration-200 hover:shadow-lg">
    <div className="flex items-center justify-between">
      <h3 className="text-sm font-medium text-gray-500 uppercase tracking-wider">{title}</h3>
      <Icon size={20} className={`${colorClass}`} />
    </div>
    <div className="mt-2">
      <span className="text-2xl font-bold text-gray-900">
        {value}
        <span className="text-sm font-semibold ml-1 text-gray-500">{unit}</span>
      </span>
    </div>
  </div>
);

// Task/Order List
const TaskOrderList = ({ title, data, actionLabel }: TaskOrderListProps) => (
    <div className="bg-white p-6 rounded-lg shadow-xl border border-base-100 h-full flex flex-col">
        <div className="flex justify-between items-center mb-4 border-b pb-3">
            <h3 className="text-lg font-bold text-gray-900">{title}</h3>
            <a href="#" className="text-sm font-semibold text-base-500 flex items-center hover:text-base-600 transition-colors">
                {actionLabel} <ChevronRight size={16} />
            </a>
        </div>
        
        <div className="overflow-x-auto grow">
            <table className="min-w-full divide-y divide-base-200 text-sm">
                <thead className="bg-base-50">
                    <tr>
                        <th className="px-4 py-3 text-left font-medium text-gray-500 uppercase tracking-wider">
                            ID
                        </th>
                        <th className="px-4 py-3 text-left font-medium text-gray-500 uppercase tracking-wider">
                            Item / Project
                        </th>
                        <th className="px-4 py-3 text-center font-medium text-gray-500 uppercase tracking-wider">
                            Due Date
                        </th>
                        <th className="px-4 py-3 text-center font-medium text-gray-500 uppercase tracking-wider">
                            Status
                        </th>
                    </tr>
                </thead>
                <tbody className="bg-white divide-y divide-base-100">
                    {data.map((item, index) => (
                        <tr key={index} className="hover:bg-base-50 cursor-pointer">
                            <td className="px-4 py-3 whitespace-nowrap text-gray-800 font-mono">
                                {item.id}
                            </td>
                            <td className="px-4 py-3 whitespace-nowrap font-medium text-gray-900">
                                {item.name}
                            </td>
                            <td className="px-4 py-3 whitespace-nowrap text-center text-gray-600">
                                {item.date}
                            </td>
                            <td className="px-4 py-3 whitespace-nowrap text-center">
                                <span className={`px-2 py-1 inline-flex text-xs leading-5 font-semibold rounded-full ${item.status.class}`}>
                                    {item.status.label}
                                </span>
                            </td>
                        </tr>
                    ))}
                </tbody>
            </table>
        </div>
    </div>
);

const orderData = [
    { id: '#PO-1029', name: 'Raw Material Order Q3', date: 'Nov 25', status: { label: 'Pending', class: 'bg-yellow-100 text-yellow-800' } },
    { id: '#TR-2034', name: 'Software License Renewal', date: 'Dec 01', status: { label: 'Approved', class: 'bg-green-100 text-green-800' } },
    { id: '#IN-4011', name: 'Server Maintenance Task', date: 'Today', status: { label: 'Overdue', class: 'bg-red-100 text-red-800' } },
    { id: '#PO-1030', name: 'Office Supplies Bulk', date: 'Nov 30', status: { label: 'Processing', class: 'bg-base-100 text-base-700' } },
    { id: '#TR-2035', name: 'New Employee Onboarding', date: 'Dec 15', status: { label: 'Pending', class: 'bg-yellow-100 text-yellow-800' } },
];

export default function AdvancedDashboard() {
  return (
    <div className="p-4 md:p-8 bg-base-50 min-h-full">
      <h1 className="text-2xl font-bold text-gray-900 mb-6 flex items-center gap-2">
        <ListChecks size={26} className="text-base-500"/> ERP Operations Overview
      </h1>

      {/* 1. Quick Metrics Section (Compact) */}
      <div className="grid grid-cols-2 md:grid-cols-5 lg:grid-cols-5 gap-4 mb-8">
        <QuickInfoMetric
          title="Open Tasks"
          value="45"
          unit=""
          icon={ListChecks}
          colorClass="text-base-500"
        />
        <QuickInfoMetric
          title="Revenue (MTD)"
          value="3.2M"
          unit="$"
          icon={DollarSign}
          colorClass="text-green-500"
        />
        <QuickInfoMetric
          title="Inventory Count"
          value="1,240"
          unit="units"
          icon={Package}
          colorClass="text-blue-500"
        />
        <QuickInfoMetric
          title="Backorders"
          value="7"
          unit=""
          icon={Package}
          colorClass="text-red-500"
        />
        <QuickInfoMetric
          title="Overdue Invoices"
          value="12"
          unit=""
          icon={DollarSign}
          colorClass="text-yellow-600"
        />
      </div>

      {/* 2. Main Tables/Lists Section */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
        
        {/* Recent Purchase Orders/Tasks */}
        <div className="lg:col-span-1 h-[450px]">
            <TaskOrderList 
                title="Recent Purchase Orders"
                data={orderData}
                actionLabel="View All Orders"
            />
        </div>
        
        {/* Alerts / Notifications Panel (Placeholder) */}
        <div className="lg:col-span-1 h-[450px]">
            <div className="bg-white p-6 rounded-lg shadow-xl border border-base-100 h-full flex flex-col">
                <h3 className="text-lg font-bold text-gray-900 mb-4 border-b pb-3">System Alerts & Notifications</h3>
                <div className="grow space-y-3">
                    <div className="p-3 bg-red-50 border-l-4 border-red-400 rounded-md text-sm text-gray-800 flex justify-between items-center">
                        <span>⚠️ Database connection unstable since 02:00 UTC.</span>
                        <ChevronRight size={18} className="text-red-500" />
                    </div>
                    <div className="p-3 bg-yellow-50 border-l-4 border-yellow-400 rounded-md text-sm text-gray-800 flex justify-between items-center">
                        <span>📄 3 Invoices pending approval.</span>
                        <ChevronRight size={18} className="text-yellow-500" />
                    </div>
                    <div className="p-3 bg-base-100 border-l-4 border-base-400 rounded-md text-sm text-gray-800 flex justify-between items-center">
                        <span>🔄 Scheduled maintenance starting in 4 hours.</span>
                        <ChevronRight size={18} className="text-base-500" />
                    </div>
                </div>
                
                <div className="mt-auto pt-4 text-center">
                    <button className="text-sm font-semibold text-base-500 hover:underline">
                        Dismiss All Notifications
                    </button>
                </div>
            </div>
        </div>
      </div>
    </div>
  );
}