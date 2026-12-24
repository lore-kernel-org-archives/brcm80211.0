Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798092515;
	b=GoGef2GnH5ba7uRz/BDJyOPCnDeTHC2QwEnNfVJJ07o2mTC5AkF7OdFYidV6PajKSZcc
	 VUXZ28gp7H5T0i0NQ2FhAipkUWNYOplkxgt1N/ClYRA3FxRTes2c7QJegX4d9fWw8+jvZ
	 9y9G1MYExLDQiIsC+coyBT1OwCUUvrnM6yDQwdRcA5iidzyQtRU7OX7KG+0W1KIxDpGPn
	 DaLtZ/oaIMqRTn7Eac01yAZonOKRi9aTb6t09qMOguhBK1ZjvytIlci30aakfyBtuxbdT
	 AsnbHSUxCmfGG2qs+k8+u1Oo0aXoXJow+0+gEouhvwGaHY5dJeRicbTRfDMs13yWKsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
	b=yRL5bBsufu90V+RsvURj4y1nohpZQOFwv+O9rNvwRZRppDYRk9zJoZvBGuKZFYBJxPxB
	 COdlvBvNzdwjDTChlM1xArKKIBy4Q5+6C0wxLH1n07SNCVt4kv7SPbaBw7NJNUvlRgVkq
	 VkvzcZbcBZ9xsQ70Z+SryGfbvrsYcOiv8DGUNex+9+qeG2ij0ZZmQyRCTDANjapj50Kkq
	 GtQBNpsPZQU1T9tMOx/Z/vFR338Ed0eYlYgYtMXrCmpX+/4USUqCAIL6TnjYYqxUgb9x3
	 3z3tkCUINbvDS6iWF37JLp8CxP5HnJYCloMsTSirPHDRHnq4xXYrP1f0u3bnNkuo7Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X76/eSdX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CA9606A334
	for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 06:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CA9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X76/eSdX
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-7321702c4f9so1456854eaf.1
        for <brcm80211@lists.linux.dev>; Wed, 23 Dec 2026 22:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092514; cv=none;
        d=google.com; s=arc-20260327;
        b=LGTImynDUogodLapfjSxI6PcyH5PEP+bIwEegunBHj/cSh94EZsQy0/4lgutkp67OF
         LSyKJc38gjVuTQrDVUBfmS/MD/63NV51fkhLA/vOx8ziDrEVrN9rgkFJTA66VeHr6eaq
         qgviDxP8NSOnlTly53oh+2yETDqRUbCUQxS/X/5yPb4UpE+g2SvGG8PVTztNsN32tQLx
         Z4QKtfvc5P6IbexY0R32rP04491ElDBexaqtQAUpqsC6v45DZv17t7izNvx7iKEVTHUP
         CVrPvf4+8fk4Ci9xIoi4XnAPtb2rzZuMF5iItODMW+V7TTv5Ec5c7rtpipun+BxqWQue
         47hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        fh=i880Zd25OPmxe5Wff/uF/tQdFuheD+YcdfIPWDd0v+8=;
        b=r/NAhmvMGc07WIFb4VUtlDxaInlapo/kYds9Dn0xV5x7knRECzkrLo/+Wtaj1iA2zq
         0ZbLWNtclB+oCyIci83Sx2sFe8r43eZQmT16R90oow1fq/BUUS7xYRmkH22nbDjADrzp
         cg9SpkJh0pp0nShM+BDI3FNiWOqrmool7DqmfJS9BBzaDLcNnO6gkfgEeHxLtj7w5SLW
         6bN2upA2589EZDk4tN/U/yZ5J5F9XJnHrrT+pb03vE8V03LzygcEANNn4+Cxxuz5eNXF
         cZsEc2jY9xCfiLQ9cX9V4a+nsAFtMvoRxMnvVsiutm7OZ3pkjKA8PYg/qXBnmQ4aGVZe
         JeBg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092514; x=1798697314; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=X76/eSdXafDQfPrR+1qXY5xwJczx0Rz9cAr2UQvZ730ZhS4VwtFK8zpnik0KJszV+s
         VgE1GgmBTwojnL5DRD3NNsUC0Kmy8h5Wu+vEjLPlLX9qj6BACInh+BuaCs2x0EHgffAN
         6EJt4vCvJWjBBZHryH2MmMKKyRjEDNQOjXFefh+Kdwg5lDO4LLM+EF8GoWVDcaHsT+rt
         FPkQJy6kY98FT91ke9OJNQULiUNCNoOJLWnTH1ePx3TA+NiZtqsP8WS2vniuFi1BwTws
         SxHS/+Z+o1N5qOor0cAEraQDIip9LFi/EqltiVBEyWyQLGTMxXO/w5n7vBqsgBLQfpc7
         yLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092514; x=1798697314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=xYUCirkcUy6RTy/KCCaXioWlJ6P/7hYBN0iUpDibAHkfRVfne3fxqCsItoZo9djS5B
         nxl32lwXaPvJl7Kld569aonuA+OTR7YpR0NfBLjyfsculMDSjjc1JWHcmbBdtaL6XSlG
         AdsyLAV7xMTmqSbEnljhI0YEDl2Uzq2jiw117ZUvEGNEOZHf4FL+GaqQfHEand7cHPXE
         wkd5/ZSxvV+VRYVFIJnssq5Z2gu82XTNxYFxZHplDIhh9IUkxOYt0Us1XOzQB6uWDOA9
         dig5yLErLUj8S4b1waW8cUdJcC52pEVJyhGpWHoUkRRwHXNdz62hpmB7FI+ckr4aj7uv
         g9jg==
X-Forwarded-Encrypted: i=1; AL+hErGxGS7U6cqLEBXMvXXddEHUJsM3A4rqqwWElyEC/Ux1wxHh2Woo5mLIAKQH8AENameYvCSjkO9QVDY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwPS2o3+bW4ZV5asIo4QvIX93HVwmjOVC2HTDv7kXDRx++3i/O
	Obd8OONwqu4FXdHGwK7kfkH5v4Slgz+TqZa+bc7HHQ9QVYLBPD1TOvRpsUchruL/cJ539xn91AG
	JABRhwM9+GYdYuJ6CStQQjnSUisfLcDE=
X-Gm-Gg: AZFdTZfzkC7ic+0tmRbry/g+2Sw34SpE70bNCwHcHPxr10uLzFJlHxSSIAnjielr8vb
	2K/veGHRTzgqWqhK/Xm5yPfG+qm0Evisby8AoaceJ8hgQWt03wCF4CIGs7m5lWICmfPxErh4+Nq
	1obszbYkhLFH2xrHsyu/iUISKt5TCnAwPLMmtIQtHJ1yLPEZbmAX0FqZ4KVQ1SU0mHJ+meNVKs0
	ouDUa5M7QBiRAHWMFJT8wF2U1Q7bvrjLOVZVJr4H7/DkiChlU0i1e5YIz5pdUOqtJg4LyKMCrQY
	rhJRs1/X04wili+RW/wb1n7UXabIbJxzlQJXzA/flhjySfzu7Q2tlULNj9riswREGWA0qzIFNoS
	7tlF4706kCkCFCoq59XPfFcl1pY7GbJDVZBdznNuPigMRI/FDiv4VycCUfkZc8JHDzG/HTqr3yL
	iy0CVaA+FbnGyFxrwJPH6bQyNocX88QzXFafsCkMnih7Q/ZngwimbZ
X-Received: by 2002:a05:6820:f026:b0:71a:ee96:b2e6 with SMTP id
 006d021491bc7-7395af6b37emr5819433eaf.0.1798092514405; Wed, 23 Dec 2026
 22:08:34 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
 <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
 <20261214104148.2958113-1-wafgo01@gmail.com>
In-Reply-To: <20261214104148.2958113-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 24 Dec 2026 14:07:58 +0800
X-Gm-Features: Aa3M54qt0-_7QZx3lJsuVKQ8t69c64D5uHBhzQp4H1iX7zE-gnH0eyyrRIrUUMU
Message-ID: <CABOQOSWQR3zWzkQp6xrx4=jVuVA4zY8rf=KnC37P=B6xxRC=oQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Alessio Ferri <alessio.ferri@mythread.it>, anand.gore@broadcom.com, 
	arend.vanspriel@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
	brcm80211-dev-list.pdl@broadcom.com, brcm80211@lists.linux.dev, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, 
	florian.fainelli@broadcom.com, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kursad.oney@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-wireless@vger.kernel.org, robh@kernel.org, ulfh@kernel.org, 
	william.zhang@broadcom.com, zajec5@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 18:41, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Alessio,
>
> (Cc Jie, see the b67 question at the end.)
>
> On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> > From insmod wl to wl up with bss out, some rounds of perical, and wl
> > down.
>
> Ok.
>
> > https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
> >
> > Probably need some adapting for kernel 4.1, because I did it for kernel
> > 4.4, but I can help you.
>
> Thanks, I will try the ARM build. What I see in the vendor 4.1 config
> for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
> no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
> through /dev/mem, but the module can read it from the kernel itself
> and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
> A32 emulator should fit. The d11 cores are not behind PCI, both slices
> sit on an embedded backplane, so I will use win_phys= with the two
> slice windows. I will report back when the self-test passes.
>
> > Not enough, I need to recreate a virtual chip that wl can drive.
>
> Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
> cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
> ucode). Would you model the SoC like your bcm4708 machine, or put the
> cores behind a fake PCI device? And does the PSM interpreter already
> handle the rev 130 ucode?
>
> > Which kind of secrets your nvram contains? I plant all values on the
> > fake router board for wl to read them.
>
> MAC addresses, the WPS PIN, the admin password and the old SSIDs with
> passphrases. I will replace these with dummy values and send you the
> rest as it is, off-list.
>
> > Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> > initial AX support, using some of the tools I described.
>
> I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
> the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
> much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
> similar" you wrote about? On which board did you test it, and how does
> it work today?
Yes this is the driver I mentioned. It works quite well, you can use
the b67-next from the b43-next repo. Throughput is quite good too.
It is the same chip, but I tested it on a RT-AX55, which looks like a
stripped down version of RT-AX56U without USB and smaller flash/RAM.

> Upstream will not take two drivers for the same core, and I do not
> want to compete with you. I would prefer to work on one driver
> together. I can test b67 on my RT-AX56U and compare with brcmax, if
> you tell me where the b67-bcma tree is. Then we can see what to keep
> from each.
The b67-bcma stuff should already be merged into the bcma-next in
b43-next, so you can either take it from there, or use your own set of
patches, which should work too.

> Thanks,
> Wadim
