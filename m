Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.52.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713451;
	b=KVBCdK8r+lge+3RLhzWXmqEc9Mkfd2I2LwBY3McZCnrQdPqclJptKpYIJLC7w7ZvF4S2
	 s7dg6Wjsfm389dtqe7Asqs8Xta9wz4+JdpWvgBwh99c+5zoY8HCcTtktDpgz/ZZrHMudf
	 9AoGafWLQ+pZnwP9G+4xP+l9Iqa7kWPuB7UGt2mFQTJCNYEriT/SdkgHqxgRxx4iO27Y3
	 x17oPYl9+cG10ErfmwbwRn/0SuHjgjgsC7XaAAvMCoTgUlsW3j15rFiHtiNuQ/wkG1ibp
	 8Iq/j7fm6b49GWAkHECBDhFTZtarWBog9HzJ5JTvfInQIAoU3WlbD9qNNzh8zyZ9NzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=z597LDeKq36rq78R1tt4bdFZrAYrHzjq7pyDPEd1NfE=;
	b=2xZ9nG6NxpdV00tvh5gt6LcQ5jWJn8rhOcqQU2WMd83MKc9KN1h1s17rDxFXVrf5IFsx
	 hTecSlNoqsV/4iGaKJzcA6KXUQ9Dhv6pHDbV/itToB47IL+1dap91Y+mUwmx/Az2NphWS
	 1kx85yUpUMMhndcZxHKpR960CtBOgoY6u9i1ni6xDinknx9Yh07e0PJ77IGJZ8IJk3DTa
	 CNrdNPRCLkr0OUoy7+B1ED7XupA5ZPLsTvagnOVk+X8TkbEgnCNvZvWIXvze8cuKOPDgf
	 JOapVemlQUW8F7PgVNhNjfYdtLt8K0qV/ZrwT/hClo3jei0N7/ECHoS9ELBo+Yz2Ngw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=OFi98CLH;
	arc=none smtp.remote-ip=217.10.52.204
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD1A606A31D
	for <brcm80211@lists.linux.dev>; Tue,  8 Dec 2026 07:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=OFi98CLH
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1796713451; x=1828249451;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=KpAPqgq3GFv5idRVHOG93ho7mrOHiJMQMvl+jksRyio=;
  b=OFi98CLHxyYi1DQgtcxYKC6ElIzBBA05nwjzJ6SMR+2AFNLWTUJULIQY
   Qx5HBvDZjipAl3qw02/+tX0YpxycAJBjQMIb19w0/CcByhbsGRx9zVyzc
   ANAbxs0ZjbKdOqSpli7ep2ITGGXdnNIMShaio65ZkbE9JC2OYusFDCFUX
   M=;
X-CSE-ConnectionGUID: 5ZmVrzpKTwCn+5/+gmCxcA==
X-CSE-MsgGUID: vbEv8s7iRN2V0Jf4dWEdVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="121416102"
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; 
   d="scan'208";a="121416102"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE803.infineon.com) ([172.23.29.29])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:04:03 +0100
Received: from MUCSE809.infineon.com (172.23.29.35) by MUCSE803.infineon.com
 (172.23.29.29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 08:04:03 +0100
Received: from ISCN5CG5251XQT.infineon.com (10.161.6.196) by
 MUCSE809.infineon.com (172.23.29.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:04:01 +0100
From: Jason Huang <Jason.Huang2@infineon.com>
To: <linux-wireless@vger.kernel.org>
CC: Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel
	<arend.vanspriel@broadcom.com>, <brcm80211@lists.linux.dev>,
	<wlan-kernel-dev-list@infineon.com>
Subject: [PATCH wireless-next] wifi: brcmfmac: support external authentication v2 requests
Date: Tue, 8 Dec 2026 15:03:47 +0800
Message-ID: <20261208070347.3731555-1-Jason.Huang2@infineon.com>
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
X-ClientProxiedBy: MUCSE802.infineon.com (172.23.29.28) To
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
Assisted-by: GitHub-Copilot-CLI:gpt-6.1-sol
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    |  7 ++
 .../broadcom/brcm80211/brcmfmac/cfg80211.h    |  2 +
 .../broadcom/brcm80211/brcmfmac/cyw/core.c    | 67 ++++++++++++++++---
 .../brcm80211/brcmfmac/cyw/fwil_types.h       | 13 ++++
 4 files changed, 78 insertions(+), 11 deletions(-)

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
index e43cbd1fc732..2f00b10c5abc 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cyw/core.c
@@ -245,23 +245,68 @@ brcmf_cyw_notify_ext_auth_req(struct brcmf_if *ifp,
 	struct brcmf_auth_req_status_le *auth_req =
 		(struct brcmf_auth_req_status_le *)data;
 	s32 err = 0;
+	struct brcmf_auth_req_status_info_le_v2 *auth_req_v2 = NULL;
+	struct brcmf_bss_info_le *bi = NULL;
+	struct brcmf_cfg80211_info *cfg = drvr->config;
+
 
 	brcmf_dbg(INFO, "Enter: event %s (%d) received\n",
 		  brcmf_fweh_event_name(e->event_code), e->event_code);
 
-	if (e->datalen < sizeof(*auth_req)) {
-		bphy_err(drvr, "Event %s (%d) data too small. Ignore\n",
-			 brcmf_fweh_event_name(e->event_code), e->event_code);
-		return -EINVAL;
+	/* v1 is shorter than v2 header, and v1 flags may equal 2 (ABORT),
+	 * so check both length and version to detect v2.
+	 */
+	if (e->datalen >= sizeof(*auth_req_v2) &&
+	    le16_to_cpu(((struct brcmf_auth_req_status_info_le_v2 *)data)->version) ==
+	    BRCMF_AUTH_REQ_STATUS_VER_2) {
+		auth_req_v2 = (struct brcmf_auth_req_status_info_le_v2 *)data;
+		/* Inform bss info to cfg80211 layer as during roaming
+		 * Supplicant might not have scan results,if scan results
+		 * are not found the SAE auth uses HNP by default and
+		 * Target AP will reject the connection.
+		 */
+		if (e->datalen > sizeof(*auth_req_v2)) {
+			bi = (struct brcmf_bss_info_le *)&auth_req_v2->bss_info_le;
+			if (e->datalen - sizeof(*auth_req_v2) < sizeof(*bi) ||
+			    e->datalen - sizeof(*auth_req_v2) < le32_to_cpu(bi->length)) {
+				bphy_err(drvr, "Ext auth req bss info truncated. Ignoring event\n");
+				return -EINVAL;
+			}
+			if (bi) {
+				err = brcmf_cfg80211_inform_single_bss(cfg, bi);
+				if (err) {
+					bphy_err(drvr, "failed to update bss info, err=%d\n", err);
+					return err;
+				}
+			} else {
+				bphy_err(drvr, "External Auth request bss info is null\n");
+				return -EINVAL;
+			}
+		}
+		memset(&params, 0, sizeof(params));
+		params.action = NL80211_EXTERNAL_AUTH_START;
+		params.key_mgmt_suite = ntohl(WLAN_AKM_SUITE_SAE);
+		params.status = WLAN_STATUS_SUCCESS;
+		params.ssid.ssid_len = min_t(u32, IEEE80211_MAX_SSID_LEN,
+					     le32_to_cpu(auth_req_v2->ssid_len));
+		memcpy(params.ssid.ssid, auth_req_v2->ssid, params.ssid.ssid_len);
+		memcpy(params.bssid, auth_req_v2->peer_mac, ETH_ALEN);
+	} else {
+		if (e->datalen < sizeof(*auth_req)) {
+			bphy_err(drvr, "Event %s (%d) data too small. Ignore\n",
+				 brcmf_fweh_event_name(e->event_code), e->event_code);
+			return -EINVAL;
+		}
+
+		memset(&params, 0, sizeof(params));
+		params.action = NL80211_EXTERNAL_AUTH_START;
+		params.key_mgmt_suite = ntohl(WLAN_AKM_SUITE_SAE);
+		params.status = WLAN_STATUS_SUCCESS;
+		params.ssid.ssid_len = min_t(u32, 32, le32_to_cpu(auth_req->ssid_len));
+		memcpy(params.ssid.ssid, auth_req->ssid, params.ssid.ssid_len);
+		memcpy(params.bssid, auth_req->peer_mac, ETH_ALEN);
 	}
 
-	memset(&params, 0, sizeof(params));
-	params.action = NL80211_EXTERNAL_AUTH_START;
-	params.key_mgmt_suite = WLAN_AKM_SUITE_SAE;
-	params.status = WLAN_STATUS_SUCCESS;
-	params.ssid.ssid_len = min_t(u32, 32, le32_to_cpu(auth_req->ssid_len));
-	memcpy(params.ssid.ssid, auth_req->ssid, params.ssid.ssid_len);
-	memcpy(params.bssid, auth_req->peer_mac, ETH_ALEN);
 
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
-- 
2.25.1

