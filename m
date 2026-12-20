Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787404;
	b=qPaGYFYaGYWaj7kMv6zP6gocaJRqYujmfLPzINBpq3Ri9RDn0h/GHNcIRy4ryohKtLaW
	 qXglJD1LLCQYGGqeL4mTJEVfKRdVDZdohewQYtVNzWqIJLcX+lJxEeGo7ZjPDrooyUlP3
	 HaY83dKbd+7ibIyUj+1rCd6RiMJG+mRboFQ8XPcs59Fdri3yiVMm6uuPgCikqzYuQR9+k
	 96yBHcZ6qOiX4NqiiHzo222hUMw9Y4xp3i4AAzx0/5uRlOIifepYalS/t/GjWqP9peX1T
	 mIjQ3w1jkeKccZflHGHaoFa0hUPLsiNR9c2JpZuaaf8aUhi+zIW8IVctn3Ex72tuBGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+upy54kHHYbeCTw6A6O5TIv6jEloCghsDr0TGiGa+0U=;
	b=cYyASIWQPeYTNNazwWB9Qaj1FvhKmA2yLx3bVZb6BekKPp0sDNjrZSezmZCmy0SLm5xo
	 Y+UytBAg5OImiAXeavVO6LZgwBLGLTOXZcUDB8wn7NN2y3kM3ycOe/pT7pXSMlX7s9cD4
	 /e4IQVPeVkm4z+vouZa1AmimXai6xhuYm8e9qnhvRz5wdrEC5n+ArJFcGK30TK7AFRtAy
	 S59T4UCXf50ElMIktvX8wPEfBWV+Y/FmxeibVCk1W5d1wrAKy/3zp4GoNsUtepFdLZqaz
	 3dSSFNKYON0IFl9KRGOcMeVtLi86uqKsR+ThhyJzOgsXlMg+z9s4lBVZN//eWkmzHuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKxGHwwx;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6512D606A31A
	for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 17:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6512D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKxGHwwx
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so11009629eec.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 09:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787403; x=1798392203; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+upy54kHHYbeCTw6A6O5TIv6jEloCghsDr0TGiGa+0U=;
        b=SKxGHwwxx+Sr6X5+nrTPzSsgkoEbz3oeT55Twk8S+wbAW4iknIe56z4VfdKzy8VHZZ
         XOs7Vjhp0g9oaSZbu52ScEIcu2a2H0F+eRoBXxRhhigmzfLX7mdzuWOBCE4qp5PqHkpZ
         39FJP8hlPnkChU9YFBFyHIoUQfYVTLHJBqMJP1xCJjNNPZLmOweq0rrAGVB6kxftH7ZU
         YLe8PpEaFsYvTElqC7A/MUCDBePAs/TkRD7oHUXEXkKSiSkTdMWblyeZAC/zCRuIScXD
         rXUPaCKccCjekhaGvbrCD8UHuPcqyo+yNUd1+EKjSrBF0aWiMcsSxYE4jQWXSTMZHfcK
         EI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787403; x=1798392203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+upy54kHHYbeCTw6A6O5TIv6jEloCghsDr0TGiGa+0U=;
        b=MwfHgjMqQO8qYuBGc+4LV5oNe09xk96cgUFnL8wLVYd+gtxqxLJwFRgwDyM2kdZxOH
         VE+OaF4VgPoPzzXqLG7TUA9V0134M6nstUbNqMKVnVq+KcPyXPlHOSTBKPlDMysdnYWu
         8mKUJM52TjdSZ/bqBialc2T9GSoiLQ0qWfHdrxVXefF3D3HT1CdmmoTmxELbTfXf1YIw
         cJ3MbaxkymBFkUyBL/9Zv4vusMbFZToPVftAqk8xd65e8UYiq7pTMRA543+wxiEq8y5V
         yiYwP5R1tL4zMnR78zC2CQoiri4R/zYk5UrSu/8aLB9j8kgHueXELFzmdD7NrmKkDTx8
         iajA==
X-Forwarded-Encrypted: i=1; AL+hErF6izPDCFPlFFeStqn874RDMXeFjfx6coDXiRqVFRC6DVmAIc5QY9Nsgi3uPpq2zLS2TUdjrHNvlWo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFSTcARMT+gQMvNMAH3F8TcP0KNmAiFM7LBqXzQ58Tql4RK++VW
	ZHcazpFyiSDHf7haz8TNWFFt0mX/Iu0iITDBpJasJew+zPtLEIpqAqui
X-Gm-Gg: AZFdTZfe0S32Eh7T/QTUy3BV0VKdAjAKR2kx8giY5+BVzMlH00MPnBa0wI0QnV9yrnb
	h1Zey4RuO467NsFrxO5UjOrALNdt83ZAF43AJjdHxuFOf8YHc8lWmeKSqXvrjmx0zL/Z9HhBXY5
	LlengCrKGbqaSHcJSrWE3CtZLZ8vIIapfVexcDthfE1xY77zl94fO1xeXCezFHoXhpBnS5D+jxB
	DhT1EaQC7PpFYY80xAJpH67twc6WKEKnnFbPs8PQthN41FYKba42UaRomoAwyv/pyE16121kjj1
	ezVJau5oRNdh+DxNxgxRoPlVHPo0Nv8XZlxDXBBm9S584hzI10Ev3DmkgxbPiSiXTXudWKc7PrE
	UHaIDCd/APaL+wcz5qrAirG5UADWqlVbUbUazljVFDkQga3Tesx29hUpujHm5okSdJJJFMIdkaE
	jGTZooXhsZX9JNMGuhJ+y99n1ali15wDYwuNwCmv/JIIqUtdK0JtqL6N9inPMly7HTKd/5UzX7y
	w+tvVQUUl3U2evvzqdOECCjoW9rJOnRTFKjLe6U9A0TLez6zjivbQoOoGDQBbu6f97abnnldr6v
	S1UdQimcCYMnKFjf/rKcx8sLcSxKh9ux+FaNy+XZjzQLRL9h8uCk92kdTzHmpzW3JZV7RiunpeP
	s0+nsqkCCWabNlOm/G77rfBa8FCKmt2pzWDYCO3s8YsQelKYxQbBeKOL+PaDAfb1UytUqL6TX88
	BuVgbHj2kNqNWVSr2r+Rj6mHiZj/+6hlXaFlRyXubvfsrPZSk=
X-Received: by 2002:a05:693c:a797:20b0:38a:b324:3aac with SMTP id 5a478bee46e88-38ab3243d9fmr1784417eec.20.1797787403407;
        Sun, 20 Dec 2026 09:23:23 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:3509:b232:720c:7b04:9d59])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm7540243eec.4.2026.12.20.09.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:23:22 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Ulf Hansson <ulfh@kernel.org>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-mmc@vger.kernel.org,
	Suraj Sonawane <surajsonawane0215@gmail.com>
Subject: [PATCH wireless-next] wifi: brcmfmac: add BCM43756 SDIO support
Date: Sun, 20 Dec 2026 22:45:39 +0530
Message-Id: <20261220171539.53547-1-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The Ampak AP6276S Wi-Fi/BT module is based on the Broadcom BCM43756
(SDIO device ID 0x02d0:0xaaec). brcmfmac does not know this device ID,
so the SDIO card enumerates but no driver binds and no wlan interface
is created.

Add support for it on SDIO. The chip is handled like the
BCM43751/BCM43752 family:

- add the BRCM_CC_43756_CHIP_ID chip ID and the SDIO device ID 0xaaec
  (WCC firmware vendor)
- use RAM base 0x170000, as for the 43751/43752
- treat it as save/restore capable and set the F2 watermark as for
  the 43751/43752
- apply the AOS no-decode workaround used by the 43751/43752
- load brcm/brcmfmac43756-sdio firmware and the matching CLM blob

Tested on a Vicharak Axon Mini (QCS6490) with an AP6276S module
(BCM43756 rev 4), using firmware version 18.36.89 (g82208936),
FWID 01-f6b86f6c.

Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c     | 1 +
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c       | 2 ++
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c       | 4 ++++
 drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h | 1 +
 include/linux/mmc/sdio_ids.h                                  | 1 +
 5 files changed, 9 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
index c6dd4148a..b87deb2c0 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
@@ -1001,6 +1001,7 @@ static const struct sdio_device_id brcmf_sdmmc_ids[] = {
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_4359, WCC),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_43751, WCC),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_43752, WCC),
+	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_43756, WCC),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373, CYW),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_43012, CYW),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_89359, CYW),
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
index 411188010..01585acbf 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
@@ -761,6 +761,7 @@ static u32 brcmf_chip_tcm_rambase(struct brcmf_chip_priv *ci)
 		return 0x160000;
 	case BRCM_CC_43751_CHIP_ID:
 	case BRCM_CC_43752_CHIP_ID:
+	case BRCM_CC_43756_CHIP_ID:
 	case BRCM_CC_4377_CHIP_ID:
 		return 0x170000;
 	case BRCM_CC_4378_CHIP_ID:
@@ -1490,6 +1491,7 @@ bool brcmf_chip_sr_capable(struct brcmf_chip *pub)
 	case BRCM_CC_4359_CHIP_ID:
 	case BRCM_CC_43751_CHIP_ID:
 	case BRCM_CC_43752_CHIP_ID:
+	case BRCM_CC_43756_CHIP_ID:
 	case CY_CC_43012_CHIP_ID:
 		addr = CORE_CC_REG(pmu->base, retention_ctl);
 		reg = chip->ops->read32(chip->ctx, addr);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index 72dd43b6f..fdbdcbc83 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -625,6 +625,7 @@ BRCMF_FW_DEF(4359, "brcmfmac4359-sdio");
 BRCMF_FW_CLM_DEF(4373, "brcmfmac4373-sdio");
 BRCMF_FW_CLM_DEF(43012, "brcmfmac43012-sdio");
 BRCMF_FW_CLM_DEF(43752, "brcmfmac43752-sdio");
+BRCMF_FW_CLM_DEF(43756, "brcmfmac43756-sdio");
 
 /* firmware config files */
 MODULE_FIRMWARE(BRCMF_FW_DEFAULT_PATH "brcmfmac*-sdio.*.txt");
@@ -657,6 +658,7 @@ static const struct brcmf_firmware_mapping brcmf_sdio_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_4359_CHIP_ID, 0xFFFFFFFF, 4359),
 	BRCMF_FW_ENTRY(BRCM_CC_43751_CHIP_ID, 0xFFFFFFFF, 43752),
 	BRCMF_FW_ENTRY(BRCM_CC_43752_CHIP_ID, 0xFFFFFFFF, 43752),
+	BRCMF_FW_ENTRY(BRCM_CC_43756_CHIP_ID, 0xFFFFFFFF, 43756),
 	BRCMF_FW_ENTRY(CY_CC_4373_CHIP_ID, 0xFFFFFFFF, 4373),
 	BRCMF_FW_ENTRY(CY_CC_43012_CHIP_ID, 0xFFFFFFFF, 43012),
 	BRCMF_FW_ENTRY(CY_CC_43439_CHIP_ID, 0xFFFFFFFF, 43439),
@@ -3440,6 +3442,7 @@ static bool brcmf_sdio_aos_no_decode(struct brcmf_sdio *bus)
 {
 	if (bus->ci->chip == BRCM_CC_43751_CHIP_ID ||
 	    bus->ci->chip == BRCM_CC_43752_CHIP_ID ||
+	    bus->ci->chip == BRCM_CC_43756_CHIP_ID ||
 	    bus->ci->chip == CY_CC_43012_CHIP_ID)
 		return true;
 	else
@@ -4292,6 +4295,7 @@ static void brcmf_sdio_firmware_callback(struct device *dev, int err,
 		switch (sdiod->func1->device) {
 		case SDIO_DEVICE_ID_BROADCOM_43751:
 		case SDIO_DEVICE_ID_BROADCOM_43752:
+		case SDIO_DEVICE_ID_BROADCOM_43756:
 		case SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373:
 			brcmf_dbg(INFO, "set F2 watermark to 0x%x*4 bytes\n",
 				  CY_4373_F2_WATERMARK);
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index f749337a0..14d826ffb 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -54,6 +54,7 @@
 #define BRCM_CC_4371_CHIP_ID		0x4371
 #define BRCM_CC_43751_CHIP_ID		43751
 #define BRCM_CC_43752_CHIP_ID		43752
+#define BRCM_CC_43756_CHIP_ID		43756
 #define BRCM_CC_4377_CHIP_ID		0x4377
 #define BRCM_CC_4378_CHIP_ID		0x4378
 #define BRCM_CC_4387_CHIP_ID		0x4387
diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d8..b9f3f2a7c 100644
--- a/include/linux/mmc/sdio_ids.h
+++ b/include/linux/mmc/sdio_ids.h
@@ -78,6 +78,7 @@
 #define SDIO_DEVICE_ID_BROADCOM_43455		0xa9bf
 #define SDIO_DEVICE_ID_BROADCOM_43751		0xaae7
 #define SDIO_DEVICE_ID_BROADCOM_43752		0xaae8
+#define SDIO_DEVICE_ID_BROADCOM_43756		0xaaec
 
 #define SDIO_VENDOR_ID_CYPRESS			0x04b4
 #define SDIO_DEVICE_ID_BROADCOM_CYPRESS_43439	0xbd3d
-- 
2.43.0

