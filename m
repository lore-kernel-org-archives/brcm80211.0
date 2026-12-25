Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216296;
	b=ZALhnAxJUE43iAE3jI5zz2x/Oma8+UHmlM0WwwQ6heWEI/Dq48zNADyAgcvoDb4hdZ3P
	 cAdCA/SUgwdySYZUiVpAR1TWN2Ai/KmWs3J5ztpmRpmtpx/flGruf8Qi6TCF+P5ueNsOd
	 dqfoohm+av2M4GrWZsJoAM/4Pi9Da+dnF7PHK5bX+dhMCEXkrnq04VlDwSf68f8wwf4gw
	 1SzD6W4B4WSwwB8stakSbrgKVDkJvX8q9/M+HeOhQ+pCfUqoYgbgOmnEKnecq6EkQ3YgT
	 SyS1BI9qW1swi4kJpa9AaR2rHml5fc10WmXslUm9TfJ+C5Rj70hTSTqaFVHTkM84YeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216296;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ECIEeXw5lZ8BFOzNI8usJ1xTGCtylqDT+FvDGR4RRo8=;
	b=IDgSAGxaVnLRWyUUg/94jbpYJueQBdTpWRV3o26zCs6q0CgqssA2Z+eI3BupwCO+ZF4C
	 Dw9XDvLmOfY/mbCE15vgI6aGY4Eunvp7gaJTVotifJoYKHbgWBgRoSHCHd9VWDVvtXA1k
	 ug+bvoImCXecQNkDaZPWwb9IsLCkhzB845/z/2Yt7Wzsv++4oVxlBPsfe5JGTH+fNETUJ
	 UaG+N/ik6Aqzl4yot62oMMAdOT7j2eDWWMFITFME2ZY0N+MTT+HldgO0C1rx+0paMmltP
	 RuoOKscKCnY11pxueyCKOvtG5o/bxYmjZ+UqKbomegNMAaYxHnz2uZj9+rijc6yxbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oHWU5arH;
	arc=none smtp.remote-ip=95.215.58.1
Received: from out-1.mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C998E606A320
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C998E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oHWU5arH
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=wvDx6N44BXIcU/WFFbOtyLoTtSi1Erhflgno3hAbP0Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216292; v=1; x=1798821092;
 b=oHWU5arHWHufIScfJKwpcRdEzLuXWygs1L0nufXowM2tSA89MZT4Kem1EUSPWt84gnGD9jOx
 ilEp15plUx+7MLskjKZ3tlpbA+4dhl41npQSonu12Mq/ioH0GMmm/BTBv00//34xasn8z7xCrly
 cTf1zJtkhva55YZ1P4G2Ulmc=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e51c3612960d1149;
	Fri, 25 Dec 2026 16:31:32 +0000
X-Mizu-Trace-ID: e51c3612960d1149
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 03/15] wifi: brcmfmac: pcie: support version 9 of the shared structure
Date: Fri, 25 Dec 2026 17:30:51 +0100
Message-ID: <20261225163108.685822-4-luka.gejak@linux.dev>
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

The firmware of the BCM4390 uses version 9 of the shared structure, but
the driver only accepts versions 5 to 7. The fields that the driver uses
are the same, so accept versions 5 to 9. Version 8 adds a third host
capability word, all optional, so set it to 0.

With ring indices in host memory, this firmware can act on a doorbell
before the new index has arrived by DMA, and then misses messages. Use
these doorbells for the read index of the completion rings too. They
number the flow rings after all common rings, so change the ids of the
flow rings, and refuse more rings than the doorbell can address.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 101 ++++++++++++++----
 1 file changed, 82 insertions(+), 19 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 38016e177572..918e32a79a32 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2014 Broadcom Corporation
  */
 
+#include <linux/bitfield.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/firmware.h>
@@ -222,8 +223,10 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 						 BRCMF_PCIE_64_MB_INT_D2H7_DB1)
 
 #define BRCMF_PCIE_SHARED_VERSION_7		7
+#define BRCMF_PCIE_SHARED_VERSION_8		8
+#define BRCMF_PCIE_SHARED_VERSION_9		9
 #define BRCMF_PCIE_MIN_SHARED_VERSION		5
-#define BRCMF_PCIE_MAX_SHARED_VERSION		BRCMF_PCIE_SHARED_VERSION_7
+#define BRCMF_PCIE_MAX_SHARED_VERSION		BRCMF_PCIE_SHARED_VERSION_9
 #define BRCMF_PCIE_SHARED_VERSION_MASK		0x00FF
 #define BRCMF_PCIE_SHARED_DMA_INDEX		0x10000
 #define BRCMF_PCIE_SHARED_DMA_2B_IDX		0x100000
@@ -251,6 +254,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_SHARED_DMA_RINGUPD_ADDR_OFFSET	68
 #define BRCMF_SHARED_HOST_CAP_OFFSET		84
 #define BRCMF_SHARED_HOST_CAP2_OFFSET		112
+#define BRCMF_SHARED_HOST_CAP3_OFFSET		116
 
 #define BRCMF_RING_H2D_RING_COUNT_OFFSET	0
 #define BRCMF_RING_D2H_RING_COUNT_OFFSET	1
@@ -282,6 +286,15 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_H2D_HOST_D0_INFORM_IN_USE		0x00000008
 #define BRCMF_H2D_HOST_D0_INFORM		0x00000010
 
+#define BRCMF_H2D_DB_IDX			GENMASK(15, 0)
+#define BRCMF_H2D_DB_RING			GENMASK(23, 16)
+/*
+ * The high byte of a version 9 doorbell selects the index: 0xdd for the
+ * read index and 0xff for the write index.
+ */
+#define BRCMF_H2D_DB_RD_IDX			0xdd000000
+#define BRCMF_H2D_DB_WR_IDX			0xff000000
+
 #define BRCMF_PCIE_MBDATA_TIMEOUT		msecs_to_jiffies(2000)
 
 #define BRCMF_PCIE_CFGREG_STATUS_CMD		0x4
@@ -397,7 +410,7 @@ struct brcmf_pcie_ringbuf {
 	u32 w_idx_addr;
 	u32 r_idx_addr;
 	struct brcmf_pciedev_info *devinfo;
-	u8 id;
+	u16 id;
 };
 
 /**
@@ -1242,6 +1255,40 @@ static void brcmf_pcie_release_irq(struct brcmf_pciedev_info *devinfo)
 }
 
 
+static bool brcmf_pcie_db_has_index(struct brcmf_pciedev_info *devinfo)
+{
+	return devinfo->shared.version >= BRCMF_PCIE_SHARED_VERSION_9 &&
+	       devinfo->dma_idx_sz;
+}
+
+static bool brcmf_pcie_is_d2h_ring(struct brcmf_pcie_ringbuf *ring)
+{
+	return ring->id >= BRCMF_NROF_H2D_COMMON_MSGRINGS &&
+	       ring->id < BRCMF_NROF_COMMON_MSGRINGS;
+}
+
+static void brcmf_pcie_ring_doorbell(struct brcmf_pciedev_info *devinfo,
+				     u32 value)
+{
+	u32 reg = BRCMF_PCIE_PCIE2REG_H2D_MAILBOX_0;
+
+	if (devinfo->shared.flags & BRCMF_PCIE_SHARED_DAR)
+		reg = BRCMF_PCIE_64_PCIE2REG_H2D_MAILBOX_0;
+
+	/* iowrite32() orders this after the index in host memory */
+	brcmf_pcie_write_pcie32(devinfo, reg, value);
+}
+
+static void brcmf_pcie_ring_index_doorbell(struct brcmf_pcie_ringbuf *ring,
+					   u32 type, u16 index)
+{
+	u32 value = type;
+
+	value |= FIELD_PREP(BRCMF_H2D_DB_RING, ring->id);
+	value |= FIELD_PREP(BRCMF_H2D_DB_IDX, index);
+	brcmf_pcie_ring_doorbell(ring->devinfo, value);
+}
+
 static int brcmf_pcie_ring_mb_write_rptr(void *ctx)
 {
 	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
@@ -1251,11 +1298,15 @@ static int brcmf_pcie_ring_mb_write_rptr(void *ctx)
 	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
 		return -EIO;
 
-	brcmf_dbg(PCIE, "W r_ptr %d (%d), ring %d\n", commonring->r_ptr,
-		  commonring->w_ptr, ring->id);
+	brcmf_dbg(PCIE, "ring %u W r_ptr %u (w_ptr %u)\n", ring->id,
+		  commonring->r_ptr, commonring->w_ptr);
 
 	devinfo->write_ptr(devinfo, ring->r_idx_addr, commonring->r_ptr);
 
+	if (brcmf_pcie_db_has_index(devinfo) && brcmf_pcie_is_d2h_ring(ring))
+		brcmf_pcie_ring_index_doorbell(ring, BRCMF_H2D_DB_RD_IDX,
+					       commonring->r_ptr);
+
 	return 0;
 }
 
@@ -1269,8 +1320,8 @@ static int brcmf_pcie_ring_mb_write_wptr(void *ctx)
 	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
 		return -EIO;
 
-	brcmf_dbg(PCIE, "W w_ptr %d (%d), ring %d\n", commonring->w_ptr,
-		  commonring->r_ptr, ring->id);
+	brcmf_dbg(PCIE, "ring %u W w_ptr %u (r_ptr %u)\n", ring->id,
+		  commonring->w_ptr, commonring->r_ptr);
 
 	devinfo->write_ptr(devinfo, ring->w_idx_addr, commonring->w_ptr);
 
@@ -1282,17 +1333,18 @@ static int brcmf_pcie_ring_mb_ring_bell(void *ctx)
 {
 	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
 	struct brcmf_pciedev_info *devinfo = ring->devinfo;
-	u32 reg;
 
 	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
 		return -EIO;
 
-	brcmf_dbg(PCIE, "RING !\n");
-	reg = devinfo->shared.flags & BRCMF_PCIE_SHARED_DAR ?
-		BRCMF_PCIE_64_PCIE2REG_H2D_MAILBOX_0 :
-		BRCMF_PCIE_PCIE2REG_H2D_MAILBOX_0;
-	/* Any arbitrary value will do, lets use 1 */
-	brcmf_pcie_write_pcie32(devinfo, reg, 1);
+	brcmf_dbg(PCIE, "ring %u ring bell\n", ring->id);
+	if (brcmf_pcie_db_has_index(devinfo)) {
+		brcmf_pcie_ring_index_doorbell(ring, BRCMF_H2D_DB_WR_IDX,
+					       ring->commonring.w_ptr);
+	} else {
+		/* Any arbitrary value will do, lets use 1 */
+		brcmf_pcie_ring_doorbell(devinfo, 1);
+	}
 
 	return 0;
 }
@@ -1309,8 +1361,8 @@ static int brcmf_pcie_ring_mb_update_rptr(void *ctx)
 
 	commonring->r_ptr = devinfo->read_ptr(devinfo, ring->r_idx_addr);
 
-	brcmf_dbg(PCIE, "R r_ptr %d (%d), ring %d\n", commonring->r_ptr,
-		  commonring->w_ptr, ring->id);
+	brcmf_dbg(PCIE, "ring %u R r_ptr %u (w_ptr %u)\n", ring->id,
+		  commonring->r_ptr, commonring->w_ptr);
 
 	return 0;
 }
@@ -1327,8 +1379,8 @@ static int brcmf_pcie_ring_mb_update_wptr(void *ctx)
 
 	commonring->w_ptr = devinfo->read_ptr(devinfo, ring->w_idx_addr);
 
-	brcmf_dbg(PCIE, "R w_ptr %d (%d), ring %d\n", commonring->w_ptr,
-		  commonring->r_ptr, ring->id);
+	brcmf_dbg(PCIE, "ring %u R w_ptr %u (r_ptr %u)\n", ring->id,
+		  commonring->w_ptr, commonring->r_ptr);
 
 	return 0;
 }
@@ -1476,7 +1528,15 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 		max_completionrings = BRCMF_NROF_D2H_COMMON_MSGRINGS;
 	}
 	if (max_flowrings > 512) {
-		brcmf_err(bus, "invalid max_flowrings(%d)\n", max_flowrings);
+		brcmf_err(bus, "invalid max_flowrings(%u)\n", max_flowrings);
+		return -EIO;
+	}
+
+	if (brcmf_pcie_db_has_index(devinfo) &&
+	    max_flowrings + BRCMF_NROF_COMMON_MSGRINGS - 1 >
+	    FIELD_MAX(BRCMF_H2D_DB_RING)) {
+		brcmf_err(bus, "too many flowrings for the doorbell (%u)\n",
+			  max_flowrings);
 		return -EIO;
 	}
 
@@ -1585,7 +1645,7 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 	for (i = 0; i < max_flowrings; i++) {
 		ring = &rings[i];
 		ring->devinfo = devinfo;
-		ring->id = i + BRCMF_H2D_MSGRING_FLOWRING_IDSTART;
+		ring->id = i + BRCMF_NROF_COMMON_MSGRINGS;
 		brcmf_commonring_register_cb(&ring->commonring,
 					     brcmf_pcie_ring_mb_ring_bell,
 					     brcmf_pcie_ring_mb_update_rptr,
@@ -1912,6 +1972,9 @@ brcmf_pcie_init_share_ram_info(struct brcmf_pciedev_info *devinfo,
 		brcmf_pcie_write_tcm32(devinfo, sharedram_addr +
 				       BRCMF_SHARED_HOST_CAP2_OFFSET, 0);
 	}
+	if (shared->version >= BRCMF_PCIE_SHARED_VERSION_8)
+		brcmf_pcie_write_tcm32(devinfo, sharedram_addr +
+				       BRCMF_SHARED_HOST_CAP3_OFFSET, 0);
 
 	brcmf_dbg(PCIE, "max rx buf post %d, rx dataoffset %d\n",
 		  shared->max_rxbufpost, shared->rx_dataoffset);
-- 
2.56.1

