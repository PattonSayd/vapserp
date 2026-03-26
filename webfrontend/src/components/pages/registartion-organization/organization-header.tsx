import React from "react";

const OrganizationHeader = React.memo(() => {
  return (
    <h1 className="text-3xl font-bold text-center text-black">
      Create Organization
    </h1>
  );
});

OrganizationHeader.displayName = "OrganizationHeader";

export default OrganizationHeader;
