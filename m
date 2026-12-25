Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216319;
	b=gZ31zwudlDTLVv/ltQi4NuP3Qh2N2ckgBfEec6edAZJfqb17kPLANMcPPGTPXdDwpDo1
	 rnpfs/13NkpK84g/zulM2vcgHNep6GBw+PrIe5ZlwAhoyK7U0i7vIk2WuRcfF3oF0oLot
	 VZFU4BncY9VgvyxUaeLjq6cAaQ3QwPqGty6ug6amPHs1FCR/eT9zK/vJbbjonhrZUG64z
	 vzKVyIu/tBCDs9WQYetwAOXWgqYRIN0MIHDcEwtBGXrW04A5pFz2O0dxe3MlBcNVDIhsE
	 fzzgD3zfUnPntBpL1l1R37XGgZYqjQsqGi6G5wTF4mfPauYg9GXuzGGwSNBLfTsoB0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216319;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UwXIgn44YwxwHa/+2kOnIxqbfirySW1x0KPzHQYeyNE=;
	b=ak0y0WhEBxzxR7Tk5LZUWBMuz1qB9BCyYT2V3gRjRYBvZdsGpHL0THT0D90rshLbyhj+
	 hFMLg5F/PnUfJMQrc/y4HTJV/CEU9RCE8Oa5zRgLpJBr16D5vwhrvH0NEtJ0vxy7WN8fr
	 tzBUFapbgPirYMPdlBJJZH27ZhdK20jd4XtqbPiWWCTjP/ZiEX7lTacKR8hzkm8JA5htE
	 Q2KVGugjD2VtB5qJIwL2Rb0TjxkTuysAkciU4Qs7ER+w15fPBD+9Cxz2eVD9mFc4Q0r1o
	 NnR+gtJPPd7IN4wbKPocQNnH2Tjv9k49T7iGBcxZdoYbHqMEUxraJWQci53YVVNcidQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rCcUm3Zs;
	arc=none smtp.remote-ip=91.218.175.78
Received: from out-78.mta0.migadu.com (out-78.mta0.migadu.com [91.218.175.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B714606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B714606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rCcUm3Zs
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=L7/ohNpTICPFpkwkTCm9+Prn8xUf9RxUxN5Glra7b7s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216316; v=1; x=1798821116;
 b=rCcUm3ZsWiDMGBsfccTah92u59QuTJWAnFJAsFeB7H88Yr0K+P2YVSb7/WBlcls7zH2hBMLL
 C/6Lq/9io+eRH1QUfzSJ7xOflS2muiZjHOS0VlqEIBx1+TqcNYv5lVaUHNTJycDhkhcmMr83F+H
 bIQUx5UTgzzQYvU7/KMa/+34=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id da75858696df5629;
	Fri, 25 Dec 2026 16:31:56 +0000
X-Mizu-Trace-ID: da75858696df5629
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 12/15] wifi: brcmfmac: accept a handshake that waits for the group key
Date: Fri, 25 Dec 2026 17:31:00 +0100
Message-ID: <20261225163108.685822-13-luka.gejak@linux.dev>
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

With its own supplicant, the firmware of the BCM4390 reports the end of
the pairwise handshake with the status FWSUP_WAIT_G1. The unicast keys
are installed by then, and the group key follows a moment later. The
driver takes this for a failed connection, and userspace keeps retrying
the connection.

Treat this status as a completed handshake.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 9dcca11ee1a1..d10c5c2aa040 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -6277,9 +6277,12 @@ static bool brcmf_is_linkup(struct brcmf_cfg80211_vif *vif,
 
 	if ((vif->profile.use_fwsup == BRCMF_PROFILE_FWSUP_PSK ||
 	     vif->profile.use_fwsup == BRCMF_PROFILE_FWSUP_SAE) &&
-	    event == BRCMF_E_PSK_SUP &&
-	    status == BRCMF_E_STATUS_FWSUP_COMPLETED)
-		set_bit(BRCMF_VIF_STATUS_EAP_SUCCESS, &vif->sme_state);
+	    event == BRCMF_E_PSK_SUP) {
+		/* unicast keys installed, group key may still be missing */
+		if (status == BRCMF_E_STATUS_FWSUP_COMPLETED ||
+		    status == BRCMF_E_STATUS_FWSUP_WAIT_G1)
+			set_bit(BRCMF_VIF_STATUS_EAP_SUCCESS, &vif->sme_state);
+	}
 	if (event == BRCMF_E_SET_SSID && status == BRCMF_E_STATUS_SUCCESS) {
 		brcmf_dbg(CONN, "Processing set ssid\n");
 		memcpy(vif->profile.bssid, e->addr, ETH_ALEN);
@@ -6334,7 +6337,8 @@ static bool brcmf_is_nonetwork(struct brcmf_cfg80211_info *cfg,
 	}
 
 	if (event == BRCMF_E_PSK_SUP &&
-	    status != BRCMF_E_STATUS_FWSUP_COMPLETED) {
+	    status != BRCMF_E_STATUS_FWSUP_COMPLETED &&
+	    status != BRCMF_E_STATUS_FWSUP_WAIT_G1) {
 		brcmf_dbg(CONN, "Processing failed supplicant state: %u\n",
 			  status);
 		return true;
-- 
2.56.1

