Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216306;
	b=dejrTRVktAykjM0hvlymYJeJbD0OxB75a7FZorU3IAuanyBMe4Gs+7itoBg2qzzJFkQ6
	 Qz6tjnDxXa4ZZ7C9mXzyD6tRHYj9iWiBJiKMsiOaqUtcYXba2l+Db7zvNbJYQdnTIJwp5
	 hjBKlckg0y5tXrwBnUVlzlV6q4NedpGbVrF4Ehx4FbMJ7tM/+P7LuGLDGwSQPV8rhz12s
	 JMe5LqN19BXTSMmMZRSPhh4+CBnhz0JMAqiKiJSf7WDUbXzECUme3o82mSfWyZ7lREN4E
	 6jRO9peNsC4O0SiIvwZFs43+12G5cpJKN66aWCP0W9gAIYmfBR7rjVuKr0coYfjiNuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216306;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M2PJF/toSQzR6CUJKtqtEcite4CS9p+Qavgv9N1M8Wg=;
	b=hOfu4HssfOJQdm3Z5+G3iFfZsswTaMB2pf9fFnjIZOqUwDhNY+pLvX/8id/LYUT7Bazu
	 8Ac+1DB++BFCPw3ogNV+K3/k7XRI0T44lrvIsGyn2B5j66PfhUPXV4AjyRfF6Cpr9N202
	 YVmHMwqnP3DXppi5FhiCn2xaq0yvaq/BUpvCIn8jD0RHPlP7m8r0gffGYQzZl1TLEyHqH
	 Md7wyTM12YK0ceHqdcEL9q1F51Vf+VSXF7OGNHr0FHWYMZHCh28WUvFhc2LEdUKwpZibP
	 l2CTYBNHsoZK5QMPB6BIShrm/SN4p92OeG6imMEFrbL4oxdyNpfLlx+oK7QzAiBZRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fanxYpfH;
	arc=none smtp.remote-ip=95.215.58.10
Received: from out-10.mta1.migadu.com (out-10.mta1.migadu.com [95.215.58.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6944606A321
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6944606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fanxYpfH
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=AZSaatRXQbMetZkfBoXQsJOn4bvMnJ4OQJGpYVktn0A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216303; v=1; x=1798821103;
 b=fanxYpfHKD+q80CR4Ef+AmfJmnc4jktqglDjJkXrjgk8TY3lsIbP/eSCaCcbWQjdxEkWZLGx
 ZJ+kTbXPtZSt8MCFcuIUgPuxRR7Wc74WpDeW3i+HsuOeVeHt8GnfYxfwKC4duh8k2aGFHM6uipG
 nhYpMkj4HocD+bE8GKesUhlo=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9ccfa3c4905f004c;
	Fri, 25 Dec 2026 16:31:43 +0000
X-Mizu-Trace-ID: 9ccfa3c4905f004c
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 08/15] wifi: brcmfmac: msgbuf: clear control messages before filling them in
Date: Fri, 25 Dec 2026 17:30:56 +0100
Message-ID: <20261225163108.685822-9-luka.gejak@linux.dev>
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

Messages are built in place in the ring, and some of their fields are
never written, so these keep what was in the slot before. The firmware
of the BCM4390 uses these fields. It traps when it sets up the DMA of a
new flow ring with old values, and it completes the wrong packets when
it finds old flags in a transmit message.

Clear transmit, flow ring create and delete, and ioctl messages before
filling them in.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 79c1891db597..0df23f35773a 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -467,9 +467,9 @@ static int brcmf_msgbuf_tx_ioctl(struct brcmf_pub *drvr, int ifidx,
 	msgbuf->reqid++;
 
 	request = (struct msgbuf_ioctl_req_hdr *)ret_ptr;
+	memset(request, 0, sizeof(*request));
 	request->msg.msgtype = MSGBUF_TYPE_IOCTLPTR_REQ;
 	request->msg.ifidx = (u8)ifidx;
-	request->msg.flags = 0;
 	request->msg.request_id = cpu_to_le32(BRCMF_IOCTL_REQ_PKTID);
 	request->cmd = cpu_to_le32(cmd);
 	request->output_buf_len = cpu_to_le16(len);
@@ -676,9 +676,9 @@ brcmf_msgbuf_flowring_create_worker(struct brcmf_msgbuf *msgbuf,
 	}
 
 	create = (struct msgbuf_tx_flowring_create_req *)ret_ptr;
+	memset(create, 0, sizeof(*create));
 	create->msg.msgtype = MSGBUF_TYPE_FLOW_RING_CREATE;
 	create->msg.ifidx = work->ifidx;
-	create->msg.request_id = 0;
 	create->tid = brcmf_flowring_tid(msgbuf->flow, flowid);
 	create->flow_ring_id = cpu_to_le16(flowid +
 					   BRCMF_H2D_MSGRING_FLOWRING_IDSTART);
@@ -800,6 +800,7 @@ static void brcmf_msgbuf_txflow(struct brcmf_msgbuf *msgbuf, u16 flowid)
 
 		tx_msghdr = (struct msgbuf_tx_msghdr *)ret_ptr;
 
+		memset(tx_msghdr, 0, sizeof(*tx_msghdr));
 		tx_msghdr->msg.msgtype = MSGBUF_TYPE_TX_POST;
 		tx_msghdr->msg.request_id = cpu_to_le32(pktid + 1);
 		tx_msghdr->msg.ifidx = brcmf_flowring_ifidx_get(flow, flowid);
@@ -1533,16 +1534,15 @@ void brcmf_msgbuf_delete_flowring(struct brcmf_pub *drvr, u16 flowid)
 	}
 
 	delete = (struct msgbuf_tx_flowring_delete_req *)ret_ptr;
+	memset(delete, 0, sizeof(*delete));
 
 	ifidx = brcmf_flowring_ifidx_get(msgbuf->flow, flowid);
 
 	delete->msg.msgtype = MSGBUF_TYPE_FLOW_RING_DELETE;
 	delete->msg.ifidx = ifidx;
-	delete->msg.request_id = 0;
 
 	delete->flow_ring_id = cpu_to_le16(flowid +
 					   BRCMF_H2D_MSGRING_FLOWRING_IDSTART);
-	delete->reason = 0;
 
 	brcmf_dbg(MSGBUF, "Send Flow Delete Req flow ID %d, ifindex %d\n",
 		  flowid, ifidx);
-- 
2.56.1

