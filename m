Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374446;
	b=Hkp+ImBIZERmO3V1Vgc+CDnlgGB2WLMIiBlb4mNUkSmif7cK1jZlrrTHF5O0To55DYyz
	 hdIhwdeoM3XiZ7CqRJDcvrJbIHU30hvwIVArdJPIrsVQC/Xy1Y7w1xml1PDRwGWTZ8eYM
	 voN3sQsHAQk6n9LDzJnd03OfICRXMOA8KbKayJ6eqoxIQ01inW1HiiIOsCjCNIM5f2fNC
	 byTJy+ekFadHel7JUNJLN/bAPEwBr7aihYRjS55PGOzdDJMXR7u68RGs6C58lrMLxmgJC
	 i1ik8Td6mhdphKzD2yq1ihr9BZZydaziy6rvzC4BPDjQnUdU7sActIIctYIIiY8ApeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
	b=d7gdo9WRVWCjTsesuK1IJwjNMXFo0vt//BL72qI5nuTzReVJ+mCuwkf/U9Iaf1DaB1qv
	 domszphjEagv4M/sW1USMX4lata5V+7j4x38iqvNiCZYbPDXvofV5SPHgIvPs+yyqTKXk
	 AjoKyqCQFQ2HWozLlrmAr+gunw48YXAt6OfewxfohrPfFCDQgipk/ZO4FNSQK+lyaBAiW
	 j6PD34/Q2dwbRPcA4ZY96G/oTwLnlENDPtN0agk3WjzwYNF5VYGBL4+8/tCDmR5m80dvA
	 Ewdke3Rb3tVgtWPLJ8D7uRCEm9ddGau+HlU5S///9p5bFNNUHXi1hPFvo4nO5XHchZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdvbbb07;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F13606A33B
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F13606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdvbbb07
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so11863965e9.0
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374445; x=1797979245; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
        b=mdvbbb07TL/R7hNEgH/ZOBBFYOEDYY+QJKgokHkUb4fiydon8nV83Zo25Q3B78814s
         Qoa6b+FQVk9kT0sJKDb+6t7tYKcnTYlJG+FirSIlEvVOE1Q1AWMtwXMOd9uXawgMohAa
         i3c3hDLmxRxaqC1FRZoAKYb/CA+1Pp39rtkF12zZNoyMc+zfikRZSOQ/pOsnqpAP/owt
         de5qO7cEGVfuUWW8QUO0fqS7sFSqk6LFae48HWwO0Cqva7dq1mzqRoHzpg7xKthzm8zG
         H7Kj3N3iVGq3BIyEqPWS9/lDJxthbibNbsTiTRLt2nuNcHybKEXLK/NFPu786znJB+V8
         ZWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374445; x=1797979245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
        b=lMMEi6CDbLAIAmhGthxkCGejhY6djnw2fSOF3AXh8pO0KKHy/Vo3um5K61L7FNB3h2
         2uj0xCbzaMDH2ZDEpngYUsgKrc+Hy2wNwS0pxc48Y9IuB7pitECvUuE14gLiFslQzSB+
         6E/1SFB1bsAQeB/1OsRlIPj5njUkI+iWNFmsTthRysYuuKeSWskJK4TD6o47SkP3xZdj
         pVE58NcjnR63O6RWQ12/giBHfB7VFqntG2cobT8yuA0swzHzXlfBb4UC/3SzSwJlvMBV
         Y6Pp1V/Ib9AENtwkGe5CBnVEmtV2YTNqk9aanGJY/Aa6OTmUQtOxJCya76TI6rgvaPRL
         ibXQ==
X-Forwarded-Encrypted: i=1; AL+hErGeO6dA1+kEJviJmisffQ45tZeie9fNehatq+0b85U00GpuWHNoNklT7m5XswK+sMpXCfo3GUb291Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uFeVi5VlOJIJ/wlVD/puLjMHAlwUYmDKmoYxICUaNLAgbIwo6ff
	XaW6+sKds5iSXpVAy9SeMv3MhfPgMRpiFxEf75gIv8tD8tvvIMloubvW
X-Gm-Gg: AZFdTZf7dsF+WZ8J3aON/KAYmQYytHS2bs7p2CeeBUN4X9Nzj40zcNcNDcD30arDxTC
	PvFdOmPHpWA2EhjiLrz4XNsVTYwEu0v+7BVG8JGPCcnfpNPag1Tzm79LW92HuXRCAmF6yRzcYGU
	nHioT7RBg/3UExBjjGlozv8E8BD3Ez1lilFjgpg/QyFtPmQd6TzWhZwTcf+y2E1EwSz9z/e17eW
	hyPnS1pSdBgBz7ORAZS8/ZUkLq2WVV6JG7n+ht/xKCvphVWRltPkmLv/I9gVp5J1RmCZMCWV00k
	7JW/WAcmhl4rJkM2TY1ca0A6pOBglQSt1csxunQbAJ1WIBrteoJt09wBsPQ/ToMUXn80LdFKDYn
	HvbcRLwW0ctJc7pCmN3Ztn1/UCmaPGHZShfRqL/q3h6nXUaL0S3AsjPOFlV0MYuc5w62ehaPAG+
	tHCFuIHzWGsYt3JbFat1oRZflfU+TwTas7ozpASEGv1S8SxbMSsqNFSR/FaeCtrx/XbEOQQ2QEf
	oDfuBX4uxYc2YRvPxVU2xthqmgFkKiL/tq4jLl/Y5rppNpbyEDsNDU2FCRcZLt9uHqcT92mIZ+e
	e8ujSYOXhIFuXGGWNx+vyrjFrsWDd8HgEjm26+etDNO80MzF
X-Received: by 2002:a05:600c:c174:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd936afd04mr7264425e9.5.1797374444739;
        Tue, 15 Dec 2026 14:40:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm88897575e9.14.2026.12.15.14.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:44 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 24/25] wifi: brcmax: add mac80211 support and debugfs
Date: Tue, 15 Dec 2026 23:40:43 +0100
Message-ID: <20261215224043.182821-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266748@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-25-wafgo01@gmail.com> <sashiko-outbox-266748@kernel.org>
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

- stop() disables NAPI and drops the pending TX statuses and frames, so
  nothing goes to mac80211 after unregister. set_tim() does not queue
  bcn_work after stop(), remove cancels it again after NAPI is off.
- The debugfs tx file reads SHM under bx->lock.
- The HE color is cleared in bx and in the PHY when the last AP stops.
- No radio tune for another 20 MHz part of the same 80 MHz block, so
  channels 40-48 work without the tune table.
- Each slice has its own copy of the legacy rates.
- VHT max A-MPDU exponent 7 and HE extension 2, like the vendor driver.
- HE nominal packet padding goes to bits 7:6.
- HE ER SU and VHT MU frames are dropped on RX.
- brcmax_chanspec() checks center_freq1 for 40 and 80 MHz.
- Link entry and TX header points: same fixes as in patch 23.
- The ucode file shows the ucode revision and verifies the code only
  when the MAC is off, no -EBUSY.
- The debugfs root is created in module init, before the driver is
  registered.

Not changed:

- 3 bit LE_KEY_STA: vendor behaviour, see patch 22.
- noise/rssi lock hold time, seq_printf() under tx->lock, u64 counters
  on 32 bit: debugfs only.
- he_color plain read: u8, no tearing.
- decrypted counters next to TX data: later, perf.
- HE Doppler and DCM+STBC decode details: only for monitor/radiotap.

Wadim
