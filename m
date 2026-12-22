Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955711;
	b=ToR4q4k8b5hUSXtbzUsoc702BGbjAtbeGYLOnlxu1H1MzklDWVkaDrPvAITHM2HiH+Su
	 4hJA2Tgm8CgDfalAMPs8a5jG4CWfpbwQS3/NPr8xAa2r/AIw7wrS5dUxiAua1/oFzjn7v
	 K7tU48Z4mqn0POlMwEOFo2gYrxUnzS/hIBjAZFZX2OHEV3Cu0Q1MbBQiSp6gH8X4ZpRvl
	 82jXCZNXlrBwvUNsZpDjWkVCmYfBvrzvbP/OjkLDy5xC1NjogCly2ZQ4YzTRcVJbWNfVH
	 ieqaIZhztkxjqn0B0GW9IICfcbGju2Bydti5WVgwDTJqxzq0wiq2JM35evAPhgHztwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fb2PmQm0+MwetLPBVFRRE+U5eFnEOiuDlzP1md1KaZU=;
	b=ARguWMUa/uGozRgC22Y8JrwHPeBxhhOmGW3f5pqwhJBQF5u2AJTYg40L4iDprB89OA7I
	 QGIjk4UNAzPEdklZ8tKcsE50nan0fpIoQ34Ye9uirOuJ/KRwa8vONFmwHwLa5dHFkDxCU
	 YdtRbQfXIqPB4L79Ek8Fsj1ZbFDzyJmQUJU0P5TOripVxkNlfI/E4p4LU2e6xB2UVtF7k
	 ZUjPAftWfTk49qItwzAcoSmd8rjIognIqHsSVDYuLKKrm8wW5mbvuLEzU6Hb4V63hrriT
	 lEkQCkv8VVCRg8NjEOCveRprV62Usrn1VY7I3sy2g6DBfB4TTjcWWULeoUvMYTcjmuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6Lc7MQz;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB53D60A3822
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB53D60A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6Lc7MQz
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1140150a12.3
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955709; x=1798560509; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fb2PmQm0+MwetLPBVFRRE+U5eFnEOiuDlzP1md1KaZU=;
        b=p6Lc7MQzKkW1mtvYSG0fVAawk7MC0H5ihGICl9KNNJA9J8rzHpG3qK+IJvAzQqQpwY
         bNouNrbrictHxhYsiAhV3JYc0iw7kOd0NHfR4NA+LgPORdSNZ8So55gZFI53A1rBKpLj
         E1C82DovHuBdLXqsZJUw3yem3GS1K6wBgr2WEh/V6C7Iz9YjBcb7uI/w0f/HSVs7DWbp
         8G0OMCUds7dWKgrfAwnn2bkj9O0gKN2VkiKEl+yLZBfa07Zq2Yrw5xwkxVleiX/8D0pm
         ES0eiHHL+zSVw8OfD+/JE8tNI8SO2HNHYnkKCEwRQMh4gZIK6Wu7qi0FY2U6bVRRJSds
         5LrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955709; x=1798560509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fb2PmQm0+MwetLPBVFRRE+U5eFnEOiuDlzP1md1KaZU=;
        b=AAGXsRQUZlacRwxBujeDU7lBmPT7QFKrbbXFsSKG781tfnH0To8ctkT6KYbQiNuxR9
         7Wa+lVCZuGGHK9Tnt1lIENaUgh3mWuXibtexcrea09hQxU6I2hrBPoe2K5ZZWHOYxwir
         ooBZD787iw8+l1M8PKzo1wY0tIVKJrr78kBJZF9EoHEncDnmNPaEqJsMpxgtGwKdkiJI
         NyfYy1BduAmG3Mu58LtKXyM+ffheEsGtcz2RD7rgPliA7eGGMkzmyimBNKtBexLa3cXY
         nFaB9LX/zUmv87mJPLZCPqk7i8jXg7pTHmfXGO/3300TO0PWZ1TLqTqWe21QsMsoBX+5
         N27Q==
X-Forwarded-Encrypted: i=1; AL+hErHabf+Kbaou/dpwIb2SzcoS9SebIeiK2jtj3VlFgsTdsZ4sOWvuoaDIUMUSxTzdD1Rnvxe5iaUrfiw=@lists.linux.dev
X-Gm-Message-State: AB4q+uE8KVlx1mjnaS4R53qQVptmYt4pvZ0DnGMIa4+W2JPf4nWhVSEx
	vdRgh8MH57ZO0lkR5v+lKTit/VF99a8xIzgAloPdfvX2amR+praZYaa3
X-Gm-Gg: AZFdTZcAVQ6q+RBj0vCIt1f4nMkst9uu1T4ohzod48ursyrUC24V969GCbN2DIlLrB5
	HUlHlfn4x+wLCBQcM8gGOf3jO/fg77XngrK06sPeLrsQIit33DzYk/ae8Ryb0+sQMq16eJWUAj9
	tlA/+EDPJJMchfu9yOjHWLzeO25V+CAPFcLi3amaYHSy2WGk7/W+aZ9EcHTUwKxbGglPzn+GUub
	Rvj074LJTARPeDBg4VJ/2yTZdj6by4LfFmvA2NDZrl0G2JYGwGysP6cMgnp/Mqtie/YM4t7zM3Z
	/sdIjvyW/kOQi8GjcQmgTJWdW0A6+ks8ef7+Ci7QfM7yu2iGFtkV0LhuCYyS/wK02d84yKM/x2D
	2y8U0diLOXkU7r81eL0TDLRb5zWfm0O53pCCT71XMQfUvco7ShlBLDUIaTBzjWYxcaq0RS1wojH
	HVyUMBPj+/G+lPFBmwdglmbc7XqyuD9uND4t4n2dCvJi8PMNyn48LKZkD7I/tAEdQft//mvyROB
	uXYlQxB7+DAaxL1XY+te3QoB+T6AOKveQvOFdJiXzHPlXFZV8ijkR6YOc2m/CLK1b9/QUU200IM
	Chi0YoHHSmfFeGQ4NnqhFVl2+/LGMUQdjBOijq0RC2Vw+AKiWpqmbQjxJuwjRCY1l+jMZ7/nVX6
	5
X-Received: by 2002:a05:6402:4449:b0:6ba:12e2:46f2 with SMTP id 4fb4d7f45d1cf-6d2fed377c6mr1503396a12.8.1797955709224;
        Tue, 22 Dec 2026 08:08:29 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 11/13] wifi: brcmfmac: handle the RxPost ring events of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:14 +0100
Message-ID: <20261222160816.946121-12-kudzo51@gmail.com>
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

PCIe-IPC firmware stops the hardware behind the RxPost ring when a radio
goes down or up, and has the host start over with an empty ring. It sends
an event for each step: stop posting buffers, take back the ones in the
ring, and post new ones from index 0. After the last step the host has to
enable the receive path with the hwa_rx_en iovar. Buffers that the hardware
had already fetched come back as completions without data.

If the driver ignores the events, an access point starts, but stations
cannot connect because their frames do not reach the host.

The RxPost ring is now used by the event worker, too. Protect it with a
mutex, which is fine for the irq thread.

Vendors number their newer events differently, so map this one in the BCA
module.

The event is in bcmevent.h, and what the host has to do in dhd_msgbuf.c and
dhd_linux.c of Broadcom's DHD driver (ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/bca/core.c    |  10 ++
 .../broadcom/brcm80211/brcmfmac/commonring.c  |  13 ++
 .../broadcom/brcm80211/brcmfmac/commonring.h  |   1 +
 .../broadcom/brcm80211/brcmfmac/fweh.h        |   9 +-
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 111 ++++++++++++++++++
 5 files changed, 143 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c
index 6cb8343da936..029ae87f1346 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bca/core.c
@@ -11,8 +11,17 @@
 
 #include "vops.h"
 
+/* event codes of BCA firmware that differ from other vendors */
+#define BRCMF_BCA_E_HWA_EVENT		181
 #define BRCMF_BCA_E_LAST		212
 
+static const struct brcmf_fweh_event_map brcmf_bca_event_map = {
+	.items = {
+		{ BRCMF_E_HWA_EVENT, BRCMF_BCA_E_HWA_EVENT },
+	},
+	.n_items = 1
+};
+
 static void brcmf_bca_feat_attach(struct brcmf_if *ifp)
 {
 	/* SAE support not confirmed so disabling for now */
@@ -28,6 +37,7 @@ static int brcmf_bca_alloc_fweh_info(struct brcmf_pub *drvr)
 		return -ENOMEM;
 
 	fweh->num_event_codes = BRCMF_BCA_E_LAST;
+	fweh->event_map = &brcmf_bca_event_map;
 	drvr->fweh = fweh;
 	return 0;
 }
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
index e44236cb210e..aa78c4cd4018 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
@@ -48,6 +48,19 @@ void brcmf_commonring_config(struct brcmf_commonring *commonring, u16 depth,
 }
 
 
+/* Empty a submission ring, whatever the firmware has read of it. */
+int brcmf_commonring_reset(struct brcmf_commonring *commonring)
+{
+	commonring->r_ptr = 0;
+	commonring->w_ptr = 0;
+	commonring->was_full = false;
+	if (commonring->cr_write_rptr)
+		commonring->cr_write_rptr(commonring->cr_ctx);
+
+	return brcmf_commonring_write_complete(commonring);
+}
+
+
 void brcmf_commonring_lock(struct brcmf_commonring *commonring)
 		__acquires(&commonring->lock)
 {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h
index 7fb11f4823e4..0a9a4cc40211 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.h
@@ -40,6 +40,7 @@ void brcmf_commonring_register_cb(struct brcmf_commonring *commonring,
 				  int (*cr_write_wptr)(void *ctx), void *ctx);
 void brcmf_commonring_config(struct brcmf_commonring *commonring, u16 depth,
 			     u16 item_len, void *buf_addr);
+int brcmf_commonring_reset(struct brcmf_commonring *commonring);
 void brcmf_commonring_lock(struct brcmf_commonring *commonring);
 void brcmf_commonring_unlock(struct brcmf_commonring *commonring);
 bool brcmf_commonring_write_available(struct brcmf_commonring *commonring);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h
index 53c4b58e6323..a2459853a600 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fweh.h
@@ -98,7 +98,8 @@ struct brcmf_cfg80211_info;
 	BRCMF_ABSTRACT_ENUM_DEF(EXT_AUTH_REQ, 0) \
 	BRCMF_ABSTRACT_ENUM_DEF(EXT_AUTH_FRAME_RX, 1) \
 	BRCMF_ABSTRACT_ENUM_DEF(MGMT_FRAME_TXSTATUS, 2) \
-	BRCMF_ABSTRACT_ENUM_DEF(MGMT_FRAME_OFFCHAN_DONE, 3)
+	BRCMF_ABSTRACT_ENUM_DEF(MGMT_FRAME_OFFCHAN_DONE, 3) \
+	BRCMF_ABSTRACT_ENUM_DEF(HWA_EVENT, 4)
 
 #define BRCMF_ENUM_DEF(id, val) \
 	BRCMF_E_##id = (val),
@@ -161,6 +162,12 @@ enum brcmf_fweh_event_code {
 #define BRCMF_E_REASON_TDLS_PEER_CONNECTED	1
 #define BRCMF_E_REASON_TDLS_PEER_DISCONNECTED	2
 
+/* reason field values for HWA_EVENT event */
+#define BRCMF_E_REASON_HWA_RX_STOP		0
+#define BRCMF_E_REASON_HWA_RX_POST		1
+#define BRCMF_E_REASON_HWA_RX_REINIT		2
+#define BRCMF_E_REASON_HWA_RX_STOP_REFILL	3
+
 /* reason field values for PSK_SUP event */
 #define BRCMF_E_REASON_FWSUP_OTHER		0
 #define BRCMF_E_REASON_FWSUP_DECRYPT_KEY_DATA	1
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 18af6518d730..1652c74ec2a6 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -23,6 +23,7 @@
 #include "commonring.h"
 #include "flowring.h"
 #include "bus.h"
+#include "fwil.h"
 #include "tracepoint.h"
 
 
@@ -300,6 +301,9 @@ struct brcmf_msgbuf {
 	u32 max_rxbufpost;
 	u16 rx_metadata_offset;
 	u32 rxbufpost;
+	/* the RxPost ring, for the irq thread and the HWA events */
+	struct mutex rxpost_lock;
+	bool rxpost_stopped;
 
 	u32 max_ioctlrespbuf;
 	u32 cur_ioctlrespbuf;
@@ -1228,6 +1232,9 @@ brcmf_msgbuf_rxbuf_data_fill(struct brcmf_msgbuf *msgbuf)
 	u32 fillbufs;
 	u32 retcount;
 
+	if (msgbuf->rxpost_stopped)
+		return;
+
 	fillbufs = msgbuf->max_rxbufpost - msgbuf->rxbufpost;
 
 	while (fillbufs) {
@@ -1249,6 +1256,100 @@ brcmf_msgbuf_update_rxbufpost_count(struct brcmf_msgbuf *msgbuf, u16 rxcnt)
 		brcmf_msgbuf_rxbuf_data_fill(msgbuf);
 }
 
+/*
+ * Free the buffers in the RxPost ring that the firmware has not taken yet, and
+ * clear the ring, so that an old item cannot be taken for a new one later.
+ */
+static void brcmf_msgbuf_rxpost_reclaim(struct brcmf_msgbuf *msgbuf)
+{
+	struct device *dev = msgbuf->drvr->bus_if->dev;
+	struct brcmf_commonring *commonring;
+	struct msgbuf_cwi_rx_post *cwi;
+	struct sk_buff *skb;
+	u32 pktid;
+	u16 idx;
+
+	commonring = msgbuf->commonrings[BRCMF_H2D_MSGRING_RXPOST_SUBMIT];
+	/* the read index tells which buffers the hardware has not fetched */
+	if (commonring->cr_update_rptr &&
+	    commonring->cr_update_rptr(commonring->cr_ctx))
+		return;
+
+	idx = commonring->r_ptr;
+	while (idx < commonring->depth && idx != commonring->w_ptr) {
+		cwi = commonring->buf_addr + idx * commonring->item_len;
+		if (++idx == commonring->depth)
+			idx = 0;
+
+		pktid = le32_to_cpu(cwi->pktid);
+		if (!pktid)
+			continue;
+
+		skb = brcmf_msgbuf_get_pktid(dev, msgbuf->rx_pktids, pktid - 1);
+		if (!skb)
+			continue;
+
+		brcmu_pkt_buf_free_skb(skb);
+		msgbuf->rxbufpost--;
+	}
+
+	memset(commonring->buf_addr, 0,
+	       commonring->depth * commonring->item_len);
+	brcmf_commonring_reset(commonring);
+}
+
+/*
+ * PCIe-IPC firmware stops the hardware that serves the RxPost ring while it
+ * reconfigures the radio, and has the host start over with an empty ring.
+ */
+static int brcmf_msgbuf_hwa_event(struct brcmf_if *ifp,
+				  const struct brcmf_event_msg *evtmsg,
+				  void *data)
+{
+	struct brcmf_msgbuf *msgbuf = ifp->drvr->proto->pd;
+	struct brcmf_commonring *commonring;
+
+	brcmf_dbg(MSGBUF, "HWA event %u\n", evtmsg->reason);
+	commonring = msgbuf->commonrings[BRCMF_H2D_MSGRING_RXPOST_SUBMIT];
+
+	switch (evtmsg->reason) {
+	case BRCMF_E_REASON_HWA_RX_STOP_REFILL:
+		mutex_lock(&msgbuf->rxpost_lock);
+		msgbuf->rxpost_stopped = true;
+		mutex_unlock(&msgbuf->rxpost_lock);
+		return 0;
+	case BRCMF_E_REASON_HWA_RX_STOP:
+		mutex_lock(&msgbuf->rxpost_lock);
+		msgbuf->rxpost_stopped = true;
+		brcmf_msgbuf_rxpost_reclaim(msgbuf);
+		mutex_unlock(&msgbuf->rxpost_lock);
+		return 0;
+	case BRCMF_E_REASON_HWA_RX_POST:
+	case BRCMF_E_REASON_HWA_RX_REINIT:
+		mutex_lock(&msgbuf->rxpost_lock);
+		msgbuf->rxpost_stopped = false;
+		brcmf_msgbuf_rxbuf_data_fill(msgbuf);
+		/* also without new buffers, as Broadcom's driver does */
+		brcmf_commonring_write_complete(commonring);
+		mutex_unlock(&msgbuf->rxpost_lock);
+
+		return brcmf_fil_iovar_int_set(ifp, "hwa_rx_en", 1);
+	default:
+		return 0;
+	}
+}
+
+static int brcmf_msgbuf_init_done(struct brcmf_pub *drvr)
+{
+	struct brcmf_msgbuf *msgbuf = drvr->proto->pd;
+
+	if (!msgbuf->ipc)
+		return 0;
+
+	return brcmf_fweh_register(drvr, BRCMF_E_HWA_EVENT,
+				   brcmf_msgbuf_hwa_event);
+}
+
 
 static u32
 brcmf_msgbuf_rxbuf_ctrl_post(struct brcmf_msgbuf *msgbuf, bool event_buf,
@@ -1424,6 +1525,12 @@ brcmf_msgbuf_process_rx_complete(struct brcmf_msgbuf *msgbuf, void *buf)
 	if (!skb)
 		return;
 
+	/* PCIe-IPC firmware returns a buffer it did not use */
+	if (msgbuf->ipc && !buflen) {
+		brcmu_pkt_buf_free_skb(skb);
+		return;
+	}
+
 	if (data_offset)
 		skb_pull(skb, data_offset);
 	else if (msgbuf->rx_dataoffset)
@@ -1661,7 +1768,9 @@ int brcmf_proto_msgbuf_rx_trigger(struct device *dev)
 	u32 flowid;
 	int qlen;
 
+	mutex_lock(&msgbuf->rxpost_lock);
 	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_RX_COMPLETE);
+	mutex_unlock(&msgbuf->rxpost_lock);
 	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_TX_COMPLETE);
 	brcmf_msgbuf_process_rx(msgbuf, BRCMF_D2H_MSGRING_CONTROL_COMPLETE);
 
@@ -1872,6 +1981,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 
 	msgbuf->drvr = drvr;
 	msgbuf->ipc = if_msgbuf->ipc;
+	mutex_init(&msgbuf->rxpost_lock);
 	/* room for brcmf_msgbuf_push_snap() */
 	if (msgbuf->ipc)
 		drvr->hdrlen += BRCMF_MSGBUF_SNAP_HLEN;
@@ -1894,6 +2004,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 	drvr->proto->add_tdls_peer = brcmf_msgbuf_add_tdls_peer;
 	drvr->proto->rxreorder = brcmf_msgbuf_rxreorder;
 	drvr->proto->debugfs_create = brcmf_msgbuf_debugfs_create;
+	drvr->proto->init_done = brcmf_msgbuf_init_done;
 	drvr->proto->pd = msgbuf;
 
 	init_waitqueue_head(&msgbuf->ioctl_resp_wait);
-- 
2.56.1

