package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum IndustryEnum {
    AEROSPACE_DEFENSE("Aerospace & Defense"),
    AGRICULTURE("Agriculture"),
    AIRLINE("Airline"),
    APPAREL_ACCESSORIES("Apparel & Accessories"),
    AUTOMOTIVE("Automotive"),
    AVIATION("Aviation"),

    BANKING("Banking"),
    BIOTECHNOLOGY("Biotechnology"),
    BROADCASTING("Broadcasting"),
    BUILDING_MATERIALS("Building Materials"),
    BUSINESS_SERVICES("Business Services"),

    CHEMICALS("Chemicals"),
    CIVIL_ENGINEERING("Civil Engineering"),
    CONSTRUCTION("Construction"),
    CONSULTING("Consulting"),
    CONSUMER_ELECTRONICS("Consumer Electronics"),
    CONSUMER_GOODS("Consumer Goods"),

    DATA_ANALYTICS("Data Analytics"),
    DEFENSE("Defense"),
    DESIGN_SERVICES("Design Services"),
    DIGITAL_MEDIA("Digital Media"),
    DIVERSIFIED_FINANCIALS("Diversified Financials"),

    EDUCATION("Education"),
    ELECTRICAL_EQUIPMENT("Electrical Equipment"),
    ELECTRONICS("Electronics"),
    ENERGY("Energy"),
    ENGINEERING("Engineering"),
    ENTERTAINMENT("Entertainment"),
    ENVIRONMENTAL_SERVICES("Environmental Services"),

    FASHION("Fashion"),
    FILM_TELEVISION("Film & Television"),
    FINANCIAL_SERVICES("Financial Services"),
    FISHERIES("Fisheries"),
    FOOD_BEVERAGE("Food & Beverage"),
    FORESTRY("Forestry"),
    FREIGHT_LOGISTICS("Freight & Logistics"),

    GAMING("Gaming"),
    GOVERNMENT("Government"),
    GRAPHIC_DESIGN("Graphic Design"),
    GREEN_ENERGY("Green Energy"),

    HEALTHCARE("Healthcare"),
    HEAVY_EQUIPMENT("Heavy Equipment"),
    HOSPITALITY("Hospitality"),
    HUMAN_RESOURCES("Human Resources"),

    INDUSTRIAL_MANUFACTURING("Industrial Manufacturing"),
    INFORMATION_TECHNOLOGY("Information Technology"),
    INSURANCE("Insurance"),
    INTERNET_SERVICES("Internet Services"),
    INVESTMENT_MANAGEMENT("Investment Management"),

    JEWELRY("Jewelry"),
    JOURNALISM("Journalism"),

    LEGAL_SERVICES("Legal Services"),
    LEISURE("Leisure"),
    LOGISTICS("Logistics"),

    MACHINERY("Machinery"),
    MANUFACTURING("Manufacturing"),
    MARINE("Marine"),
    MARKETING_ADVERTISING("Marketing & Advertising"),
    MEDIA_PUBLISHING("Media & Publishing"),
    METALS_MINING("Metals & Mining"),

    NONPROFIT_ORGANIZATIONS("Nonprofit Organizations"),
    NUCLEAR_ENERGY("Nuclear Energy"),

    OIL_GAS("Oil & Gas"),
    ONLINE_RETAIL("Online Retail"),
    OUTSOURCING("Outsourcing"),

    PAPER_PACKAGING("Paper & Packaging"),
    PHARMACEUTICALS("Pharmaceuticals"),
    PHOTOGRAPHY("Photography"),
    PLASTICS("Plastics"),
    PRINTING("Printing"),
    PROFESSIONAL_SERVICES("Professional Services"),
    PUBLIC_RELATIONS("Public Relations"),
    PUBLISHING("Publishing"),

    REAL_ESTATE("Real Estate"),
    RENEWABLE_ENERGY("Renewable Energy"),
    RESEARCH("Research"),
    RETAIL("Retail"),

    SHIPPING("Shipping"),
    SOFTWARE("Software"),
    SPORTS_RECREATION("Sports & Recreation"),
    STAFFING_RECRUITING("Staffing & Recruiting"),
    STEEL("Steel"),
    TELECOMMUNICATIONS("Telecommunications"),

    TEXTILES("Textiles"),
    TOURISM_TRAVEL("Tourism & Travel"),
    TRANSPORTATION("Transportation"),

    UTILITIES("Utilities"),
    VENTURE_CAPITAL("Venture Capital"),

    WASTE_MANAGEMENT("Waste Management"),
    WHOLESALE("Wholesale"),
    WOOD_PRODUCTS("Wood Products");

    private final String displayName;

    IndustryEnum(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }
}
