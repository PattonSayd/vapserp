package vasp.backend.entities.security;

public enum PrivilegeType {
    // Create
    CAN_CREATE,

    // Read scopes
    CAN_READ_ALL_RECORDS,
    CAN_READ_OWN_RECORDS,
    CAN_READ_OWN_GROUP_RECORDS,

    // Update scopes
    CAN_UPDATE_ALL_RECORDS,
    CAN_UPDATE_OWN_RECORDS,
    CAN_UPDATE_OWN_GROUP_RECORDS,

    // Delete scopes
    CAN_DELETE_ALL_RECORDS,
    CAN_DELETE_OWN_RECORDS,
    CAN_DELETE_OWN_GROUP_RECORDS
}
