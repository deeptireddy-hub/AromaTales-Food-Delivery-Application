
package com.aromatales.dao;

import java.util.List;
import com.aromatales.model.UserAddress;

public interface UserAddressDAO {

    int addAddress(UserAddress address);

    UserAddress getAddressById(int addressId);

    List<UserAddress> getAddressesByUserId(int userId);

    UserAddress getDefaultAddress(int userId);

    int updateAddress(UserAddress address);

    int deleteAddress(int addressId, int userId);

    int setDefaultAddress(int addressId, int userId);
}
