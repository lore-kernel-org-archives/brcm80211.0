Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955706;
	b=PwEmtlwHIWIEgWmWnFq3E0PYGB+aZeWtUawppojhZPBu7XzHLsyXy2GI4eQCci2PIDug
	 ApN6dBGKJs6/S/642WHa+gbIkcu5VzguQIl3ik9n+jGgoA2P8XojDekTqGs9K3UiTZ7lv
	 xRCcn8RYyzWCASSECQhJwWOYcSjRrWcDO8KSAoBzqjr8gYuzeio5Sri30uRhaaN7HUBm/
	 oENk3Vn1Ib2ul8Lk3lcGaxhHMW5IZcHL7en9X31Hpm3VgeT08T7ybU/9sgXcipJcaavJw
	 V7S9eYUpo8jGFTU2Urc9NSaCMjo3sAXdNaacsbrfPvZk69wBgUy8ASaeLSKaYoJFQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
	b=FjMBdrmqS7zyap00PrxtJoIUCug2TeNk6ZwMYxL3KAVQNky4CXEAdt2dn5CoAnmPr4vt
	 T6Exkc4qW271DpuRyxRNwZhzGyb1gtGDkqwqubHV8jVTYDb+DZSs7ikF1eEZ0D54eZrLw
	 VXxHo+IGx9CiKLq8L2xtUXwcVqtRZE4Rl+lo0vd8BANx0OAHMT6sezE0ft/qHoISi1knn
	 RpzTgxTC0PQGKCjKPSz2qP3C42fr8x5q/NSiGgNWWiLHI1rEAgRnt2SDtASpyOCKaY8Kq
	 /Gsbkhs3ArhqtYN294+qsKP8BO86Weyv2ZhRRl3Hg2FY6WYh/lc9GGUxE+DpJcMWFDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m61Q8kL8;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D31A606A6AA
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D31A606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m61Q8kL8
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso1067114a12.3
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955705; x=1798560505; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
        b=m61Q8kL8U2t2UfoWRMsTaabEnO6jgTIOeLYtGewZrMpQmmPjGVjRk+PKDESM5edGXg
         SuTLmglaLeOdCFShlXHp6ztqDKkviu7M1877eyEqG+UOaYAOySn/sOd2uWrAjls1qqHj
         1W2U1FYobLF2uFA9f2YNjsvOGmTOX8P19RpJBW83EQ/ebU7e9FYLiXw/db3SgUT+lC6O
         zec5hjiLLYGjliqodp21/y9ls3YU8EZ6mhv7IpsARYwUGph9tSFbN3kq4+RkGQx9jIDo
         8b0fNTQS3tOa1QGBvlj3sQuzp3YcCBOkDseKDR0bNzuIQVTVUgZlhRs5e8mC2TuHmaXK
         k+FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955705; x=1798560505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
        b=HhXRMJH2RHx7v+ThXxNpBvtjdrf4BGKa/iq/3+2ex+5gPl6ReTO91zEcxlK63z/m0F
         mRHr8b6IFZAY2GQuMTJNpfKKGKUMs5eFd54UF1HizBFZoZy8DrGdrRAKVJg1+FWenrc5
         /yDjGTyKhH230sy49FwguH/O/bmdgp3DTKBJzCDvvf0qvYtgwMzhO8lNJh3g7vUq2Mjh
         ctf/gH6AMH5OQutFCSZxzByvnku1ERJCWPGolf3Ztzr+DRPvjQK8yKGdY/qmXgx85Tze
         +uo//dFgQR6j/AlWwcCu7Uk34YPQPwf1D3ugwbht7CN9GMshU2UlY1rDFmc0Fo8xHMtu
         TcpA==
X-Forwarded-Encrypted: i=1; AL+hErEjXUMJ37Bq7ZyjTMBy7delpju4IFpan2WeiHs6Iced1IXNo3CVWPsSj/1aJgZjbS07riCkyvJ9Ld0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdgZTHpP4WZm6V7rP7EnUHSXuH4fycetRhtRD4jmWALkspFm27
	/OhGLOZN8riU8u232X8P//Ga7wi+gsSrXO0cC5atU35dnzCVFb9svBtc
X-Gm-Gg: AZFdTZeMtxOe6P7bv2x7zcvhvPbq/5iK4Og8BHNxlDgzBJ+mVeFJWScrchDn/RsuoIs
	ER/ic9dCNCiVQvCi98bp/crHxUrlLDT7cxj190VNMDT3sulBkkuvpeXVVH8uoL5SK3TUt+OSVXw
	nK3yB/JYoUKA+hni+h1EFwuW2YEUW/4cAOhUnAmBFzUyEZkxQN9MnOLIdi/2yel6D3xAhMtLXDM
	XKtKEWobJXXAT7OhFCKMO3cCJzq4PM8/emJJZkZ5zngk2UrY1j/H4tD22dMjvbyhLWb9z1wY1tw
	G8843YZYrbUzIp1dzRPyQRtTnNpBOgO09tf5EK+Mw5PB0C2YoN+6M3zkZEIjRsvS2SF3STkmhti
	JqccSmn7T1o7tApEft8atvshFaAXobCkcMFwKnBkSUz240QTroXcaikg9NJv5u/hUosxqjWLjJ3
	9soqJhnv1MBa9aJQ2gqXhrnqzQEwFS/kYVkavzrWsMvChAm5mmOgLp+32Ctf0ASzWIJXVqBydH6
	Hx7d3BE+W4H57bQNmqgvKCtDo7FwsBQLOaBafKgYTwoa/hjtLUB8fsp+rNgYWEPnd0wCjYgA1ER
	P+Q7Lh45WwHvj0ADMpzprLxBvkstNWeIgH9VyvHRErgtqkR5Uc/f+oTjL+QLztX1BcVjHMascm7
	Yo4gc1JOELjGAEe7yW68rEQ==
X-Received: by 2002:a05:6402:5007:b0:6c1:e2ba:70e0 with SMTP id 4fb4d7f45d1cf-6d2ffda176amr1485171a12.32.1797955704472;
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 04/13] wifi: brcmfmac: pcie: set up the common rings of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:07 +0100
Message-ID: <20261222160816.946121-5-kudzo51@gmail.com>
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

The common data rings of PCIe-IPC firmware have compact work items of 8
bytes. The two control rings have the same messages as before. The firmware
wants to know the type of the items in addition to their size, and the id
of each ring.

The ring counts are in the same three fields as in versions 6 and 7, but
they mean all rings to the firmware, all rings from the firmware, and
flowrings, in this order.

The driver has accepted implicit DMA, with which the firmware takes the
ring indices from host memory. So fail if there is no memory for them,
instead of going back to indices in device memory.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.h      |  9 ++++
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 47 ++++++++++++++++++-
 2 files changed, 54 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
index a42edc9f3e96..48a67e62c1ab 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
@@ -23,6 +23,15 @@
 #define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE		40
 #define BRCMF_H2D_TXFLOWRING_ITEMSIZE			48
 
+/* the data rings of PCIe-IPC firmware have compact work items */
+#define BRCMF_H2D_MSGRING_RXPOST_SUBMIT_ITEMSIZE_IPC	8
+#define BRCMF_D2H_MSGRING_TX_COMPLETE_ITEMSIZE_IPC	8
+#define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE_IPC	8
+
+/* format of the work items in a ring of PCIe-IPC firmware */
+#define BRCMF_MSGRING_ITEMTYPE_LEGACY			0
+#define BRCMF_MSGRING_ITEMTYPE_CWI32			1
+
 #define BRCMF_MSGBUF_MAX_PKT_SIZE			2048
 
 struct msgbuf_buf_addr {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 26a2fea75229..adef74025f75 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -257,6 +257,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_RING_H2D_RING_MEM_OFFSET		4
 #define BRCMF_RING_H2D_RING_STATE_OFFSET	8
 
+#define BRCMF_RING_MEM_ID_OFFSET		0
+#define BRCMF_RING_MEM_ITEM_TYPE_OFFSET		3
 #define BRCMF_RING_MEM_BASE_ADDR_OFFSET		8
 #define BRCMF_RING_MAX_ITEM_OFFSET		4
 #define BRCMF_RING_LEN_ITEMS_OFFSET		6
@@ -454,6 +456,22 @@ static const u32 brcmf_ring_itemsize[BRCMF_NROF_COMMON_MSGRINGS] = {
 	BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE
 };
 
+static const u32 brcmf_ring_itemsize_ipc[BRCMF_NROF_COMMON_MSGRINGS] = {
+	BRCMF_H2D_MSGRING_CONTROL_SUBMIT_ITEMSIZE,
+	BRCMF_H2D_MSGRING_RXPOST_SUBMIT_ITEMSIZE_IPC,
+	BRCMF_D2H_MSGRING_CONTROL_COMPLETE_ITEMSIZE,
+	BRCMF_D2H_MSGRING_TX_COMPLETE_ITEMSIZE_IPC,
+	BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE_IPC
+};
+
+static const u8 brcmf_ring_itemtype_ipc[BRCMF_NROF_COMMON_MSGRINGS] = {
+	BRCMF_MSGRING_ITEMTYPE_LEGACY,
+	BRCMF_MSGRING_ITEMTYPE_CWI32,
+	BRCMF_MSGRING_ITEMTYPE_LEGACY,
+	BRCMF_MSGRING_ITEMTYPE_CWI32,
+	BRCMF_MSGRING_ITEMTYPE_CWI32
+};
+
 struct brcmf_pcie_reginfo {
 	u32 intmask;
 	u32 mailboxint;
@@ -563,6 +581,16 @@ brcmf_pcie_read_tcm8(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 }
 
 
+static void
+brcmf_pcie_write_tcm8(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
+		      u8 value)
+{
+	void __iomem *address = devinfo->tcm + mem_offset;
+
+	iowrite8(value, address);
+}
+
+
 static u16
 brcmf_pcie_read_tcm16(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 {
@@ -1339,7 +1367,9 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 	u32 addr;
 	const u32 *ring_itemsize_array;
 
-	if (devinfo->shared.version < BRCMF_PCIE_SHARED_VERSION_7)
+	if (devinfo->ipc)
+		ring_itemsize_array = brcmf_ring_itemsize_ipc;
+	else if (devinfo->shared.version < BRCMF_PCIE_SHARED_VERSION_7)
 		ring_itemsize_array = brcmf_ring_itemsize_pre_v7;
 	else
 		ring_itemsize_array = brcmf_ring_itemsize;
@@ -1355,6 +1385,13 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 	brcmf_pcie_write_tcm16(devinfo, addr, brcmf_ring_max_item[ring_id]);
 	addr = tcm_ring_phys_addr + BRCMF_RING_LEN_ITEMS_OFFSET;
 	brcmf_pcie_write_tcm16(devinfo, addr, ring_itemsize_array[ring_id]);
+	if (devinfo->ipc) {
+		addr = tcm_ring_phys_addr + BRCMF_RING_MEM_ID_OFFSET;
+		brcmf_pcie_write_tcm16(devinfo, addr, ring_id);
+		addr = tcm_ring_phys_addr + BRCMF_RING_MEM_ITEM_TYPE_OFFSET;
+		brcmf_pcie_write_tcm8(devinfo, addr,
+				      brcmf_ring_itemtype_ipc[ring_id]);
+	}
 
 	ring = kzalloc_obj(*ring);
 	if (!ring) {
@@ -1437,7 +1474,11 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 
 	memcpy_fromio(&ringinfo, devinfo->tcm + devinfo->shared.ring_info_addr,
 		      sizeof(ringinfo));
-	if (devinfo->shared.version >= 6) {
+	if (devinfo->ipc) {
+		max_submissionrings = devinfo->shared.max_submissionrings;
+		max_flowrings = devinfo->shared.max_flowrings;
+		max_completionrings = devinfo->shared.max_completionrings;
+	} else if (devinfo->shared.version >= 6) {
 		max_submissionrings = le16_to_cpu(ringinfo.max_submissionrings);
 		max_flowrings = le16_to_cpu(ringinfo.max_flowrings);
 		max_completionrings = le16_to_cpu(ringinfo.max_completionrings);
@@ -1458,6 +1499,8 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 		devinfo->idxbuf = dma_alloc_coherent(&devinfo->pdev->dev, bufsz,
 						     &devinfo->idxbuf_dmahandle,
 						     GFP_KERNEL);
+		if (!devinfo->idxbuf && devinfo->ipc)
+			return -ENOMEM;
 		if (!devinfo->idxbuf)
 			devinfo->dma_idx_sz = 0;
 	}
-- 
2.56.1

