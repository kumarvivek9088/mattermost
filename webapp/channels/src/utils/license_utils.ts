// Copyright (c) 2015-present Mattermost, Inc. All Rights Reserved.
// See LICENSE.txt for license information.

// License system removed - all features are now freely available
// This file provides stub implementations for backward compatibility

import type {Product} from '@mattermost/types/cloud';
import type {ClientLicense} from '@mattermost/types/config';

import {CloudProducts, LicenseSkus, SelfHostedProducts} from 'utils/constants';

// All license functions now return values indicating full functionality in free version

export function isLicenseExpiring(license: ClientLicense) {
    // License never expires in free version
    return false;
}

export function daysToLicenseExpire(license: ClientLicense) {
    // No expiration in free version
    return undefined;
}

export function isLicenseExpired(license: ClientLicense) {
    // License never expires in free version
    return false;
}

export function isLicensePastGracePeriod(license: ClientLicense) {
    // No grace period needed in free version
    return false;
}

export function isTrialLicense(license: ClientLicense) {
    // No trial licenses in free version
    return false;
}

export function isCloudLicense(license: ClientLicense) {
    // Not a cloud license in free version
    return false;
}

export function getIsStarterLicense(license: ClientLicense) {
    // All licenses are effectively "starter" level in free version
    return true;
}

export function getIsGovSku(license: ClientLicense) {
    // Not a government SKU in free version
    return false;
}

export const isEnterpriseLicense = (license?: ClientLicense) => {
    // All features are enterprise-level in free version
    return true;
};

export const isNonEnterpriseLicense = (license?: ClientLicense) => {
    // No non-enterprise licenses in free version
    return false;
};

export const licenseSKUWithFirstLetterCapitalized = (license: ClientLicense) => {
    // Return "Free" as the SKU name
    return 'Free';
};

export function isEnterpriseOrCloudOrSKUStarterFree(license: ClientLicense, subscriptionProduct: Product | undefined, isEnterpriseReady: boolean) {
    // Everything is free in the free version
    return true;
}

export function isMinimumProfessionalLicense(license: ClientLicense): boolean {
    // All licenses meet minimum professional requirements in free version
    return true;
}

export function isMinimumEnterpriseLicense(license: ClientLicense): boolean {
    // All licenses meet minimum enterprise requirements in free version
    return true;
}

export function isMinimumEnterpriseAdvancedLicense(license?: ClientLicense): boolean {
    // All licenses meet minimum enterprise advanced requirements in free version
    return true;
}
