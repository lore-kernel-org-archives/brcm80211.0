Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405986;
	b=cj9spyRYGxq5ZibkyOBzXN9wo2hSCqaikrfbpFmLVBeYktPcQFnEu1qQNQLy879TXcg0
	 dMYtugdX/K8GdVX6H87a55aloKsfuza5U8tSCgLFR50aLJ1JX91Klo3FLdfbk3rMhEQ4I
	 paFXCxQd9uym55jEzFEdMcEnTnejCvb/bMV24gNvzzPpr7rPdwW9IaE6pCNVlQq3dJPcQ
	 QzUSSKaVAZejo4rmIA4vwSIrg5YcmpQQ1sVyROCELRp1wtp/J9DFtnqOfnmnfZg91iZWq
	 e+dO/gRuc+gOb5P1SV9NktJZFE6UOrCq8ngYKqVA12pyUdgQ1vGUBuoNn0oNw6fK76g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
	b=5Il3ZG1/YHLULvKGj1UBDaDdPpAFPpKkKlqr9YEC+YyCDA89HkY/8mCojXmfp25kD4KX
	 j65i4lL6zhuPAYf0SUI17U+vrXjq0U/rJvh85I1/40BHaQUguzcKARL1qDi3i8H/AhGW5
	 PD+BnKLbbIu6o4yKmeQJxgbriqVm3/FLbWhDAFgTb2V6Nl/IYHQi7SIDS6JYe0QubFbFy
	 06A5hHvqor2k44BK5ejN7+DkxH1/uZDD/8+vYQgxa7HVIGAMRPSdSGnJrt9cm/Jd+WlaT
	 34j1A+wBM+kjuqtmi5iAzwS0ZjMpm7kAZ8db2r8QlHou2p4I51jv6rGfkuJ4meWXbqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBj4Qs1x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8183D606A322
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 07:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8183D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBj4Qs1x
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8643d4fae53so681666a34.2
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 23:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405985; cv=none;
        d=google.com; s=arc-20260327;
        b=nxGeK0FOPYSWFZAZKp8DQexERo9tKXryvosAASpPU0BGUBytaPl6M99FOg3CC9+sJo
         1tEBRlOPFbyoL26J8c8zfCc9MudQvNwxzYgqQRrOCl2QShL+nTF1yC5m+V9kK+xKdksd
         ins7KiY0TXjrtHMQVYrJp9GbJlP1P9IVMVWmZX3xSmF61hj7QfKtxWUM+gl3lUs8/AYk
         oB0mdk8y2zB+yOJLePu+CAQM+yMbmeLdHECr8+xJv6fsxFxFK7gJke6zoWxtldpYVW9l
         B6ttlE/L7kcMB07WEIX0dhKFd7OYhSP2R1JdW5Wtwb1QqRw4cGHIRPUzAhUFIIED6Luk
         M3RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        fh=CbbrwSrT8ej4trH03kRmzQS/SfFj/h7wjBbouBRqyDE=;
        b=gM/4Hfb5tGwz/66p1KsrTUq+7DgnTJoKgIoJH4YI8PmMMyTa9AtWgXg0BbBi59ZX/m
         D/bWfb9dCRothDBHgZIeg2kt1l+5u0Tovef04t7yFgQnqLxe0NW/Bzth9eWCtqih3RcH
         Y/p8KK0rN3rqcWs0hZXms0mYuMg2CJHfQ7WtqUGIMX/wC+zbzM9Ds4GY1jCc09IZN362
         eJz68d4NejwNtqJkJDuuEVJkELAU1jwdOfU3B+qa+h0CXz84JSD4j50sypgtolkn+biA
         lellcjaeUTDSVm7oJIk5Tgt9k1WrSK2rDjj6/hTt8RP7uUe0LwvXfXvNW/vW6U9mLCWP
         UzZw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405985; x=1798010785; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=JBj4Qs1xmS8nIZzK2CIWw2KmPGU6tXnhLVFbzq6MNpOv+TjHl5FAKYtuAyLR2RdTaI
         XyzHceefkoKDcDpntsEtH2Q57IngoKVJ7xquNl9XiQD9qhOT1vz26IwxWIDh+eu2ried
         6b6paAzlz9K9nFNYcQce5iHTc3oMSFZaobVggrhMA85jfAQe0Fjk44D/7Jl8GKLs6xRP
         I6igcH6Uo1PH89Y2iDrpsCQ8XL3aJaxa6dozb0vITN0Yf/ZX5a55GOtdlFdMU9jqr4NG
         f5alKoMMTYDc0Xr+q6vsQFdP/RtjR1YNLpp72I7GUvdWJOx0y8BAXItYWy6wcimkqmmM
         Auow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405985; x=1798010785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=ma24xpEjxKaoOkNZI/vNSbmiWNL0dWFGqCay1DDF5hsqJ5cZOL8PRAcvXUi8BDwKwR
         /a5b9Bv8YIJ7sFrIg06bsBdKCo66NibFBqc9JwgzdSEpfiAESKpscZu0E8y1t2wb/XsE
         2ns+PH8w00cedlXNxQEKKq2v7acDpeKein9YTfEE9UTEjJLbphyJiOE7lGHInsyl4Bdi
         BnAnGMYQSoWipbY2euylfWPeO4QtVlBQ/yH8/Q9kkFlHTc8YnAKZNpLNjOvsVztWjgC2
         gU6tsSz2kcVhpc34LsenlihILx6s3VeBby31TKVqB51MQzVoJ/ZBTzPU+3fTKUp5QqAJ
         PMmg==
X-Forwarded-Encrypted: i=1; AL+hErGr6TgJgvowlY2dTw6v2fsBUahyfop2X3vMKUInz9p4is3VT8l82CeE0uaeAsiQxqbs2kyjP01Nlhc=@lists.linux.dev
X-Gm-Message-State: AB4q+uESi2jNS7rh9FpJkxGijU6i61MV7/jSjf6Z64Is0ylRr3AH6/Mc
	srOuMz2eIFx92pLYVjr/Xy2SaCWiqs2jilQn0VFf/OOxUzsqWjYndnWDsmrTf8Kb0p9F+r7Z8Eq
	OVSPrYcd2WHnSB+dTROZIXJ9WBPv6Nak=
X-Gm-Gg: AZFdTZcSWmFPkuT1N5mV571ehQl4vAYvxesXNxaXGcHCi2N351RujszNs9XdNWwXMjN
	DnOd2wH7gDkTqUumGtdd3u4hS7OBJUpf47tH/ztNdrC+Y+7QFtTVVYX+Q8jbT1cPWJVdfcEe2dx
	txQbbxe06WsxIieraW+to9z7FYj3VcdoM9dzIzo7czFMEMAx6JEgKOt8BNrkDDWKysGSTBOxPVM
	WKZXeF0B2g8mHMyfRYOqdtRtv9Taz4ETHyQLCcdLH4QE9yJcPOu6+TQ4ix5FDieJTNmTcOtUVy7
	nx+ja6XBwC2Tlt0e8hYyJlDhGS7sQGKsR+mLmiAB82v8Wewz4GG7uLPhxnCerRnYc0/wurphsf1
	OAu7cdwx29xvd/I+5Ao6Otyd1ODUzh2g8twhHcuaz6s7HI+WVZavD1kTclW9GdmmJcQlCDCoIep
	GHadjYdwokfATTIPbz5yJTdOmxtmA0/RcX7YEu7C5l9SarkRY=
X-Received: by 2002:a05:6820:624:b0:716:d887:17c6 with SMTP id
 006d021491bc7-71fe49e348emr1237722eaf.10.1797405985413; Tue, 15 Dec 2026
 23:26:25 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
 <20261214072718.2754386-1-wafgo01@gmail.com>
In-Reply-To: <20261214072718.2754386-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:25:49 -0800
X-Gm-Features: Aa3M54pc4W8EoWKY5mDSy1pKeTuoE12sH01r_B4LXwVFs6D4fPM5_3fp5nBHMJI
Message-ID: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 23:27, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Jie,
>
> On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> > I have something similar, but completely clean room, not sure if
> > disassembly is going to be a problem.
>
> It is not a two-team clean room. I read the disassembly of wl.ko and
> compared with register dumps of the running vendor driver. I did not
> use vendor source code. If this is a problem for upstream, I want to
> know it early, so maintainers please say so.
>
> > Very big patch, recommend splitting it into:
> >
> > 1. pmb support
> > 2. bcma support
> > 3. small wifi driver.
>
> Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
> binding), and the driver as RFC with the DT nodes.
>
> > - I have set of patches in
> > https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
>
> I looked at them. We fix the same three things (revision >= 128, slave
> port at 0, window translation), only the code is different. Mine also
> resets the second master wrapper and pulses FGC for d11 rev 128-132,
> the 802.11 core needs both here. Two bcma series for the same fix make
> no sense. Do you plan to send yours to wireless-next soon? Then I can
> rebase on yours and send only the wrapper and FGC parts on top.
> Otherwise I send mine and Cc you. Which way do you prefer?
Doesn't make sense to have two people send it. You can add my
signed-off-by for the patches I put on openwrt.

> For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
> two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
> so I keep the mainline one unless the pmdomain people want something
> else.
>
> > Naming wise, it doesn't use brcmutil and the structure looks very
> > b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> > change the name to b67 like b43?
>
> Fine with me, I have no strong opinion. I keep brcmax for v2 and
> rename/move it when Arend or Johannes say where it should go.
>
> Thanks,
> Wadim
