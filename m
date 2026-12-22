Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955710;
	b=xbI9ga9zogsQCdIHQuGyLTZZOGKdL2HP4NkKtZBMoJFUTFRmfJ+lrOHe4I7hFxPpmTYc
	 s3kACPtQBMdGJtcgEnKSD1+FGG1m7YtpswqQ70DnIRHbhXxgmHFaf6vQwDjqEpEyUa+MN
	 E2gfaI6eoyma8yhHUIA/8fdy6X0uW4/1VzONxlzQohpEGQRJjr6tkzwcmf+eiUHzC0ySI
	 l5RAA8KDFYXBnauRbj7U9gzp+v1Yia8Dmg04xxVs0EoIbllv/3Qi3UYzYIeM10FDeh/tQ
	 RHVK4mTWSAaPuKv5ot4PO4LujPtMJj6FbzkLTvaHpolwRoZtKSOx92Eh5zG2VdNO2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
	b=SCraPD5kueFnFoU+gI7KV/+vclfAbbElf/kzIJpS3UIl5vSXG4HQ9YGbeljHLKipuqgH
	 vX/8dO880TmqNidCvFhva3jG20frtERW/PTVozt2GeXzKlyIN7KXDN+TxGuZOQewcCOk7
	 +4w+ZoktMbPfel0xxlvpunrl8F5zM/5tRnf43z4hYIiuSABTTcRqaj7H/ndplQvIf3ed4
	 3DsXaAqhXCCL4IGyJ2vFW5vsN3FvZs88HFXno1SunFmDTo9wsYEppys8LnCBWPi75thVh
	 PvCWvrNO4kpngUAx4rov0eQlguDKL0+Vmue+xqmZusqwZGKsOI36MFD8oSBqjtC4zAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZm4W4uM;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBA260A3804
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBA260A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZm4W4uM
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1243441a12.0
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955708; x=1798560508; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
        b=tZm4W4uMUT4unCSwH8eDcFbyp/CtsVswm2+pMUJT9s721c+PCZ3zMT/MGeWVgnZUhE
         B9X9PYqfrlEWmAvqXtD/IxblPWAM0/qKIlcEDyCDxwi7cFvLQ+KrW5bfB1cp/eovxEfe
         /KSjGNsF3RFXbeTMyLk/ZJvqVPE6SMGWd2qQt8Jfpktmi0GhtCkGvjd71GclGcRGwrNA
         3XD5kPTN646kWwIhip80ENd5j2LnvrqbIkfgiLiOo1/Q8BnqJFLiKvNW0F9G4P597b7z
         Icj+TlUXKKhvKNs+qsedoo8wiVnk2YkOR/VB8zX4rB8YjCNfEW2ATRwipK1MT/CUH6Jo
         ypLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955708; x=1798560508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
        b=m+Qj2iVLUBekmxNuYLgSk3BGPuITE4h1WZhtk6Hdumlxj/FbHeX8kOLZlddLWQxax5
         wkOiiDIacpWO9Fwk97DzgIN81/vptFhdO+Wko6W+3qagdPlxGNVj4n2Ccq88T54r7doh
         JGyk2zEsJk85H0ZmiKYw3AsFxn0keNMsUX03688+iroJPBtVSjBUbN7oRIFwKER0KnHe
         ujRQMk7haMOmO7+KWpNntTqQIrj9gV5fQGWTSh1mbd5+H9H0yVraHho5bKkTuJb4dIyf
         61Fb6YxF95hhLj+4lpeqCXEalIFaztvp/3RQHeefpfw5nDgaCwzhrJu2WQM4qfzK1x23
         BUbg==
X-Forwarded-Encrypted: i=1; AL+hErHjzn4jpk3nxx3n2VAu4vdNjLzMre8cn640i+U2uMSPWZWk4M35GA3BgXBC4D6k6nY0kb5PeHA8vbs=@lists.linux.dev
X-Gm-Message-State: AB4q+uH6248isWy8X78jDsyBZJIHGZtEbMUncFITNIvDw0fraJuSyfgf
	GjB6X5G6L5mGfOyDT2V3uxwGKiawZL53x36NJITXJgWZ44fOWqZdiDK8
X-Gm-Gg: AZFdTZccjThvfXxNDwDN3IB4vjMu45f2GkbTGW2dtm+DLtqMGeKYLEUIFPmIoo7wJY3
	/p+oGH+umVXdS7ypDoSuS+DsG85YXy0ep/zShRSDPuorG7+/qPVce1j95uZ08Pf7xsuagB8ZdVV
	Tj/a4L1RL0x4chZuLFnIdB9Oz1yV6RfASejduqKlFlTmAUzy/oXxzXECCrosbno90EnHeLVg3I/
	KnlzFwGsyvVx9C1LLpcHBgkzy4t2mrfCmrQpE4yPL8PCvATLOsOCE11eQXBuGvkT0/sdPnRUWxa
	X4jqlltxmw+DrI1p3CUygeI8+BH/YkFEWsT84RQMmd6gYmTCgbo6eJp/SUdEKrjC1Wo7sTp5RJ7
	7BaFWqVCYB2i1EG+vEzdmuincVnD3OrbnmkhdMnsepSXBIRFVUEeB+vc6YNsmtCAe+faZFfHDGV
	KkO48vjLqL+B0coFGOqgjyHon+l7H10ChZMqnIq6NT+1HsWi14OiSEXR75ScS3T4oYQXrT9S7FS
	z4XnzlPgmCQKcZFF809Stce/VNlOIJhSEYF8T2Xiff2XfvgHgHoCGu9PjyF9x8w4rEC8dehJw4o
	s5NPaDbmXHilBokN2PBebMOkFOqRWEYGS78dJckJHBYd9cBmg/0AU1wi+vz1piLqkTWDsh2PwDq
	m
X-Received: by 2002:a05:6402:5d5:b0:6d0:6dbe:d960 with SMTP id 4fb4d7f45d1cf-6d2ff7d46bbmr1381429a12.17.1797955708130;
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:27 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 09/13] wifi: brcmfmac: flowring: use one flowring per TID with PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:12 +0100
Message-ID: <20261222160816.946121-10-kudzo51@gmail.com>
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

The driver has a flowring for each access category of a station, and tells
the firmware the number of the access category as the TID of the flowring.
PCIe-IPC firmware has a capability bit that asks for a flowring for each
TID. The driver acknowledges it, so use the real TID there. A station can
have eight flowrings then, instead of four.

In a short test, I did not see anything fail without this.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c | 4 ++--
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h | 1 +
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c   | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..fdffbf930618 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -67,7 +67,7 @@ u32 brcmf_flowring_lookup(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 	u8 fifo;
 	u8 *mac;
 
-	fifo = brcmf_flowring_prio2fifo[prio];
+	fifo = flow->per_tid ? prio : brcmf_flowring_prio2fifo[prio];
 	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
 	mac = da;
 	if ((!sta) && (is_multicast_ether_addr(da))) {
@@ -112,7 +112,7 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 	bool sta;
 	u8 *mac;
 
-	fifo = brcmf_flowring_prio2fifo[prio];
+	fifo = flow->per_tid ? prio : brcmf_flowring_prio2fifo[prio];
 	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
 	mac = da;
 	if ((!sta) && (is_multicast_ether_addr(da))) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
index f3d511f9a3c9..08d3b401ce41 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
@@ -41,6 +41,7 @@ struct brcmf_flowring {
 	spinlock_t block_lock;
 	enum proto_addr_mode addr_mode[BRCMF_MAX_IFS];
 	u16 nrofrings;
+	bool per_tid;
 	bool tdls_active;
 	struct brcmf_flowring_tdls_entry *tdls_entry;
 	struct brcmf_flowring_ring *rings[] __counted_by(nrofrings);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 9cb8a8b71879..0e1cdb039775 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -1926,7 +1926,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 					     if_msgbuf->max_flowrings);
 	if (!msgbuf->flow)
 		goto fail;
-
+	msgbuf->flow->per_tid = msgbuf->ipc;
 
 	brcmf_dbg(MSGBUF, "Feeding buffers, rx data %d, rx event %d, rx ioctl resp %d\n",
 		  msgbuf->max_rxbufpost, msgbuf->max_eventbuf,
-- 
2.56.1

