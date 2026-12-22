Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955712;
	b=TSUv+c6wKuW9kTE0KYOWC135aBjORXWGjw9zV1Iv5QRi6jtaXNeDgmbrmC47x3SnlAq4
	 4dEms0p8d9RMGGetE6U1qOuFHBEJ+uXSixz27rJ0j7b2CjN0xpy9Qna+O7Qdby0pqYwvB
	 RakT7JcofA4/AIyMSbL3Hllt58p8HWb0VTYrkevlj1LqDDf9hIUYy+hdxngrc7bZ2iPRq
	 5NwnFxAR2jaMStoSS6GMGXFicY3d6vVp6g0coCOK0YwMjABJ6rceTsBxo4FfOUzhUOSFC
	 xbNMtUkieVK0ISVGyNOIvQJTNFg8FUet2Y3fp+16xWFXzyFS9v7QFWoivR8eiPgU1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
	b=EWENHViC+s5e8WSyDZVUVCDlKB76MX9uFk6hGBY59YtgnwG2PyyhJW73KQZIV3WCeOyJ
	 VEwP1Gf0c0SnLGQ293xuyTCmg1ZqY2m6l6psZO99Krn/RsJ1nFwzSoNR0eG8gVbOTrSiE
	 lz/FlmI+2WQq9on+JUPldam/rG7p/UBjh5fM0vaF54c+7vBiJovvomvQfvI88xBHa8uml
	 i5SIDb8/71inycKv4hv0MGFiLr/hBaE6AEsokfzzyc2VDAQjpEf/7ayWsUyIw6OF5tTW2
	 L4b3s9HbkGYG68AZXJs5n+e3AAsDUVTFxNjvzd369Z66Ngusfv0eBnj7cCnLmvX2FCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrgqWrFD;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F281606A6B5
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F281606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrgqWrFD
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so667251a12.3
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955711; x=1798560511; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
        b=BrgqWrFDczbg1hAT2p4TRxE5BiLOKo6U2vCZQKuOK6QMkIoCqpHCyLFhdKo7YEhIL6
         zlpF0LaZ5wnLbdKNCpCCSrLHMOiRX99Pj8+axugOakWjtVVa73sb7bVNTsOFU0QExDST
         JFa07/61PoFyfNyVOwK+xULSNVQQyRu23tQX/EQDfLy1sUbV3h/bpdWmGc1w2Kul0vm8
         mhyhUcVSvCTu2i81SV9tPSysKuYdW4bO+ro9ranAAQvChU8HQhlISD5ay2YJdU5zLIW+
         o+Du57Kv5kkGVVT6Rh0AC83oQlFQDIru8sfMupqYXT7eBPyBcmT4eQ7wqDXxeAY+Q1Lz
         eoJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955711; x=1798560511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
        b=LbNw0AZmg7tZqVnR4Z1kz4CGi0zyCjE1y1b2l1P9vCdD9hjaG7sGD76kLvJcd3FKQa
         yF4JtYQToP7lvQkY168iLowDFFb1Hd9qGjmGk9HxIQjHbDg9R7WIGEqW80GtwAEgLKIh
         hLpppUXsEvWq2/JjsUwL1W3Ca/Qid6ggSFJ7VpUMe4ivqaTxOSZZV4rq21LlcGxHx7kk
         9U3SZ0pUUw4h7rbJlajx2lDCieW2xtYU71cwIz0pRYQfQV30QjVL0gnBM7iQPWNA/dys
         C1XmGp8lDfX/aojM65vHpTxWKJk222dHhJhYV0gon/YdUhaziJ4Ea482MU3L43We4TrO
         CMtg==
X-Forwarded-Encrypted: i=1; AL+hErFzGp52y3RHuPbsk7nOgIJZq62vn3vJh5rADFr0onLSDYUy5E1N6wuw9mwOedFY/1p0fIgZfbNeZN8=@lists.linux.dev
X-Gm-Message-State: AB4q+uElW8YmsSu22/lm0G4jL2aI1xTjLTjEpH+7XU9HRBuxCznBiCGV
	EWuua1W7DJg5qhdr67iEJ3H51yJ/cA64XRW/tHnZRufBkZ7WYPNpnq5v
X-Gm-Gg: AZFdTZcpy+DbbvxvXzIYklA9uZeLS+M3ZQZLSwzl9wwpldFheKBfDeV0ojnvD0M2KCZ
	F17FYkJ2T+2QuPr+I8K+KrqHM5Ez+mNgoYxZ1dZXIVmNOJ+oTQaA/JF2VYTa+tK6u7mcUhHXP9g
	nvsHHgdzhuFsujyVhdT60VJD2f0vQjOZLKyJP8JTxbKznpT93LAnbXATKbm1Qp87kcBExw0bV26
	0dh0K888MKhpXK87zWIlykGoet/LLLU6+uU6cVnpUCwdhzB9uDiH+OtEhLUVsIl/6GbuFODGgmb
	dpfzHwLm/fgzPC0DYTqqtnoUNrAarGjeyhYaLuElZxy3JS4eMfG9F9ggt+EfgKfVEY/0D3kkq9Y
	zvx7SnbToZGaglNzbzqjyiE2be8hVDNexf+mWe2ef0TIFoDw/VYY9iM7T9dzsyArWnso2ZkGE8a
	8Ft55ERx3jwd5kMoD4/Vrg3vrv2hO/TWLzZQtQqZ8g6+YekXRlieXfGeDAClnh69oMsDUeVYref
	ddTD2VFf2PAS6ql66epWzZZn2T+3QuKHt86T8Z2rQWSfh4OosZk62LjpVpOLGtHxAHpQFEVAN5r
	2vxcERcJ0PQG4Z5c1WoYsFBlqZSt7UzejnR/01N5QT+nxlI5kuBPhyEXoKAlOLxu39cuhOy11Zz
	X
X-Received: by 2002:a05:6402:11ce:b0:6d3:e9b:f3a5 with SMTP id 4fb4d7f45d1cf-6d30e9bfc30mr1310632a12.39.1797955710831;
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 13/13] wifi: brcmfmac: pcie: add the BCM43684
Date: Tue, 22 Dec 2026 17:08:16 +0100
Message-ID: <20261222160816.946121-14-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

Everything the BCM43684 needs is in place now, so add it to the device
table. Both radios of the TP-Link Archer AX6000 v1 have this device id.
Broadcom's driver knows others that depend on the band, which I have not
seen.

The driver needs the firmware as brcmfmac43684-pcie.bin and the NVRAM file
of the board as brcmfmac43684-pcie.txt.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index cc4bde5236b5..40986c83764d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -71,6 +71,7 @@ BRCMF_FW_DEF(4365C, "brcmfmac4365c-pcie");
 BRCMF_FW_DEF(4366B, "brcmfmac4366b-pcie");
 BRCMF_FW_DEF(4366C, "brcmfmac4366c-pcie");
 BRCMF_FW_DEF(4371, "brcmfmac4371-pcie");
+BRCMF_FW_DEF(43684, "brcmfmac43684-pcie");
 BRCMF_FW_CLM_DEF(43752, "brcmfmac43752-pcie");
 BRCMF_FW_CLM_DEF(4377B3, "brcmfmac4377b3-pcie");
 BRCMF_FW_CLM_DEF(4378B1, "brcmfmac4378b1-pcie");
@@ -115,6 +116,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_43664_CHIP_ID, 0xFFFFFFF0, 4366C),
 	BRCMF_FW_ENTRY(BRCM_CC_43666_CHIP_ID, 0xFFFFFFF0, 4366C),
 	BRCMF_FW_ENTRY(BRCM_CC_4371_CHIP_ID, 0xFFFFFFFF, 4371),
+	BRCMF_FW_ENTRY(BRCM_CC_43684_CHIP_ID, 0xFFFFFFFF, 43684),
 	BRCMF_FW_ENTRY(BRCM_CC_43752_CHIP_ID, 0xFFFFFFFF, 43752),
 	BRCMF_FW_ENTRY(BRCM_CC_4377_CHIP_ID, 0xFFFFFFFF, 4377B3), /* revision ID 4 */
 	BRCMF_FW_ENTRY(BRCM_CC_4378_CHIP_ID, 0x0000000F, 4378B1), /* revision ID 3 */
@@ -3642,6 +3644,7 @@ static const struct pci_device_id brcmf_pcie_devid_table[] = {
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4366_2G_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4366_5G_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4371_DEVICE_ID, WCC),
+	BRCMF_PCIE_DEVICE(BRCM_PCIE_43684_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_43596_DEVICE_ID, CYW),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4377_DEVICE_ID, WCC_SEED),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4378_DEVICE_ID, WCC_SEED),
-- 
2.56.1

