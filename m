Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955705;
	b=EdOSLMoPH1RiKtyl2sfS42kGZXb7mYnUdyicsFQnoQJZakW9HfppzXHcUolxTEYkk2SH
	 5vSyrQSdToNWXzcS4yOz94A7wAKOXk+lMlh038GoYVV8+E7xyhoQvYGRgggZERbfx/g7t
	 gRP+XwED1Dg9NjAavy+7ONn6Zo3ALoDj2bKkaCYZHiUsMakPJzQr9hQ0N3ZQZNmEZi1BO
	 zgxDbcm1DACKx66HITANY+aZhhpoPJcrIYa5JMcdlwtceOgloslz3c3+HILQo1bgkV7yr
	 igBOr780N/a5IJkgWpsHyv0O9Of+snzBOMPn4lCfKr5kYla2RRALM9MiIfKEnO1z2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
	b=JKo4Nzozx3TxqdEjYE3XNajfdJBq+pLb7m/BE2CkLXmP6QHc9vwdSXfHFJGhIbhK8VpD
	 Me+GBtuWO+yxy3dOp/zTCU2NvtBa9BgeZRNNbq29MyvA+HMvYb0pXFIjiPRSr3J6G9SmS
	 HI6ILNm7eE2JUb7+WV42jOIEeTTVpWlS3Erakstx/ncKbA8F4vG7ZQWn+CKvFzT/edrF9
	 asceD252fBHnvOlxgiRpd89PUZFZpbUIpk6gCiPi8e37QIw3comMrkCcthC7VOdm/z5NV
	 CCKe6V/KXMR8TzpbAxFrHhXNVk37DywOB2XMxNQ9pmLqCJWi7sPeWpw0lV9qmIQBbGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quTw+x8c;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23C8606A339
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23C8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quTw+x8c
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so906774a12.1
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955703; x=1798560503; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
        b=quTw+x8c9uxDI7Yn6Vc3Hjr+zTu2ng+pDYUibEwx4caW8tYleaMJ4bw8KPHcxb+fVs
         rIkGBaC7VU6YRZLMqGUqWYk3iOwwtbYoHgrF8BmsjtazV621CkMLQ7NRP3ktxShBzuB6
         jP7mUsIrx49h6wkk7A/7iGJUcX+vm4QeaMxFmM7VOsXuNSrCXMXUGS1ZwZyPSOaJ74vT
         vLcYyjtcizsknTP0nNceZf5OPISXcLVp5IMPealirDyjNtxDJUg63y+1ZvNWrR89lxz3
         ne6+qF3+Pj97gWg2AhCNlQtRwgm6YYcEkpbFZs+6MWlaCMiCTJ+kYqBRihUxcOWdBa3s
         0uXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955703; x=1798560503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gGbko+x5VPhcdhQETrHO/Ni5t2YddDIICMQ0k0jD9Sk=;
        b=IH2YWfqNyZ2WSZJNfOlg29jdeCgmUbLS0O2UIoGmWqw4ZYDCw53jMh+OfSIfhmDGAI
         LJM5DYYSuJIRhCfgCbAapHSwpjK/3F/pd1FjxnAfV7JeRp3+2UhejvOCSd84KdN8B6wi
         CCeSVPSBfS/iq5L6rZ/zVMxVe1bWGF87Q2VgsU85f5CWJ4WzgIE8OiIlYTQzA2s4trov
         XuPuz1S3isoowUS4IyyVyyW9chXqQiujZqhtRAl+QtzuIBuWGbZH/MHOdn6snbRoyGo4
         UGkBkPmLFpTCZLac00V4AQCiNF9vPUScU/ur3WWSzZ/8Yq2LgwHrNC/avcCtIvqdLVjs
         8KdA==
X-Forwarded-Encrypted: i=1; AL+hErH1J8BEmVKr+WgaOo5KEQZ5d2hXChXF9kMqzKjjdxAx1dQIUwn3P+TLLrDR2lIcOUDAfYDvK7oaveI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGu41Ea7pVewtXnDUjKGGmzQrCl+4Lft8D/91Z/l1ToaBWb28CV
	HADai7SBdL9GBfTUSKoh5qw6wH18NBPichsv47M+1FR0+58uYjpWug+h
X-Gm-Gg: AZFdTZeNipFGl/HSmlm5q+dMWZWO0LM+0BVZFPbDIlsCndYosrLX1cjYCkezXDj9PYk
	HDO/k3OlVR5VpLBGekjkA9oml8RAIcS6Cpdb9fZakp6Cq4yLoJOLYavyBOLZeUGVUGC6XthGY/u
	g71zIykNTiiWt1eQI/ESfPcRjkAmLICasM1UOBnfd4jCee30mhqHSYl0GhXDf/6yIFZ8PjEEaJL
	/aO+vGp6SLvAJLdCF3WxxcIsGL1rjk2QTi+mrn/ghXo89RZqL4+2A4MhIZiW6tJjnNU9mP7MeZE
	6vy8v0yjwDy/JtMOyB53vh91KCag6sywajBtM3UyOSsA7yY/YXl8yLTFSnuagm4MUxE5/RMNaBc
	tH1+hjRvQZ1mdgvT5EvHg9l6PFbLyHZR2ioRPXf7q9SBT4i+6ZjPiBQwzNQxfj2W3q73nU0IH0z
	AnRKc6mMi30kwbgwJqMV6JJ/tMnsOTo+Tx0C/6xweXNsUND6J5cBOLxh/CKP/nKT+DqTumHtLwv
	5tSeHEpDgGeZQEHoXgpNHew05aS0pRw63ZXUcGqHBeCrJlmgovet0bbykS1OLCgYX8PcAXoeQgT
	xyPmnYcYYymxwg3aub9WTg10mbevtC80vzvlCHcuDta1gA5UhE+ccqXdTqWHGuSWK+vC0i4RkyP
	2Sg+LgmzcpeTC3buuzVO7jg==
X-Received: by 2002:a05:6402:4512:b0:6c8:5196:27fa with SMTP id 4fb4d7f45d1cf-6d2ffabbd7dmr1671546a12.31.1797955702746;
        Tue, 22 Dec 2026 08:08:22 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:22 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 01/13] wifi: brcmfmac: msgbuf: forget the memory of a deleted flowring
Date: Tue, 22 Dec 2026 17:08:04 +0100
Message-ID: <20261222160816.946121-2-kudzo51@gmail.com>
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

The driver frees the memory of a flowring when it deletes the ring, but it
keeps the address. If the flowid is given to a new flowring and the driver
is detached before the worker has allocated memory for that one, the old
memory is freed a second time.

There is also a leak: when the firmware refuses to delete a flowring, the
driver drops the ring without freeing its memory.

Clear the address when the memory is freed, and only free it when the
firmware has confirmed the delete or the bus is down. Otherwise it may
still use the memory, so leave it to the next flowring with this flowid,
also when that one cannot be created, and free what is left when the
driver is detached.

Both were found by reading the code and have not been seen to happen.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Fixes: 3ba066109974 ("brcmfmac: Avoid usage of GFP_ATOMIC.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 58 ++++++++++++++-----
 1 file changed, 42 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 79c1891db597..cc4268965e26 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -578,19 +578,38 @@ static void brcmf_msgbuf_flowring_next_gen(struct brcmf_msgbuf *msgbuf,
 }
 
 static void
-brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+brcmf_msgbuf_free_flowring_buf(struct brcmf_msgbuf *msgbuf, u16 flowid)
 {
+	struct brcmf_commonring *commonring = msgbuf->flowrings[flowid];
 	u32 dma_sz;
-	void *dma_buf;
 
+	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
+	dma_free_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
+			  commonring->buf_addr,
+			  msgbuf->flowring_dma_handle[flowid]);
+	commonring->buf_addr = NULL;
+}
+
+static void
+brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+{
 	brcmf_dbg(MSGBUF, "Removing flowring %d\n", flowid);
 	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 
-	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
-	dma_buf = msgbuf->flowrings[flowid]->buf_addr;
-	dma_free_coherent(msgbuf->drvr->bus_if->dev, dma_sz, dma_buf,
-			  msgbuf->flowring_dma_handle[flowid]);
+	brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
+
+	brcmf_flowring_delete(msgbuf->flow, flowid);
+}
 
+/*
+ * Drop a flowring although the firmware has not confirmed that it is deleted.
+ * It may still use the memory, so leave that to the next flowring with this
+ * flowid.
+ */
+static void
+brcmf_msgbuf_drop_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
+{
+	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 	brcmf_flowring_delete(msgbuf->flow, flowid);
 }
 
@@ -644,6 +663,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	struct brcmf_commonring *commonring;
 	void *ret_ptr;
 	u32 flowid;
+	dma_addr_t *dma_handle;
 	void *dma_buf;
 	u32 dma_sz;
 	u64 address;
@@ -651,9 +671,12 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 
 	flowid = work->flowid;
 	dma_sz = BRCMF_H2D_TXFLOWRING_MAX_ITEM * BRCMF_H2D_TXFLOWRING_ITEMSIZE;
-	dma_buf = dma_alloc_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
-				     &msgbuf->flowring_dma_handle[flowid],
-				     GFP_KERNEL);
+	dma_buf = msgbuf->flowrings[flowid]->buf_addr;
+	if (!dma_buf) {
+		dma_handle = &msgbuf->flowring_dma_handle[flowid];
+		dma_buf = dma_alloc_coherent(msgbuf->drvr->bus_if->dev, dma_sz,
+					     dma_handle, GFP_KERNEL);
+	}
 	if (!dma_buf) {
 		bphy_err(drvr, "dma_alloc_coherent failed\n");
 		brcmf_flowring_delete(msgbuf->flow, flowid);
@@ -671,7 +694,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	if (!ret_ptr) {
 		bphy_err(drvr, "Failed to reserve space in commonring\n");
 		brcmf_commonring_unlock(commonring);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return BRCMF_FLOWRING_INVALID_ID;
 	}
 
@@ -697,7 +720,7 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	brcmf_commonring_unlock(commonring);
 	if (err) {
 		bphy_err(drvr, "Failed to write commonring\n");
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return BRCMF_FLOWRING_INVALID_ID;
 	}
 
@@ -1319,7 +1342,7 @@ brcmf_msgbuf_process_flow_ring_create_response(struct brcmf_msgbuf *msgbuf,
 
 	if (status) {
 		bphy_err(drvr, "Flowring creation failed, code %d\n", status);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 	brcmf_dbg(MSGBUF, "Flowring %d Create response status %d\n", flowid,
@@ -1351,8 +1374,7 @@ brcmf_msgbuf_process_flow_ring_delete_response(struct brcmf_msgbuf *msgbuf,
 
 	if (status) {
 		bphy_err(drvr, "Flowring deletion failed, code %d\n", status);
-		brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
-		brcmf_flowring_delete(msgbuf->flow, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 	brcmf_dbg(MSGBUF, "Flowring %d Delete response status %d\n", flowid,
@@ -1528,7 +1550,7 @@ void brcmf_msgbuf_delete_flowring(struct brcmf_pub *drvr, u16 flowid)
 	if (!ret_ptr) {
 		bphy_err(drvr, "FW unaware, flowring will be removed !!\n");
 		brcmf_commonring_unlock(commonring);
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 		return;
 	}
 
@@ -1551,7 +1573,7 @@ void brcmf_msgbuf_delete_flowring(struct brcmf_pub *drvr, u16 flowid)
 	brcmf_commonring_unlock(commonring);
 	if (err) {
 		bphy_err(drvr, "Failed to submit RING_DELETE, flowring will be removed\n");
-		brcmf_msgbuf_remove_flowring(msgbuf, flowid);
+		brcmf_msgbuf_drop_flowring(msgbuf, flowid);
 	}
 }
 
@@ -1782,6 +1804,7 @@ void brcmf_proto_msgbuf_detach(struct brcmf_pub *drvr)
 {
 	struct brcmf_msgbuf *msgbuf;
 	struct brcmf_msgbuf_work_item *work;
+	u32 i;
 
 	brcmf_dbg(TRACE, "Enter\n");
 	if (drvr->proto->pd) {
@@ -1800,6 +1823,9 @@ void brcmf_proto_msgbuf_detach(struct brcmf_pub *drvr)
 			destroy_workqueue(msgbuf->txflow_wq);
 
 		brcmf_flowring_detach(msgbuf->flow);
+		for (i = 0; i < msgbuf->max_flowrings; i++)
+			if (msgbuf->flowrings[i]->buf_addr)
+				brcmf_msgbuf_free_flowring_buf(msgbuf, i);
 		dma_free_coherent(drvr->bus_if->dev,
 				  BRCMF_TX_IOCTL_MAX_MSG_SIZE,
 				  msgbuf->ioctbuf, msgbuf->ioctbuf_handle);
-- 
2.56.1

