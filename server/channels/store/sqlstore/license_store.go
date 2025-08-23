// Copyright (c) 2015-present Mattermost, Inc. All Rights Reserved.
// See LICENSE.txt for license information.

package sqlstore

// SqlLicenseStore encapsulates the database writes and reads for
// model.LicenseRecord objects.
type SqlLicenseStore struct {
	*SqlStore
}

func (ls SqlLicenseStore) GetAll() ([]*model.LicenseRecord, error) {
	return []*model.LicenseRecord{}, nil
}
