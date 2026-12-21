Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873469;
	b=Vga8t673gKXebHXJKcjEsIAcjjv3N/p0E7FU8g0h78UQhRNsQSXpeRV0HPb4uAjXFii+
	 +9BQCCpwvUE/Pzbb5WKexqwOabGFW0N3H6K4tfP/vc3jkQc95CNWlgOWdBRu56E2pRdio
	 uwoEowwQkgNiD36QcO5uMMD/r4tn5+8W+ECm7L6O305jaCsb1G6TKZJF5/0VbVKbIISBc
	 xLgAjFL93Ls96gSzREIso05lF7Pk2CI5B7p7KLpTVWMXBzmX2RR9cKCXu2ULqIlo/6JRz
	 j8ZxwZuxHpNfiIRmSphkqzoJ9av1VKSyD5dNE2+h86+48g/XM1og0A/WU1qyVVEC96w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
	b=15p0pWKoKXFP0XeSHLCL38/xmCFJe3owZR55Ivg+SUWvpRx+JeUs7NauebbAYy0yFg3H
	 6HkSq354qX8WJvf0dE1VUJqvM53+wRdGJXsTiSLWwuJvTXIIdy/67xjiDerpFtxiCH/o3
	 U1ggcfHcE6tUIGrN1WqPZgODJkII1hOmVwsaZHc0viXeKMaPkKzxtpBGHaDaogJYVbOjD
	 xx159GpYVXCk3sgw7VOjm0gnKENI5nGC3sBzwV6R0gDSDuPfTWTWVRdmx0UJ4eYT2/B3x
	 zStDWxhPsPqH66ixHvUFjERaySBT5UPICst6S3S6MFPToBkFRH83i62FaTB4gA3KsbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esWg3tSD;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12996072073
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 17:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12996072073
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esWg3tSD
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2257736f8f.1
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 09:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873467; x=1798478267; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
        b=esWg3tSDvpc+T/fXx/dGUo2ldLHRkvA0VFoCbPlgkN1KMTGKdluLXCEH6dGSyIxCkt
         iJ3UwqMK3C7teBcynO64+14Roc911tuGP8vXjpf+wx4VBtKdtamtUqHZfUlzQApheTtm
         NwUCS5WC9833H4/KzZF4r0aW7w8izNSiIr2UnjtHSK042rjHkdndl2sMDemrs0RvNW90
         lX3WVnhrOGCYoZ9GzysPxTQoi65YgUu6MI7DVxFqMKpAnljD82xJdv1JRUuyb8yZ9f5l
         2npu1ioWL/T+A2viIa5snia0qxD5XRsFZZpLqRwGa08n5Frvws2jMSiEf6cXF3Rdi5AB
         aFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873467; x=1798478267;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VX6GkL+32YHae/oycUE/0kpSiGYMOeL5TY71gtlNGpE=;
        b=cVdLJnMbOX/NVy8tBreSsy5c+qHxuDanc1ssK3ExWXxbg4+pAWSWSOv9exM+2DIESY
         8RkSgbd5mWuTFWRtVkv3zyceF2MyZP/kHvGuTfGqlTDKrtdhfqSCWZ8pz/0nzHl35TOz
         RZJGcU/arh3S5b3WPN8W1JAwv/nCOmL2tyRU3PVDv6sI9BF6/qjnoT1ktVN01c7TjSkI
         0PWgbMbItcwLnjtjo0xIMcCCMkjDdAzYPXcJl1eecJ0kcm8N0AQTwemum4PhcOSOsr3T
         JCvxFTK0bVfj9qQ7PHki/dueQVhsfsYLVTnetqRR0OFlySaQDQ+CHX/Z0PwDRXyE5Akz
         8LOQ==
X-Forwarded-Encrypted: i=1; AL+hErH30SkZWcT0z26WdqS9BoHjHFnaBbb17xSh+/QMWFGi86BexG+ZXqGeMuPOtQPEbgse/t6AQV5AAdc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFOaPlDZJLWc7kyFIDoJk4T0z++0E/aTlAgrjSnNh5x2Va5rwN2
	GYOh0NYmLFs1QuImrqkZb4XdH8rJPjVBZvdMH2qjfyfVziFkYVDgsJCe
X-Gm-Gg: AZFdTZeYtNewqu6FB9owV6gCelL00nqePyvlUi4ufpUCQKB/QObyXG7wCWylD/8HPgS
	9ySTFQX6C54Gz5vsdC0eSHitTT3Bkjo2Srpd0YHB50nRcSh6GjyUXaIJIHWnPEJ2K3B3daE9kgL
	xTzEGmLI0XlfDjnaJlaH27aAR6PnHhtxCJfK4xWQ6jSjKPNWeBJyTnc3RWR/czOyO/GUZ2jZxyz
	CieMU/Y7ODduoCOLGLwuW2clF70pl6DY3OU62w9SaTX92ArnQXGlsPvuLj4+JRXDCckHBzmamit
	eEfsyUpberuApjiv6c/+FBCjCWQx9zfmYyg6DGlwzrZtxA9iIC5mUNMDcSuO3oDz8sxOIKgpBQj
	pQU22UTPQdIydBq8Yqh4B5pmnWOVK6cevXCWwvizpOoyOI5FtafEJegN39EHG7R0pthj4cVha9u
	y2MvSszjzVDsDp2LKMG73MHagT7IJ/yTrvKcBzWiKNkabOY4u4tppZqo+Ggqo/ZyFam2GRwsEhy
	FqAO0Q4i61GmOcuJTSa3wcz9X+TJuVwmH0x+c9Mh1SWvnv5KxCf0uU5BD1g4v388/HKUxKVgt7H
	o7DgN/c4ek3Kr89RN8QIbWOKPCBdN8wvZ7xR81XN1g==
X-Received: by 2002:a05:6000:310d:b0:4ee:be89:3419 with SMTP id ffacd0b85a97d-4eef68e2520mr11039814f8f.24.1797873467001;
        Mon, 21 Dec 2026 09:17:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm18570821f8f.16.2026.12.21.09.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:17:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Dawid Wrobel <me@dawidwrobel.com>
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Mon, 21 Dec 2026 18:17:23 +0100
Message-ID: <20261221171725.165203-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208122902.176043-1-dev@deq.rocks>
References: <20261208122902.176043-1-dev@deq.rocks>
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

Hi Andre,

I tested v4 on a MacBookPro16,1 (BCM4364 B3, firmware 9.30.514.0.32.5.94).
It is the same out-of-tree build as in my replies to the S3 and deep
sleep series: brcm80211 from wireless-next built for 7.3.6, with that v3
series applied (host ready moved as in my reply to 2/5) and this one on
top. All six patches applied cleanly and built without changes.

AirDrop works here in both directions with t2-drop and an iPhone, while
the station interface stays associated on 5 GHz (channel 149):

- Receiving: a 5.8 MB Live Photo, three times, in 26 to 31 s each.
- Sending: a 2.2 MB file, once, in 6 s.

Receiving needed a change in t2-drop, which I'll report in your
repository as it is not a driver problem. This iPhone delivers the whole
upload and then waits for the HTTP reply before it sends the terminating
chunk, while t2-drop waits for that chunk before it replies.

On the restart problem Dawid reported on the BCM4378: I don't see it on
the BCM4364. AWDL_STOP followed by AWDL_START within the same module
load worked 3 out of 3 times.

With the deep sleep patch (5/5 of the other series) and power save on,
one complete receive and the send went through. Over that 400 s run,
with AWDL up for about 100 s of it, there were 17 deep sleep requests
and 17 exits, none during the transfers, and no "no deep sleep exit". An
earlier run with AWDL up for most of the time had 107 requests and 107
exits.

Two things I noticed:

1. "AWDL awdl_opmode failed: -52" shows up in the kernel log a lot.
   Per 400 s run I counted 207, 120, 106, 0, 7, 9 and 39. t2-drop logs
   the same as "AWDL sync: Invalid exchange" and tries again until it
   is accepted. The transfers completed regardless, with a third Apple
   device nearby as the AWDL master as well. Is the rejection expected?
   If it is, could the message be a debug print, or rate limited?

2. About 10 to 13 % of the incoming TCP segments of an upload were
   retransmissions (413, 471 and 570 out of about 4280), and ping over
   awdl0 to the iPhone had round trip times from 3 ms to 1 s. I have
   nothing to compare that with, so I can't tell whether it is normal
   for AWDL sharing the radio with the station interface.

One receive stopped at 2.9 MB of 5.8 MB and I did not find out why. That
was before the t2-drop change, with power save off, and it did not
happen again in the four receives after it.

Not tested: 2.4 GHz, suspend with AWDL up, long runs, other chips.

For the series, if it is useful:

Tested-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com> # BCM4364 B3

Thanks,
Ignacio
