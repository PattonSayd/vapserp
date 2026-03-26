package vasp.backend.enums.stock;

import com.fasterxml.jackson.annotation.JsonFormat;
/**
 * Represents the classification of products/materials in the ERP system.
 * Each type defines how the item is used, stored, or processed within the company.
 */
@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum ProductType {

    /**
     * Product that is sold via invoices (commercial goods for customers).
     * Example: finished goods for retail or wholesale.
     */
    INVOICE_PRODUCT,

    /**
     * Product used internally by the company for its own operations.
     * Example: tools, protective gear, or maintenance items.
     */
    INTERNAL_USE_PRODUCT,

    /**
     * None Stored - Semi-finished product that is NOT stored in inventory.
     * It moves directly to the next production stage without warehousing.
     */
    UNSTORED_SEMI_FINISHED_PRODUCT,

    /**
     * Stored - Semi-finished product that IS stored in inventory before further processing.
     */
    STORED_SEMI_FINISHED_PRODUCT,

    /**
     * Main finished product that is ready for sale or delivery to customers.
     */
    END_PRODUCT,

    /**
     * Secondary product obtained during manufacturing (by-product).
     * Example: scrap metal, sawdust, or other secondary outputs.
     */
    BY_PRODUCT,

    /**
     * Material or product for internal company use (enterprise-owned inventory).
     * Example: furniture, internal tools, IT equipment.
     */
    INTERNAL_USER_PRODUCT,

    /**
     * Materials consumed during operations and not reused.
     * Example: cleaning supplies, packaging materials, lubricants.
     */
    CONSUMABLE_PRODUCT,

    /**
     * Replacement parts for machinery, equipment, or vehicles.
     */
    SPARE_PART_PRODUCT,

    /**
     * Fuel for vehicles, generators, or production processes.
     * Example: diesel, gasoline, natural gas.
     */
    FUEL,

    /**
     * Item intended for dismantling, with an assembly recipe/BOM.
     * Example: used equipment taken apart for parts.
     */
    DISMANTLED_ITEM,

    /**
     * Main raw materials used in production.
     * Example: steel, wood, textiles.
     */
    MAIN_RAW_MATERIAL;

}
