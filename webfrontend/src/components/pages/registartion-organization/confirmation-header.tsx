"use client";
import React from "react";
import { useOrganizationData } from "@/store/register/organization-data";

const ConfirmationHeader = React.memo(() => {
  const data = useOrganizationData((state) => state.data);
  const email = data.email || "your email address";

  return (
    <div className="flex flex-col gap-1">
      <h2 className="text-2xl font-bold text-[#091E42]">
        Enter the code from the message we sent you.
      </h2>
      <p className="text-gray-600">
        We have sent you a code to the{" "}
        <span className="font-semibold">{email}</span>
      </p>
    </div>
  );
});

ConfirmationHeader.displayName = "ConfirmationHeader";

export default ConfirmationHeader;