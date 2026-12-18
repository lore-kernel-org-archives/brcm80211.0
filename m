Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608464;
	b=oBEoewNyIRdYjToT7GtJCchxcHIKDMinua+ZPblGkNRc07H1Eq8gNyfcy7nOvjltAdYq
	 b7vBZna5N6GyCxN+2boDrhHn594oe/2VzgY8/uTq5q3M33qSQucawlYz0x6oVbJpoZl7q
	 0acv+62hf7/X8GKsIColQzuUyY5K3qzs/+Mz4wjaB+eTm6xZCVcHJm1T8/RDJMHDGVOe7
	 VXxsslOt5nx9rWyEtavxzqZHTX7xGg/DenMAhTGmYm7qODk61KAFmBQheAb0/2MhRipzS
	 fjdHRNuaZOf9+48nqvqI6sksh7YKrQwJkblGwBBAyk4C6bQ0lisFkmjV7T9i79NIWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
	b=Yiwg09enm6w1IhT897jGDJ4QReP10ALg8y+ZhxF7ZB/oOArJw1+RGZc2yBKyO4bBGqjT
	 jdxvlZkjHiJnPrd0oBX8DbNcwAIY3NPlazQFQE45GGD3q1FVxpw6xeGJLa5sLS/CI7aX0
	 AfYaNQsiSsMR2vvWOSadLZ6fviCwgOxqvA2WXydn689HEXcdEr98CEzU4DEYe6qNINJgk
	 GG66HMUAJRCW7bf9SbU/YQt0A7MODx4woTLsAjdlJb5ldROTLhKUcdtZTFapAL/lU/saB
	 ssTtoao3T6BIcRUSZapSlSaRUWy5DoKgwXamYw6H3XE2esgKu+5vpN8NSx7rsycsekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMCaMkNi;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DD1606A32D
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 15:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DD1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMCaMkNi
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1173513a12.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 07:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608463; x=1798213263; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
        b=gMCaMkNiEdJb8yf9tlocURREUX2Yhg0VLCRYzV6Qr7XQbBo8sB1Yvd9a1epARWKQ5e
         +1wk8EE1//+5cH2+vpj9a08vftkKCnFEDra2hbhFfPWbtPqd+G7E4IoYS7kyLBjI/sDm
         7Y1iXkFXrfZQUJiAoqtjnw0xGD2wTVnELsGUNy39H6XPaqtlkuaOvez0WCHMYDDl4zfy
         +7SvJQDHX5gFHM7uHVCPnfiHGRj8pfBhfzNi6xOdlEkJ72FJuGijLB7+BeRFqmt5POf3
         vjz1VxW5AIDPtAhDrI086nq0giySiMCiGECFhUhZpPVIbiAkE7ABk6lCyVqPc/IT0Lci
         B5aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608463; x=1798213263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
        b=SzC2MuJuIQYdYCp3JCUL96heBv3ttEm6zGTvTHSTwvUiYRDeFQU3CGbtg7zwtuGcDw
         vzSPt/qcb0pbaZCHjRgm6Wc/Rwd0f0P83WLbFylKQEpMugoThL2NAYiiov5RVES98phD
         dpBEcEX9QD5b1bAe+Fx/s9yGzPBHxuc6z4RJpXkEGMXBs1mRQjqesCM8S5nTbwmh0f7J
         g5k0GFlJV8GoP+GKD6go2VWi3JHfqrgKU4bOTIl/pC5/sRraViMSdrlu1y2Lw2bzJXFp
         SGsi7qtZu0eHXqnCtvCtP0KfHEMDmj6Se50Wiyok5Sibk9fOAqQKfUCgQAMeIrIoYHFI
         lWlw==
X-Forwarded-Encrypted: i=1; AL+hErHvumQXlXFA286q0qpkm6anNqLHhYIwN1hrD0acTYrBTsz8W4yhfyQLxIvgGoBjRXpBhDfMoxEz7Iw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHf9NeYqbE/aDqGBIvPF/Wxlw3AujQer0BkzjyWzxGUyNYwMXUY
	mA0S5EIOhfss3pMN1SyR91WqKCc+Jzun+q7B9FvYJzYkOKCGI7EiYqt2w6gUQ06h
X-Gm-Gg: AZFdTZf7elvoobpW1l9t12fDimwVpkiwIxLHju70+2k6vUkXIhDAE5C5w9J03oiIvJv
	HCDM1Zlo+vBn6CzIayI31EuCCb6qlxfzjQKFpQT1NZ4Vknc17y/Tc23NrbTjQhgLrfM00XdWO4e
	fraaJSEDz2opX1afFZJ2/X4gQDoazpkLOgAEf3Sxh1jwnFl3pqziYSaAXT5XpXaQnP4x6ETd2S+
	11nVqkmybc0mrJwyQVsGjrTOuPjgEFnn5D+nuAvgFjOkPvCvcp+lYAWOw8m5JuTn9u00GnuWlos
	+FmbgoOvtWUsA9nS0IDjG57bo/ZMGawittjeASI2JjYQ79LutKIaN6IDtRBsXmsYzGNQnBSYhXQ
	1PnqAdINLCOSE+Gt1Cvs+HRfDj0EzBkFQynT8SbYh+ARAZuNkTB5Q6SMeObc5zuy95Dzzyp9d16
	Dyc8DvF6kDZRbg9Vzq6luRLaQZWgEuCWkMksRPv6ruT/pUR2VZL5UIaq3KSjj7fp3McwFPHrtFD
	X6gfnRtDVxiHR1BwvV5BP+ZdnXlsk8opiIN6CPTnIFe44mrYy5YilXPlzvVY1Y5OHvK7OjY8c8S
	K0eh6GwAMUUvCqmwyNWAqQuVsk6Z8NenzM//WijnAxs6/S0+8kVtXx/T9kDzynAF4PgTP4Zeint
	g
X-Received: by 2002:a17:906:7956:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c5990f42a66mr22012066b.11.1797608462507;
        Fri, 18 Dec 2026 07:41:02 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c089cd56sm64587766b.44.2026.12.18.07.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:41:02 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next] wifi: brcmfmac: flowring: return an invalid flowid when no ring is free
Date: Fri, 18 Dec 2026 16:41:00 +0100
Message-ID: <20261218154100.558614-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

brcmf_flowring_create() returns -ENOMEM, as a u32, when every flowid is
in use or the ring cannot be allocated, while its caller,
brcmf_msgbuf_flowring_create(), checks only for
BRCMF_FLOWRING_INVALID_ID. It then queues the creation of a ring with
flowid 0xfffffff4, whose worker writes the DMA address of the new ring
to flowring_dma_handle[0xfffffff4], and brcmf_msgbuf_tx_queue_data()
queues the frame to flow->rings[0xfff4], as brcmf_flowring_enqueue()
takes a u16 flowid. Neither index is inside its array.

Return BRCMF_FLOWRING_INVALID_ID in both cases, the value its caller
checks for. brcmf_netdev_start_xmit() then drops the frame.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    Compile-tested only: the mainline driver does not run my BCM43684 (it
    needs the BCA host interface, about 60 patches that are not upstream).
    My tree has carried the same change since November, as part of a lock
    for the ring table; I did not fill the table on purpose to see it.
    
    This does not depend on the v3 of "wifi: brcmfmac: delete the flowrings
    of an AP that stops or goes down", which also touches
    brcmf_flowring_create(); the two apply in either order.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..b75b18f29e33 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -143,11 +143,11 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 				break;
 		}
 		if (i == flow->nrofrings)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		ring = kzalloc_obj(*ring, GFP_ATOMIC);
 		if (!ring)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		memcpy(hash[hash_idx].mac, mac, ETH_ALEN);
 		hash[hash_idx].fifo = fifo;

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

