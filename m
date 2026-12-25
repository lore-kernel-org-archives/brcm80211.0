Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216322;
	b=dAXcbX1syp6/Vj/gK5D2LUYPGoBF8Zz1FnPjer4S8aqbkQhT43jYcQlgssJhAMPugGC5
	 qfNvTsXnjiaU120AJFVaAaGSi0G6+bq07uvz0yK4puLU8WCuj1F7mBEBCCpL0OkTWeyyN
	 sOeb0qAspH3ZBgO0ghqlS3DnJrLz2PNY1x9WZyd+u94QjlURsmy8smNFMhPMIRDbdQqUU
	 gtRbYYshasgruxtAs1wrv0y3spOl7hVEjo/mUewgjg/U0lIG2lu6ErB0VUqfVbPt4vn8t
	 uliwSKQgPaC63lST4cDYTMAEACkckbe0+NC+Ob4FU0Js9zKDqMSfC/WpoXxRy86Jlmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216322;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f78MUc1yLdCWJ74U0yrETXdqk3HDSKurtKlF6jeHdmc=;
	b=ONGCLi7O6HnIQ01uO7w/40JCEsW2GaEh9BSO8SJY4fNVumfzOGkTWFa8yY5kcsR+3Jm6
	 TT8a9NIIoUrQdmcp8DcnnO3KY/tR+j82/COyGILQ519nTRvIE5GV97+QlSLaA/B8hNGvp
	 9XrEm8PYbMREgsjgXYz9LwpMtmSewmBSov1S0AVty5K8q/seiEJhowW6yYGeV1WeJrvAM
	 i1Bts8qRBt2jxvnZZj6IsoO7xqf8gr3TPKdDVdRcpMN9qMwiUEsjvs4TSzP/Ttnt0AjRB
	 KGnuETXYa9UttWtiQVnf57xlymwbTh2H5N2BoobyrOYlz2cvtsGobtxY3pPugOMEN2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=alL2kGob;
	arc=none smtp.remote-ip=95.215.58.18
Received: from out-18.mta1.migadu.com (out-18.mta1.migadu.com [95.215.58.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D764606A324
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D764606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=alL2kGob
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=90lk+wrCqmtGglQbRio9oP4Z1cLrmNaVuQkHwkr9I+k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216320; v=1; x=1798821120;
 b=alL2kGobQJFtDGyE81HjFIL/3bzH6SmIm0DQKKM50k43EotFT8zJgAONll8g1RamaRs8PhJk
 lHDAF4S+DgbSRM2xAnd2BjVQ27bUSBHZD9CB7knoq+cvVLFlJD1i8I2BX7dfC7nQBP8UExHO1Yg
 7gGpgaqMlJwOt40hx3nPuXXc=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 04cf5628287fab82;
	Fri, 25 Dec 2026 16:32:00 +0000
X-Mizu-Trace-ID: 04cf5628287fab82
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 14/15] wifi: brcmfmac: add support for the BCM4390
Date: Fri, 25 Dec 2026 17:31:02 +0100
Message-ID: <20261225163108.685822-15-luka.gejak@linux.dev>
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

The BCM4390 is an 802.11be chip with PCIe, which is used in the Pixel 9
phones. Add its device id, its firmware and the RAM base of 0x2a0000.
The RAM bank descriptors do not cover all of the RAM, so set the size of
0x320000 bytes as well. Also request a signature file, which stays
optional because the firmware of these phones runs without one.

The firmware starts with the worldwide country code, which has no
channels in the 6 GHz band, so also add the chip to those that take ISO
3166 country codes.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 1 +
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c     | 5 +++++
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c     | 6 +++++-
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 94b1cb16109e..6205ef469599 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -8241,6 +8241,7 @@ static bool brmcf_use_iso3166_ccode_fallback(struct brcmf_pub *drvr)
 	case BRCM_CC_4350_CHIP_ID:
 	case BRCM_CC_4356_CHIP_ID:
 	case BRCM_CC_43602_CHIP_ID:
+	case BRCM_CC_4390_CHIP_ID:
 		return true;
 	default:
 		return false;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
index 730848cf4aa8..14088863be55 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
@@ -809,6 +809,8 @@ static u32 brcmf_chip_tcm_rambase(struct brcmf_chip_priv *ci)
 		return 0x352000;
 	case BRCM_CC_4387_CHIP_ID:
 		return 0x740000;
+	case BRCM_CC_4390_CHIP_ID:
+		return 0x2a0000;
 	default:
 		brcmf_err("unknown chip: %s\n", ci->pub.name);
 		break;
@@ -843,6 +845,9 @@ int brcmf_chip_get_raminfo(struct brcmf_chip *pub)
 				brcmf_err("RAM base not provided with ARM CA7 core\n");
 				return -EINVAL;
 			}
+			/* RAM bank descriptors do not cover all RAM */
+			if (ci->pub.chip == BRCM_CC_4390_CHIP_ID)
+				ci->pub.ramsize = 0x320000;
 		} else {
 			mem = brcmf_chip_get_core(&ci->pub,
 						  BCMA_CORE_INTERNAL_MEM);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index af2fed129888..3d985cee19da 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -74,6 +74,7 @@ BRCMF_FW_CLM_DEF(4378B3, "brcmfmac4378b3-pcie");
 BRCMF_FW_CLM_DEF(4387C2, "brcmfmac4387c2-pcie");
 BRCMF_FW_CLM_DEF(4388B0, "brcmfmac4388b0-pcie");
 BRCMF_FW_CLM_DEF(4388C0, "brcmfmac4388c0-pcie");
+BRCMF_FW_CLM_DEF(4390B1, "brcmfmac4390b1-pcie");
 BRCMF_FW_CLM_DEF(54591, "brcmfmac54591-pcie");
 
 /* firmware config files */
@@ -118,6 +119,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_4387_CHIP_ID, 0xFFFFFFFF, 4387C2), /* revision ID 7 */
 	BRCMF_FW_ENTRY(BRCM_CC_4388_CHIP_ID, 0x0000000F, 4388B0),
 	BRCMF_FW_ENTRY(BRCM_CC_4388_CHIP_ID, 0xFFFFFFF0, 4388C0), /* revision ID 4 */
+	BRCMF_FW_ENTRY(BRCM_CC_4390_CHIP_ID, 0xFFFFFFE0, 4390B1), /* revision ID 5 */
 };
 
 #define BRCMF_PCIE_FW_UP_TIMEOUT		5000 /* msec */
@@ -2800,7 +2802,8 @@ static int brcmf_pcie_read_otp(struct brcmf_pciedev_info *devinfo)
 
 static bool brcmf_pcie_request_fw_signature(struct brcmf_pciedev_info *devinfo)
 {
-	return devinfo->ci->chip == BRCM_CC_4388_CHIP_ID;
+	return devinfo->ci->chip == BRCM_CC_4388_CHIP_ID ||
+	       brcmf_pcie_is_4390(devinfo->pdev);
 }
 
 static void brcmf_pcie_setup(struct device *dev, int ret,
@@ -3512,6 +3515,7 @@ static const struct pci_device_id brcmf_pcie_devid_table[] = {
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4378_DEVICE_ID, WCC_SEED),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4387_DEVICE_ID, WCC_SEED),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4388_DEVICE_ID, WCC_SEED),
+	BRCMF_PCIE_DEVICE(BRCM_PCIE_4390_DEVICE_ID, WCC_SEED),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_43752_DEVICE_ID, WCC_SEED),
 	BRCMF_PCIE_DEVICE(CY_PCIE_54591_DEVICE_ID, CYW),
 	{ /* end: all zeroes */ }
-- 
2.56.1

