import React from "react";

interface createHeaderPropsTypes {
  h1Element?: string;
  pElement?: string;
}

const CreateHeader = ({ h1Element, pElement }: createHeaderPropsTypes) => {
  return (
    <section className="flex flex-col mx-auto text-center gap-0">
      <h1 className="font-semibold text-3xl text-base-700">
         {h1Element}
      </h1>
      <p className="font-normal text-lg text-base-500">
        {pElement}
      </p>
    </section>
  );
};

export default React.memo(CreateHeader);
