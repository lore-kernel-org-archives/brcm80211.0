Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216314;
	b=HkOwfNosHGnp4Olob+5Ihy4mwCtRVsDTAnW0KEu4qd4FO4xumDq0E95G+6EFjS/5iQi0
	 y5/2hh4ha94iAQEVHghd0kuU58GZAWtP+TpiwmqR+P0XC8/qTSybUQuXKAHY0DSsM2O37
	 p1byLYT226j/HvDz8WyoTRo5B+2DEtPEq+sF6XqZENkswMSZpRqwiDlq0U1FTohpqNLN+
	 GZ5Lt1eUSAc3J4+psyLoTf02Ls1AmtJnO7SAcuhEW9LTizhxWcSdPwx5H2MDt3Z5sOPQM
	 uY//NEijYRrknkilR0Wu4del4dCDLrDw9KlaDWFYUCEcGkPrkJLIRmNj4s2ALcy9osw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216314;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PhsUrOU8M1yIXKRRa0iIFDq87XMZdIUIVztcCNkj1hQ=;
	b=NHImEohKsOrjNjh7IdBS9SZk8f86r3hRa65E/hVWYXtlJl2E1kkQe63l0jMi0bwYwty7
	 3iQ6ufgzGW9Q46D1g0RRZSCj577/Ec0MQRX0YCX2TlAVnIoMzrCqHZZ0bKdXgYmRFNa1N
	 GjjSnBhw81tQzjogJG2hXvDrbmjoSgXSuGdorWm6lAeN+ORvYfdN+fd5R/GrR5izmkk+T
	 oF+ozkRaAvHTya7PS7gCOpJOy+H6nS61r8pkvlZP5ocH8iwmJ1a1/uAXovVj50njVVLJt
	 7/USpG6RmxCf1XDMeIesaxZUxV/LP0+pQz2Uzlh9i8zsP8HGNeU0XASHvcjv83/q+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JAS2Ru6k;
	arc=none smtp.remote-ip=95.215.58.14
Received: from out-14.mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F24606A320
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F24606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JAS2Ru6k
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=LqfSTamaBlBLHe4Aox76rPoyo3mNPwQC/DQISntQ3mE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216311; v=1; x=1798821111;
 b=JAS2Ru6ks3VrfeDbA0s0NiSUlgz/Fq1mXG65ijmghXTk0/DTFiYzYXuKYxxv+ADKTqFPDgRW
 0N/pvzOIFjgOL/eB7RMFIgBPvt9bykCCzWc1YHBQtxjhGc5K6OBNKYm2L/kLgzMFDicnYI1ZEWd
 TpEVFtm6KijCh4hqVVbUOEHE=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a91641f97aed9b90;
	Fri, 25 Dec 2026 16:31:51 +0000
X-Mizu-Trace-ID: a91641f97aed9b90
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 11/15] wifi: brcmfmac: support version 3 of the join parameters
Date: Fri, 25 Dec 2026 17:30:59 +0100
Message-ID: <20261225163108.685822-12-luka.gejak@linux.dev>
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

The firmware of the BCM4390 uses version 3 of the join parameters, and
the driver refuses to connect with this version. It has the layout of
version 1 with the MLD address of the peer added, and it does not take
-1 for the default scan type.

Add the structures and use them for this version. The MLD address stays
zero, and the firmware finds it on its own.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 70 ++++++++++++++++++-
 .../broadcom/brcm80211/brcmfmac/core.h        |  5 ++
 .../broadcom/brcm80211/brcmfmac/feature.c     |  2 +-
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  | 24 +++++++
 4 files changed, 97 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 7c42b9762fe7..9dcca11ee1a1 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -1671,6 +1671,41 @@ static void brcmf_link_down(struct brcmf_cfg80211_vif *vif, u16 reason,
 	brcmf_dbg(TRACE, "Exit\n");
 }
 
+static void
+brcmf_assoc_params_to_v3(struct brcmf_assoc_params_v3_le *params,
+			 const struct brcmf_assoc_params_le *legacy)
+{
+	u32 count = le32_to_cpu(legacy->chanspec_num);
+
+	/* flags, bssid_cnt, mld_addr and pad stay zero */
+	params->version = cpu_to_le16(3);
+	ether_addr_copy(params->bssid, legacy->bssid);
+	params->chanspec_num = legacy->chanspec_num;
+	memcpy(params->chanspec_list, legacy->chanspec_list,
+	       flex_array_size(params, chanspec_list, count));
+}
+
+static int brcmf_set_ssid_v3(struct brcmf_if *ifp,
+			     const struct brcmf_join_params *legacy)
+{
+	u32 count = le32_to_cpu(legacy->params_le.chanspec_num);
+	struct brcmf_join_params_v3_le *params;
+	size_t size;
+	int err;
+
+	size = struct_size(params, assoc_le.chanspec_list, count);
+	params = kzalloc(size, GFP_KERNEL);
+	if (!params)
+		return -ENOMEM;
+
+	params->ssid_le = legacy->ssid_le;
+	brcmf_assoc_params_to_v3(&params->assoc_le, &legacy->params_le);
+	err = brcmf_fil_cmd_data_set(ifp, BRCMF_C_SET_SSID, params, size);
+	kfree(params);
+
+	return err;
+}
+
 static int brcmf_set_ssid(struct brcmf_if *ifp,
 			  const struct brcmf_join_params *legacy, size_t legacy_size)
 {
@@ -1682,6 +1717,8 @@ static int brcmf_set_ssid(struct brcmf_if *ifp,
 	if (!ifp->drvr->join_version)
 		return brcmf_fil_cmd_data_set(ifp, BRCMF_C_SET_SSID,
 					     (void *)legacy, legacy_size);
+	if (ifp->drvr->join_version == 3)
+		return brcmf_set_ssid_v3(ifp, legacy);
 	if (ifp->drvr->join_version != 1)
 		return -EOPNOTSUPP;
 
@@ -1695,7 +1732,7 @@ static int brcmf_set_ssid(struct brcmf_if *ifp,
 	ether_addr_copy(params->assoc_le.bssid, legacy->params_le.bssid);
 	params->assoc_le.chanspec_num = legacy->params_le.chanspec_num;
 	memcpy(params->assoc_le.chanspec_list, legacy->params_le.chanspec_list,
-	       count * sizeof(__le16));
+	       flex_array_size(params, assoc_le.chanspec_list, count));
 	err = brcmf_fil_cmd_data_set(ifp, BRCMF_C_SET_SSID, params, size);
 	kfree(params);
 	return err;
@@ -2346,12 +2383,37 @@ static int brcmf_join_v1(struct brcmf_if *ifp,
 	ether_addr_copy(params->assoc_le.bssid, legacy->assoc_le.bssid);
 	params->assoc_le.chanspec_num = legacy->assoc_le.chanspec_num;
 	memcpy(params->assoc_le.chanspec_list, legacy->assoc_le.chanspec_list,
-	       count * sizeof(__le16));
+	       flex_array_size(params, assoc_le.chanspec_list, count));
 	err = brcmf_fil_bsscfg_data_set(ifp, "join", params, size);
 	kfree(params);
 	return err;
 }
 
+static int brcmf_join_v3(struct brcmf_if *ifp,
+			 const struct brcmf_ext_join_params_le *legacy)
+{
+	u32 count = le32_to_cpu(legacy->assoc_le.chanspec_num);
+	struct brcmf_ext_join_params_v3_le *params;
+	size_t size;
+	int err;
+
+	size = struct_size(params, assoc_le.chanspec_list, count);
+	params = kzalloc(size, GFP_KERNEL);
+	if (!params)
+		return -ENOMEM;
+
+	params->version = cpu_to_le16(3);
+	params->ssid_le = legacy->ssid_le;
+	params->scan_le = legacy->scan_le;
+	/* version 3 does not accept -1 for the default scan type */
+	params->scan_le.scan_type = 0;
+	brcmf_assoc_params_to_v3(&params->assoc_le, &legacy->assoc_le);
+	err = brcmf_fil_bsscfg_data_set(ifp, "join", params, size);
+	kfree(params);
+
+	return err;
+}
+
 static s32
 brcmf_cfg80211_connect(struct wiphy *wiphy, struct net_device *ndev,
 		       struct cfg80211_connect_params *sme)
@@ -2373,7 +2435,7 @@ brcmf_cfg80211_connect(struct wiphy *wiphy, struct net_device *ndev,
 	u32 ssid_len;
 
 	brcmf_dbg(TRACE, "Enter\n");
-	if (drvr->join_version > 1)
+	if (!brcmf_join_version_supported(drvr->join_version))
 		return -EOPNOTSUPP;
 	if (!check_vif_up(ifp->vif))
 		return -EIO;
@@ -2567,6 +2629,8 @@ brcmf_cfg80211_connect(struct wiphy *wiphy, struct net_device *ndev,
 
 	if (ifp->drvr->join_version == 1)
 		err = brcmf_join_v1(ifp, ext_join_params);
+	else if (ifp->drvr->join_version == 3)
+		err = brcmf_join_v3(ifp, ext_join_params);
 	else
 		err = brcmf_fil_bsscfg_data_set(ifp, "join", ext_join_params,
 						join_params_size);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
index dcbf43c5bbe8..30033c59ad9e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
@@ -167,6 +167,11 @@ struct brcmf_pub {
 	u16 join_version;
 };
 
+static inline bool brcmf_join_version_supported(u16 version)
+{
+	return version == 0 || version == 1 || version == 3;
+}
+
 /* forward declarations */
 struct brcmf_cfg80211_vif;
 struct brcmf_fws_mac_descriptor;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c
index f81bd4d9e38f..34caa5cd31c7 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.c
@@ -310,7 +310,7 @@ static void brcmf_feat_join_params(struct brcmf_if *ifp)
 				       sizeof(version));
 	if (!err)
 		ifp->drvr->join_version = le16_to_cpu(version.major);
-	if (ifp->drvr->join_version > 1)
+	if (!brcmf_join_version_supported(ifp->drvr->join_version))
 		bphy_err(ifp->drvr, "unsupported join params v%u\n",
 			 ifp->drvr->join_version);
 }
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
index 75624de2461a..c33c121f64fc 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
@@ -641,6 +641,30 @@ struct brcmf_ext_join_params_v1_le {
 	struct brcmf_assoc_params_v1_le assoc_le;
 };
 
+struct brcmf_assoc_params_v3_le {
+	__le16 version;
+	__le16 flags;
+	u8 bssid[ETH_ALEN];
+	__le16 bssid_cnt;
+	u8 mld_addr[ETH_ALEN];	/* MLD address of the peer */
+	u8 pad[2];
+	__le32 chanspec_num;
+	__le16 chanspec_list[];
+};
+
+struct brcmf_join_params_v3_le {
+	struct brcmf_ssid_le ssid_le;
+	struct brcmf_assoc_params_v3_le assoc_le;
+};
+
+struct brcmf_ext_join_params_v3_le {
+	__le16 version;
+	__le16 pad;
+	struct brcmf_ssid_le ssid_le;
+	struct brcmf_join_scan_params_le scan_le;
+	struct brcmf_assoc_params_v3_le assoc_le;
+};
+
 struct brcmf_wsec_key {
 	u32 index;		/* key index */
 	u32 len;		/* key length */
-- 
2.56.1

