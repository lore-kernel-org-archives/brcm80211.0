Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.52.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934140;
	b=uI2a5WTdlKORS9eQJLOO6B1FO73WKgNXdXuQAWJAKWOgqpYLgX5YqcPtm4Q7k5N4SElQ
	 MjzX7JBHvnxWemYzhuhPKq2m8woGaC4nuT7Kev6VIba5QjPnv949tzg/dbaE9gPoc53RY
	 zNlSgehOFrgUlLaDghgOvHT3D4yYR7Ci1pps99Vd/UD5jSFq0lRxflTZx2WoGe17Grp5+
	 +hOlGGf2VJ5pY+cysIY+eJIjrXL5ztw7Sv2RWPTDUN/1wfmLMpCGiSUYwEcPJA94knERL
	 ntV5zrXZRx9FiQsKDdPgoNLYdmGE327OeAleh4I8avCXGbrQsO/6l3YvDMUrNjWTJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=dn50GCqVvZfVGnmflOF4NvnwCnCAtuXpa90CgGTrlI4=;
	b=axB9ELFVWb4jehd5zt0U9klLPn0ntoCq3OsKYvQYGEPdo8IoMfenVNkpOegUtHlUCWN+
	 hHlV5g3ezbjFTxQbDWzcGPacD3YK/HlaAI9N8vpN81eoU1+hZ+fEHlM7RGui9i7eDS+Kx
	 KKkkDMgnmBLIZnu6PjUpR3ywg6asiUTUhJIEu0wtb00gGWNB1XWyT+OxyEawXPGrjCv7E
	 X73wvvrEftjPQet+zF0zEezYqMASaumYU+QOJuPGq3QxAPlWel41utHqqwl+9i58mcvlQ
	 AzS6Iwwbtrtv08B3Cw53gqXYcd8CjQKMCOhqRMPCSRxDQqC1hxADClnvdtUvUPhSlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=h571GfDD;
	arc=none smtp.remote-ip=217.10.52.18
Received: from smtp2.infineon.com (smtp2.infineon.com [217.10.52.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDA3606A333
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 10:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDA3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=h571GfDD
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797934139; x=1829470139;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=BLDo7U8H3IBUrVCjSESG1hP1jL2sIkwctPIexd+kiNc=;
  b=h571GfDDuMOxOG6iA9k0sZt0eSD/RLkCw9OQSRY1KYdL0pYpzR9sLN27
   2ZTj350IobjCO3pO47qBwXGlJefF4jEG5y7UUEMxzBsg2GAFNC4k6YFv6
   gc9G/N+RSjQP0Zqx8/wI/6OpBXJZxE2LDLYEXokf1QBmhZM4XSIiuWI5I
   g=;
X-CSE-ConnectionGUID: KCUk/GoOR4K9J7MmXsdb7Q==
X-CSE-MsgGUID: rU5PXY43TkK6hHsLsewmkg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="197055112"
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="197055112"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE814.infineon.com) ([172.23.29.40])
  by smtp2.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:08:52 +0100
Received: from MUCSE809.infineon.com (172.23.29.35) by MUCSE814.infineon.com
 (172.23.29.40) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 11:08:51 +0100
Received: from ISCN5CG5251XQT.infineon.com (10.161.6.196) by
 MUCSE809.infineon.com (172.23.29.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:08:49 +0100
From: Jason Huang <Jason.Huang2@infineon.com>
To: <linux-wireless@vger.kernel.org>
CC: Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel
	<arend.vanspriel@broadcom.com>, <brcm80211@lists.linux.dev>,
	<brcm80211-dev-list.pdl@broadcom.com>, <wlan-kernel-dev-list@infineon.com>
Subject: [PATCH wireless-next v2] wifi: brcmfmac: add CYW54591 SDIO support
Date: Tue, 22 Dec 2026 18:08:38 +0800
Message-ID: <20261222100838.1510137-1-Jason.Huang2@infineon.com>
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
X-ClientProxiedBy: MUCSE803.infineon.com (172.23.29.29) To
 MUCSE809.infineon.com (172.23.29.35)

From: Ting-Ying Li <tingying.li@infineon.com>

The SDIO device table does not match the Cypress vendor IDs for
CYW54590, CYW54591 and CYW54594, and the firmware table has no mapping
for their 0x4355 chip ID.

Add the device IDs and bind them to the CYW firmware interface. Map
chip ID 0x4355 to the brcmfmac54591-sdio firmware basename using the
existing BRCM_CC_4355_CHIP_ID definition.

Configure CYW54590, CYW54591 and CYW54594 with a 256-byte F2 block size,
an F2 watermark of 0x40 and MESBUSYCTRL set to 0x40 with its enable bit.
Keep these settings separate from 435X so that each family's parameters
can be maintained independently.

Signed-off-by: Ting-Ying Li <tingying.li@infineon.com>
Signed-off-by: Jason Huang <jason.huang2@infineon.com>
---
Changes in v2:
- Drop the 89359-to-89459 identifier rename. Leave the existing
  SDIO_DEVICE_ID_BROADCOM_CYPRESS_89359 definition, device-table entry
  and transfer settings unchanged.
- Use 54591 for the new firmware token and CYW5459x-specific settings.
- Keep CYW54590/CYW54591/CYW54594 in a separate settings branch.
- Describe the CYW5459x F2 and MES configuration in the commit message.
- Use Ting-Ying Li's infineon.com address consistently in From and
  Signed-off-by.

Tool assistance and validation:
GitHub Copilot CLI (GPT-6.1 Sol) assisted with patch preparation and
review fixes. Source comparison verified that the existing SDIO ID
definitions and device-table entries are preserved and that the legacy
89359 device retains its original default transfer handling.
Strict checkpatch with an 80-column limit passed.
No compilation or hardware testing was performed in this revision.

v1:
https://lore.kernel.org/linux-wireless/20261209071033.3750004-1-Jason.Huang2@infineon.com/

Thanks to Arend for the review.

 .../broadcom/brcm80211/brcmfmac/bcmsdh.c      |  9 ++++++++
 .../broadcom/brcm80211/brcmfmac/sdio.c        | 21 +++++++++++++++++++
 include/linux/mmc/sdio_ids.h                  |  3 +++
 3 files changed, 33 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
index 71c2f99cdb71..641842c0de73 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
@@ -46,6 +46,7 @@
 #define SDIO_4373_FUNC2_BLOCKSIZE	256
 #define SDIO_435X_FUNC2_BLOCKSIZE	256
 #define SDIO_4329_FUNC2_BLOCKSIZE	128
+#define SDIO_54591_FUNC2_BLOCKSIZE	256
 /* Maximum milliseconds to wait for F2 to come up */
 #define SDIO_WAIT_F2RDY	3000
 
@@ -923,6 +924,11 @@ int brcmf_sdiod_probe(struct brcmf_sdio_dev *sdiodev)
 	case SDIO_DEVICE_ID_BROADCOM_4329:
 		f2_blksz = SDIO_4329_FUNC2_BLOCKSIZE;
 		break;
+	case SDIO_DEVICE_ID_CYPRESS_54590:
+	case SDIO_DEVICE_ID_CYPRESS_54591:
+	case SDIO_DEVICE_ID_CYPRESS_54594:
+		f2_blksz = SDIO_54591_FUNC2_BLOCKSIZE;
+		break;
 	default:
 		break;
 	}
@@ -1002,6 +1008,9 @@ static const struct sdio_device_id brcmf_sdmmc_ids[] = {
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_43012, CYW),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_89359, CYW),
 	CYW_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_43439, CYW),
+	CYW_SDIO_DEVICE(SDIO_DEVICE_ID_CYPRESS_54590, CYW),
+	CYW_SDIO_DEVICE(SDIO_DEVICE_ID_CYPRESS_54591, CYW),
+	CYW_SDIO_DEVICE(SDIO_DEVICE_ID_CYPRESS_54594, CYW),
 	{ /* end: all zeroes */ }
 };
 MODULE_DEVICE_TABLE(sdio, brcmf_sdmmc_ids);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index cea52d408817..0beac8f921a0 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -58,6 +58,10 @@
 #define CY_435X_F2_WATERMARK	0x40
 #define CY_435X_F1_MESBUSYCTRL	(CY_435X_F2_WATERMARK | \
 				 SBSDIO_MESBUSYCTRL_ENAB)
+#define CY_54591_F2_WATERMARK	0x40
+#define CY_54591_MES_WATERMARK	0x40
+#define CY_54591_MESBUSYCTRL	(CY_54591_MES_WATERMARK | \
+				 SBSDIO_MESBUSYCTRL_ENAB)
 
 #ifdef DEBUG
 
@@ -625,6 +629,7 @@ BRCMF_FW_DEF(4359, "brcmfmac4359-sdio");
 BRCMF_FW_CLM_DEF(4373, "brcmfmac4373-sdio");
 BRCMF_FW_CLM_DEF(43012, "brcmfmac43012-sdio");
 BRCMF_FW_CLM_DEF(43752, "brcmfmac43752-sdio");
+BRCMF_FW_CLM_DEF(54591, "brcmfmac54591-sdio");
 
 /* firmware config files */
 MODULE_FIRMWARE(BRCMF_FW_DEFAULT_PATH "brcmfmac*-sdio.*.txt");
@@ -653,6 +658,7 @@ static const struct brcmf_firmware_mapping brcmf_sdio_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_4345_CHIP_ID, 0xFFFFFDC0, 43455),
 	BRCMF_FW_ENTRY(BRCM_CC_43454_CHIP_ID, 0x00000040, 43455),
 	BRCMF_FW_ENTRY(BRCM_CC_4354_CHIP_ID, 0xFFFFFFFF, 4354),
+	BRCMF_FW_ENTRY(BRCM_CC_4355_CHIP_ID, 0xFFFFFFFF, 54591),
 	BRCMF_FW_ENTRY(BRCM_CC_4356_CHIP_ID, 0xFFFFFFFF, 4356),
 	BRCMF_FW_ENTRY(BRCM_CC_4359_CHIP_ID, 0xFFFFFFFF, 4359),
 	BRCMF_FW_ENTRY(BRCM_CC_43751_CHIP_ID, 0xFFFFFFFF, 43752),
@@ -4350,6 +4356,21 @@ static void brcmf_sdio_firmware_callback(struct device *dev, int err,
 			brcmf_sdiod_writeb(sdiod, SBSDIO_FUNC1_MESBUSYCTRL,
 					   CY_435X_F1_MESBUSYCTRL, &err);
 			break;
+		case SDIO_DEVICE_ID_CYPRESS_54590:
+		case SDIO_DEVICE_ID_CYPRESS_54591:
+		case SDIO_DEVICE_ID_CYPRESS_54594:
+			brcmf_dbg(INFO, "set F2 watermark to 0x%x*4 bytes\n",
+				  CY_54591_F2_WATERMARK);
+			brcmf_sdiod_writeb(sdiod, SBSDIO_WATERMARK,
+					   CY_54591_F2_WATERMARK, &err);
+			devctl = brcmf_sdiod_readb(sdiod, SBSDIO_DEVICE_CTL,
+						   &err);
+			devctl |= SBSDIO_DEVCTL_F2WM_ENAB;
+			brcmf_sdiod_writeb(sdiod, SBSDIO_DEVICE_CTL, devctl,
+					   &err);
+			brcmf_sdiod_writeb(sdiod, SBSDIO_FUNC1_MESBUSYCTRL,
+					   CY_54591_MESBUSYCTRL, &err);
+			break;
 		default:
 			brcmf_sdiod_writeb(sdiod, SBSDIO_WATERMARK,
 					   DEFAULT_F2_WATERMARK, &err);
diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d8002..da739199455d 100644
--- a/include/linux/mmc/sdio_ids.h
+++ b/include/linux/mmc/sdio_ids.h
@@ -80,6 +80,9 @@
 #define SDIO_DEVICE_ID_BROADCOM_43752		0xaae8
 
 #define SDIO_VENDOR_ID_CYPRESS			0x04b4
+#define SDIO_DEVICE_ID_CYPRESS_54590		0xbd3a
+#define SDIO_DEVICE_ID_CYPRESS_54591		0xbd3b
+#define SDIO_DEVICE_ID_CYPRESS_54594		0xbd3c
 #define SDIO_DEVICE_ID_BROADCOM_CYPRESS_43439	0xbd3d
 
 #define SDIO_VENDOR_ID_MARVELL			0x02df

base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
-- 
2.25.1

