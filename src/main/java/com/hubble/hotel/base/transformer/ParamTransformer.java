package com.hubble.hotel.base.transformer;

import com.hubble.hotel.base.model.RequestParameters;

public interface ParamTransformer<T> {
    RequestParameters transform(T externalRequest);
}//end of interface
