Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216321;
	b=4WZdH7ZM8Kifyq5tWBefOHk1p9EDWjxcB1mhJD69rTo4h8cdQa3wKelcBLR52UI/yDjZ
	 PXOYVJyZJEMvb5Em/INDVCnrKykvSmzWPrS1UBLEg5Sp1mo76XfY2ObPjuy5QK2KZuu+y
	 bDciJ/qo1oA7g2u13JFgH0S2fezkNYHtPujmSJu3p45XnUo2cZXs1pds29jC2QBsvfrNe
	 WOz4fjwakkfhRxm0LwFm0gSB1vkHKu5C2vHSNHTzOnG2G3FGXy7jTVePh5Wk8DmBEifzr
	 +JNQqKHksd4dznmeRrdWqvbRhu9Vo/LOfR5q6/4FqXGSIynPEQq21ZpATm9v49lNjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216321;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5SRLSxtVgp2juq7DttVsE/DDaUTFRrqvNcHfBdhdIgE=;
	b=ah89EcWsNdBvtoo4KwAbJ4J1klcZO5dvCLcLM+SJ5gUk9R9Wb/ygzk+wbHevmrgdG+g0
	 1+0P/Ho5r7yQn2sLxFs+ijQsCjOo2kjeYsh6jF7ZJAbdKZs3F71kPEaxTyHxjv/K748tk
	 KzVnro4KMgcQDBa1oso2F6L2CQI07w0MS3USwSIcFpEXVA1o354R7E6hA28V6GiQM3rkr
	 o7dJkG+sXAW9ovgDyZ/AVs6ytjffKB22dqvKpKWs9qi6lE01zQdRtzOwv8w6rz4l4uQgJ
	 4QScmMxKbBtrBFz51TuPv5Cd2gSWp2kQ9lKASyU3hruUQ+ihHArAj2Sqtko7wY/rQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aBsF+UO5;
	arc=none smtp.remote-ip=95.215.58.16
Received: from out-16.mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951A5606A32A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951A5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aBsF+UO5
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Q0BkInfZBzI9KbtcrdJyxR+u0W7wswzQ+6/JC1UI9jk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216318; v=1; x=1798821118;
 b=aBsF+UO5zwQnk9oXBIECDLS9vkmz1T5SDfFr+UEQcTk6/q6hUifUPF3F6fcQGnHyI92pJTGE
 izZN4MpcB3mAl+yyJnNgmdQfIxlOUWg7Qxerxm4Gal3twyTDcY0hW7OKG+flSifhYzm5eqmtfXX
 93IdXbMdx3kqWzPvK/qvUol8=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0b314e5e34bfb809;
	Fri, 25 Dec 2026 16:31:58 +0000
X-Mizu-Trace-ID: 0b314e5e34bfb809
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 13/15] wifi: brcmfmac: do not reconfigure self-configuring firmware
Date: Fri, 25 Dec 2026 17:31:01 +0100
Message-ID: <20261225163108.685822-14-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225163108.685822-1-luka.gejak@linux.dev>
References: <20261225163108.685822-1-luka.gejak@linux.dev>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Trijal Saha <trijalsaha2012@gmail.com>

The firmware of the BCM4390 configures power saving, aggregation and
beamforming for the board when it boots. When the driver changes only
some of these settings, the PHY calibration of the firmware fails and it
traps. Only this kind of firmware has the "preinit_status" iovar.

Skip minimum power consumption, power saving and beamforming when the
iovar exists, including the runtime power save and WoWL paths. Still set
the scan times and join preferences, turn off A-MSDU because the
aggregates can need more transmit descriptors than the firmware has, and
let the firmware sort the flow rings by access category as the driver
does.

Keep the transport error when a caller asks for a firmware error code,
so a failed preinit_status query is not taken for a success. Older
firmware may answer with another error than "unsupported", so warn about
it and treat the firmware as one that does not configure itself.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 44 +++++++++++++------
 .../broadcom/brcm80211/brcmfmac/common.c      | 34 ++++++++++++--
 .../broadcom/brcm80211/brcmfmac/core.h        |  1 +
 .../broadcom/brcm80211/brcmfmac/feature.c     |  1 -
 .../broadcom/brcm80211/brcmfmac/fwil.c        |  5 ++-
 .../broadcom/brcm80211/brcmfmac/fwil.h        |  3 ++
 6 files changed, 68 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index d10c5c2aa040..94b1cb16109e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -1037,6 +1037,9 @@ void brcmf_set_mpc(struct brcmf_if *ifp, int mpc)
 	struct brcmf_pub *drvr = ifp->drvr;
 	s32 err = 0;
 
+	if (drvr->fw_self_configured)
+		return;
+
 	if (check_vif_up(ifp->vif)) {
 		err = brcmf_fil_iovar_int_set(ifp, "mpc", mpc);
 		if (err) {
@@ -1180,6 +1183,7 @@ int brcmf_cfg80211_del_iface(struct wiphy *wiphy, struct wireless_dev *wdev)
 {
 	struct brcmf_cfg80211_info *cfg = wiphy_to_cfg(wiphy);
 	struct net_device *ndev = wdev->netdev;
+	struct brcmf_if *ifp;
 
 	if (ndev && ndev == cfg_to_ndev(cfg))
 		return -ENOTSUPP;
@@ -1189,12 +1193,13 @@ int brcmf_cfg80211_del_iface(struct wiphy *wiphy, struct wireless_dev *wdev)
 		return -EBUSY;
 
 	if (ndev) {
+		ifp = netdev_priv(ndev);
 		if (test_bit(BRCMF_SCAN_STATUS_BUSY, &cfg->scan_status) &&
-		    cfg->escan_info.ifp == netdev_priv(ndev))
-			brcmf_notify_escan_complete(cfg, netdev_priv(ndev),
-						    true, true);
+		    cfg->escan_info.ifp == ifp)
+			brcmf_notify_escan_complete(cfg, ifp, true, true);
 
-		brcmf_fil_iovar_int_set(netdev_priv(ndev), "mpc", 1);
+		if (!ifp->drvr->fw_self_configured)
+			brcmf_fil_iovar_int_set(ifp, "mpc", 1);
 	}
 
 	switch (wdev->iftype) {
@@ -3372,6 +3377,11 @@ brcmf_cfg80211_set_power_mgmt(struct wiphy *wiphy, struct net_device *ndev,
 		goto done;
 	}
 
+	if (drvr->fw_self_configured) {
+		brcmf_dbg(INFO, "power save configured by firmware\n");
+		goto done;
+	}
+
 	pm = enabled ? PM_FAST : PM_OFF;
 	/* Do not enable the power save after assoc if it is a p2p interface */
 	if (ifp->vif->wdev.iftype == NL80211_IFTYPE_P2P_CLIENT) {
@@ -4251,8 +4261,9 @@ static s32 brcmf_cfg80211_resume(struct wiphy *wiphy)
 		brcmf_config_wowl_pattern(ifp, "clr", NULL, 0, NULL, 0);
 		if (!brcmf_feat_is_enabled(ifp, BRCMF_FEAT_WOWL_ARP_ND))
 			brcmf_configure_arp_nd_offload(ifp, true);
-		brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_PM,
-				      cfg->wowl.pre_pmmode);
+		if (!cfg->pub->fw_self_configured)
+			brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_PM,
+					      cfg->wowl.pre_pmmode);
 		cfg->wowl.active = false;
 		if (cfg->wowl.nd_enabled) {
 			brcmf_cfg80211_sched_scan_stop(cfg->wiphy, ifp->ndev, 0);
@@ -4277,8 +4288,11 @@ static void brcmf_configure_wowl(struct brcmf_cfg80211_info *cfg,
 
 	if (!brcmf_feat_is_enabled(ifp, BRCMF_FEAT_WOWL_ARP_ND))
 		brcmf_configure_arp_nd_offload(ifp, false);
-	brcmf_fil_cmd_int_get(ifp, BRCMF_C_GET_PM, &cfg->wowl.pre_pmmode);
-	brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_PM, PM_MAX);
+	if (!cfg->pub->fw_self_configured) {
+		brcmf_fil_cmd_int_get(ifp, BRCMF_C_GET_PM,
+				      &cfg->wowl.pre_pmmode);
+		brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_PM, PM_MAX);
+	}
 
 	wowl_config = 0;
 	if (wowl->disconnect)
@@ -8072,12 +8086,14 @@ static s32 brcmf_config_dongle(struct brcmf_cfg80211_info *cfg)
 
 	brcmf_dongle_scantime(ifp);
 
-	power_mode = cfg->pwr_save ? PM_FAST : PM_OFF;
-	err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_PM, power_mode);
-	if (err)
-		goto default_conf_out;
-	brcmf_dbg(INFO, "power save set to %s\n",
-		  (power_mode ? "enabled" : "disabled"));
+	if (!drvr->fw_self_configured) {
+		power_mode = cfg->pwr_save ? PM_FAST : PM_OFF;
+		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_PM, power_mode);
+		if (err)
+			goto default_conf_out;
+		brcmf_dbg(INFO, "power save set to %s\n",
+			  (power_mode ? "enabled" : "disabled"));
+	}
 
 	err = brcmf_dongle_roam(ifp);
 	if (err)
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/common.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/common.c
index f8ff6217de16..9a5323cd3d82 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/common.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/common.c
@@ -278,6 +278,7 @@ int brcmf_c_preinit_dcmds(struct brcmf_if *ifp)
 	char *ptr;
 	s32 txbf;
 	s32 err;
+	u32 preinit_status;
 
 	if (is_valid_ether_addr(ifp->mac_addr)) {
 		/* set mac address */
@@ -407,11 +408,22 @@ int brcmf_c_preinit_dcmds(struct brcmf_if *ifp)
 		brcmf_dbg(INFO, "CLM version = %s\n", clmver);
 	}
 
+	/* only firmware that configures itself has this iovar */
+	ifp->fwil_fwerr = true;
+	err = brcmf_fil_iovar_int_get(ifp, "preinit_status", &preinit_status);
+	ifp->fwil_fwerr = false;
+	if (err && err != -BRCMF_FW_UNSUPPORTED)
+		wiphy_warn(drvr->wiphy, "failed querying preinit_status: %d\n",
+			   err);
+	drvr->fw_self_configured = !err;
+
 	/* set mpc */
-	err = brcmf_fil_iovar_int_set(ifp, "mpc", 1);
-	if (err) {
-		bphy_err(drvr, "failed setting mpc\n");
-		goto done;
+	if (!drvr->fw_self_configured) {
+		err = brcmf_fil_iovar_int_set(ifp, "mpc", 1);
+		if (err) {
+			bphy_err(drvr, "failed setting mpc\n");
+			goto done;
+		}
 	}
 
 	brcmf_c_set_joinpref_default(ifp);
@@ -434,6 +446,20 @@ int brcmf_c_preinit_dcmds(struct brcmf_if *ifp)
 		goto done;
 	}
 
+	if (drvr->fw_self_configured) {
+		err = brcmf_fil_iovar_int_set(ifp, "amsdu", 0);
+		if (err) {
+			bphy_err(drvr, "failed disabling A-MSDU\n");
+			goto done;
+		}
+		err = brcmf_fil_iovar_int_set(ifp, "bus:fl_prio_map", 0);
+		if (err) {
+			bphy_err(drvr, "failed setting bus:fl_prio_map\n");
+			goto done;
+		}
+		goto done;
+	}
+
 	/* Enable tx beamforming, errors can be ignored (not supported).
 	 * The Apple firmware for the BCM4364 has it on by default and then
 	 * beamforms a single spatial stream, as beamforming more than one
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
index 30033c59ad9e..b6dc3258cd3f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
@@ -147,6 +147,7 @@ struct brcmf_pub {
 
 	u32 feat_flags;
 	u32 chip_quirks;
+	bool fw_self_configured;	/* firmware configured itself at boot */
 
 	struct brcmf_rev_info revinfo;
 #ifdef DEBUG
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c
index 34caa5cd31c7..6169ad3d4edd 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c
@@ -19,7 +19,6 @@
 #include "common.h"
 #include "scan_param.h"
 
-#define BRCMF_FW_UNSUPPORTED	23
 
 /*
  * expand feature list to array of feature strings.
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.c
index 6385a7db7f7d..d4fd5575ca6c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.c
@@ -115,7 +115,10 @@ brcmf_fil_cmd_data(struct brcmf_if *ifp, u32 cmd, void *data, u32 len, bool set)
 
 	if (err) {
 		brcmf_dbg(FIL, "Failed: error=%d\n", err);
-	} else if (fwerr < 0) {
+		return err;
+	}
+
+	if (fwerr < 0) {
 		brcmf_dbg(FIL, "Firmware error: %s (%d)\n",
 			  brcmf_fil_get_errstr((u32)(-fwerr)), fwerr);
 		err = -EBADE;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.h
index ab3d6cfcb02b..d6fa10e36faa 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil.h
@@ -8,6 +8,9 @@
 
 #include "debug.h"
 
+/* firmware error code when an iovar is not supported */
+#define BRCMF_FW_UNSUPPORTED			23
+
 /*******************************************************************************
  * Dongle command codes that are interpreted by firmware
  ******************************************************************************/
-- 
2.56.1

