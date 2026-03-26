import { ContainerProps } from "@/types/ui/container";

const Container = ({ children }: ContainerProps) => {
  return <div className="page-container">{children}</div>;
};

export default Container;
