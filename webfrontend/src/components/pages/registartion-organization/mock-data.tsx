// All fake data in this component
import { CreateOrganizationFieldsConfig } from "@/types/api/registration-organization/registration-create-organization-types";
import {
  Archive,
  Calculator,
  Globe,
  Hammer,
  MessageSquareMore,
  ShoppingCart,
  User,
  Warehouse,
  Workflow,
  Wrench,
  Building2,
  Mail,
  Phone,
  Hash,
  FileText,
  Shield,
} from "lucide-react";

export const REGISTRATION_CHOOSE_MODULES_DATA = [
  {
    id: "1",
    icon: <ShoppingCart className="w-6 h-6" />,
    name: "Commercial",
    title:
      "Stock Management, Sales Management, Purchasing Management, Service & Expense Management, Financial Management",
    check: true,
    info: "Stock Management, Sales Management, Purchasing Management, Service & Expense Management, Financial Management",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "2",
    name: "Foreign Trade",
    icon: <Globe className="w-6 h-6" />,
    title: "Import Management, Export Management",
    check: true,
    info: "Import Management, Export Management",
    price: "45 monthly/ 480 per year",
    bgColor: "bg-blue-500",
  },
  {
    id: "3",
    icon: <Archive className="w-6 h-6" />,
    name: "Production",
    title: "Production Planning, Production Tracking",
    check: false,
    info: "Production Planning, Production Tracking",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "4",
    icon: <Calculator className="w-6 h-6" />,
    name: "General Accounting",
    title: "Accounting Accounts, Reporting",
    check: false,
    info: "Accounting Accounts, Reporting",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "5",
    icon: <User className="w-6 h-6" />,
    name: "Human Resources",
    title: "Employee Management, Recruitment",
    check: false,
    info: "Employee Management, Recruitment",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "6",
    icon: <Warehouse className="w-6 h-6" />,
    name: "Retail Sales",
    title: "POS Management, Retail Inventory",
    check: false,
    info: "POS Management, Retail Inventory",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "7",
    icon: <Wrench className="w-6 h-6" />,
    name: "Service (Car, Device, Others)",
    title:
      "Stock Management, Sales Management, Purchasing Management, Service & Expense Management, Financial Management",
    check: false,
    info: "Service Operations, Customer Support",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "8",
    icon: <Hammer className="w-6 h-6" />,
    name: "Construction",
    title:
      "Stock Management, Sales Management, Purchasing Management, Service & Expense Management, Financial Management",
    check: false,
    info: "Project Management, Material Management",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "9",
    icon: <MessageSquareMore className="w-6 h-6" />,
    name: "CRM",
    title:
      "Stock Management, Sales Management, Purchasing Management, Service & Expense Management, Financial Management",
    check: false,
    info: "Lead Management, Opportunity Management, Customer Interaction, Campaign Management, Customer Database, Reports & Analytics",
    price: "Free",
    bgColor: "bg-blue-500",
  },
  {
    id: "10",
    icon: <Workflow className="w-6 h-6" />,
    name: "Workflow",
    title:
      "Stock Management, Sales Management, Purchasing Management, Service & Expense Management, Financial Management",
    check: false,
    info: "Process Design, Monitoring",
    price: "Free",
    bgColor: "bg-blue-500",
  },
];

export const REGISTRATION_CHOOSE_MODULES_PLAN_OPTIONS = [
  {
    id: "1",
    name: "Trial",
    description: "Try before you buy",
    day: "Free for 14 days",
  },
  {
    id: "2",
    name: "Monthly",
    description: "Pay month by month",
    day: "Flexible",
  },
  {
    id: "3",
    name: "Yearly",
    description: "Save with annual billing",
    day: "Save 15%",
  },
];

// used in OrganizationForm Component
export const CREATE_ORGANIZATION_ALL_FIELDS_CONFIG: CreateOrganizationFieldsConfig = [
  {
    name: "companyName",
    label: "Company Name",
    placeholder: "Enter company name",
  },
  { name: "adminFullName", label: "Full Name", placeholder: "Enter full name" },
  {
    name: "taxNumber",
    label: "Tax Number",
    placeholder: "Enter tax number",
  },
  {
    name: "email",
    label: "Email",
    placeholder: "Enter email address",
    type: "email",
  },
  {
    name: "phoneNumber",
    label: "Phone Number (Organization)",
    placeholder: "Enter phone number",
  },
  {
    name: "adminPhoneNumber",
    label: "Phone Number",
    placeholder: "Enter phone number",
  },
  {
    name: "sector",
    label: "Organization Sector",
    placeholder: "Enter Sector",
  },
  {
    name: "address",
    label: "Organization Adress",
    placeholder: "Enter Adress",
  },
  {
    name: "adminPassword",
    label: "Password",
    placeholder: "Your strong password",
    type: "password",
  },
];

export const PRICE_NOTE = {
  priceNote:
    "Enterprise license includes unlimited users, priority support, and advanced analytics features. Your subscription will be billed annually at $9,999 per year.",
};

export const PAYMENT_SUCCESS_COLUMNS_CONFIG = [
  [
    {
      key: "companyName",
      label: "Company Name",
      icon: Building2,
    },
    {
      key: "email",
      label: "Email Address",
      icon: Mail,
    },
    {
      key: "taxType",
      label: "Tax Type",
      icon: FileText,
    },
  ],
  [
    {
      key: "taxNumber",
      label: "Tax Number",
      icon: Hash,
    },
    {
      key: "phoneNumber",
      label: "Phone Number",
      icon: Phone,
    },
    {
      key: "plan",
      label: "License type",
      icon: Shield,
    },
  ],
];
