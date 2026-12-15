Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374435;
	b=Z1tIxpNnFDAhZM3t7YMgp/eKvYUQERL4dLRkhxYJ+iNkhGutedirAQSqGdyRFzSeGncn
	 2VYMvzmMJUfsJYFhDQR9wnFHELYo6UIf6XwDBhUX0jesjnakPvz1I+yc7bFjksc+UIwV1
	 Lx0Pr44H3R6Z8jhgEoZgpQiFSNPwcBTu7BPuSRW0VaFiYW3vrMBk3NJd8FKUZH+SD0YmP
	 NHksfMYUgVcYQweHYosJeeV36OJOlTo/UYsofp4Zw6HVGkSJ/98Y/tm7WHucNAvqD/Nu6
	 XoBGkY+zuT2TT1Uf37gu+7ixHVoxn8GIwRpq+VqO66WQNufNAumWEu44uto9r5BuUNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
	b=N0CJy3v1UoiHfQ01uN2RjK8e4MLHEFLhlTqvR4UU8WBSokMzkb7ZrfqcyaAwIFCvVRXp
	 Ba8Hz6j1Zpndq/VnDKn32jrM+J9/F4ClGziAFPfNyXDxdnY5jg4MYYOIQOyMN8uTt/644
	 MxyAyZ5zBwW81+mcrWLfgZGePcnnHYv0fGV4Ga7FHWLA3RELaFhQpR2gKf+nJbhldRJMw
	 206ELkJ2oFUGzXv6fbydEnkRUKfW1mOl79utGwCqx1b1ZIrflcVvRtWNHlsPyalTyZJrF
	 v2Jyb9Q7id3IcWF9ALePzGp2ft264+AL2Ov+et62a6OUEo9jcDCYkglajbr+0Slpxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8DDnktX;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF9606A31D
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8DDnktX
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so857973f8f.3
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374432; x=1797979232; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
        b=T8DDnktX0s7hQL3KbD0uNzWzg9sLyLGkltzE0i+eTX1P6J26e+deyZrsC61ziO/0Qe
         ma/I/+AGfPjzLRPzJ46LEUPCTBEulKtTdMfnCO9Y3jo7lOcIHbFsq+uUj+lc4z4EO6Zc
         twSBQYrd9iEDYSsW36wZm2SlDO9Vv3C4h8TGTX0QHxAUAh16FnrQL8KC9v7gVRrNW8i2
         hqnRWD9lWq92Lg9DedtYbL/kK33NXx20vyLClNSWIUyVXhx9K596KvrHzpJSoSZ6irRy
         hORQMvPnh+ikaGaZsbUEtXRy344umQkwXy8MnWZ8Bn++SDfnl/ztdP+lqUKFLf0fDfZ7
         qX+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374432; x=1797979232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dUtUfppQaAZoInVns/mdPee+tOJA22yUVS9V/vuSOk=;
        b=mzO1UrP9g/1maIaSBJBAsOZ1FH8SuFWG4hFbeNa2dnxJE+LcpmU6ivXUG0EskAh/Hq
         ZeiTZzAuZe8znJLtU+SoKyMaJ9Fg/Iwpr2ca7z7zqz/LOHKA0CgZxcNsInK5isiYummq
         tlZMTCxQD+1U/RUXitY21ZyhE3gBAX/yfZuv+fMDT7DpWhO9ZKqIkI3IB8Xmq2JQ0TWf
         F3IIhOiJoD9oe/evuvk+8Kv/LUqihhrS76U+GBaD6g1khufy4YwswdfFT4Jk9V1MvGfc
         jvKT568jD2DXRW7KbhoPAYpTCDaAFAsqm3BZqNdldkQ/4ibqfPTHViFGicqT7iOmqRDt
         xg9Q==
X-Forwarded-Encrypted: i=1; AL+hErHT2W5j7EQX4uv5OQTanLLcgHgd8O0NpdXHvg0zIjpm6aJgGYPGJ0itqrUfKIODrRyzgKA3zuDHaSk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtxzlS3wmGqOpzVxPP5Pq6JzrqLgMOynarZcWdXcBfscka9am/
	NH9JX9MIrqtYosQE7rt30DCAHlry7hUbE744SUK05fYmZK60moVNFx0C
X-Gm-Gg: AZFdTZeYRSJ3+N5YPyhHxmgQTdi5FTvndCchUhJmFDPeDM2H/NJ1RDM3vq3HL9fhZ39
	EHQLLwZ0TI5zOXBOSxnYLK/zPFZrMFGE5r1Z9QXSj3gw6Zwzp8XkEqiND3HoXiusxLyLYtHGuc+
	nwGKnHfqDPwHv1GCrIsd8Dxojh4ex4v+wMvFNWqC2iq/gihm5biOxfg1UAn3LjUKsbyzdT9LQIP
	64rQZVhDFd51aL1oe/OswW1IbQ29eNikNadTx4Pk2ixL6+UbwN+H+qpRaneGt2AZNgk1Y4qdM6S
	8e82X6ZhJZoqYWgPhKzTi3edhh8BRRwtRk+CG29PXNE8OV6kz428cHZHirecX1E3C+IMG/q0nYj
	hhz2l8S8rkUJ+2pLdPv9rqLw8jgb6wdGEK+4O14b5NLyNFm3OCUUkUrPAnKvEUilTjBH5Ywz2nk
	BFE5k1LVx50ThGDA6CTxdYxnbFCZNiMC1kMW8mo1VpktC8E3Ksouepwa+OIKOrUtkf2VOlBk4Uv
	97ljg/ZDUWuLUqv8WcTYZLHyEAa06xyNAv/ByeSG0NWQfEyyZf/F7vgH5JzltmH6joIZkzAGhRu
	XTHFjFx/IQC2xDaRv+HVRILTsrnjFS2NSA6HKC0xY7slu3Y=
X-Received: by 2002:a5d:694e:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4ea7de5ffd0mr488496f8f.49.1797374432526;
        Tue, 15 Dec 2026 14:40:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c756sm1345673f8f.25.2026.12.15.14.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 21/25] wifi: brcmax: add DMA, buffer memory and RX status ring
Date: Tue, 15 Dec 2026 23:40:31 +0100
Message-ID: <20261215224031.182527-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266750@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-22-wafgo01@gmail.com> <sashiko-outbox-266750@kernel.org>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- A buffer whose status stays at len 0 is dropped after 100 polls in a
  row and counted as RX error, NAPI does not poll forever.
- NAPI mask race: same fix as in patch 17.
- brcmax_sts_skip() is gone. A dropped frame keeps its PHY status, so
  the later MPDUs of the same A-MPDU keep their signal.
- The unused BMC_CMD_TYPE_* defines are removed.
- The dma.c and bmc.c header comments are fixed.
- BMC descriptor of the second template area: the value is 0x3000 |
  0x54, as before, now written as a constant.

Not changed:

- SWIOTLB: this SoC has no swiotlb, and the CPU does not write the
  buffer before the sync.
- 2 KiB RX buffers: I do not announce A-MSDU in A-MPDU. Bigger buffers
  or RX over several descriptors come later.
- Full buffer sync, wmb() and rcvptr write per poll, STS reads: later,
  after I measured it.
- STS stamp: invalid entries already clear their sequence, the u32
  stamp wraps only after 2^32 entries.

Wadim
