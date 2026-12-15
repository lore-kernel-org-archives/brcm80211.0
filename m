Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374428;
	b=5WY9JaI17a4FyVH6FL0F2a8owvp8xGksCx4TZe8gWkW+tKKa85IWyJ9mNjwEo56BuFyS
	 y6WwilCblHNFh6slJW06YGeVsL0quWuF58+ghf57/IWVUGh+BwJm1klAmxk3yfPWbr7AT
	 v74prH1flT3B0KsCZRXQtgkIQv9ddqQDxx0GOQ4z7BcXPc59rMnFUBexJEcEsH21YTNWn
	 5+jeuiLcmbeUNcL00r+yDayf+1dBAK+KdDg9MPEdzo35o102PVZdUz+ccxV5HygDeQimN
	 yeDPvyqRmKl0OL0ixgxYsiP5NNzIG08qUUmTJcWAUP9Cbsdj27vzLYHmwnZ3dg1Ao8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
	b=S3WxSnj1oGunspIUtAW/hZ/XTCvjn6RrNQ47MUja3RY75/JoEoM8gPq6k3GWD6RAGXBl
	 gM6pUsMeymH/PTovGBWTJ32ds5FkeqElHu7CYMeic5gLYrn8wNizIUdWBZLAgrkoTUgRA
	 nmfBg9AokxxeeY+c/zyxCdHAkbWFMGfCSISBzJ1S7c48Sxz8P1sSxBLXAEufie8Yyk/Jm
	 kPgcjstenTi2/qMlu18tIDCZzFO6ceDrh77mm1KZ6Bf1fMHcWy7YbQtBRqueWvYUkobho
	 uCM8+0gKcO8x0pxpO4F8ZTSr0cGIRPiK/BVOsuvY15LcjDtH+vJf/dglycNoBGOEoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucsxeikt;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3BF606A322
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucsxeikt
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1070786f8f.0
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374426; x=1797979226; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
        b=Ucsxeikt4bVdJFF0h0E0jBtoMV6ihisRheOAJGVdT/mV8sBAFX+0N/BSH4wcKav02l
         8Dx+JsfTuaIPB1qjxtR+fEZMknplcstTq6JJ9nJH/2S1/2wWbApV3QsVXUpS3k6AqB7D
         pPS+imtCkgY/uc8fhDLBwxGAWGr4tvp7iR+mu5H+NFsRV356A0IlJXMkyPtwnOVOgJul
         8lzuSLi788tMus0AIFL/kq5IYaJKHvzoyOO/uHIC5t7jN4xlENFaEYtwdrljF5tHTMn4
         92gp4VltWvu8iYk/hmJJJHGflPs69+7QmV/ZuN5SZt19zMKagz9mXCQGbhMs5No69I04
         fQ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374426; x=1797979226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+vN4OcMH/4xNZ/AgJNM7MtcSYsDnl/hBD5cIUKl9bPE=;
        b=jwi7Ksm06NyXFgY+rxY3ai4MB+uOFncHDJkonfRh+MbrEzaT888mumV+egfJoQGKTL
         RqEGMX5Y7rVtBL1gKldvuyaWh1/JUl3mcvm5KkwiY1tbhBWpLPKReIfp1NhmviNBJyS+
         hRzv3mKCl0kI3AhsEy8j1p4y0z4Vxcuuazo+p8PkUhg3xJN4qEA3R9GmpCZ95oJpdOVL
         6AeiLo1kgfX7NuYnTaN91k1/hOYFJEA9J5YkLUB7v/JmOCdv7TB0EocDYj+3xFnQxqYp
         YyiFUE9seU9LdSfl2QO0+zJ31cDTyoIvar09vw46C8j9lQFWRvpOTWoNG0zNh2y1iKO0
         jFXw==
X-Forwarded-Encrypted: i=1; AL+hErFa1ReBbiUvKTdYagmaBncJM0MKAuNTsKVNQ6GWtYk25HOZP0yPgj9DgiUZJk/A61OwJVdVztKa/e8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFTd+GIpHCbpGBN00pVWnrzGGWY20KHw91+pWI5V1Y+gOY49TUI
	2YoxsGa0vuAEod0irI9UOqmchgGZCH3GmPo0IHj7kcNGRc2E8dTxgrRs
X-Gm-Gg: AZFdTZfA1dvqFDHp0Pf3B7zS5ZTWkqJmhvBQvq7jEowKq/DsK3pnZgRCVKFz4TyHxLU
	RoqV+kI0UbG0Wv+2oksDjD+akCWZIlcYzOjecL/BVQomtmwOHXdA3R393Vt//kImt4/imvlh8qw
	vFrtqh6MVtcfpMylXgnWvNBAJEECXJw07wG7UURLXE9npoB4/P+7cuKsLiHP5trISspz+3jlquj
	3izoEzWR9kJaDpGBBFR/MPkyllHE4ycCNvZYCkm1AghrxdfGLvH5ewlES5r+LoKxJcajPrO1SyI
	oyRxEo0s8dlppy8PyeLZhWLDAgaxzxO0CfGZ1ap0bpBTZTDZfXMkGlywR4il0Vxyq3KH+s6OgeG
	AIwzZ2RwvQ4Bp/o9ZL75W9TE65pgTtQoziIO3ZYI0HN+qIz+baCJnmdca4/91R76WYu9HsF5J86
	XCFtGK8nroVONNWfQ0erNoaJf/Y/dR2pu80kSSVADWzXDsSXPf1rMu9/p22VMG0gS4jnoUxoBuM
	Y6NToGxVb8v3vU4ErFTs8BdKnUzUUbN0l6597VqKUz/iwgoKsPy66kFD2JoHPt2pLWYEIk9+ssC
	eJ09zVdSPAF1a32eun/8l1U3RQ==
X-Received: by 2002:a05:6000:40c8:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4ea5cfa0fd1mr1399107f8f.57.1797374426231;
        Tue, 15 Dec 2026 14:40:26 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm1545027f8f.29.2026.12.15.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:25 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 19/25] wifi: brcmax: add RX calibrations and noise measurement
Date: Tue, 15 Dec 2026 23:40:23 +0100
Message-ID: <20261215224023.182441-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266747@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-20-wafgo01@gmail.com> <sashiko-outbox-266747@kernel.org>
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

- brcmax_c2c_dac() always runs TX2RX and restores the AFE override on
  the error path, brcmax_c2c_setup() clears it on error too.
- noise: INT_MIN is the "no result" marker inside, so -101 dBm is a
  normal reading now.
- brcmax_rxiqcal() is dropped from v2 (it had no caller outside debug
  code), so the two iqcal points are gone. The tone code that is left
  is in tone.c.
- brcmax_dccal() stops after an rx_part() error, before the pulses.
- brcmax_dcoe_done() masks DCOE_ST(c, 2) with 0xf.
- The RFSeq and tone polls use read_poll_timeout(), they run under a
  mutex.
- div_u64() on the 64 bit sum in brcmax_rx_iq_est().
- D11_MACCOMMAND is written with read-modify-write.

Not changed:

- RADIO_TIA_DC2 bit 12 on slice 0: the vendor driver clears it after
  the DCOE cal on both slices too (it sets it only on 5 GHz). The end
  value 0xc00 is the same as stock on both slices.
- noise and rssi files (late completion after a timeout, bx->lock held
  up to 1 s): debugfs only, it happens only when somebody reads them.
- Plain read of bx->intmask: only the GP0 path and irq_off change it,
  aligned u32.

Wadim
