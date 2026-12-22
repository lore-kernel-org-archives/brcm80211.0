Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955708;
	b=2CJhFek9HjbBG6mdohFxQ9AIeExeZm/p1zVs54Gju4HsYNs1bLQfc69KbB/9OhSgqCOJ
	 XvGEXjFUE1R2humSr2Q6sC2i/hy7vF2yQk27MYEE0jcMiVQbLrMHfzXXBDOlct7Pycfn0
	 U5uQARIKLTfnjtae5HKAST1peLszSD4g6FM7Ni1knmoD2pu2fSzkWRfCdKDIg1vTutePz
	 5QqlZvV+u0/fhc0lWTTbneioZm2AzgID5NoI55cBanAJhzcGnAPrrhoDVPCwkGNUiBpv5
	 NSgu6h2TvWt/iK5GxRXOQlbgGFyMYCEoyH0KuyTgZ7EuaJjoosRVfXy+DCRQIn07ezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6VSFId3TJg0HfsSvrECqMOosPAMmWMM29v+A5OXKFwk=;
	b=C87nN3VvpxPJl1r3JIiEX/DTVizbzz7Eyxyirgi0OnRAO/BVbeC4J3ZuQsH7LiI+XFe1
	 nmECfezrRnNFkcda80na+HhRdBO8heg9zXWr2whSv3/fCI4URqDBGiv+aB/sCQxVDoM+M
	 4L2GoLSWr1DhmpPO8FvAZ3BGMIp6jhCJ+2jWsuH7V9Lh1Xy6lUL6jM6hA6t5yZ5aCB7as
	 bxKQyqv+E5u8uART3Vp2kpvXNhIbX73z7d/nekcgaORNMFDyDM+sX/W8SybiDajtjn9QT
	 kZYUUyxOyT3La0WFMmXCIYbhVUHS8gZYAXwFsqNMi7tSDUECcgtg7kYHgLX9eaG9f3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woE7PyoG;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDAB60A260E
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDAB60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woE7PyoG
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5690bc00e9so166690866b.3
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955706; x=1798560506; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VSFId3TJg0HfsSvrECqMOosPAMmWMM29v+A5OXKFwk=;
        b=woE7PyoGgxR2PmwJXqwUVb21YnGEk9BPlgjBTZ1/6cWnzIrbnMhrAZ9ON29yzmNhNc
         4ysx2I7QdD3mE/Y5JeBbStBD0BZtfZzF3u3F8hiEX2m6zRWgga5YO2GipSPd4pZic7uq
         82SclIunfJfOcLEufb7lg1Hujz56+542pXVMOv/Rx3xow/rPWA0pcjW/5Bd63c6EU76e
         rAAxgJbwtQ59hUkMuoutJqjg+2K9DuHYJmUS5P3PJH9fPysRX6JRo3F1ZUVjUSNGa9D7
         YxPFG/XV3DYKX0WhDd22CxD2HeP2V48rjhgmli1N/7LZBvT9385ZcqlgcUtrGaYGOftW
         PlCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955706; x=1798560506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VSFId3TJg0HfsSvrECqMOosPAMmWMM29v+A5OXKFwk=;
        b=fjY2BlT7jjvCWFkIiR8WCjEqBRVnLr7sH09zBmcbmqu/bwmwz7vcFPC46t+DK2DQRe
         /KMmNNbgRWwd8xx4EIf0pDEjirGmB2GDtrPaDI+ZFXtH2fxFw2Ifc3hG/ORBkNllCGCA
         ZXh5SmoriT7Dak5R+s1GBC+CSfnLtZG5hlRhnhh5/hq2yADcqWM59IXEJPerjCLUS/T/
         IdhHI/CnksfvYT0+Qt+TC6gc/LZNDDxSp9ecIjmCGlOTiJZZm9kG2ynjKMhFOb+F6rlD
         dj67ZrtnIeAkyOt+P76jh+9lo+4THyjiWvbCXJVEGcaiLKZ+vzZCMgfGLptJs9fAiVtW
         HrYA==
X-Forwarded-Encrypted: i=1; AL+hErHAEv3X1mYyk1/CsX2zbDkmB/8FauY+PJV5DmGL4fKz3koF7VYcOOlXvUjKdhjW+Sxf4QoE0Pycdgw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFSyMHymipH4TvYSk5bLVRmePKDhmS/np1S/083XNI/n8XAcuh4
	Z6T5M5aaf9g9ClWnJQSYeloP+wP8TYpebyC6+IyOPUYZARp4I73kQd84
X-Gm-Gg: AZFdTZeS+UIPt4nnOOAhuRP61/1SGGn9ttJ3qEZcOFKvwi1BuWPTHtxMzAqxKmaf6G+
	fZ4qgX6ATz3hB7YHXCReVxBrFzYV/Bs2T62MzH8iAsjMfgq8fd5uYk9ffW2fruH9dJhdaDRwLaQ
	+6zzLtgjzy+UvOg3OkUZ23ny5ZWQnUuDTfJa6uEHXxiylf7hczGkErekf/3vpup58ODSB7UrkvH
	51clE1VKVUOg0j7QI60aIwhawE0Q38oSMZyPKFmWQESqAjUlfiTtYEzA58E0hV8CL94gw5hqeq1
	t9HW4T/c4LFQ+IVp/pCdllwBhUKKyNVvzpQ9fpltiBPUlEg92k3S53p/iX5YlNE9ggSulmipfFw
	Is8nQ+iSO9OtrtWMEpDX4l+EU1X/GiDno1FiDqSoZTy5AJ9fYkypk1IUZSB5j1dlkOYAYbVauSR
	rBQDxK6eo1t5k8aUDQSS55u9wQn4P75Q2vQ69BfCr9OZYAAurBmmGyh7Minmox4BMufwJY6m+5U
	BqUm/ezRAUwslnPr0tM393opBFxMg+07qH8b1nSN7R9Z9Dt71XwLAbeQGXY34a/EyS5q8+xt93e
	eYm0B5v/hpdZujoq3WKNRwZsL3nmAAk2yd3Te2hbt3c4Xa+x/i2UlmXX33lSjUkmmt/MRrgBLgS
	XRA==
X-Received: by 2002:a17:907:1611:b0:c52:bdbc:5860 with SMTP id a640c23a62f3a-c59ea7c03ecmr181857966b.12.1797955706105;
        Tue, 22 Dec 2026 08:08:26 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:25 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 06/13] wifi: brcmfmac: pcie: ring the doorbells of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:09 +0100
Message-ID: <20261222160816.946121-7-kudzo51@gmail.com>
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

PCIe-IPC firmware answers the host ready doorbell by enabling the implicit
DMA engine of the PCIe core. After that it expects other doorbells:

- For most rings the indices stay in host memory, but the doorbell has to
  tell which group of them the engine has to fetch.

- The write index of the RxPost ring and the read indices of the Tx and Rx
  completion rings do not go to host memory. They are part of the doorbell,
  which hands them to the hardware accelerator of the rings (HWA).

Wait for the firmware to enable the engine, and then ring the doorbells for
everything posted so far. The answer took 35 us here, and Broadcom's driver
waits for 5 ms at most.

The ids of the flowrings start at 2, so they overlap with the ids of the
common rings, and they do not fit in 8 bits. Give the flowrings their own
callbacks, and make the id larger.

The doorbell values are described in dhd_pcie.h of Broadcom's DHD driver
(ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 192 ++++++++++++++++--
 .../broadcom/brcm80211/brcmfmac/pcie_ipc.h    |  23 +++
 2 files changed, 201 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 751dfff12064..07e788f14e3d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -10,6 +10,8 @@
 #include <linux/vmalloc.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
+#include <linux/bitfield.h>
 #include <linux/bcma/bcma.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
@@ -143,6 +145,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 
 #define BRCMF_PCIE_REG_LINK_STATUS_CTRL		0xBC
 
+#define BRCMF_PCIE_PCIE2REG_CONTROL		0x00
 #define BRCMF_PCIE_PCIE2REG_INTMASK		0x24
 #define BRCMF_PCIE_PCIE2REG_MAILBOXINT		0x48
 #define BRCMF_PCIE_PCIE2REG_MAILBOXMASK		0x4C
@@ -150,6 +153,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_PCIE_PCIE2REG_CONFIGDATA		0x124
 #define BRCMF_PCIE_PCIE2REG_H2D_MAILBOX_0	0x140
 #define BRCMF_PCIE_PCIE2REG_H2D_MAILBOX_1	0x144
+#define BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_0	0x160
+#define BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_1	0x164
 
 #define BRCMF_PCIE_64_PCIE2REG_INTMASK		0xC14
 #define BRCMF_PCIE_64_PCIE2REG_MAILBOXINT	0xC30
@@ -157,6 +162,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_PCIE_64_PCIE2REG_H2D_MAILBOX_0	0xA20
 #define BRCMF_PCIE_64_PCIE2REG_H2D_MAILBOX_1	0xA24
 
+#define BRCMF_PCIE2_CONTROL_IDMA_MODE_EN	0x800000
+
 #define BRCMF_PCIE2_INTA			0x01
 #define BRCMF_PCIE2_INTB			0x02
 
@@ -287,6 +294,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_H2D_HOST_D0_INFORM		0x00000010
 
 #define BRCMF_PCIE_MBDATA_TIMEOUT		msecs_to_jiffies(2000)
+#define BRCMF_PCIE_IPC_START_TIMEOUT_US		100000
 
 #define BRCMF_PCIE_CFGREG_STATUS_CMD		0x4
 #define BRCMF_PCIE_CFGREG_PM_CSR		0x4C
@@ -380,6 +388,7 @@ struct brcmf_pciedev_info {
 	bool have_msi;
 	bool wowl_enabled;
 	bool ipc;
+	bool ipc_ready;
 	u8 dma_idx_sz;
 	void *idxbuf;
 	u32 idxbuf_sz;
@@ -406,7 +415,7 @@ struct brcmf_pcie_ringbuf {
 	u32 w_idx_addr;
 	u32 r_idx_addr;
 	struct brcmf_pciedev_info *devinfo;
-	u8 id;
+	u16 id;
 };
 
 /**
@@ -1306,6 +1315,119 @@ static int brcmf_pcie_ring_mb_ring_bell(void *ctx)
 }
 
 
+/*
+ * PCIe-IPC firmware gets the write index of the RxPost ring and the read
+ * indices of the Tx and Rx completion rings with the doorbell. The indices of
+ * the other rings are in host memory, and the doorbell tells which group of
+ * them to fetch.
+ */
+static void brcmf_pcie_ipc_idma_bell(struct brcmf_pciedev_info *devinfo,
+				     u32 group)
+{
+	brcmf_pcie_write_pcie32(devinfo, BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_0,
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_TYPE,
+					   BRCMF_PCIE_IPC_DB_TYPE_IDMA) |
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_GROUP, group));
+}
+
+static void brcmf_pcie_ipc_hwa_bell(struct brcmf_pciedev_info *devinfo,
+				    u32 type, u32 num, u16 index)
+{
+	brcmf_pcie_write_pcie32(devinfo, BRCMF_PCIE_PCIE2REG_H2D_CH2_MAILBOX_1,
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_TYPE, type) |
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_INDEX_NUM, num) |
+				FIELD_PREP(BRCMF_PCIE_IPC_DB_INDEX_VAL, index));
+}
+
+/* For the common rings. The ids of flowrings start at 2, in the same range. */
+static int brcmf_pcie_ipc_ring_bell(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+	struct brcmf_pciedev_info *devinfo = ring->devinfo;
+
+	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
+		return -EIO;
+
+	/* brcmf_pcie_ipc_start() rings for what was posted until then */
+	if (!READ_ONCE(devinfo->ipc_ready))
+		return 0;
+
+	if (ring->id == BRCMF_H2D_MSGRING_RXPOST_SUBMIT)
+		brcmf_pcie_ipc_hwa_bell(devinfo,
+					BRCMF_PCIE_IPC_DB_TYPE_HWA_RXPOST, 0,
+					ring->commonring.w_ptr);
+	else
+		brcmf_pcie_ipc_idma_bell(devinfo,
+					 BRCMF_PCIE_IPC_IDMA_GROUP_H2D);
+
+	return 0;
+}
+
+static int brcmf_pcie_ipc_flowring_bell(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+	struct brcmf_pciedev_info *devinfo = ring->devinfo;
+	u32 group;
+	u32 idx;
+
+	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
+		return -EIO;
+
+	idx = ring->id - BRCMF_H2D_MSGRING_FLOWRING_IDSTART +
+	      BRCMF_NROF_H2D_COMMON_MSGRINGS;
+	group = BRCMF_PCIE_IPC_IDMA_GROUP_H2D +
+		idx / BRCMF_PCIE_IPC_IDMA_GROUP_SIZE;
+	brcmf_pcie_ipc_idma_bell(devinfo,
+				 min(group, BRCMF_PCIE_IPC_IDMA_GROUP_MAX));
+
+	return 0;
+}
+
+static int brcmf_pcie_ipc_write_rptr(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+	struct brcmf_pciedev_info *devinfo = ring->devinfo;
+	u32 num = ring->id - BRCMF_D2H_MSGRING_TX_COMPLETE;
+	u16 r_ptr = ring->commonring.r_ptr;
+
+	if (devinfo->state != BRCMFMAC_PCIE_STATE_UP)
+		return -EIO;
+
+	switch (ring->id) {
+	case BRCMF_D2H_MSGRING_TX_COMPLETE:
+		brcmf_pcie_ipc_hwa_bell(devinfo,
+					BRCMF_PCIE_IPC_DB_TYPE_HWA_TXCPL, num,
+					r_ptr);
+		break;
+	case BRCMF_D2H_MSGRING_RX_COMPLETE:
+		brcmf_pcie_ipc_hwa_bell(devinfo,
+					BRCMF_PCIE_IPC_DB_TYPE_HWA_RXCPL, num,
+					r_ptr);
+		break;
+	case BRCMF_D2H_MSGRING_CONTROL_COMPLETE:
+		devinfo->write_ptr(devinfo, ring->r_idx_addr, r_ptr);
+		brcmf_pcie_ipc_idma_bell(devinfo,
+					 BRCMF_PCIE_IPC_IDMA_GROUP_D2H);
+		break;
+	default:
+		devinfo->write_ptr(devinfo, ring->r_idx_addr, r_ptr);
+		break;
+	}
+	return 0;
+}
+
+static int brcmf_pcie_ipc_write_wptr(void *ctx)
+{
+	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
+
+	/* goes with the doorbell */
+	if (ring->id == BRCMF_H2D_MSGRING_RXPOST_SUBMIT)
+		return 0;
+
+	return brcmf_pcie_ring_mb_write_wptr(ctx);
+}
+
+
 static int brcmf_pcie_ring_mb_update_rptr(void *ctx)
 {
 	struct brcmf_pcie_ringbuf *ring = (struct brcmf_pcie_ringbuf *)ctx;
@@ -1342,6 +1464,30 @@ static int brcmf_pcie_ring_mb_update_wptr(void *ctx)
 }
 
 
+static void brcmf_pcie_ring_register_cb(struct brcmf_pcie_ringbuf *ring,
+					bool flowring)
+{
+	int (*ring_bell)(void *ctx) = brcmf_pcie_ring_mb_ring_bell;
+	int (*write_rptr)(void *ctx) = brcmf_pcie_ring_mb_write_rptr;
+	int (*write_wptr)(void *ctx) = brcmf_pcie_ring_mb_write_wptr;
+
+	if (ring->devinfo->ipc) {
+		if (flowring) {
+			ring_bell = brcmf_pcie_ipc_flowring_bell;
+		} else {
+			ring_bell = brcmf_pcie_ipc_ring_bell;
+			write_rptr = brcmf_pcie_ipc_write_rptr;
+			write_wptr = brcmf_pcie_ipc_write_wptr;
+		}
+	}
+
+	brcmf_commonring_register_cb(&ring->commonring, ring_bell,
+				     brcmf_pcie_ring_mb_update_rptr,
+				     brcmf_pcie_ring_mb_update_wptr,
+				     write_rptr, write_wptr, ring);
+}
+
+
 static void *
 brcmf_pcie_init_dmabuffer_for_device(struct brcmf_pciedev_info *devinfo,
 				     u32 size, u32 tcm_dma_phys_addr,
@@ -1411,12 +1557,7 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 				ring_itemsize_array[ring_id], dma_buf);
 	ring->dma_handle = dma_handle;
 	ring->devinfo = devinfo;
-	brcmf_commonring_register_cb(&ring->commonring,
-				     brcmf_pcie_ring_mb_ring_bell,
-				     brcmf_pcie_ring_mb_update_rptr,
-				     brcmf_pcie_ring_mb_update_wptr,
-				     brcmf_pcie_ring_mb_write_rptr,
-				     brcmf_pcie_ring_mb_write_wptr, ring);
+	brcmf_pcie_ring_register_cb(ring, false);
 
 	return (ring);
 }
@@ -1609,13 +1750,7 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 		ring = &rings[i];
 		ring->devinfo = devinfo;
 		ring->id = i + BRCMF_H2D_MSGRING_FLOWRING_IDSTART;
-		brcmf_commonring_register_cb(&ring->commonring,
-					     brcmf_pcie_ring_mb_ring_bell,
-					     brcmf_pcie_ring_mb_update_rptr,
-					     brcmf_pcie_ring_mb_update_wptr,
-					     brcmf_pcie_ring_mb_write_rptr,
-					     brcmf_pcie_ring_mb_write_wptr,
-					     ring);
+		brcmf_pcie_ring_register_cb(ring, true);
 		ring->w_idx_addr = h2d_w_idx_ptr;
 		ring->r_idx_addr = h2d_r_idx_ptr;
 		h2d_w_idx_ptr += idx_offset;
@@ -1843,6 +1978,31 @@ static void brcmf_pcie_down(struct device *dev)
 		pci_clear_master(devinfo->pdev);
 }
 
+static int brcmf_pcie_ipc_start(struct brcmf_pciedev_info *devinfo)
+{
+	struct brcmf_bus *bus = dev_get_drvdata(&devinfo->pdev->dev);
+	u32 val;
+	int err;
+	int i;
+
+	/* the answer of the firmware to the host ready doorbell */
+	err = read_poll_timeout(brcmf_pcie_read_pcie32, val,
+				val & BRCMF_PCIE2_CONTROL_IDMA_MODE_EN,
+				1000, BRCMF_PCIE_IPC_START_TIMEOUT_US, false,
+				devinfo, BRCMF_PCIE_PCIE2REG_CONTROL);
+	if (err) {
+		brcmf_err(bus, "firmware did not enable the implicit DMA (0x%x)\n",
+			  val);
+		return err;
+	}
+
+	WRITE_ONCE(devinfo->ipc_ready, true);
+	for (i = 0; i < BRCMF_NROF_H2D_COMMON_MSGRINGS; i++)
+		brcmf_pcie_ipc_ring_bell(devinfo->shared.commonrings[i]);
+
+	return 0;
+}
+
 static int brcmf_pcie_preinit(struct device *dev)
 {
 	struct brcmf_bus *bus_if = dev_get_drvdata(dev);
@@ -1853,6 +2013,9 @@ static int brcmf_pcie_preinit(struct device *dev)
 	brcmf_pcie_intr_enable(buspub->devinfo);
 	brcmf_pcie_hostready(buspub->devinfo);
 
+	if (buspub->devinfo->ipc)
+		return brcmf_pcie_ipc_start(buspub->devinfo);
+
 	return 0;
 }
 
@@ -2114,6 +2277,7 @@ brcmf_pcie_init_share_ram_info(struct brcmf_pciedev_info *devinfo,
 	brcmf_dbg(PCIE, "PCIe protocol version %d\n", shared->version);
 
 	devinfo->ipc = false;
+	devinfo->ipc_ready = false;
 	if (shared->version & BRCMF_PCIE_IPC_REV_BCA)
 		return brcmf_pcie_ipc_init(devinfo, sharedram_addr);
 
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
index ec4e98a7f5df..4a5226070be5 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
@@ -161,4 +161,27 @@ struct brcmf_pcie_ipc_hme {
 	struct brcmf_pcie_ipc_hme_user user[];
 };
 
+/*
+ * Doorbells of DMA channel 2. Mailbox 0 makes the implicit DMA engine fetch a
+ * group of ring indices from host memory, mailbox 1 passes an index to the
+ * hardware accelerator (HWA), which serves the receive and completion rings.
+ */
+#define BRCMF_PCIE_IPC_DB_GROUP			GENMASK(3, 0)
+#define BRCMF_PCIE_IPC_DB_TYPE			GENMASK(7, 4)
+#define BRCMF_PCIE_IPC_DB_TYPE_IDMA		1
+#define BRCMF_PCIE_IPC_DB_TYPE_HWA_RXPOST	5
+#define BRCMF_PCIE_IPC_DB_TYPE_HWA_TXCPL	6
+#define BRCMF_PCIE_IPC_DB_TYPE_HWA_RXCPL	7
+#define BRCMF_PCIE_IPC_DB_INDEX_NUM		GENMASK(15, 8)
+#define BRCMF_PCIE_IPC_DB_INDEX_VAL		GENMASK(31, 16)
+
+/*
+ * Group 0 has the read indices of the D2H rings, the others the write indices
+ * of the H2D rings: 32 in each of them, and all that are left in the last one.
+ */
+#define BRCMF_PCIE_IPC_IDMA_GROUP_D2H		0
+#define BRCMF_PCIE_IPC_IDMA_GROUP_H2D		1
+#define BRCMF_PCIE_IPC_IDMA_GROUP_MAX		15
+#define BRCMF_PCIE_IPC_IDMA_GROUP_SIZE		32
+
 #endif /* BRCMFMAC_PCIE_IPC_H */
-- 
2.56.1

