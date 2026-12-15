Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374416;
	b=A85Xho6U41Mlo+N7LvsDX7Uhiq2iGH4+qDHxAKvKrKHdILl+5bZFQO5MfCgx7aHyaRdw
	 bdXckhpE04x3JOUi8dlfyvBpVatb8YqS2QfD/YLhh17Sdhs89GLxrF7m5RmsEdUw/S+0u
	 L0pH56vKYyRTeOdgQVNoJDX4C5EB8VDoCPhzG4Z+dhkAhOzJi9cJG+nSr1ae5IIZcACR7
	 Qim0yLbjflGuwbThOtjHwyJOAxGil1XdgfghaWnb3qvO1oxCxh6GS+2+s25H2jGuWGbPN
	 0HAFKcOqypZF+a6vUQAsgdLL19bXdvJ5yM8JHRK+mER1Y92fI597p478hhXQAIKCXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
	b=OUngWCR+pFwx7EJ1gRGXzBoG5guHVyl0tBaACx6QPIxUdgnp1pNrhZ/QI70cv3K5dodf
	 F1oS66eQU22bs9/Yp+0nNc+pw7w72zR95GI3eil1mzhh7yKEz/ced6wJB+aLLx5JPVTAq
	 Raoo35Sf5wYnor1qw8uiIycIQPH/uvf66Oe4AttHlF54QjUXGdMT81U7hda00iKvmUmCH
	 vRNN9NO8Y/ydA8hu5Rnz8lAUpumPjfRq6G5gaoVeHduJslh1BNOjTEy0xd1umBDk5yAMP
	 l1c/kVy9W3KC3AYLnDSX8FsJcYFLNTM664LSlGnr/rArHaAZmEavb3MZyEQ7V78fBug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ+n4ZCY;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7556606A322
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7556606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ+n4ZCY
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so9542615e9.0
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374414; x=1797979214; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
        b=iQ+n4ZCYB2ZHp+zT+4GBy1G1BU2Fku6JT9TW3YkAJl903PAgwlvxzAjAIFpu8qAF5L
         ktB2nFfdKF7WiIr4w8fXF0N2j1wo6y4svzo/cyu7HkEAlwvk8Vz7u/PHQK47/3T2x4up
         4lDw+hww0t3zUAIKFAM8Vqz/RGe+GRJtNZl9h27pJAC5YpwP4XbbPXRHD9yTJR39blGp
         22doofejZ/Nupfht6zfpIjSmBw0YhOHQES8CTCgxmbd7D0s7zqqfbT0YmPGy8oXTP6QX
         hVx7xOGSCSMZdC8XytrAFHpiE+GvNFb+WiXZv8ZtSThhmJ57Y8dcOX4iEWGmYRKK73PC
         3whQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374414; x=1797979214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
        b=eGGnVJgZHteHQuduDO1eyQ02Hpi3NxaqhWVIpIfEGWzrSh1QOjAiFX0gkuopc7OPwj
         M9ZbGIElg5TC11ozFpH0eG6eZhxAzszJoM7TsGYkbWewbuJ7gwGYW8/+3vrgV6ENWW5N
         y/vWmCC94N7Kv1otHLjPaAyFaJrhMvIr/5jnxPTVxMyJtwUqijdyoFNgyvGg1D7IgCCB
         UliCxP5KkHjfFq7915ivDLZBfPO9NK58i/SzuZO/0m46txP0RpYFFMNRieyVmIzGmPAZ
         HhuG3zoWJJVPMvmdescTm+A05k8FmEYCLDg+uH4oRfweivsgk6s+M+uSQhwml2t5WNuC
         j0ow==
X-Forwarded-Encrypted: i=1; AL+hErF0WEiwmpW4h0iScKskYTIfvu9NugGPPltmu0cBeKt4BhLNSJzSzMPwuxiAP93ckKxL9OqXJZ5D4lY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHpP/kAbVrCc/dxra2JqZBqJQeikjdMEp03PkoL2f78dsh+5z6t
	M6CpBkYNiiI4RRg2Xg4V/+dtcojBJYSS9XkxHRb8bpyICf/z7ZJ6OOxt
X-Gm-Gg: AZFdTZcC9Mh8Be0KMSQynnxA6pSEnZmiwoceY8PXepL9a0K1kPo5oY9VvaZGuUtJUvs
	TW3uhmEQzvvXjGqwFRnqpWGIEvhaGmxLN9Bt9SR34qQvE/aa8I+ZIxluSfeGW5/XJR+cUxLx8t9
	3zGThNO4VPh9ahpBlZImIhadMDNjVqIzksQyq9hb9i2ZyJfUAhWZlgTKkXh3eqym2SPBpn1hB62
	riFwR5Gmyv4fUkC9DEA45tVwAW5lVsB0wD0ldqzUroqX4Yx6KtZ4DElTcrXggcloWQFwTuqRRxD
	gq8h5EOww1y0LUIZQ+JmQK385PoV1JA0zs1Z4ULhW7GmoIg8irGkvX+0OfQ9ofOuTaMPrjlfRpo
	QzpD9/elzjK0s2WDUOox7TIbCmeEQL1Bm0a3pARNYK3MgDYChpO7EgkNOEM+/GHMVrFIgcpKED3
	IzL7unp6Wlf6k2EMe76mzlFTtfvHPW1NX7pmRWgsS3NjESJ69S9QhphUIunihH5DPUXL3cx6t4z
	aB2f4Lbw7s4nsQopcVBiKSREc1E/F3EAJl1yEyrX7a8rxgUGeyFlT2SL/kmMJQcHy8OcRgLoh9t
	aODbfcDFcbMFihnZSbe+qcONZHCL3M5goJQRvNCFey9HAzYf
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd92e6a007mr12486605e9.31.1797374414148;
        Tue, 15 Dec 2026 14:40:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm81622035e9.12.2026.12.15.14.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:13 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 16/25] wifi: brcmax: add headers for the BCM47622 802.11ax driver
Date: Tue, 15 Dec 2026 23:40:11 +0100
Message-ID: <20261215224011.182331-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266741@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-17-wafgo01@gmail.com> <sashiko-outbox-266741@kernel.org>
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

Thanks. v2 of the driver comes as its own RFC series with the DT nodes;
PMB and bcma go as separate series.

Fixed in v2:

- struct brcmax is about 11 KiB now: the STS RSSI table is allocated
  with kvcalloc() and the per fifo frame tables with kcalloc().
- Comments: BRCMAX_STA_RIDX (normal 1..31, probe 65..95) and PC1_SB /
  brcmax_phyctl1() (place of the frame inside the chanspec).
  rxhdr.h includes linux/bits.h.

Not changed:

- Slice from the core address: both slices are the same d11 core with
  the same ID and revision, the address is what tells them apart. I can
  move it to a DT property if this is preferred.
- Board PA data in the firmware file and the 28 dBm max: known limit of
  this RFC, the driver is RT-AX56U only. The TX power target comes from
  the mac80211 limit. Board data from DT or a board file comes later.

Wadim
