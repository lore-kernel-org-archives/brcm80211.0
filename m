Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216311;
	b=z+0Jl+GaP0AuwQYEeieyzL7/t3xSZW7gwM8y/5c3O+V5OStfwgarz3fVqNGYfxAoYXAH
	 W9Hranj4az+HFaJ+pO5kR3Uwywf5qngCk+OAaRanxLgSgwVIr/lKqB0u0Ygh3RV74RU6I
	 xOs8SNGHB1fU77g0I3WUEoJITwTSzYaM/4W8DV2RFMVKEulrS78o5Cx7fYI4RZLO/HRN4
	 ZglLfGr/gQWL3BAz5AaTsQhTzM9vOW+1UZDv/yBOF2R6Tyzdnbc3Of4Xa6c0BqdVnSJmY
	 Y2e1Uwy8MXKZZKYMG9gZ46RyrHS2elb5n6I5y1zZJE9lWG1m1BPvI1/4k/KitQi5lKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216311;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CXMtpe/vYcWCLw515iuXtql2zswib5YD/3s/d2xuAe4=;
	b=aTJ5yHZs+FDmM55wnFP0vRqHbzh2LeQglYk6cZW/e3tEL3e3eJaOq2IfGHLEQRjUt8kY
	 QHT23LrzJ0JiIkdP+av+PTFmG4sjIiv3hLvQjH5VmsMyAnlw9RmeNJeZUFm4ZLObNJ0on
	 0n9z/lXbDzhhZQTkJ9upVc3Nj/8H/3c8kZx5AoQbRjVpcJ/LQHVe7WNci0na54SiBkgHp
	 6ruN4K9nqgC81eCjTMyJgwsaYEfTlNKY0wVbQH1lDXifIZmJZm2hK5mcDNSpEPgukf1Ii
	 aso+FWl78DFFuZ1gx8D9h4Mi7rm3hHx2cWhWB9qqsBw/kTJ0C0xIZTRBkifvk8CkwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e5xmZfCB;
	arc=none smtp.remote-ip=95.215.58.13
Received: from out-13.mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33186606A31A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33186606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e5xmZfCB
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9pS3F50tPUndWa5jH1mrAyD5JOsSigqVzVfW4lpTRiM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216309; v=1; x=1798821109;
 b=e5xmZfCBHXHO2yt/8B8d9npxe1E+nFFUZnxGklBHBg5NVrBj8k5poF7lnjKf6UEBlo8WnYTP
 4wPjO3kT788eiiMHiQ5R4g76+klnG7OxMQKsTvy1UyzXTdaFed96sV05l+At14H33GoR+aqf41p
 Ugb1rzxEdzd52qmGAT/3byAk=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3754fefe386add8b;
	Fri, 25 Dec 2026 16:31:49 +0000
X-Mizu-Trace-ID: 3754fefe386add8b
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Hector Martin <marcan@marcan.st>
Subject: [PATCH wireless-next 10/15] wifi: brcmfmac: describe the BSS info up to version 114
Date: Fri, 25 Dec 2026 17:30:58 +0100
Message-ID: <20261225163108.685822-11-luka.gejak@linux.dev>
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

From: Hector Martin <marcan@marcan.st>

Newer versions of the BSS info use fields that the driver has as
reserved, and append others for HE and EHT. The fields through SNR stay
at the same offsets in all versions.

Describe the fields up to version 114, and accept these versions. The
shorter records of older firmware are still valid, so check the length
of scan results against the fields that all versions have.

Signed-off-by: Hector Martin <marcan@marcan.st>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    |  4 +-
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  | 39 ++++++++++++++++---
 2 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index a049b25ade5d..7c42b9762fe7 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3662,7 +3662,7 @@ brcmf_cfg80211_escan_handler(struct brcmf_if *ifp,
 
 	if (status == BRCMF_E_STATUS_PARTIAL) {
 		brcmf_dbg(SCAN, "ESCAN Partial result\n");
-		if (e->datalen < sizeof(*escan_result_le)) {
+		if (e->datalen < BRCMF_ESCAN_RESULT_MIN_LEN) {
 			bphy_err(drvr, "invalid event data length\n");
 			goto exit;
 		}
@@ -3674,7 +3674,7 @@ brcmf_cfg80211_escan_handler(struct brcmf_if *ifp,
 		escan_buflen = le32_to_cpu(escan_result_le->buflen);
 		if (escan_buflen > BRCMF_ESCAN_BUF_SIZE ||
 		    escan_buflen > e->datalen ||
-		    escan_buflen < sizeof(*escan_result_le)) {
+		    escan_buflen < BRCMF_ESCAN_RESULT_MIN_LEN) {
 			bphy_err(drvr, "Invalid escan buffer length: %d\n",
 				 escan_buflen);
 			goto exit;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
index 37d9414546d5..75624de2461a 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
@@ -19,7 +19,9 @@
 #define BRCMF_ARP_OL_PEER_AUTO_REPLY	0x00000008
 
 #define BRCMF_BSS_INFO_MIN_VERSION	109
-#define BRCMF_BSS_INFO_MAX_VERSION	112
+#define BRCMF_BSS_INFO_MAX_VERSION	114
+#define BRCMF_BSS_INFO_MIN_LEN		\
+	offsetofend(struct brcmf_bss_info_le, SNR)
 #define BRCMF_BSS_RSSI_ON_CHANNEL	0x0004
 
 #define BRCMF_STA_BRCM			0x00000001	/* Running a Broadcom driver */
@@ -332,28 +334,51 @@ struct brcmf_bss_info_le {
 	__le16 capability;	/* Capability information */
 	u8 SSID_len;
 	u8 SSID[32];
+	u8 bcnflags;		/* flags from the beacon */
 	struct {
 		__le32 count;   /* # rates in this set */
 		u8 rates[16]; /* rates in 500kbps units w/hi bit set if basic */
 	} rateset;		/* supported rates */
 	__le16 chanspec;	/* chanspec for bss */
 	__le16 atim_window;	/* units are Kusec */
-	u8 dtim_period;	/* DTIM period */
+	u8 dtim_period;		/* DTIM period */
+	u8 accessnet;		/* from the Interworking IE */
 	__le16 RSSI;		/* receive signal strength (in dBm) */
 	s8 phy_noise;		/* noise (in dBm) */
 
-	u8 n_cap;		/* BSS is 802.11N Capable */
+	u8 n_cap;		/* BSS is 802.11n capable */
+	u8 he_cap;		/* BSS is HE capable */
+	u8 load;		/* from the QBSS Load IE */
 	/* 802.11N BSS Capabilities (based on HT_CAP_*): */
 	__le32 nbss_cap;
 	u8 ctl_ch;		/* 802.11N BSS control channel number */
-	__le32 reserved32[1];	/* Reserved for expansion of BSS properties */
-	u8 flags;		/* flags */
-	u8 reserved[3];	/* Reserved for expansion of BSS properties */
+	u8 reserved1[3];	/* reserved fields depend on the version */
+	__le16 vht_rxmcsmap;	/* VHT RX MCS map */
+	__le16 vht_txmcsmap;	/* VHT TX MCS map */
+	u8 flags;		/* flags, see BRCMF_BSS_FLAGS_* */
+	u8 vht_cap;		/* BSS is VHT capable */
+	u8 reserved2[2];		/* reserved */
 	u8 basic_mcs[BRCMF_MCSSET_LEN];	/* 802.11N BSS required MCS set */
 
 	__le16 ie_offset;	/* offset at which IEs start, from beginning */
+	u8 reserved3[2];		/* old padding, keeps fields aligned */
 	__le32 ie_length;	/* byte length of Information Elements */
 	__le16 SNR;		/* average SNR of during frame reception */
+	__le16 vht_mcsmap;	/* VHT MCS map in use */
+	__le16 vht_mcsmap_prop;	/* proprietary VHT MCS map */
+	__le16 vht_txmcsmap_prop;	/* proprietary VHT TX MCS map */
+	__le32 he_mcsmap;	/* HE MCS map in use */
+	__le32 he_rxmcsmap;	/* HE RX MCS map */
+	__le32 he_txmcsmap;	/* HE TX MCS map */
+	__le32 timestamp[2];	/* TSF of the frame, low word first */
+
+	/* EHT fields, since version 112 */
+	u8 eht_cap;		/* BSS is EHT capable */
+	u8 reserved4[3];		/* reserved */
+	__le32 eht_mcsmap;	/* EHT MCS map in use */
+	u8 eht_rxmcsmap[6];	/* EHT RX MCS map */
+	u8 eht_txmcsmap[6];	/* EHT TX MCS map */
+
 	/* Add new fields here */
 	/* variable length Information Elements */
 };
@@ -529,6 +554,8 @@ struct brcmf_escan_result_le {
 
 #define WL_ESCAN_RESULTS_FIXED_SIZE (sizeof(struct brcmf_escan_result_le) - \
 	sizeof(struct brcmf_bss_info_le))
+#define BRCMF_ESCAN_RESULT_MIN_LEN \
+	(WL_ESCAN_RESULTS_FIXED_SIZE + BRCMF_BSS_INFO_MIN_LEN)
 
 /* used for association with a specific BSSID and chanspec list */
 struct brcmf_assoc_params_le {
-- 
2.56.1

