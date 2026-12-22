Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955709;
	b=BEIjTXvmXonwtODXeXDGCf1OTi8ZH6Z1sBaILLuBBrTIATBcO/eAm0c38u5BnGcAN0on
	 8yKk6p0venQXKZYV1DQzSLXePrsDAC8VEENynUPUCc5qPPnzVN2Bre5AnwYQSYVlqd4JH
	 gJrKyEI54u8doS3T1ZmxoS0OPhxrv6IkKa4QATIaOHUy/yA+34Gv9guk+v/3nQvdDVwrx
	 e42ec2ngbmU6LfqYHuORXheJqExebevZEGk+d9+gcTe3ZycFcFXzOrPTLK4bRDXM0c2Wb
	 CXpZtBeTzPXrggV4fe8WMYERY7mNJOzWEjaR5xyQKkuAMD13rKCQ/R3w6pNCAxdoA7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sZpYLxL4J8DM9vBua1W3MTFlFfudCdvnx2qMpFyRUvI=;
	b=xBuoG68bgLQdhBguNY3Ld7CfLYM/JH7/eAb7gsSAAOwBHONA5otGyZQbeVp81t0E1gpE
	 MhS0Fi5SZQXDFGW1OcGErTj0pdbwb2kX//oLiWaGRa+1F1MZyqUrfVwK9T+rCG7j3WT+U
	 wiIcOvlzugVgMhrvUuVoF9+JmktRkHSlweKwBmX8U3JnchBINwuFnSoEbtfuxQXdMKag+
	 VJENONc6NIuXi3KpkobCdJ8QH1d1ttbEryOD1NVOwGKgNqFQp7lnxOUIEkqJJNMAiJ4NA
	 dVcfLVjb+VF1nEXDty5RNvbFj7XCDM4RK7iCsLfnqUcdZe0ytbUvHLP2YfkMtDGQ32Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cvp0inQy;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F24B606A699
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F24B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cvp0inQy
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso830695a12.3
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955707; x=1798560507; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZpYLxL4J8DM9vBua1W3MTFlFfudCdvnx2qMpFyRUvI=;
        b=Cvp0inQykN7IdlCL/x87JCXH7/0Go2tS6aHrd/ki4ybhzC+6GpP6X3OoHsBjAEA0yD
         2Ssz0SJR0qJ2KTWCEN1PmjEpT6TX++jomfd7m0MDLj+DkKlP5pyIUtmnGJd1+Q7ngD3B
         YVePD7pKvmzqHsGo7dbqyZTOSTegdDKEnC71+qk2dmKkMdmCsJcP7QVa7u+TNvFvS68z
         7wJyvF1vanuU17sLeSAPJW2y/0dhULz9PiBUhmzAWdiTuGheFNJITEYvbRfNRoCufLgi
         E2n2VkSR/Yu1h2h0nwRYR2t40AsWuM4texcQZyvAu04MRXOyT98ogDnKG9VXegudCEaB
         WBDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955707; x=1798560507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZpYLxL4J8DM9vBua1W3MTFlFfudCdvnx2qMpFyRUvI=;
        b=Y+FqzxG5J8SiqfuIxQHg4UnqBS+4CFF4qGs4b7NyvbbwbWJwF5n9TWhrk8Pvd9b4ZX
         PI+gUZ8UG0wwTpE1QPbGExhemslzvKTy72FvlNI/waUBJEiBQzHMtaQfKzggcWVoZ7lN
         GefZNefbjTw/X6yy1o1UmXv6FV7HSF7miXg2An+WOguqSHvF0lqf20izCmarQsdpHcu0
         GFPwQSIVA8NE+baroyUmxU0eFNUJoQICCjlRRqCUC5Pkg+XOe0K/ZtUP9YOwPY19J5H3
         ISSGNqFzMz8wj5OADSjo2x/sh3/owOE8XgATKd1FUEXrtQ1XzJNOeEsOv/n5kwTsdEqU
         aZBg==
X-Forwarded-Encrypted: i=1; AL+hErG3VPzlJe3FEBb+FWorKCXMbxvT9Odm1Wn3twXgEGAxs8G1kzfB9DpgZNOW38DU7pjeF/xpumkdc0k=@lists.linux.dev
X-Gm-Message-State: AB4q+uF7TeElmYYOI2ZNnDEIKUVITgarI1JWi12skAp/Nmttyb1ZUF66
	6jBMmFz6OAYrw/tR7F/9IqwXkD9DRrp5yQrJDwezv/pTvjvmQF2qGBzS2Mghwdsm914=
X-Gm-Gg: AZFdTZepDXdYQF7JxMr226SL+6fdGA4laUeCzSksPZlw/NUSeO6/Glm9TypCQJJ6zKb
	4+tv4/HvcrgpI7yOIRZayywACBG3grVCV61KUfLOSpAD4zWEKFHkYtDVCchDJUe86+4CYX0N5r+
	Nf7X7Vbg2wbiKSGIpZ6OvopUq2cmDqfE4BOvlBGkCfbVrotw9gKqdPsvqQPXcc2N5KpKEkneboF
	Mo/JtRrDvCIxiRKDNs1wQCKmhPkRQ7xlcQyq3AFdixO0jgGT4ZanqFLB+RTvAbT15PG1V3KgjoL
	8SIeXKwgVMG56b8BMxpFRl7ja//Wp6CSh7JzpDNFcycqGX6jfKQQmIpbFcYuoQuXVwWsGJNJzA0
	K4u6mfQgYmauJE4+r8nukI5T6DaiahKjg8qnOgKybza/vsClWFcs5JkVF7kwxj8PnHcScQvQ8z6
	mEq0UkMNI6kHt3iP8Wj8ck0s5QBuXVS9hOpEMfY2oSIlSqkIDT1txvFRTgnwIJ5h14mLyVhj53S
	zMZ2znTqmjE44l9C9kuDdlOScAGLbvap3qqRQQ8J8nHU+Pv5FTA4yzi8u0Iodp185IznhUg/2QC
	icJaFXUkELrnucQ8qm4M4fE7282bLZyiiOXTOGdZ8//AZn6X6bLHFRYP+a8eHM7ATApg7qa0yAZ
	e
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr1512274a12.40.1797955706725;
        Tue, 22 Dec 2026 08:08:26 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:26 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 07/13] wifi: brcmfmac: msgbuf: use compact work items with PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:10 +0100
Message-ID: <20261222160816.946121-8-kudzo51@gmail.com>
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

The compact work items in the data rings of PCIe-IPC firmware have the same
contents as the messages of the older versions, without the message header.
What an item is follows from the ring it is in.

Receive buffers have a 32-bit address, which is enough because the driver
keeps the default DMA mask. For transmit, the firmware has a flag that
rules out the items with a 32-bit address (NO_TXPOST_CWI32), so use the
larger ones. It wants to know their type when a flowring is created. Clear
that request before filling it in, since the slot in the ring may hold an
older message and the driver does not set all of its fields.

The firmware takes packet id 0 for an empty item, so add 1 to the ids of
the receive buffers, as the driver already does for transmit.

The layouts are from bcmmsgbuf.h and the flag from bcmpcie.h of Broadcom's
DHD driver (ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/bus.h         |   2 +
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 226 +++++++++++++-----
 .../broadcom/brcm80211/brcmfmac/msgbuf.h      |   2 +
 .../broadcom/brcm80211/brcmfmac/pcie.c        |   1 +
 4 files changed, 177 insertions(+), 54 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
index 421039759be4..ad37f766a135 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
@@ -124,6 +124,7 @@ struct brcmf_bus_ops {
  * @max_flowrings: maximum number of tx flow rings supported.
  * @max_submissionrings: maximum number of submission rings(h2d) supported.
  * @max_completionrings: maximum number of completion rings(d2h) supported.
+ * @ipc: firmware uses PCIe-IPC, with compact work items in the data rings.
  */
 struct brcmf_bus_msgbuf {
 	struct brcmf_commonring *commonrings[BRCMF_NROF_COMMON_MSGRINGS];
@@ -133,6 +134,7 @@ struct brcmf_bus_msgbuf {
 	u16 max_flowrings;
 	u16 max_submissionrings;
 	u16 max_completionrings;
+	bool ipc;
 };
 
 
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 86e67aaa6432..50b7285819d2 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -232,6 +232,45 @@ struct msgbuf_d2h_mailbox_data {
 	__le32				rsvd0[2];
 };
 
+/*
+ * Compact work items (CWI) of PCIe-IPC firmware, hwa_*_cwi*_t in bcmmsgbuf.h of
+ * Broadcom's DHD driver. They have no message type, each ring has one kind of
+ * item. The firmware takes packet id 0 for an empty item.
+ */
+#define MSGBUF_CWI_IFIDX_MASK			0x1f
+#define MSGBUF_CWI_PRIO_SHIFT			5
+#define MSGBUF_CWI_RX_FLAGS_SHIFT		5
+#define MSGBUF_CWI_TX_FLAGS_SHIFT		1
+
+struct msgbuf_cwi_rx_post {
+	__le32				pktid;
+	__le32				data_buf_addr;
+};
+
+struct msgbuf_cwi_rx_complete {
+	u8				ifidx_flags;
+	u8				data_offset;
+	__le16				data_len;
+	__le32				pktid;
+};
+
+struct msgbuf_cwi_tx_post {
+	__le32				pktid;
+	u8				ifidx_prio;
+	u8				flags;
+	__le16				data_len;
+	struct msgbuf_buf_addr		data_buf_addr;
+	u8				txhdr[ETH_HLEN];
+	__le16				rsvd0;
+};
+
+struct msgbuf_cwi_tx_status {
+	__le32				pktid;
+	__le16				flow_ring_id;
+	u8				ifidx;
+	u8				rsvd0;
+};
+
 struct brcmf_msgbuf_work_item {
 	struct list_head queue;
 	u32 flowid;
@@ -242,6 +281,7 @@ struct brcmf_msgbuf_work_item {
 
 struct brcmf_msgbuf {
 	struct brcmf_pub *drvr;
+	bool ipc;
 
 	struct brcmf_commonring **commonrings;
 	struct brcmf_commonring **flowrings;
@@ -576,13 +616,20 @@ static void brcmf_msgbuf_flowring_next_gen(struct brcmf_msgbuf *msgbuf,
 		   msgbuf->flowring_gen[flowid] + 1);
 }
 
+static u16 brcmf_msgbuf_flowring_itemsize(struct brcmf_msgbuf *msgbuf)
+{
+	return msgbuf->ipc ? BRCMF_H2D_TXFLOWRING_ITEMSIZE_IPC :
+			     BRCMF_H2D_TXFLOWRING_ITEMSIZE;
+}
+
 static void
 brcmf_msgbuf_free_flowring_buf(struct brcmf_msgbuf *msgbuf, u16 flowid)
 {
 	struct brcmf_commonring *commonring = msgbuf->flowrings[flowid];
 	u32 dma_sz;
 
-	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
+	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM *
+		 brcmf_msgbuf_flowring_itemsize(msgbuf);
 	dma_free_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
 			  commonring->buf_addr,
 			  msgbuf->flowring_dma_handle[flowid]);
@@ -664,12 +711,14 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	u32 flowid;
 	dma_addr_t *dma_handle;
 	void *dma_buf;
+	u16 itemsize;
 	u32 dma_sz;
 	u64 address;
 	int err;
 
 	flowid = work->flowid;
-	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
+	itemsize = brcmf_msgbuf_flowring_itemsize(msgbuf);
+	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * itemsize;
 	dma_buf = msgbuf->flowrings[flowid]->buf_addr;
 	if (!dma_buf) {
 		dma_handle = &msgbuf->flowring_dma_handle[flowid];
@@ -683,8 +732,8 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	}
 
 	brcmf_commonring_config(msgbuf->flowrings[flowid],
-				BRCMF_H2D_TXFLOWRING_MAX_ITEM,
-				BRCMF_H2D_TXFLOWRING_ITEMSIZE, dma_buf);
+				BRCMF_H2D_TXFLOWRING_MAX_ITEM, itemsize,
+				dma_buf);
 	atomic_set(&msgbuf->flowrings[flowid]->outstanding_tx, 0);
 
 	commonring = msgbuf->commonrings[BRCMF_H2D_MSGRING_CONTROL_SUBMIT];
@@ -698,6 +747,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	}
 
 	create = (struct msgbuf_tx_flowring_create_req *)ret_ptr;
+	memset(create, 0, sizeof(*create));
 	create->msg.msgtype = MSGBUF_TYPE_FLOW_RING_CREATE;
 	create->msg.ifidx = work->ifidx;
 	create->msg.request_id = 0;
@@ -710,7 +760,10 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	create->flow_ring_addr.high_addr = cpu_to_le32(address >> 32);
 	create->flow_ring_addr.low_addr = cpu_to_le32(address & 0xffffffff);
 	create->max_items = cpu_to_le16(BRCMF_H2D_TXFLOWRING_MAX_ITEM);
-	create->len_item = cpu_to_le16(BRCMF_H2D_TXFLOWRING_ITEMSIZE);
+	create->len_item = cpu_to_le16(itemsize);
+	/* item type instead of flags in PCIe-IPC */
+	if (msgbuf->ipc)
+		create->if_flags = BRCMF_MSGRING_ITEMTYPE_CWI64;
 
 	brcmf_dbg(MSGBUF, "Send Flow Create Req flow ID %d for peer %pM prio %d ifindex %d\n",
 		  flowid, work->da, create->tid, work->ifidx);
@@ -774,6 +827,45 @@ static u32 brcmf_msgbuf_flowring_create(struct brcmf_msgbuf *msgbuf, int ifidx,
 }
 
 
+static void brcmf_msgbuf_fill_tx_post(struct msgbuf_tx_msghdr *tx_msghdr,
+				      struct sk_buff *skb, u8 ifidx, u32 pktid,
+				      dma_addr_t physaddr)
+{
+	u64 address = physaddr;
+
+	tx_msghdr->msg.msgtype = MSGBUF_TYPE_TX_POST;
+	tx_msghdr->msg.request_id = cpu_to_le32(pktid + 1);
+	tx_msghdr->msg.ifidx = ifidx;
+	tx_msghdr->flags = BRCMF_MSGBUF_PKT_FLAGS_FRAME_802_3;
+	tx_msghdr->flags |= (skb->priority & 0x07) <<
+			    BRCMF_MSGBUF_PKT_FLAGS_PRIO_SHIFT;
+	tx_msghdr->seg_cnt = 1;
+	memcpy(tx_msghdr->txhdr, skb->data, ETH_HLEN);
+	tx_msghdr->data_len = cpu_to_le16(skb->len - ETH_HLEN);
+	tx_msghdr->data_buf_addr.high_addr = cpu_to_le32(address >> 32);
+	tx_msghdr->data_buf_addr.low_addr = cpu_to_le32(address & 0xffffffff);
+	tx_msghdr->metadata_buf_len = 0;
+	tx_msghdr->metadata_buf_addr.high_addr = 0;
+	tx_msghdr->metadata_buf_addr.low_addr = 0;
+}
+
+static void brcmf_msgbuf_fill_tx_cwi(struct msgbuf_cwi_tx_post *cwi,
+				     struct sk_buff *skb, u8 ifidx, u32 pktid,
+				     dma_addr_t physaddr)
+{
+	cwi->pktid = cpu_to_le32(pktid + 1);
+	cwi->ifidx_prio = (ifidx & MSGBUF_CWI_IFIDX_MASK) |
+			  (skb->priority & 0x07) << MSGBUF_CWI_PRIO_SHIFT;
+	cwi->flags = BRCMF_MSGBUF_PKT_FLAGS_FRAME_802_3 <<
+		     MSGBUF_CWI_TX_FLAGS_SHIFT;
+	cwi->data_len = cpu_to_le16(skb->len - ETH_HLEN);
+	cwi->data_buf_addr.low_addr = cpu_to_le32(lower_32_bits(physaddr));
+	cwi->data_buf_addr.high_addr = cpu_to_le32(upper_32_bits(physaddr));
+	memcpy(cwi->txhdr, skb->data, ETH_HLEN);
+	cwi->rsvd0 = 0;
+}
+
+
 static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 {
 	struct brcmf_flowring *flow = msgbuf->flow;
@@ -784,8 +876,7 @@ static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 	struct sk_buff *skb;
 	dma_addr_t physaddr;
 	u32 pktid;
-	struct msgbuf_tx_msghdr *tx_msghdr;
-	u64 address;
+	u8 ifidx;
 
 	commonring = msgbuf->flowrings[flowid];
 	if (!brcmf_commonring_write_available(commonring))
@@ -820,24 +911,13 @@ static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 		}
 		count++;
 
-		tx_msghdr = (struct msgbuf_tx_msghdr *)ret_ptr;
-
-		tx_msghdr->msg.msgtype = MSGBUF_TYPE_TX_POST;
-		tx_msghdr->msg.request_id = cpu_to_le32(pktid + 1);
-		tx_msghdr->msg.ifidx = brcmf_flowring_ifidx_get(flow, flowid);
-		tx_msghdr->flags = BRCMF_MSGBUF_PKT_FLAGS_FRAME_802_3;
-		tx_msghdr->flags |= (skb->priority & 0x07) <<
-				    BRCMF_MSGBUF_PKT_FLAGS_PRIO_SHIFT;
-		tx_msghdr->seg_cnt = 1;
-		memcpy(tx_msghdr->txhdr, skb->data, ETH_HLEN);
-		tx_msghdr->data_len = cpu_to_le16(skb->len - ETH_HLEN);
-		address = (u64)physaddr;
-		tx_msghdr->data_buf_addr.high_addr = cpu_to_le32(address >> 32);
-		tx_msghdr->data_buf_addr.low_addr =
-			cpu_to_le32(address & 0xffffffff);
-		tx_msghdr->metadata_buf_len = 0;
-		tx_msghdr->metadata_buf_addr.high_addr = 0;
-		tx_msghdr->metadata_buf_addr.low_addr = 0;
+		ifidx = brcmf_flowring_ifidx_get(flow, flowid);
+		if (msgbuf->ipc)
+			brcmf_msgbuf_fill_tx_cwi(ret_ptr, skb, ifidx, pktid,
+						 physaddr);
+		else
+			brcmf_msgbuf_fill_tx_post(ret_ptr, skb, ifidx, pktid,
+						  physaddr);
 		atomic_inc(&commonring->outstanding_tx);
 		if (count >= BRCMF_MSGBUF_TX_FLUSH_CNT2) {
 			brcmf_commonring_write_complete(commonring);
@@ -958,16 +1038,26 @@ static void
 brcmf_msgbuf_process_txstatus(struct brcmf_msgbuf *msgbuf, void *buf)
 {
 	struct brcmf_commonring *commonring;
+	struct msgbuf_cwi_tx_status *cwi;
 	struct msgbuf_tx_status *tx_status;
 	u32 idx;
 	struct sk_buff *skb;
 	u16 flow_ring_id;
 	u16 flowid;
 	u16 gen = 0;
+	u8 ifidx;
 
-	tx_status = (struct msgbuf_tx_status *)buf;
-	idx = le32_to_cpu(tx_status->msg.request_id) - 1;
-	flow_ring_id = le16_to_cpu(tx_status->compl_hdr.flow_ring_id);
+	if (msgbuf->ipc) {
+		cwi = buf;
+		idx = le32_to_cpu(cwi->pktid) - 1;
+		flow_ring_id = le16_to_cpu(cwi->flow_ring_id);
+		ifidx = cwi->ifidx;
+	} else {
+		tx_status = (struct msgbuf_tx_status *)buf;
+		idx = le32_to_cpu(tx_status->msg.request_id) - 1;
+		flow_ring_id = le16_to_cpu(tx_status->compl_hdr.flow_ring_id);
+		ifidx = tx_status->msg.ifidx;
+	}
 	if (idx < msgbuf->tx_pktids->array_size)
 		gen = msgbuf->tx_pktids->array[idx].gen;
 	skb = brcmf_msgbuf_get_pktid(msgbuf->drvr->bus_if->dev,
@@ -976,8 +1066,8 @@ brcmf_msgbuf_process_txstatus(struct brcmf_msgbuf *msgbuf, void *buf)
 		return;
 
 	if (!brcmf_msgbuf_get_flowid(msgbuf, flow_ring_id, &flowid)) {
-		brcmf_txfinalize(brcmf_get_ifp(msgbuf->drvr, tx_status->msg.ifidx),
-				 skb, false);
+		brcmf_txfinalize(brcmf_get_ifp(msgbuf->drvr, ifidx), skb,
+				 false);
 		return;
 	}
 
@@ -987,8 +1077,7 @@ brcmf_msgbuf_process_txstatus(struct brcmf_msgbuf *msgbuf, void *buf)
 	if (gen == READ_ONCE(msgbuf->flowring_gen[flowid]))
 		atomic_dec(&commonring->outstanding_tx);
 
-	brcmf_txfinalize(brcmf_get_ifp(msgbuf->drvr, tx_status->msg.ifidx),
-			 skb, true);
+	brcmf_txfinalize(brcmf_get_ifp(msgbuf->drvr, ifidx), skb, true);
 }
 
 
@@ -1001,6 +1090,7 @@ static u32 brcmf_msgbuf_rxbuf_data_post(struct brcmf_msgbuf *msgbuf, u32 count)
 	u16 alloced;
 	u32 pktlen;
 	dma_addr_t physaddr;
+	struct msgbuf_cwi_rx_post *cwi;
 	struct msgbuf_rx_bufpost *rx_bufpost;
 	u64 address;
 	u32 pktid;
@@ -1016,9 +1106,6 @@ static u32 brcmf_msgbuf_rxbuf_data_post(struct brcmf_msgbuf *msgbuf, u32 count)
 	}
 
 	for (i = 0; i < alloced; i++) {
-		rx_bufpost = (struct msgbuf_rx_bufpost *)ret_ptr;
-		memset(rx_bufpost, 0, sizeof(*rx_bufpost));
-
 		skb = brcmu_pkt_buf_get_skb(BRCMF_MSGBUF_MAX_PKT_SIZE);
 
 		if (skb == NULL) {
@@ -1037,6 +1124,17 @@ static u32 brcmf_msgbuf_rxbuf_data_post(struct brcmf_msgbuf *msgbuf, u32 count)
 			break;
 		}
 
+		if (msgbuf->ipc) {
+			cwi = ret_ptr;
+			cwi->pktid = cpu_to_le32(pktid + 1);
+			cwi->data_buf_addr = cpu_to_le32((u32)physaddr);
+			ret_ptr += brcmf_commonring_len_item(commonring);
+			continue;
+		}
+
+		rx_bufpost = (struct msgbuf_rx_bufpost *)ret_ptr;
+		memset(rx_bufpost, 0, sizeof(*rx_bufpost));
+
 		if (msgbuf->rx_metadata_offset) {
 			address = (u64)physaddr;
 			rx_bufpost->metadata_buf_len =
@@ -1239,21 +1337,33 @@ static void
 brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 {
 	struct brcmf_pub *drvr = msgbuf->drvr;
+	struct msgbuf_cwi_rx_complete *cwi;
 	struct msgbuf_rx_complete *rx_complete;
 	struct sk_buff *skb;
 	u16 data_offset;
 	u16 buflen;
 	u16 flags;
 	u32 idx;
+	u8 ifidx;
 	struct brcmf_if *ifp;
 
 	brcmf_msgbuf_update_rxbufpost_count(msgbuf, 1);
 
-	rx_complete = (struct msgbuf_rx_complete *)buf;
-	data_offset = le16_to_cpu(rx_complete->data_offset);
-	buflen = le16_to_cpu(rx_complete->data_len);
-	idx = le32_to_cpu(rx_complete->msg.request_id);
-	flags = le16_to_cpu(rx_complete->flags);
+	if (msgbuf->ipc) {
+		cwi = buf;
+		data_offset = cwi->data_offset;
+		buflen = le16_to_cpu(cwi->data_len);
+		idx = le32_to_cpu(cwi->pktid) - 1;
+		flags = cwi->ifidx_flags >> MSGBUF_CWI_RX_FLAGS_SHIFT;
+		ifidx = cwi->ifidx_flags & MSGBUF_CWI_IFIDX_MASK;
+	} else {
+		rx_complete = (struct msgbuf_rx_complete *)buf;
+		data_offset = le16_to_cpu(rx_complete->data_offset);
+		buflen = le16_to_cpu(rx_complete->data_len);
+		idx = le32_to_cpu(rx_complete->msg.request_id);
+		flags = le16_to_cpu(rx_complete->flags);
+		ifidx = rx_complete->msg.ifidx;
+	}
 
 	skb = brcmf_msgbuf_get_pktid(msgbuf->drvr->bus_if->dev,
 				     msgbuf->rx_pktids, idx);
@@ -1281,10 +1391,9 @@ brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 		return;
 	}
 
-	ifp = brcmf_get_ifp(msgbuf->drvr, rx_complete->msg.ifidx);
+	ifp = brcmf_get_ifp(msgbuf->drvr, ifidx);
 	if (!ifp || !ifp->ndev) {
-		bphy_err(drvr, "Received pkt for invalid ifidx %d\n",
-			 rx_complete->msg.ifidx);
+		bphy_err(drvr, "Received pkt for invalid ifidx %d\n", ifidx);
 		brcmu_pkt_buf_free_skb(skb);
 		return;
 	}
@@ -1445,9 +1554,21 @@ static void brcmf_msgbuf_process_msgtype(struct brcmf_msgbuf *msgbuf, void *buf)
 }
 
 
-static void brcmf_msgbuf_process_rx(struct brcmf_msgbuf *msgbuf,
-				    struct brcmf_commonring *commonring)
+static void brcmf_msgbuf_process_item(struct brcmf_msgbuf *msgbuf, u32 ring,
+				      void *buf)
 {
+	/* compact work items have no message type */
+	if (msgbuf->ipc && ring == BRCMF_D2H_MSGRING_RX_COMPLETE)
+		brcmf_msgbuf_process_rx_complete(msgbuf, buf);
+	else if (msgbuf->ipc && ring == BRCMF_D2H_MSGRING_TX_COMPLETE)
+		brcmf_msgbuf_process_txstatus(msgbuf, buf);
+	else
+		brcmf_msgbuf_process_msgtype(msgbuf, buf);
+}
+
+static void brcmf_msgbuf_process_rx(struct brcmf_msgbuf *msgbuf, u32 ring)
+{
+	struct brcmf_commonring *commonring = msgbuf->commonrings[ring];
 	void *buf;
 	u16 count;
 	u16 processed;
@@ -1459,8 +1580,8 @@ static void brcmf_msgbuf_process_rx(struct brcmf_msgbuf *msgbuf,
 
 	processed = 0;
 	while (count) {
-		brcmf_msgbuf_process_msgtype(msgbuf,
-					     buf + msgbuf->rx_dataoffset);
+		brcmf_msgbuf_process_item(msgbuf, ring,
+					  buf + msgbuf->rx_dataoffset);
 		buf += brcmf_commonring_len_item(commonring);
 		processed++;
 		if (processed == BRCMF_MSGBUF_UPDATE_RX_PTR_THRS) {
@@ -1483,16 +1604,12 @@ int brcmf_proto_msgbuf_rx_trigger(struct device *dev)
 	struct brcmf_pub *drvr = bus_if->drvr;
 	struct brcmf_msgbuf *msgbuf = (struct brcmf_msgbuf *)drvr->proto->pd;
 	struct brcmf_commonring *commonring;
-	void *buf;
 	u32 flowid;
 	int qlen;
 
-	buf = msgbuf->commonrings[BRCMF_D2H_MSGRING_RX_COMPLETE];
-	brcmf_msgbuf_process_rx(msgbuf, buf);
-	buf = msgbuf->commonrings[BRCMF_D2H_MSGRING_TX_COMPLETE];
-	brcmf_msgbuf_process_rx(msgbuf, buf);
-	buf = msgbuf->commonrings[BRCMF_D2H_MSGRING_CONTROL_COMPLETE];
-	brcmf_msgbuf_process_rx(msgbuf, buf);
+	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_RX_COMPLETE);
+	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_TX_COMPLETE);
+	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_CONTROL_COMPLETE);
 
 	for_each_set_bit(flowid, msgbuf->txstatus_done_map,
 			 msgbuf->max_flowrings) {
@@ -1700,6 +1817,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 		goto fail;
 
 	msgbuf->drvr = drvr;
+	msgbuf->ipc = if_msgbuf->ipc;
 	msgbuf->ioctbuf = dma_alloc_coherent(drvr->bus_if->dev,
 					     BRCMF_TX_IOCTL_MAX_MSG_SIZE,
 					     &msgbuf->ioctbuf_handle,
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
index 48a67e62c1ab..ffade1b4b4d7 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
@@ -27,10 +27,12 @@
 #define BRCMF_H2D_MSGRING_RXPOST_SUBMIT_ITEMSIZE_IPC	8
 #define BRCMF_D2H_MSGRING_TX_COMPLETE_ITEMSIZE_IPC	8
 #define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE_IPC	8
+#define BRCMF_H2D_TXFLOWRING_ITEMSIZE_IPC		32
 
 /* format of the work items in a ring of PCIe-IPC firmware */
 #define BRCMF_MSGRING_ITEMTYPE_LEGACY			0
 #define BRCMF_MSGRING_ITEMTYPE_CWI32			1
+#define BRCMF_MSGRING_ITEMTYPE_CWI64			2
 
 #define BRCMF_MSGBUF_MAX_PKT_SIZE			2048
 
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 07e788f14e3d..cc4bde5236b5 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3070,6 +3070,7 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 	bus->msgbuf->rx_dataoffset = devinfo->shared.rx_dataoffset;
 	bus->msgbuf->max_rxbufpost = devinfo->shared.max_rxbufpost;
 	bus->msgbuf->max_flowrings = devinfo->shared.max_flowrings;
+	bus->msgbuf->ipc = devinfo->ipc;
 
 	init_waitqueue_head(&devinfo->mbdata_resp_wait);
 
-- 
2.56.1

