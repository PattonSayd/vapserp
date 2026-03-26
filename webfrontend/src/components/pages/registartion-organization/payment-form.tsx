import Image from "next/image";
import CvvTooltip from "./cvv-tooltip";
import Input from "@/components/ui/input";
import React, { useState, useCallback } from "react";
import { CreditCard, Info, LockKeyhole } from "lucide-react";
import { PaymentFormProps } from "@/types/api/registration-organization/registration-payment-information-types";

const PaymentForm = React.memo(({ onSubmit }: PaymentFormProps) => {
  const [formData, setFormData] = useState({
    cardholderName: "",
    cardNumber: "",
    expirationDate: "",
    cvv: "",
    billingAddress: "",
    savePaymentMethod: false,
  });

  const [showCvvTooltip, setShowCvvTooltip] = useState(false);

  const handleInputChange = useCallback(
    (e: React.ChangeEvent<HTMLInputElement>) => {
      const { name, value, type, checked } = e.target;
      setFormData((prev) => ({
        ...prev,
        [name]: type === "checkbox" ? checked : value,
      }));
    },
    []
  );

  return (
    <section className="lg:col-span-2 lg:py-8 lg:px-5 md:p-0 md:px-0">
      <div className="mb-6">
        <h1 className="text-2xl font-bold text-gray-900 mb-2">
          Payment Information
        </h1>
        <p className="text-sm text-gray-500">
          Enter your card details to complete your subscription
        </p>
      </div>

      <form onSubmit={onSubmit} className="space-y-6">
        <Input
          name="cardholderName"
          label="Cardholder Name"
          placeholder="Full Name on Card"
          value={formData.cardholderName}
          onChange={handleInputChange}
          size="md"
          classes="!bg-[#F0F3FA] !border-none !rounded-lg"
        />

        <div className="relative">
          <Input
            name="cardNumber"
            label="Card Number"
            placeholder="1234 5678 9012 3456"
            value={formData.cardNumber}
            onChange={handleInputChange}
            size="md"
            classes="!bg-[#F0F3FA] !border-none !rounded-lg pr-24 pl-10"
          />
          <div className="absolute right-3 top-[35px] flex gap-0">
            <Image
              alt="visa icon"
              src={"/icons/pay-cards-icons/visa-card.svg"}
              width={30}
              height={30}
              loading="lazy"
            />
            <Image
              alt="mastercard icon"
              src={"/icons/pay-cards-icons/master-card.svg"}
              width={30}
              height={30}
              loading="lazy"
            />
          </div>
          <i className="absolute left-3 top-[35px]">
            <CreditCard size={20} />
          </i>
        </div>

        <div className="grid grid-cols-2 gap-4">
          <Input
            name="expirationDate"
            label="Expiration Date"
            placeholder="MM/YY"
            value={formData.expirationDate}
            onChange={handleInputChange}
            size="md"
            classes="!bg-[#F0F3FA] !border-none !rounded-lg"
          />

          <div className="relative">
            <Input
              name="cvv"
              label="CVV"
              placeholder="123"
              value={formData.cvv}
              onChange={handleInputChange}
              size="md"
              classes="!bg-[#F0F3FA] !border-none !rounded-lg"
              endIcon={
                <div
                  className="cursor-help"
                  onMouseEnter={() => setShowCvvTooltip(true)}
                  onMouseLeave={() => setShowCvvTooltip(false)}
                >
                  <Info size={16} className="text-gray-400" />
                </div>
              }
            />

            {showCvvTooltip && <CvvTooltip />}
          </div>
        </div>

        <Input
          name="billingAddress"
          label="Billing Address (optional)"
          placeholder="Street address"
          value={formData.billingAddress}
          onChange={handleInputChange}
          size="md"
          classes="!bg-[#F0F3FA] !border-none !rounded-lg"
        />

        <div className="flex items-center gap-2 mb-6 text-gray-600">
          <LockKeyhole size={16} color="#F79F00" fontWeight="bold" />
          <span className="text-sm font-medium">Secure payment checkout</span>
        </div>
      </form>

      <div className="flex justify-left items-baseline gap-1 bg-[#E4EEFF] px-3 py-5 border border-[#86B4F9] rounded-md">
        <input
          type="checkbox"
          id="savePaymentMethod"
          name="savePaymentMethod"
          checked={formData.savePaymentMethod}
          onChange={handleInputChange}
          className="w-3 h-3 rounded border-base-300 text-blue-900 focus:ring-blue-900 cursor-pointer"
        />
        <div className="flex flex-col gap-0">
          <label
            htmlFor="savePaymentMethod"
            className="text-[#0052CC] text-md cursor-pointer"
          >
            Save payment method for future transactions
          </label>
          <p className="text-xs text-gray-600">
            Securely store your card for faster checkout next time
          </p>
        </div>
      </div>
    </section>
  );
});

PaymentForm.displayName = "PaymentForm";

export default PaymentForm;
