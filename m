Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216300;
	b=l1umzkejq7RDOLB81SFEpdtFxIkizMUKv0tlCPV5lPRiDb7x6nOHLG0WQ0/MYuonMq1m
	 4lcE1ooziWOM84/RSKKtVuiFI/Nih9lvD737OOp5u7QNoVhYy1WZ5ZIReEyioL3EJAAZ6
	 wgKYNDQIEXjLjNGbuCjj/uWQucsdnYS3CSvPlSlob5hynQEelcxaewFxXBukAbFjanKlj
	 feY9L9jgSsa3BE3lHA6yQqdfUK4jtiLIh4M1NN/CViBoczs0CpXtJMQuH3GcbOwFIXvnv
	 764LfzSolU9ZQZvrlB48q4KIFelxsJT/7EFt8Uha28jbRS5A/2ASvjVl/wm1gFDHVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216300;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AD/36EEFSo7OuayJIehTu7WbP3+Ew0btxSt5rgePcUY=;
	b=KWG+vvlPTEWqEWDvVvAhesRy/JPs8S8N76DAZtNiKTga48OHvJst0hNF20+rxYMH/Z3Y
	 47DpLmpGP6iC/Jof5y5l/QRysV3SI0IGccalB4mfISAFPjIyKnh+gaWV+kg8b8JNyH/d9
	 ijf6hD+T43f66EROKDgnDS+V6aRMpybXDZwnHUh8IzmiRm0QHlk0T4+TEl+Me2Wg0IZ78
	 OyBb2XsYUi9bMdSyI4wjTeigx5KKCdmfArTXtqSNCqOgVJoSI1RKnelCvqXSaE/32ZT8a
	 0q9yM9GJgPvLOxOcyW2bUPHI2Edwp5MyQx0Br9V35+1L/CVb0ewAOlwfUpzVp8hgMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jeAOaQBa;
	arc=none smtp.remote-ip=95.215.58.4
Received: from out-4.mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE51606A31A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jeAOaQBa
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=DErnM78hVlAJEu4gMshqR3cGEPVAiUfONDMGvK1NBao=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216297; v=1; x=1798821097;
 b=jeAOaQBaIrF+Td3zVpwDUxQINbQXOplymeFQmYD7/SkrzrZMVKMd5awerNvuXLQsITNn7h4V
 XRbnO4MROUopY5L2jTd7LiaI7wC4PEMrfv6mOZeuaSzZnIjON5mkNjnwMluEcZ6Ooympzz4f3aC
 0ck5HZs+DLbjB51mXcQcedus=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 41a5f65fc0224418;
	Fri, 25 Dec 2026 16:31:37 +0000
X-Mizu-Trace-ID: 41a5f65fc0224418
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 04/15] wifi: brcmfmac: pcie: wait for the complete shared structure
Date: Fri, 25 Dec 2026 17:30:52 +0100
Message-ID: <20261225163108.685822-5-luka.gejak@linux.dev>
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

The BCM4390 firmware publishes the address of a shared structure twice.
The first structure appears after about 30 ms and has no ring info. The
complete one follows after about 900 ms at another address. The driver
takes the first one, and then uses its invalid ring info address to set
up the rings.

Read the address again until it belongs to a structure whose ring info
is completely in device memory, and fail if there is none before the
timeout.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 73 +++++++++++++++++--
 1 file changed, 68 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 918e32a79a32..e0a1adcf3649 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -121,6 +121,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 };
 
 #define BRCMF_PCIE_FW_UP_TIMEOUT		5000 /* msec */
+#define BRCMF_PCIE_FW_UP_POLL_MS		50 /* msec */
 
 #define BRCMF_PCIE_REG_MAP_SIZE			(32 * 1024)
 
@@ -2176,6 +2177,57 @@ static void brcmf_pcie_init_tcm_window(struct brcmf_pciedev_info *devinfo)
 		  ramend);
 }
 
+static bool brcmf_pcie_is_ram_range(struct brcmf_pciedev_info *devinfo,
+				    u32 addr, u32 len)
+{
+	u32 offset;
+
+	if (addr < devinfo->ci->rambase)
+		return false;
+
+	offset = addr - devinfo->ci->rambase;
+
+	return offset < devinfo->ci->ramsize &&
+	       len <= devinfo->ci->ramsize - offset;
+}
+
+/* Newer firmware publishes a structure without ring info first */
+static bool brcmf_pcie_shared_ready(struct brcmf_pciedev_info *devinfo,
+				    u32 sharedram_addr)
+{
+	u32 addr;
+	u32 flags;
+	u32 size;
+
+	if (!brcmf_pcie_is_ram_range(devinfo, sharedram_addr, sizeof(flags)))
+		return false;
+
+	flags = brcmf_pcie_read_tcm32(devinfo, sharedram_addr);
+	switch (flags & BRCMF_PCIE_SHARED_VERSION_MASK) {
+	case 5:
+		size = BRCMF_SHARED_RING_INFO_ADDR_OFFSET + sizeof(u32);
+		break;
+	case 6:
+	case 7:
+		size = BRCMF_SHARED_HOST_CAP2_OFFSET + sizeof(u32);
+		break;
+	case 8:
+	case 9:
+		size = BRCMF_SHARED_HOST_CAP3_OFFSET + sizeof(u32);
+		break;
+	default:
+		return false;
+	}
+	if (!brcmf_pcie_is_ram_range(devinfo, sharedram_addr, size))
+		return false;
+
+	addr = sharedram_addr + BRCMF_SHARED_RING_INFO_ADDR_OFFSET;
+	addr = brcmf_pcie_read_tcm32(devinfo, addr);
+
+	return brcmf_pcie_is_ram_range(devinfo, addr,
+				       sizeof(struct brcmf_pcie_dhi_ringinfo));
+}
+
 static int brcmf_pcie_download_fw_nvram(struct brcmf_pciedev_info *devinfo,
 					const struct firmware *fw,
 					const struct firmware *fwsig,
@@ -2251,9 +2303,15 @@ static int brcmf_pcie_download_fw_nvram(struct brcmf_pciedev_info *devinfo,
 
 	brcmf_dbg(PCIE, "Wait for FW init\n");
 	sharedram_addr = sharedram_addr_written;
-	loop_counter = BRCMF_PCIE_FW_UP_TIMEOUT / 50;
-	while ((sharedram_addr == sharedram_addr_written) && (loop_counter)) {
-		msleep(50);
+	/*
+	 * Re-read the address marker at ramsize - 4 on every iteration: the
+	 * firmware updates it when it publishes the shared structure.
+	 */
+	loop_counter = BRCMF_PCIE_FW_UP_TIMEOUT / BRCMF_PCIE_FW_UP_POLL_MS;
+	while (loop_counter &&
+	       (sharedram_addr == sharedram_addr_written ||
+		!brcmf_pcie_shared_ready(devinfo, sharedram_addr))) {
+		msleep(BRCMF_PCIE_FW_UP_POLL_MS);
 		sharedram_addr = brcmf_pcie_read_ram32(devinfo,
 						       devinfo->ci->ramsize -
 						       4);
@@ -2264,13 +2322,18 @@ static int brcmf_pcie_download_fw_nvram(struct brcmf_pciedev_info *devinfo,
 		err = -ENODEV;
 		goto fail;
 	}
-	if (sharedram_addr < devinfo->ci->rambase ||
-	    sharedram_addr >= devinfo->ci->rambase + devinfo->ci->ramsize) {
+	if (!brcmf_pcie_is_ram_range(devinfo, sharedram_addr, sizeof(u32))) {
 		brcmf_err(bus, "Invalid shared RAM address 0x%08x\n",
 			  sharedram_addr);
 		err = -ENODEV;
 		goto fail;
 	}
+	if (!brcmf_pcie_shared_ready(devinfo, sharedram_addr)) {
+		brcmf_err(bus, "Shared structure at 0x%08x has no ring info\n",
+			  sharedram_addr);
+		err = -ENODEV;
+		goto fail;
+	}
 	brcmf_dbg(PCIE, "Shared RAM addr: 0x%08x\n", sharedram_addr);
 
 	return (brcmf_pcie_init_share_ram_info(devinfo, sharedram_addr));
-- 
2.56.1

