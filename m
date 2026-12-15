Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345858;
	b=hMIupYHzIPrYVLRMVcLoW180Z+L7bQ8wKzwtwFhEjtNQDysrJvZ5UmerCEkAkbnINCnV
	 rjKlbkZ12vaSOO/d0CSWXuOU3tjoZibUW5/dRVfAN0NU3320Hd5kXVEaOf8Kkl/5y5nvV
	 tXTGVpJNAkMwxwQyge62lYxw+weK7aAkll5mn5duadjY4a//7JNjG86TQR/mFaWkgeB/E
	 aM73ljYj0BeDpL6DtbTgb0q8YUubB90tbWv5/a6qMcfqOYwXlDMEP8qkZ8sQV7IeDsm3Y
	 RIGd5ESEudyDOUEsczMpeCJ0kjboUliraehk5qvjoIcOFe5Xo1Dm6QrxIIMYcpjr1rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
	b=yS0AGsX9+flEnDjGF1uU19LfFVCvqbmR3pvRjapAReW20lXaCa/bj17tLk3sPRbmh79l
	 hqOsXFDcMEDSILHsr9NPP+J1rmgbClxM39mm2tNzDAYoitaiBCjhXiT9HW2N3IiIWDeGB
	 3lVRf8FHkUcAIoaf3/QMqdm1Es6j32uG8kzKf8Tv0HmLR/X8Y5jcCagNuopNG1UCBpzjj
	 Ijww44dDVhTxpZGBORKVER/6wDbGBzhZmSqFV/8IOAShGZ9mD/OF+3Bccljg0JFQMQPCg
	 bnlmcdSiJt5jErrrn0OgPiKvmtReCA+k3Ze0gNxXhMasCX4c19Vrbfmur1v+1l3C3Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbNdVWZ5;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C67606A329
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C67606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbNdVWZ5
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso1550200a12.0
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 06:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345857; x=1797950657; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
        b=cbNdVWZ5LVIjCoFOIHg790bwfrUN0aMDTPdS2fDlXK/lDfbKG3zyWqxP5FL5gczbGb
         zCMGz1F3zMCmAkMKU7hNINIT2EZPHJ6tC249II0OcOYcwnzO3qHOyfLFgaaFit55YWwl
         BCLzpHVD8OVe42wxe0HDCB6OKmMVPl+iVVcCMPsYF8MyOVaZk90wrLT1vQwpfusMsNAD
         OuMvnyu0O1b7KbMnIr0kXASq9/1FASUk90JOvPfv3QGZBv3oXLnbjC23Vz8VouM3wcPP
         2DaSOneLxV9yDdaBK++FkjhB1OdrMWo2xKKmhHMtCUIeFjMl4rMxzCS435cfmlhCCucd
         LNCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345857; x=1797950657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PizJcYltJKCtxUYrn8oifBiGCcFQeqqdDwmUclQ7OFM=;
        b=KyRcX5B0nrDExXDJU2+s550HtcPmHY3dyAeyED6QYaDNnIQ1X4KpYXqrbRAm22qy8S
         +bkW4RVy1G3iiT88+tdMHgu9n4lKUp+Y8WXRnmmVB/hek72SlKX8LuV65McG6DC+9uFy
         DOOi+v/h9xtdy3JuJbNslIxzWeSDVIjbIQSLjB9ag2s3zHN6tvNFAITgGilIDFdxH+Yw
         UwGz/U9pxeyTOIsi2iC1b5fbsYZznaASOhMNTtIop300QyY64VlAnY+o1u8F/abF3sco
         VBuQQHCxox8dGsODfRebiyiLxyqqYyizInnmpZPH1AY9dIcSx6UWZ6QItd+r3tWTwzcQ
         RqGQ==
X-Forwarded-Encrypted: i=1; AL+hErFU7Z/780grja5SFyq30VFKHcfDX1KcHiZEH2ywC6c+9kO4yNQP+QreEDP+vx7TuogAgs6o0cXcXjU=@lists.linux.dev
X-Gm-Message-State: AB4q+uENmSta5rfCiKJsr3s1Mp3sWODaZziAwwrUkQzOYcsPBDBXl7wg
	3+JddinvF2XBOt7c1HTgyM4P9SfNtinDXB14Py6heIR8splKOEjvU0rq
X-Gm-Gg: AZFdTZfFrjkNu64+0p6V4G70biVT5pb4OSgtO8DSeplHunekpAi1ZZguYnYJj30264N
	bVhJhfAURdUHq2P17ZnZofYoqg/KHwUK0zaBUC2d5iDD7orW6oTXWLGD6UZG2QX4RgRxDtky2ch
	2LnxOTntCQUzMn0tEmrw3NWrGQTSyQ1c1Ohp4goeheEAAM1gvpvBrXoZX8n4gvovdum638mY/TF
	gmLa8Ftf28IVPZ7TDHyl1s2evEKHao6Tj8NBx8gX2clu9W1lc/U7ebHsNOzVytyMHta/l29QFFU
	1xixM6pd2Mks8ISN8oentH9sM47MVTaPyJfu4JFM7w2RHKW6qGKAyxHtY6HNET4slRW/eGelzdf
	zdYVcnjTdV5g294TDmFoPq5YXkQKuRkOlyAFvotqE9AL6f6qBMGKAJobqsFv1a7oA0V4CQtW1w2
	U90IIzmYtHOKwUaBALQuoF3/bIO4XstgKKVW45zWwhZt4+aoEEsOxDQbS5KqxUA30IQ4s/6htOF
	5Ag0+//1zHd8UPEwuvUGnkMMgbAiLy6DIWqfyTlxMGWOhwOd03gA/wNKEltAq6dDE8PRgwjyJLX
	LFLIFPJNFg8o4Veqfl1D/V4eZ5WodDhznTug6toHgW+9iOAA5Gh3iVC6LqtXEpydVFB/gF3RaOW
	T
X-Received: by 2002:a05:6402:d09:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6c7c6793187mr1993008a12.10.1797345856570;
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm782772a12.28.2026.12.15.06.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 1/2] wifi: brcmfmac: let only one caller delete a flowring
Date: Tue, 15 Dec 2026 15:44:11 +0100
Message-ID: <20261215144412.31778-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-1-kudzo51@gmail.com>
References: <20261215144412.31778-1-kudzo51@gmail.com>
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

brcmf_flowring_delete_peer() and brcmf_flowring_configure_addr_mode()
check that a ring is open, and brcmf_msgbuf_delete_flowring() then
marks it RING_CLOSING and submits a delete for it. The first runs from
the firmware event worker, which does not hold the wiphy lock, and the
second from cfg80211 operations, so the two can run at the same time.
Both can find the ring open before either marks it, and both submit a
delete. If both deletes complete successfully,
brcmf_msgbuf_remove_flowring() runs twice for the flowid: it frees the
DMA buffer of the ring again or, if the flowid has gone to a new ring
in between, frees the buffer of that ring and deletes it; if the second
fails, brcmf_flowring_delete() still takes away the ring that has the
flowid by then. The callers also read hash[] and rings[] while a delete
response, handled in the IRQ thread, can free the ring they look at.

Add a lock for hash[] and rings[]. A ring is added and taken away under
it, and the callers that delete rings find an open ring and claim it
under it in one step, with a new flag. Only the caller that claims a
ring submits its delete, and the ring stays valid until then: a delete
response, or brcmf_msgbuf_delete_flowring() when it cannot submit the
delete, frees a ring only after it was claimed, and a creation that
fails or is refused frees a ring that was never open.
brcmf_flowring_detach() still deletes every ring at teardown without a
claim; the bus is down by then, so it submits no delete, and the event
worker and the interfaces that use flowrings are gone. A ring is still
marked RING_CLOSING only in brcmf_msgbuf_delete_flowring(), under the
lock of the commonring, which txflow holds while it reads the status
and posts from the ring.

Other readers of rings[], the TX path and txflow among them, still go
without the lock; this patch is only about deleting rings.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/flowring.c    | 75 +++++++++++++++----
 .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
 2 files changed, 64 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..f03d0c68d67e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -100,8 +100,8 @@ u32 brcmf_flowring_lookup(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 }
 
 
-u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
-			  u8 prio, u8 ifidx)
+static u32 __brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
+				   u8 prio, u8 ifidx)
 {
 	struct brcmf_flowring_ring *ring;
 	struct brcmf_flowring_hash *hash;
@@ -165,6 +165,21 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 }
 
 
+u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
+			  u8 prio, u8 ifidx)
+{
+	unsigned long flags;
+	u32 flowid;
+
+	/* the new ring goes into hash[] and rings[] as a whole */
+	spin_lock_irqsave(&flow->table_lock, flags);
+	flowid = __brcmf_flowring_create(flow, da, prio, ifidx);
+	spin_unlock_irqrestore(&flow->table_lock, flags);
+
+	return flowid;
+}
+
+
 u8 brcmf_flowring_tid(struct brcmf_flowring *flow, u16 flowid)
 {
 	struct brcmf_flowring_ring *ring;
@@ -229,13 +244,17 @@ void brcmf_flowring_delete(struct brcmf_flowring *flow, u16 flowid)
 	struct brcmf_bus *bus_if = dev_get_drvdata(flow->dev);
 	struct brcmf_flowring_ring *ring;
 	struct brcmf_if *ifp;
+	unsigned long flags;
 	u16 hash_idx;
 	u8 ifidx;
 	struct sk_buff *skb;
 
+	spin_lock_irqsave(&flow->table_lock, flags);
 	ring = flow->rings[flowid];
-	if (!ring)
+	if (!ring) {
+		spin_unlock_irqrestore(&flow->table_lock, flags);
 		return;
+	}
 
 	ifidx = brcmf_flowring_ifidx_get(flow, flowid);
 	ifp = brcmf_get_ifp(bus_if->drvr, ifidx);
@@ -245,6 +264,7 @@ void brcmf_flowring_delete(struct brcmf_flowring *flow, u16 flowid)
 	flow->hash[hash_idx].ifidx = BRCMF_FLOWRING_INVALID_IFIDX;
 	eth_zero_addr(flow->hash[hash_idx].mac);
 	flow->rings[flowid] = NULL;
+	spin_unlock_irqrestore(&flow->table_lock, flags);
 
 	skb = skb_dequeue(&ring->skblist);
 	while (skb) {
@@ -365,6 +385,7 @@ struct brcmf_flowring *brcmf_flowring_attach(struct device *dev, u16 nrofrings)
 		flow->nrofrings = nrofrings;
 		flow->dev = dev;
 		spin_lock_init(&flow->block_lock);
+		spin_lock_init(&flow->table_lock);
 		for (i = 0; i < ARRAY_SIZE(flow->addr_mode); i++)
 			flow->addr_mode[i] = ADDR_INDIRECT;
 		for (i = 0; i < ARRAY_SIZE(flow->hash); i++)
@@ -398,6 +419,36 @@ void brcmf_flowring_detach(struct brcmf_flowring *flow)
 }
 
 
+/* If hash entry i is an open ring of ifidx, and of peer unless that is NULL,
+ * that no caller deletes yet, claim it and return true with its flowid. This
+ * is done under table_lock, so only one caller claims a ring and goes on to
+ * delete it, and the ring is not freed while it is looked at. Its status is
+ * left to brcmf_msgbuf_delete_flowring(), which changes it under the lock of
+ * the commonring that txflow holds.
+ */
+static bool brcmf_flowring_claim_entry(struct brcmf_flowring *flow, u32 i,
+				       int ifidx, const u8 *peer, u16 *flowid)
+{
+	struct brcmf_flowring_ring *ring;
+	unsigned long flags;
+	bool claimed = false;
+
+	spin_lock_irqsave(&flow->table_lock, flags);
+	if (flow->hash[i].ifidx == ifidx &&
+	    (!peer || memcmp(flow->hash[i].mac, peer, ETH_ALEN) == 0)) {
+		*flowid = flow->hash[i].flowid;
+		ring = flow->rings[*flowid];
+		if (ring->status == RING_OPEN && !ring->deleting) {
+			ring->deleting = true;
+			claimed = true;
+		}
+	}
+	spin_unlock_irqrestore(&flow->table_lock, flags);
+
+	return claimed;
+}
+
+
 void brcmf_flowring_configure_addr_mode(struct brcmf_flowring *flow, int ifidx,
 					enum proto_addr_mode addr_mode)
 {
@@ -408,12 +459,9 @@ void brcmf_flowring_configure_addr_mode(struct brcmf_flowring *flow, int ifidx,
 
 	if (flow->addr_mode[ifidx] != addr_mode) {
 		for (i = 0; i < ARRAY_SIZE(flow->hash); i++) {
-			if (flow->hash[i].ifidx == ifidx) {
-				flowid = flow->hash[i].flowid;
-				if (flow->rings[flowid]->status != RING_OPEN)
-					continue;
+			if (brcmf_flowring_claim_entry(flow, i, ifidx, NULL,
+						       &flowid))
 				brcmf_msgbuf_delete_flowring(drvr, flowid);
-			}
 		}
 		flow->addr_mode[ifidx] = addr_mode;
 	}
@@ -425,7 +473,6 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 {
 	struct brcmf_bus *bus_if = dev_get_drvdata(flow->dev);
 	struct brcmf_pub *drvr = bus_if->drvr;
-	struct brcmf_flowring_hash *hash;
 	struct brcmf_flowring_tdls_entry *prev;
 	struct brcmf_flowring_tdls_entry *search;
 	u32 i;
@@ -445,14 +492,10 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 		search = search->next;
 	}
 
-	hash = flow->hash;
 	for (i = 0; i < BRCMF_FLOWRING_HASHSIZE; i++) {
-		if ((sta || (memcmp(hash[i].mac, peer, ETH_ALEN) == 0)) &&
-		    (hash[i].ifidx == ifidx)) {
-			flowid = flow->hash[i].flowid;
-			if (flow->rings[flowid]->status == RING_OPEN)
-				brcmf_msgbuf_delete_flowring(drvr, flowid);
-		}
+		if (brcmf_flowring_claim_entry(flow, i, ifidx,
+					       sta ? NULL : peer, &flowid))
+			brcmf_msgbuf_delete_flowring(drvr, flowid);
 	}
 
 	if (search) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
index f3d511f9a3c9..b6ee5899d43e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
@@ -26,6 +26,7 @@ enum ring_status {
 struct brcmf_flowring_ring {
 	u16 hash_id;
 	bool blocked;
+	bool deleting;	/* claimed for deletion, under table_lock */
 	enum ring_status status;
 	struct sk_buff_head skblist;
 };
@@ -39,6 +40,10 @@ struct brcmf_flowring {
 	struct device *dev;
 	struct brcmf_flowring_hash hash[BRCMF_FLOWRING_HASHSIZE];
 	spinlock_t block_lock;
+	/* held to add a ring to hash[] and rings[] or to take it away, and to
+	 * claim a ring to delete
+	 */
+	spinlock_t table_lock;
 	enum proto_addr_mode addr_mode[BRCMF_MAX_IFS];
 	u16 nrofrings;
 	bool tdls_active;
-- 
2.56.1

