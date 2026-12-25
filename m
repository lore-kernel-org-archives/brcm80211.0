Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216310;
	b=p+FWCtiQ2WXUWMIrAPlMqE83v1SNrRsu01YhcFjiBa0X49hnQEn04r+eqsHbfFFEtyLP
	 M8Z3oNwk5QHZd6u2YtuABJPINmWnuAw/KGUROxy8MNlnMNU5w3M7+4iKYKs1JRm4FDLOY
	 SZeU/DqH2KPaxS58oL3Gd5QLENlYrc7/xVXPbz5blHS8UF42G+Ml194JhAda99+tAiGle
	 v5YzyjmZReANi9XAIlRWBLFE7XPT7EwZ2fpXr1XUU2UnfHawKGGvgEX8/8eEGbKRhR0XA
	 II2oeChMgE4pl4mTTu1K6Y0bPu0HyHzhMUK8GVGTxis6xQvicb7EYwb9D7lfsOJbnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216310;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dfhKVsz16UkT6n3TRE5WW/hPAZXdjMgtThYVbge0LXs=;
	b=aY9ccTRzm9fwL5NMuVbYhq3BunMDGeKU8q/Bz9T13saG+i/ZYPkVxMNJKdzi/HENIUUm
	 AC0NzAfj06iwzd+rzVTSweuEkPuC74Jv1RPoIvmJdrd9LvmXcjGpVtnj0DNzwaPTXcE/n
	 Xv3kNrwv3dDZV18Qi/dDE95Y5WnwuixJk6ie02/gZPJpUgakO9tj8QM2ZNdcu9yLJ/QwI
	 9fcFL2mrzpqwZCuYNmWdooM0CFdB1hIoHwd3Fi0kmV/a+JWslZW9XZ7CZhraoSydIXlZ8
	 cRJ5wiW8d9WfGmM66ALFTMSqMLVCmzBrQGrI6OmJjc5L6ISm5CNTKtkfEWugLQOIPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wfXx3tro;
	arc=none smtp.remote-ip=91.218.175.73
Received: from out-73.mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E14606A31A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wfXx3tro
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=z+0i4vlLl5jcgsa3zksJlKfw+40L+0EbXSeXJARbZpI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216308; v=1; x=1798821108;
 b=wfXx3troiAekWUJqmk4z/QyWtdTiSYKTanNbQrZm3tmuXj4zsK9X5JwvhH3dpPLQIK+w5+RU
 /48LOldNw0/p4sYj+gmhM7izhodVPnOFlFzEs42TW8ymW9Ir0CNYpXsZHkZKmez9O0qVrcxIxM6
 JplUnNZdPudVkIahqo3i3Foc=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c12a1b51f9eda557;
	Fri, 25 Dec 2026 16:31:48 +0000
X-Mizu-Trace-ID: c12a1b51f9eda557
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 09/15] wifi: brcmfmac: msgbuf: use separate packet ids for received data
Date: Fri, 25 Dec 2026 17:30:57 +0100
Message-ID: <20261225163108.685822-10-luka.gejak@linux.dev>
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

The buffers for received data share their packet ids with those for
events and responses. The firmware of the BCM4390 asks for several
thousand buffers, which leaves no ids for the others. It also traps when
an id is out of range. The limit is 8192 for received data, but it is
lower for the control ring. The id 0 is not valid either, but it is used
when the search for a free id starts again.

Give received data a pool of its own, reduce the shared one to 1024 ids,
and start the search again at 1. Release the id of a completed buffer
before posting its replacement, so that the pool only needs one id for
each buffer, and lower the threshold for posting when the firmware asks
for fewer buffers than that. Use kvcalloc() because the pools can be
large and are not used for DMA.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 42 +++++++++++++------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 0df23f35773a..82cdaf201cdc 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -51,7 +51,9 @@
 #define MSGBUF_TYPE_D2H_MAILBOX_DATA		0x24
 
 #define NR_TX_PKTIDS				2048
-#define NR_RX_PKTIDS				2048
+/* control and event messages get 1024 ids, received data up to 8192 */
+#define NR_RX_CTRL_PKTIDS			1024
+#define NR_RXDATA_PKTIDS_MAX			8192
 
 #define BRCMF_IOCTL_REQ_PKTID			0xFFFE
 
@@ -279,6 +281,7 @@ struct brcmf_msgbuf {
 
 	struct brcmf_msgbuf_pktids *tx_pktids;
 	struct brcmf_msgbuf_pktids *rx_pktids;
+	struct brcmf_msgbuf_pktids *rxdata_pktids;
 	struct brcmf_flowring *flow;
 
 	struct workqueue_struct *txflow_wq;
@@ -316,13 +319,13 @@ brcmf_msgbuf_init_pktids(u32 nr_array_entries,
 	struct brcmf_msgbuf_pktid *array;
 	struct brcmf_msgbuf_pktids *pktids;
 
-	array = kzalloc_objs(*array, nr_array_entries);
+	array = kvcalloc(nr_array_entries, sizeof(*array), GFP_KERNEL);
 	if (!array)
 		return NULL;
 
 	pktids = kzalloc_obj(*pktids);
 	if (!pktids) {
-		kfree(array);
+		kvfree(array);
 		return NULL;
 	}
 	pktids->array = array;
@@ -356,8 +359,9 @@ brcmf_msgbuf_alloc_pktid(struct device *dev,
 	count = 0;
 	do {
 		(*idx)++;
+		/* the firmware takes packet id 0 for an invalid one */
 		if (*idx == pktids->array_size)
-			*idx = 0;
+			*idx = 1;
 		if (array[*idx].allocated.counter == 0)
 			if (atomic_cmpxchg(&array[*idx].allocated, 0, 1) == 0)
 				break;
@@ -429,7 +433,7 @@ brcmf_msgbuf_release_array(struct device *dev,
 		count++;
 	} while (count < pktids->array_size);
 
-	kfree(array);
+	kvfree(array);
 	kfree(pktids);
 }
 
@@ -439,6 +443,9 @@ static void brcmf_msgbuf_release_pktids(struct brcmf_msgbuf *msgbuf)
 	if (msgbuf->rx_pktids)
 		brcmf_msgbuf_release_array(msgbuf->drvr->bus_if->dev,
 					   msgbuf->rx_pktids);
+	if (msgbuf->rxdata_pktids)
+		brcmf_msgbuf_release_array(msgbuf->drvr->bus_if->dev,
+					   msgbuf->rxdata_pktids);
 	if (msgbuf->tx_pktids)
 		brcmf_msgbuf_release_array(msgbuf->drvr->bus_if->dev,
 					   msgbuf->tx_pktids);
@@ -1008,7 +1015,7 @@ static u32 brcmf_msgbuf_rxbuf_data_post(struct brcmf_msgbuf *msgbuf, u32 count)
 
 		pktlen = skb->len;
 		if (brcmf_msgbuf_alloc_pktid(msgbuf->drvr->bus_if->dev,
-					     msgbuf->rx_pktids, skb, 0,
+					     msgbuf->rxdata_pktids, skb, 0,
 					     &physaddr, &pktid)) {
 			dev_kfree_skb_any(skb);
 			bphy_err(drvr, "No PKTID available !!\n");
@@ -1070,9 +1077,12 @@ brcmf_msgbuf_rxbuf_data_fill(struct brcmf_msgbuf *msgbuf)
 static void
 brcmf_msgbuf_update_rxbufpost_count(struct brcmf_msgbuf *msgbuf, u16 rxcnt)
 {
+	/* keep the threshold within the pool so a small pool still refills */
+	u32 threshold = min(msgbuf->max_rxbufpost,
+			    BRCMF_MSGBUF_RXBUFPOST_THRESHOLD);
+
 	msgbuf->rxbufpost -= rxcnt;
-	if (msgbuf->rxbufpost <= (msgbuf->max_rxbufpost -
-				  BRCMF_MSGBUF_RXBUFPOST_THRESHOLD))
+	if (msgbuf->rxbufpost <= msgbuf->max_rxbufpost - threshold)
 		brcmf_msgbuf_rxbuf_data_fill(msgbuf);
 }
 
@@ -1226,8 +1236,6 @@ brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 	u32 idx;
 	struct brcmf_if *ifp;
 
-	brcmf_msgbuf_update_rxbufpost_count(msgbuf, 1);
-
 	rx_complete = (struct msgbuf_rx_complete *)buf;
 	data_offset = le16_to_cpu(rx_complete->data_offset);
 	buflen = le16_to_cpu(rx_complete->data_len);
@@ -1235,7 +1243,8 @@ brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 	flags = le16_to_cpu(rx_complete->flags);
 
 	skb = brcmf_msgbuf_get_pktid(msgbuf->drvr->bus_if->dev,
-				     msgbuf->rx_pktids, idx);
+				     msgbuf->rxdata_pktids, idx);
+	brcmf_msgbuf_update_rxbufpost_count(msgbuf, 1);
 	if (!skb)
 		return;
 
@@ -1717,7 +1726,8 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 		goto fail;
 
 	msgbuf->rx_dataoffset = if_msgbuf->rx_dataoffset;
-	msgbuf->max_rxbufpost = if_msgbuf->max_rxbufpost;
+	msgbuf->max_rxbufpost = min(if_msgbuf->max_rxbufpost,
+				    NR_RXDATA_PKTIDS_MAX - 1);
 
 	msgbuf->max_ioctlrespbuf = BRCMF_MSGBUF_MAX_IOCTLRESPBUF_POST;
 	msgbuf->max_eventbuf = BRCMF_MSGBUF_MAX_EVENTBUF_POST;
@@ -1726,11 +1736,17 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 						     DMA_TO_DEVICE);
 	if (!msgbuf->tx_pktids)
 		goto fail;
-	msgbuf->rx_pktids = brcmf_msgbuf_init_pktids(NR_RX_PKTIDS,
+	msgbuf->rx_pktids = brcmf_msgbuf_init_pktids(NR_RX_CTRL_PKTIDS,
 						     DMA_BIDIRECTIONAL);
 	if (!msgbuf->rx_pktids)
 		goto fail;
 
+	msgbuf->rxdata_pktids =
+		brcmf_msgbuf_init_pktids(msgbuf->max_rxbufpost + 1,
+					 DMA_FROM_DEVICE);
+	if (!msgbuf->rxdata_pktids)
+		goto fail;
+
 	msgbuf->flow = brcmf_flowring_attach(drvr->bus_if->dev,
 					     if_msgbuf->max_flowrings);
 	if (!msgbuf->flow)
-- 
2.56.1

