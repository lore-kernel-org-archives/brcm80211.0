Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.52.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497656;
	b=enguRqywwATJibc0wI9I/DfIGgyzrabw7SFdd8HEHs7f1GJ1nR7Rw1RqnAsEE157Xpbp
	 N44NIqTDspb9SMmY5vn0FZzxJ10AeJwG7zRdVSrXrlZZ+00xtA+PlG9lYZGVe9hcWwwFy
	 w9K3OWUbr1P7FVcrzmDjorq+nw1KNU8DfbiwCwypYNfNmJkuFpKjrID4qH0T/LLR7okP1
	 hTG40I+uVqysZWlFLTcKsLK3LqmECPl3c7pQJ+lQuzOuwTs7eMhMHsA8kXQ4e3c3rCHtW
	 32naarqbYLEraNqv9O3F18PW2i970v8PRnqcgp36V3oMNYzOYiGTbt1LiFcod0jSB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2Udbhef0XJbCRW+12f7JW9KO7Au9PDJncVxAnl4Jsvs=;
	b=SwqHkYJRmYGICh3eql9FWhPeKy1pD61T93cYKhpFX4yH6pfHl+bOmauuBDidburSMByU
	 SLR78Emu5y2QZajehFfegNHR47DAEtilejnjw//UegwU6bizAfVpb+4a+O3lzVDb1OWt/
	 jK7tDveQlTaQ8VP2nkoIiosV951VT95QtjrKMEDwe6UXTU1MyCaHro/mCVnAThr6afCkr
	 d6JPRHfL4RVDYvX8XIG5IjvH8P27ySWuezkvMQRJsKdPy8oq5sWS1Zb4fJR9IChHcqYUy
	 IWAGuTjHK+wqiLDYJSix6hnGadVHNkQEXvbF2HIcTd1P4No92yiRD/n/iPk4arCRy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=V4wJs4ca;
	arc=none smtp.remote-ip=217.10.52.204
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C88606A68C
	for <brcm80211@lists.linux.dev>; Thu, 17 Dec 2026 08:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C88606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=V4wJs4ca
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797497655; x=1829033655;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=aBK7U0yj7SD9ITKPnRjZKX7Pg16kx7aMoxXu/8EJbgM=;
  b=V4wJs4caMS7s0Tpj/bqGgnNrgKd7GDCqJMPYEkO6LwPqKGEwXOk1qPRk
   /k1IqPFukeTJSB3KD3hSQR4RcPEVtn9OQd1ZFWeF7Er3X1xgNXJaR/hn/
   R15/6GYMsnXqnysvOSvlkyZ80BbhjDbtWtludamHh187b3mzIpeBwyj7f
   s=;
X-CSE-ConnectionGUID: 5lPW6UNDRGagFCpDZwXiSg==
X-CSE-MsgGUID: TIpCPYF3QEi9r3PUgtVThQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="122792071"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="122792071"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE805.infineon.com) ([172.23.29.31])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:54:07 +0100
Received: from MUCSE809.infineon.com (172.23.29.35) by MUCSE805.infineon.com
 (172.23.29.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 09:54:06 +0100
Received: from ISCN5CG5251XQT.infineon.com (10.161.6.196) by
 MUCSE809.infineon.com (172.23.29.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 17 Dec 2026 09:54:04 +0100
From: Jason Huang <Jason.Huang2@infineon.com>
To: <linux-wireless@vger.kernel.org>
CC: Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel
	<arend.vanspriel@broadcom.com>, <brcm80211@lists.linux.dev>,
	<brcm80211-dev-list.pdl@broadcom.com>, <wlan-kernel-dev-list@infineon.com>
Subject: [PATCH wireless-next v2] wifi: brcmfmac: support external authentication v2 requests
Date: Thu, 17 Dec 2026 16:53:53 +0800
Message-ID: <20261217085353.2400559-1-Jason.Huang2@infineon.com>
X-Mailer: git-send-email 2.25.1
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
Content-Type: text/plain
X-ClientProxiedBy: MUCSE804.infineon.com (172.23.29.30) To
 MUCSE809.infineon.com (172.23.29.35)

From: Carter Chen <carter.chen@infineon.com>

Firmware-initiated roaming can select an AP that is missing from the
supplicant's scan results. Without the target AP's information, the
supplicant may select SAE hunting-and-pecking even when the AP requires
hash-to-element, causing authentication to fail.

Handle version 2 external authentication requests, which can include
the target BSS information. Add that information to the cfg80211 BSS
cache before requesting external authentication so the supplicant can
retrieve the target AP's capabilities.

Signed-off-by: Carter Chen <carter.chen@infineon.com>
Signed-off-by: Owen Huang <Owen.Huang@infineon.com>
Signed-off-by: Jason Huang <jason.huang2@infineon.com>
---
Changes in v2:
- Remove the redundant bi NULL check and unreachable error branch.
- Restore direct WLAN_AKM_SUITE_SAE assignment in both request paths.
- Wrap the new code at 80 columns.
- Remove Assisted-by and describe tool assistance below.

Tool assistance and validation:
GitHub Copilot CLI (GPT-6.1 Sol) assisted with patch preparation and
review fixes. Validation included source-level checks, endian and
bounds-check models, and strict checkpatch with an 80-column limit.

Checkpatch reports one false positive for BRCMF_EXPORT_SYMBOL_GPL.
This macro wraps EXPORT_SYMBOL_NS_GPL and intentionally follows its
function immediately, matching the existing driver pattern.

v1:
https://lore.kernel.org/linux-wireless/20261208070347.3731555-1-Jason.Huang2@infineon.com/

Thanks to Arend for the review.

 .../broadcom/brcm80211/brcmfmac/cfg80211.c    |  7 ++
 .../broadcom/brcm80211/brcmfmac/cfg80211.h    |  2 +
 .../broadcom/brcm80211/brcmfmac/cyw/core.c    | 68 +++++++++++++++----
 .../brcm80211/brcmfmac/cyw/fwil_types.h       | 13 ++++
 4 files changed, 78 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 57689026525e..06ea4ba5e049 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -8704,3 +8704,10 @@ void brcmf_cfg80211_detach(struct brcmf_cfg80211_info *cfg)
 	brcmf_free_wiphy(cfg->wiphy);
 	kfree(cfg);
 }
+
+s32 brcmf_cfg80211_inform_single_bss(struct brcmf_cfg80211_info *cfg,
+				     struct brcmf_bss_info_le *bi)
+{
+	return brcmf_inform_single_bss(cfg, bi);
+}
+BRCMF_EXPORT_SYMBOL_GPL(brcmf_cfg80211_inform_single_bss);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h
index 1aa99390a951..a91a8e7b7f61 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.h
@@ -501,5 +501,7 @@ void brcmf_cfg80211_free_vif(struct net_device *ndev);
 int brcmf_set_wsec(struct brcmf_if *ifp, const u8 *key, u16 key_len, u16 flags);
 int brcmf_cfg80211_mgmt_tx(struct wiphy *wiphy, struct wireless_dev *wdev,
 			   struct cfg80211_mgmt_tx_params *params, u64 cookie);
+s32 brcmf_cfg80211_inform_single_bss(struct brcmf_cfg80211_info *cfg,
+				     struct brcmf_bss_info_le *bi);
 
 #endif /* BRCMFMAC_CFG80211_H */
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/core.c
index e43cbd1fc732..f5b8d738a470 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/core.c
@@ -245,23 +245,67 @@ brcmf_cyw_notify_ext_auth_req(struct brcmf_if *ifp,
 	struct brcmf_auth_req_status_le *auth_req =
 		(struct brcmf_auth_req_status_le *)data;
 	s32 err = 0;
+	struct brcmf_auth_req_status_info_le_v2 *auth_req_v2 = data;
+	struct brcmf_bss_info_le *bi = NULL;
+	struct brcmf_cfg80211_info *cfg = drvr->config;
+	u32 bss_len;
 
 	brcmf_dbg(INFO, "Enter: event %s (%d) received\n",
 		  brcmf_fweh_event_name(e->event_code), e->event_code);
 
-	if (e->datalen < sizeof(*auth_req)) {
-		bphy_err(drvr, "Event %s (%d) data too small. Ignore\n",
-			 brcmf_fweh_event_name(e->event_code), e->event_code);
-		return -EINVAL;
-	}
+	/* v1 is shorter than v2 header, and v1 flags may equal 2 (ABORT),
+	 * so check both length and version to detect v2.
+	 */
+	if (e->datalen >= sizeof(*auth_req_v2) &&
+	    le16_to_cpu(auth_req_v2->version) == BRCMF_AUTH_REQ_STATUS_VER_2) {
+		/* Inform bss info to cfg80211 layer as during roaming
+		 * Supplicant might not have scan results,if scan results
+		 * are not found the SAE auth uses HNP by default and
+		 * Target AP will reject the connection.
+		 */
+		if (e->datalen > sizeof(*auth_req_v2)) {
+			bi = auth_req_v2->bss_info_le;
+			bss_len = e->datalen - sizeof(*auth_req_v2);
+			if (bss_len < sizeof(*bi) ||
+			    bss_len < le32_to_cpu(bi->length)) {
+				bphy_err(drvr, "Ext auth req bss info truncated. Ignoring event\n");
+				return -EINVAL;
+			}
+			err = brcmf_cfg80211_inform_single_bss(cfg, bi);
+			if (err) {
+				bphy_err(drvr,
+					 "failed to update bss info, err=%d\n",
+					 err);
+				return err;
+			}
+		}
+		memset(&params, 0, sizeof(params));
+		params.action = NL80211_EXTERNAL_AUTH_START;
+		params.key_mgmt_suite = WLAN_AKM_SUITE_SAE;
+		params.status = WLAN_STATUS_SUCCESS;
+		params.ssid.ssid_len =
+			min_t(u32, IEEE80211_MAX_SSID_LEN,
+			      le32_to_cpu(auth_req_v2->ssid_len));
+		memcpy(params.ssid.ssid, auth_req_v2->ssid,
+		       params.ssid.ssid_len);
+		memcpy(params.bssid, auth_req_v2->peer_mac, ETH_ALEN);
+	} else {
+		if (e->datalen < sizeof(*auth_req)) {
+			bphy_err(drvr, "Event %s (%d) data too small. Ignore\n",
+				 brcmf_fweh_event_name(e->event_code),
+				 e->event_code);
+			return -EINVAL;
+		}
 
-	memset(&params, 0, sizeof(params));
-	params.action = NL80211_EXTERNAL_AUTH_START;
-	params.key_mgmt_suite = WLAN_AKM_SUITE_SAE;
-	params.status = WLAN_STATUS_SUCCESS;
-	params.ssid.ssid_len = min_t(u32, 32, le32_to_cpu(auth_req->ssid_len));
-	memcpy(params.ssid.ssid, auth_req->ssid, params.ssid.ssid_len);
-	memcpy(params.bssid, auth_req->peer_mac, ETH_ALEN);
+		memset(&params, 0, sizeof(params));
+		params.action = NL80211_EXTERNAL_AUTH_START;
+		params.key_mgmt_suite = WLAN_AKM_SUITE_SAE;
+		params.status = WLAN_STATUS_SUCCESS;
+		params.ssid.ssid_len = min_t(u32, 32,
+					     le32_to_cpu(auth_req->ssid_len));
+		memcpy(params.ssid.ssid, auth_req->ssid, params.ssid.ssid_len);
+		memcpy(params.bssid, auth_req->peer_mac, ETH_ALEN);
+	}
 
 	err = cfg80211_external_auth_request(ifp->ndev, &params, GFP_KERNEL);
 	if (err)
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/fwil_types.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/fwil_types.h
index 669564382e32..1b1a675509b7 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/fwil_types.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/fwil_types.h
@@ -58,6 +58,19 @@ struct brcmf_auth_req_status_le {
 	u8 pmkid[WLAN_PMKID_LEN];
 };
 
+#define BRCMF_AUTH_REQ_STATUS_VER_2 2
+
+struct brcmf_auth_req_status_info_le_v2 {
+	__le16	version;
+	__le16	len;
+	__le16  flags;
+	u8 peer_mac[ETH_ALEN];/* peer mac address */
+	__le32 ssid_len;
+	u8 ssid[IEEE80211_MAX_SSID_LEN];
+	u8 pmkid[WLAN_PMKID_LEN];
+	struct brcmf_bss_info_le bss_info_le[];
+};
+
 /**
  * struct brcmf_mf_params_le - management frame parameters for mgmt_frame iovar
  *

base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
-- 
2.25.1

