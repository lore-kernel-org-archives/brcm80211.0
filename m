Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516601;
	b=yCkjh1vRgsFUXS+YVUzYDrefYiRWJhC3jCoCnqZY5kFf1kkAXFSvNSwg35LFp4OOG+HW
	 9WBGgp6pOCy+q7uvsYZREHxisv7IlwQ50iFOfUN8wsCn4OqgLvJKsSsnzUbMSNx0CvAPU
	 fYW5vjcrpjvqXKw2h36ZokVdmMB64pNQoheOEOTOlr76oky1rfa3HLC2Ka/Eb2kwMpqEV
	 nfiIgvGu9dQqtlbN7y1qtvhVeTeULN29QXAODxJIS3814xRmNm/mNI8oKP8tl0A4pO2VN
	 Nmduf6bvce64kB0BlxFH0SxG2dirbfMGwF3qkqfS037Z66ag7IH9hSNgxkNEaV0nthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4NS0Q7g+nq33ERbplKUDLQMgR59U2n3JTJEff+QbO40=;
	b=N5jNhqMsvtlm2SH+CpspIAUaVUZ0GeLcRxiWmQoE/1MtLzs7bfnLdnQnTfxreX6YhTUu
	 qES3zVVCNBlmBAXVM86VDTiNzE87eaW5/punA3je6txBty4ACY83esDy6RrH6adLjgjKD
	 uVhgsc4ICfjexn9VWQS0LSbzOxMoA+d0x5S0uS0QDJu42HxktCX3KK0cXpwFZy6XW1BPn
	 6Gsl0G7NYuyRojxWujDqERyrWgdGJOAZW7I3ENmUsN4RMqYjnazSaf6Hc1ZTKs/jnX7A3
	 M80HH8FhkdwoLo9lvLUry6G7+OBE6p9Y7HSSbYPYd2etlwrRvNgeVJ83osyFwmkZqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eo7DcAK5;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC93606A685
	for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 03:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC93606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eo7DcAK5
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2267670a12.0
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 19:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516600; x=1799121400; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NS0Q7g+nq33ERbplKUDLQMgR59U2n3JTJEff+QbO40=;
        b=eo7DcAK5bV1tid5lAe41Yv1RdRDVdQPRUggPhOInKDbdckuFMuS7LdzI7BFHaKBBg7
         Thr4iBXqoVGxFTQ3OAUHOal5GVeViwaqGtJx+Lc+v7Ylzzoak23UbxPM5HJ9ohXRRnU1
         Uu85wj+aEsHlaZCqQK0Y2xoDbnHyiKZWugDfDHU25Cayap1XjHBUGRSuGALevCiv+qDO
         JIOhRi/4/j2/K8yuebU/ujAAYn02VWUlh4NVNTKtP0wcKGbrhMj49iU4owR2HlEVe1HQ
         N/ZS1re2hTrOxV0iqSxz3Nd8qh/vflvNNw8WWh64B83NAOFU9QDVTRUGPln2o3PBehly
         QZfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516600; x=1799121400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NS0Q7g+nq33ERbplKUDLQMgR59U2n3JTJEff+QbO40=;
        b=tJttVlK+7A+PNB6VC6rfbc4pRL9T/j7nxpX+h/r+Um8Zk8nprSWpjUKTwTEt4q5aa+
         lgXbAolt6YEnbH1ldqxu+ZS78lOr+UOYy162c5zhHNg+1xRnHu2dvH/ryjxqqEX31+nY
         UDVX33RQ1kyUryFvr+OVm6jq6op3YJqCyIjvVSY8eZUTXtv5xArgU5h3Lmo/c/mhdbbG
         vltA/KNiSN5QgYGuR62D8FGKwNI9/9IpMId2RKOKkyn9aeH/GEUGMe9JjZXUddLQ4QL5
         gObEeeEyPyfgccPb263/MnzXubcbJhbnTjZP46vd9432q0KJFTxMW9XfoszQyhVuD+qO
         e1zg==
X-Forwarded-Encrypted: i=1; AL+hErGlIQBjKjnISIx8nwqiETlyDiXCc+laclYK7foSXlDvsgKm+8dS+uKmdf3C/vbm2csU52YI+O+El/E=@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ38QgOgJfooJm96Qs6wxB6UZLMUd3aLLwfcoj8HnuzYkY12HI
	7vpwEC0sHsrjPKejTNZ27zcXf5CsnBmea/G1lVXvztgECyuFdr5CePy2
X-Gm-Gg: AZFdTZcrqWeEkXhwBbM70XkAXbHteCxxE3GmzsvaEq1A4SISVn/8LIA9B3LOaNhIyo3
	/xc/1JybCqc6AU/JPfF+AMCpdU39CL7DKStPVXM5R4w2sUkEnO/m4YiPiPZ+FQE9Mr3fYfMbP3u
	EEQ4/qfmeZ4hcKxHZXhXQUfRUb8nlPRNgcvHSvQtc75BrvPa0B0ZBhQumimc65377me63WEGQmJ
	KAqUTv98bfhMmLdSQ+Cxhu2W3oyqW3vAw4Ltk5yq37/7zt8VK1ntenj/yNnuMfRXumyjNwsmm+h
	0txJYQNsJJhhybpEX9wSdSIdvByvFT0hnNVNsaIh4Z8J3T7PoFl6zNOJOiLOcQIVoq89z4kbEMX
	O22sli9Oom18qNOoYShgLv+gDTtEBcJemPzO91DSOGV6C+zTgknamVqPr7vOrizHEv3vkDZyyb3
	Xp1Jq6yGlxAky8UaFBiq7VJ1F5+4crLkBDykmamA2RJGjPXhkprE+b4dt0aNP1F/7xWYXUkkCwq
	sEyM3m90OVqeKrlWy0AyVKoxgn8BwFgqfo3gPy7YaO+dmp+kSKQCODojRen+ZRFy9Qb8BXCVgtY
	rr8NMHVhWo8985OGsrP+BiUXRBIv1CUyvA7cCWWSmAcmjNHTUftDXPFpyYukkMQ9rHA+0XhQZl8
	+OtoYypJrZsX3dEXBrZUFpld0y7MAZ0xNc9n+XelkK5PjNcJ55PJ1yNIcJLjeONDqqyek3yh4oN
	HB2lEFs2+p03CUY/ToyGix
X-Received: by 2002:a05:6a20:7491:b0:3e2:3392:53f1 with SMTP id adf61e73a8af0-430dade047dmr20664327637.5.1798516599788;
        Mon, 28 Dec 2026 19:56:39 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:39 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:30 +0800
Subject: [PATCH wireless-next 4/4] wifi: brcmfmac: use the BIP algorithm id
 for the IGTK on BCM43752
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-brcmfmac-p2p-43752-v1-4-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=2213;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=+E9jhojYgwNRH3vZZyLrY4Cdt0nTHhDTtMSCO4Pycj4=;
 b=cLvZGXGm+2zo5cODk1zwr2W3z211uck0vkVusuHu7DPtX3764k9Np27iizgjbuyXJ4hu2jK2E
 u2zZCmcMqL1Bq3TCN5XRh/ml+EwsjCPbqbj9N0Qz1CFkAGbn7p6wq/z
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

The BCM43752 firmware rejects an IGTK installed as CRYPTO_ALGO_AES_CCM:

  send_key_to_dongle: wsec_key error (-52)

As a result, connections that require management frame protection fail,
both as station and as AP. Starting a P2P group owner fails as well when
wpa_supplicant enables management frame protection for the group.

On this chip, use the BIP algorithm id, like newer versions of the vendor
driver (bcmdhd) do.

Fixes: d2587c57ffd8 ("brcmfmac: add 43752 SDIO ids and initialization")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 5 ++++-
 drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 28a94d94b6ca2410cd92183866c94fd4dd89f836..b633bfb3bdc3184e3dad2182f3126b675f9504c9 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -2872,7 +2872,10 @@ brcmf_cfg80211_add_key(struct wiphy *wiphy, struct wireless_dev *wdev,
 		brcmf_dbg(CONN, "WLAN_CIPHER_SUITE_TKIP\n");
 		break;
 	case WLAN_CIPHER_SUITE_AES_CMAC:
-		key->algo = CRYPTO_ALGO_AES_CCM;
+		if (drvr->bus_if->chip == BRCM_CC_43752_CHIP_ID)
+			key->algo = CRYPTO_ALGO_BIP;
+		else
+			key->algo = CRYPTO_ALGO_AES_CCM;
 		val = AES_ENABLED;
 		brcmf_dbg(CONN, "WLAN_CIPHER_SUITE_AES_CMAC\n");
 		break;
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h b/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h
index c465208c4331824a57fc6e69df340b46d66e603e..a00a37d11acdafb4ea62394cdfc89661037e3379 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h
@@ -200,6 +200,7 @@ static inline bool ac_bitmap_tst(u8 bitmap, int prec)
 #define CRYPTO_ALGO_AES_RESERVED1	5
 #define CRYPTO_ALGO_AES_RESERVED2	6
 #define CRYPTO_ALGO_NALG		7
+#define CRYPTO_ALGO_BIP			13
 
 /* wireless security bitvec */
 

-- 
2.34.1

