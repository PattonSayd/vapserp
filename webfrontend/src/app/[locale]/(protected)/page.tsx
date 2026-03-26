"use client";
import { useState, useEffect, useRef, useMemo } from "react";
import { Chart, registerables, ChartConfiguration } from "chart.js";
import Container from "@/components/ui/container";

Chart.register(...registerables);

type ChartType = "sales" | "returns" | "collections" | "payments";
type Period = "today" | "week" | "month" | "year";

interface ActivePeriodState {
  sales: Period;
  returns: Period;
  collections: Period;
  payments: Period;
}

interface PeriodData {
  labels: string[];
  values: number[];
  quantities: number[];
  summary: {
    qty: number;
    net: number;
  };
}


export default function AdvancedDashboard() {
  const [activePeriod, setActivePeriod] = useState<ActivePeriodState>({
    sales: "month",
    returns: "month",
    collections: "month",
    payments: "month",
  });

  const chartsRef = useRef<Record<string, Chart>>({});

  type LineChartsType = {
    [K in ChartType]: {
      [P in Period]: PeriodData;
    };
  };

  const mockData = useMemo(
    () => ({
      doughnutCharts: {
        workers: {
          labels: ["Software", "Sales", "Warehouse", "Admin"],
          values: [15, 45, 65, 10],
        },
        customers: {
          labels: ["Reseller", "Retail", "Online"],
          values: [860, 2500, 1500],
        },
        warehouse: {
          labels: ["Electronics", "Furniture", "Food"],
          values: [875000, 650000, 350000],
        },
        receivables: {
          labels: ["Group A", "Group B", "Other"],
          values: [180500, 90000, 50000],
        },
        expenses: {
          labels: ["Salaries", "Rent", "Bills", "Taxes"],
          values: [55240, 15000, 8500, 6500],
        },
        duePayments: {
          labels: ["Supplier A", "Supplier B", "Other"],
          values: [60000, 45000, 15000],
        },
        cashBalance: {
          labels: ["Main Office", "Branch Office"],
          values: [45800, 15200],
        },
        bankBalance: {
          labels: ["Bank A", "Bank B", "Bank C"],
          values: [250000, 180000, 95000],
        },
      },
      lineCharts: {
        sales: {
          today: {
            labels: ["09:00", "12:00", "15:00", "18:00"],
            values: [1200, 1500, 1100, 1800],
            quantities: [10, 12, 8, 15],
            summary: { qty: 45, net: 5600 },
          },
          week: {
            labels: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
            values: [8000, 9500, 7000, 12000, 11000, 9000, 10000],
            quantities: [60, 75, 55, 90, 85, 70, 80],
            summary: { qty: 515, net: 66500 },
          },
          month: {
            labels: [
              "01",
              "05",
              "10",
              "15",
              "20",
              "25",
              "30"
            ],
            values: [25000, 32000, 28000, 35000, 30000, 27000, 40000],
            quantities: [180, 220, 200, 250, 210, 190, 260],
            summary: { qty: 1510, net: 217000 },
          },
          year: {
            labels: [
              "Jan",
              "Feb",
              "Mar",
              "Apr",
              "May",
              "Jun",
              "Jul",
              "Aug",
              "Sep",
              "Oct",
              "Nov",
              "Dec"
            ],
            values: [
              180000, 200000, 175000, 220000, 210000, 195000, 230000, 225000,
              215000, 205000, 190000, 240000
            ],
            quantities: [
              1200, 1350, 1100, 1450, 1400, 1250, 1500, 1480, 1420, 1370, 1280,
              1550
            ],
            summary: { qty: 16850, net: 2530000 },
          },
        },
        returns: {
          today: {
            labels: ["09:00", "12:00", "15:00", "18:00"],
            values: [200, 150, 100, 180],
            quantities: [2, 1, 1, 2],
            summary: { qty: 6, net: 630 },
          },
          week: {
            labels: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
            values: [800, 950, 700, 1200, 1100, 900, 1000],
            quantities: [6, 7, 5, 9, 8, 7, 8],
            summary: { qty: 50, net: 7650 },
          },
          month: {
            labels: [
              "01",
              "05",
              "10",
              "15",
              "20",
              "25",
              "30"
            ],
            values: [2500, 3200, 2800, 3500, 3000, 2700, 4000],
            quantities: [18, 22, 20, 25, 21, 19, 26],
            summary: { qty: 151, net: 21700 },
          },
          year: {
            labels: [
              "Jan",
              "Feb",
              "Mar",
              "Apr",
              "May",
              "Jun",
              "Jul",
              "Aug",
              "Sep",
              "Oct",
              "Nov",
              "Dec"
            ],
            values: [
              18000, 20000, 17500, 22000, 21000, 19500, 23000, 22500, 21500,
              20500, 19000, 24000
            ],
            quantities: [
              120, 135, 110, 145, 140, 125, 150, 148, 142, 137, 128, 155
            ],
            summary: { qty: 1685, net: 253000 },
          },
        },
        collections: {
          today: {
            labels: ["09:00", "12:00", "15:00", "18:00"],
            values: [1000, 1200, 900, 1500],
            quantities: [5, 6, 4, 7],
            summary: { qty: 22, net: 4600 },
          },
          week: {
            labels: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
            values: [7000, 8500, 6000, 11000, 10000, 8000, 9000],
            quantities: [40, 55, 35, 70, 65, 50, 60],
            summary: { qty: 375, net: 59000 },
          },
          month: {
            labels: [
              "01",
              "05",
              "10",
              "15",
              "20",
              "25",
              "30"
            ],
            values: [22000, 29000, 25000, 32000, 27000, 24000, 37000],
            quantities: [140, 180, 160, 210, 170, 150, 220],
            summary: { qty: 1230, net: 196000 },
          },
          year: {
            labels: [
              "Jan",
              "Feb",
              "Mar",
              "Apr",
              "May",
              "Jun",
              "Jul",
              "Aug",
              "Sep",
              "Oct",
              "Nov",
              "Dec"
            ],
            values: [
              160000, 180000, 155000, 200000, 190000, 175000, 210000, 205000,
              195000, 185000, 170000, 220000
            ],
            quantities: [
              1000, 1150, 900, 1250, 1200, 1050, 1300, 1280, 1220, 1170, 1080,
              1350
            ],
            summary: { qty: 14650, net: 2200000 },
          },
        },
        payments: {
          today: {
            labels: ["09:00", "12:00", "15:00", "18:00"],
            values: [800, 1000, 700, 1200],
            quantities: [4, 5, 3, 6],
            summary: { qty: 18, net: 3700 },
          },
          week: {
            labels: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
            values: [6000, 7500, 5000, 9000, 8000, 7000, 8000],
            quantities: [30, 45, 25, 60, 55, 40, 50],
            summary: { qty: 305, net: 51000 },
          },
          month: {
            labels: [
              "01",
              "05",
              "10",
              "15",
              "20",
              "25",
              "30"
            ],
            values: [20000, 27000, 23000, 30000, 25000, 22000, 35000],
            quantities: [120, 160, 140, 190, 150, 130, 200],
            summary: { qty: 1090, net: 178000 },
          },
          year: {
            labels: [
              "Jan",
              "Feb",
              "Mar",
              "Apr",
              "May",
              "Jun",
              "Jul",
              "Aug",
              "Sep",
              "Oct",
              "Nov",
              "Dec"
            ],
            values: [
              140000, 160000, 135000, 180000, 170000, 155000, 190000, 185000,
              175000, 165000, 150000, 200000
            ],
            quantities: [
              800, 950, 700, 1050, 1000, 850, 1100, 1080, 1020, 970, 880, 1150
            ],
            summary: { qty: 11650, net: 1920000 },
          },
        },
      } as LineChartsType,
    }),
    []
  );

  const currencyFormatter = (value: number): string => {
    return (
      parseFloat(value.toString()).toLocaleString("en-US", {
        minimumFractionDigits: 2,
        maximumFractionDigits: 2,
      }) + " ₼"
    );
  };

  useEffect(() => {
    const doughnutColors = [
      "#00d25b",
      "#0090e7",
      "#ffab00",
      "#fc424a",
      "#8f5fe8",
      "#00d25b",
    ];

    Object.entries(mockData.doughnutCharts).forEach(([key, chart]) => {
      const canvas = document.getElementById(
        `${key}Chart`
      ) as HTMLCanvasElement | null;
      if (canvas) {
        if (chartsRef.current[key]) chartsRef.current[key].destroy();
        chartsRef.current[key] = new Chart(canvas, {
          type: "doughnut",
          data: {
            labels: chart.labels,
            datasets: [
              {
                data: chart.values,
                backgroundColor: doughnutColors,
              },
            ],
          },
          options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
              legend: { display: false },
            },
          },
        } as ChartConfiguration);
      }
    });

    const lineOptions: ChartConfiguration["options"] = {
      responsive: true,
      maintainAspectRatio: false,
      plugins: {
        legend: {
          position: "bottom",
          labels: {
            boxWidth: 12,
          },
        },
      },
      scales: {
        "y-axis-amount": {
          type: "linear",
          position: "left",
          ticks: {
            color: "#0090e7",
            callback: (value: number | string) =>
              currencyFormatter(Number(value)),
          },
        },
        "y-axis-quantity": {
          type: "linear",
          position: "right",
          ticks: {
            color: "#00d25b",
          },
          grid: {
            drawOnChartArea: false,
          },
        },
      },
    };

    (["sales", "returns", "collections", "payments"] as ChartType[]).forEach(
      (type) => {
        const canvas = document.getElementById(
          `${type}Chart`
        ) as HTMLCanvasElement | null;
        if (canvas) {
          if (chartsRef.current[type]) chartsRef.current[type].destroy();
          const colors =
            type === "sales"
              ? ["#0090e7", "#00d25b"]
              : type === "returns"
              ? ["#fc424a", "#ffab00"]
              : type === "collections"
              ? ["#00d25b", "#0090e7"]
              : ["#fc424a", "#ffab00"];

          chartsRef.current[type] = new Chart(canvas, {
            type: "line",
            data: {
              datasets: [
                {
                  label: "Amount",
                  yAxisID: "y-axis-amount",
                  borderColor: colors[0],
                  backgroundColor: "transparent",
                },
                {
                  label:
                    type === "sales" || type === "returns"
                      ? "Quantity (Units)"
                      : "Transactions (Count)",
                  yAxisID: "y-axis-quantity",
                  borderColor: colors[1],
                  backgroundColor: "transparent",
                },
              ],
            },
            options: lineOptions,
          } as ChartConfiguration);
        }
      }
    );

  }, [mockData]);

  useEffect(() => {
    (["sales", "returns", "collections", "payments"] as ChartType[]).forEach(
      (type) => {
        const chart = chartsRef.current[type];
        if (chart) {
          const data = mockData.lineCharts[type][activePeriod[type]];
          chart.data.labels = data.labels;
          chart.data.datasets[0].data = data.values;
          chart.data.datasets[1].data = data.quantities;
          chart.update();
        }
      }
    );
  }, [activePeriod, mockData.lineCharts]);

  const getTotalValue = (key: string, values: number[]): string => {
    const total = values.reduce((a: number, b: number) => a + b, 0);
    return key === "workers" || key === "customers"
      ? total.toLocaleString("en-US")
      : currencyFormatter(total);
  };

  const getSummary = (type: ChartType, period: Period) => {
    const data = mockData.lineCharts[type][period].summary;
    const gross = data.net * 1.18;
    return {
      qty: data.qty.toLocaleString("en-US"),
      net: currencyFormatter(data.net),
      gross: currencyFormatter(gross),
    };
  };

  return (
    <div className="min-h-screen py-4 relative overflow-hidden">
      <Container>
        <div className="mx-auto ">
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-6 gap-4 mb-8">
            {Object.entries(mockData.doughnutCharts)
              .slice(0, 6)
              .map(([key, chart]) => (
                <div
                  key={key}
                  className="bg-base-50 border border-base-700 rounded p-4 text-center"
                >
                  <h6 className="text-sm mb-3 capitalize">
                    {key.replace(/([A-Z])/g, " $1").trim()}
                  </h6>
                  <div className="h-32 mb-3">
                    <canvas id={`${key}Chart`}></canvas>
                  </div>
                  <h5
                    className={`text-lg font-bold ${
                      key === "receivables"
                        ? "text-green-500"
                        : key === "duePayments"
                        ? "text-yellow-500"
                        : key === "expenses"
                        ? "text-red-500"
                        : ""
                    }`}
                  >
                    {getTotalValue(key, chart.values)}
                  </h5>
                  <p className="text-xs text-gray-400 mt-1">
                    Total{" "}
                    {key === "workers"
                      ? "Staff"
                      : key === "customers"
                      ? "Customers"
                      : key === "warehouse"
                      ? "Value"
                      : key === "receivables"
                      ? "Receivables"
                      : key === "duePayments"
                      ? "Due"
                      : "Expenses"}
                  </p>
                </div>
              ))}
          </div>

          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
            {(["sales", "returns"] as ChartType[]).map((type) => {
              const summary = getSummary(type, activePeriod[type]);
              return (
                <div
                  key={type}
                  className="bg-base-50 border border-base-700 rounded p-6"
                >
                  <div className="flex justify-between items-start mb-4">
                    <div>
                      <h4 className="text-xl font-bold capitalize">{type}</h4>
                      <p className="text-sm text-gray-400">
                        By Amount and Quantity
                      </p>
                    </div>
                    <div className="flex gap-1">
                      {(["today", "week", "month", "year"] as Period[]).map(
                        (period) => (
                          <button
                            key={period}
                            onClick={() =>
                              setActivePeriod({
                                ...activePeriod,
                                [type]: period,
                              })
                            }
                            className={`px-3 py-1 text-xs rounded ${
                              activePeriod[type] === period
                                ? "bg-blue-600 text-white"
                                : "bg-gray-700 text-white"
                            }`}
                          >
                            {period.charAt(0).toUpperCase() + period.slice(1)}
                          </button>
                        )
                      )}
                    </div>
                  </div>
                  <div className="h-64 mb-4">
                    <canvas id={`${type}Chart`}></canvas>
                  </div>
                  <div className="grid grid-cols-3 gap-4 text-center">
                    <div>
                      <h6 className="text-xs text-gray-400 mb-1">
                        Total {type === "sales" ? "Sales" : "Returns"} (Qty)
                      </h6>
                      <h4 className="font-bold">{summary.qty}</h4>
                    </div>
                    <div>
                      <h6 className="text-xs text-gray-400 mb-1">
                        Amount (VAT Excl.)
                      </h6>
                      <h4 className="font-bold">{summary.net}</h4>
                    </div>
                    <div>
                      <h6 className="text-xs text-gray-400 mb-1">
                        Amount (VAT Incl.)
                      </h6>
                      <h4
                        className={`font-bold ${
                          type === "sales" ? "text-green-500" : "text-red-500"
                        }`}
                      >
                        {summary.gross}
                      </h4>
                    </div>
                  </div>
                </div>
              );
            })}
          </div>

          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
            {(["collections", "payments"] as ChartType[]).map((type) => {
              const summary = getSummary(type, activePeriod[type]);
              return (
                <div
                  key={type}
                  className="bg-base-50 border border-base-700 rounded p-6"
                >
                  <div className="flex justify-between items-start mb-4">
                    <div>
                      <h4 className="text-xl font-bold capitalize">
                        {type} Performance
                      </h4>
                      <p className="text-sm text-gray-400">
                        By Amount and Transactions
                      </p>
                    </div>
                    <div className="flex gap-1">
                      {(["today", "week", "month", "year"] as Period[]).map(
                        (period) => (
                          <button
                            key={period}
                            onClick={() =>
                              setActivePeriod({
                                ...activePeriod,
                                [type]: period,
                              })
                            }
                            className={`px-3 py-1 text-xs rounded ${
                              activePeriod[type] === period
                                ? "bg-blue-600 text-white"
                                : "bg-gray-700 text-white"
                            }`}
                          >
                            {period.charAt(0).toUpperCase() + period.slice(1)}
                          </button>
                        )
                      )}
                    </div>
                  </div>
                  <div className="h-64 mb-4">
                    <canvas id={`${type}Chart`}></canvas>
                  </div>
                  <div className="grid grid-cols-3 gap-4 text-center">
                    <div>
                      <h6 className="text-xs text-gray-400 mb-1">
                        Total Transactions
                      </h6>
                      <h4 className="font-bold">{summary.qty}</h4>
                    </div>
                    <div>
                      <h6 className="text-xs text-gray-400 mb-1">
                        Amount (VAT Excl.)
                      </h6>
                      <h4 className="font-bold">{summary.net}</h4>
                    </div>
                    <div>
                      <h6 className="text-xs text-gray-400 mb-1">
                        Amount (VAT Incl.)
                      </h6>
                      <h4
                        className={`font-bold ${
                          type === "collections"
                            ? "text-green-500"
                            : "text-red-500"
                        }`}
                      >
                        {summary.gross}
                      </h4>
                    </div>
                  </div>
                </div>
              );
            })}
          </div>

          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
            {(["cashBalance", "bankBalance"] as const).map((type) => (
              <div
                key={type}
                className="bg-base-50 border border-base-700 rounded p-6 text-center"
              >
                <h4 className="text-xl font-bold mb-4">
                  Active {type === "cashBalance" ? "Cash" : "Bank"} Balances
                </h4>
                <div className="h-64 mb-4">
                  <canvas id={`${type}Chart`}></canvas>
                </div>
                <h5 className="text-lg font-bold">
                  {getTotalValue(type, mockData.doughnutCharts[type].values)}
                </h5>
                <p className="text-sm text-gray-400 mt-1">
                  Total{" "}
                  {type === "cashBalance" ? "Cash on Hand" : "Bank Balance"}
                </p>
              </div>
            ))}
          </div>

          <div className="bg-base-50 border border-base-700 rounded p-6">
            <h4 className="text-xl font-bold mb-4">Pending Orders</h4>
            <div className="overflow-x-auto">
              <table className="w-full">
                <thead className="bg-base-100">
                  <tr>
                    <th className="px-4 py-3 text-left text-sm">Order No</th>
                    <th className="px-4 py-3 text-left text-sm">
                      Customer Name
                    </th>
                    <th className="px-4 py-3 text-left text-sm">Order Date</th>
                    <th className="px-4 py-3 text-left text-sm">Amount</th>
                    <th className="px-4 py-3 text-left text-sm">Status</th>
                  </tr>
                </thead>
                <tbody>
                  {[
                    {
                      id: "#85413",
                      customer: "Zeynep Kaya",
                      date: "2025-10-01",
                      amount: "1,200.00 ₼",
                      status: "Processing",
                      color: "yellow",
                    },
                    {
                      id: "#85416",
                      customer: "Fatma Celik",
                      date: "2025-09-30",
                      amount: "4,500.00 ₼",
                      status: "Awaiting Payment",
                      color: "blue",
                    },
                    {
                      id: "#85417",
                      customer: "Hasan Vural",
                      date: "2025-09-29",
                      amount: "780.00 ₼",
                      status: "Processing",
                      color: "yellow",
                    },
                    {
                      id: "#85418",
                      customer: "Elif Sonmez",
                      date: "2025-09-28",
                      amount: "2,150.00 ₼",
                      status: "Awaiting Payment",
                      color: "blue",
                    },
                  ].map((order, i) => (
                    <tr key={i} className="border-t border-base-700">
                      <td className="px-4 py-3">{order.id}</td>
                      <td className="px-4 py-3">{order.customer}</td>
                      <td className="px-4 py-3">{order.date}</td>
                      <td className="px-4 py-3">{order.amount}</td>
                      <td className="px-4 py-3">
                        <span
                          className={`px-3 py-1 rounded border text-xs ${
                            order.color === "yellow"
                              ? "border-yellow-500 text-yellow-500"
                              : "border-blue-500 text-blue-500"
                          }`}
                        >
                          {order.status}
                        </span>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </Container>
    </div>
  );
}
