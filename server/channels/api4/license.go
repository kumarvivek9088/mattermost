// Copyright (c) 2015-present Mattermost, Inc. All Rights Reserved.
// See LICENSE.txt for license information.

package api4

import (
	"encoding/json"
	"net/http"

	"github.com/mattermost/mattermost/server/public/shared/mlog"

	"github.com/mattermost/mattermost/server/public/model"
)

func (api *API) InitLicense() {
	// License system removed - all features are freely available
	// Keep endpoints for backward compatibility but return appropriate responses
	api.BaseRoutes.APIRoot.Handle("/trial-license", api.APISessionRequired(requestTrialLicense)).Methods(http.MethodPost)
	api.BaseRoutes.APIRoot.Handle("/trial-license/prev", api.APISessionRequired(getPrevTrialLicense)).Methods(http.MethodGet)
	api.BaseRoutes.APIRoot.Handle("/license", api.APISessionRequired(addLicense, handlerParamFileAPI)).Methods(http.MethodPost)
	api.BaseRoutes.APIRoot.Handle("/license", api.APISessionRequired(removeLicense)).Methods(http.MethodDelete)
	api.BaseRoutes.APIRoot.Handle("/license/client", api.APIHandler(getClientLicense)).Methods(http.MethodGet)
	api.BaseRoutes.APIRoot.Handle("/license/load_metric", api.APISessionRequired(getLicenseLoadMetric)).Methods(http.MethodGet)
}

func getClientLicense(c *Context, w http.ResponseWriter, r *http.Request) {
	format := r.URL.Query().Get("format")

	if format == "" {
		c.Err = model.NewAppError("getClientLicense", "api.license.client.old_format.app_error", nil, "", http.StatusBadRequest)
		return
	}

	if format != "old" {
		c.SetInvalidParam("format")
		return
	}

	// Return free license with all features enabled
	_ = model.NewDefaultLicense() // Create license for consistency but don't use it
	clientLicense := map[string]string{
		"IsLicensed":   "true",
		"Edition":      "Free",
		"License":      "All features unlocked",
		"Features":     "All features enabled",
		"Users":        "Unlimited",
		"ExpiresAt":    "Never",
		"IsTrial":      "false",
		"IsSanctioned": "true",
		"IsCloud":      "false",
	}

	if _, err := w.Write([]byte(model.MapToJSON(clientLicense))); err != nil {
		c.Logger.Warn("Error while writing response", mlog.Err(err))
	}
}

func addLicense(c *Context, w http.ResponseWriter, r *http.Request) {
	// License system removed - return success but do nothing
	ReturnStatusOK(w)
}

func removeLicense(c *Context, w http.ResponseWriter, r *http.Request) {
	// License system removed - return success but do nothing
	ReturnStatusOK(w)
}

func requestTrialLicense(c *Context, w http.ResponseWriter, r *http.Request) {
	// License system removed - return success but do nothing
	ReturnStatusOK(w)
}

func getPrevTrialLicense(c *Context, w http.ResponseWriter, r *http.Request) {
	// Return free license information
	_ = model.NewDefaultLicense() // Create license for consistency but don't use it
	clientLicense := map[string]string{
		"IsLicensed":   "true",
		"Edition":      "Free",
		"License":      "All features unlocked",
		"Features":     "All features enabled",
		"Users":        "Unlimited",
		"ExpiresAt":    "Never",
		"IsTrial":      "false",
		"IsSanctioned": "true",
		"IsCloud":      "false",
	}

	w.Header().Set("Content-Type", "application/json")
	if _, err := w.Write([]byte(model.MapToJSON(clientLicense))); err != nil {
		c.Logger.Warn("Error while writing response", mlog.Err(err))
	}
}

func getLicenseLoadMetric(c *Context, w http.ResponseWriter, r *http.Request) {
	// Return zero load metric since there are no license restrictions
	data := map[string]int{
		"load": 0, // No load restrictions in free version
	}

	w.Header().Set("Content-Type", "application/json")
	if err := json.NewEncoder(w).Encode(data); err != nil {
		c.Logger.Warn("Error while writing response", mlog.Err(err))
	}
}
