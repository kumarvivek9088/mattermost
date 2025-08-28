// Copyright (c) 2015-present Mattermost, Inc. All Rights Reserved.
// See LICENSE.txt for license information.

// License system removed - all features are now freely available
// This hook is kept for backward compatibility but doesn't do anything

import {useCallback} from 'react';

import useCWSAvailabilityCheck, {CSWAvailabilityCheckTypes} from './useCWSAvailabilityCheck';

export type TelemetryProps = {
    trackingLocation: string;
}

export type UseOpenPricingModalReturn = {
    openPricingModal: (telemetryProps?: TelemetryProps) => void;
    isAirGapped: boolean;
}

export default function useOpenPricingModal(): UseOpenPricingModalReturn {
    const cwsAvailability = useCWSAvailabilityCheck();

    const isAirGapped = cwsAvailability === CSWAvailabilityCheckTypes.Unavailable;

    const openPricingModal = useCallback((telemetryProps?: TelemetryProps) => {
        // License system removed - no pricing modals to open
        // All features are freely available
        // This function is kept for backward compatibility but does nothing
    }, []);

    return {
        openPricingModal,
        isAirGapped,
    };
}
