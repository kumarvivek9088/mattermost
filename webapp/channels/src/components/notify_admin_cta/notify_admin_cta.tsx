// Copyright (c) 2015-present Mattermost, Inc. All Rights Reserved.
// See LICENSE.txt for license information.

// License system removed - all features are now freely available
// This component is kept for backward compatibility but doesn't render anything

import React from 'react';

import type {NotifyAdminRequest} from '@mattermost/types/cloud';

import {NotifyStatus} from 'components/common/hooks/useGetNotifyAdmin';

type HookProps = {
    ctaText?: React.ReactNode;
    successText?: React.ReactNode;
    preTrial?: boolean;
}

type Props = HookProps & {
    callerInfo: string;
    notifyRequestData: NotifyAdminRequest;
}

type ValueOf<T> = T[keyof T]

export function useNotifyAdmin<T = HTMLAnchorElement | HTMLButtonElement>(props: HookProps, reqData: NotifyAdminRequest): [React.ReactNode, (e: React.MouseEvent<T, MouseEvent>, callerInfo: string) => void, ValueOf<typeof NotifyStatus>] {
    // License system removed - no admin notifications needed
    // Return stub values for backward compatibility
    return [null, () => {}, NotifyStatus.NotStarted];
}

function NotifyAdminCTA(props: Props) {
    // License system removed - no upgrade CTAs needed
    // All features are freely available
    return null;
}

export default NotifyAdminCTA;
