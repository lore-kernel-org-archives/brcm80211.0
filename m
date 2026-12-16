Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455807;
	b=cw9/wDVpnoHSekNS3u3pVWkGejH3C+VK6+GAApFOEcmHEaVirdaTL8yTisjK0I92nyiN
	 oUpa3zj9lckczNM4yBx+WeJxw07iJDUHuot1ESPYhY8xda4uaFh/YH9bFJWZ0jyCtphRj
	 D/zgPGZiPLLzIr2KuSEndnEE9lGPPvj723aFdhUFE4OZ+OnvNDmrSnH8+MsRkhoujvn2u
	 m8ypmWemdjx/Bo9j/lRWyP6NM/q5vuTVUJiWmJOZ0SSTdRwItNfqRWJqCPr3N+QpF+51h
	 8wsU722bAoYwLplbDlywlg58dOqreisQ0ue0DKRxxrrWetmTQXR/dFbB/ZCV2ouLzow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
	b=bUmN7n3cgOgcpBiK7igNgmfMUxts4UJr0HTp3iiC8aguhzRHKBP4str0XAmBWVlOgmlI
	 JeRXo2BRv3dA0n9cK697yRRDthVXhvOhWdsQ951EhfzcYNfvX3Ohn9odFXvbdK5X7Ih1f
	 h/Mcwot4jHHQ5El+izh0A9VCitKUovdqyZvaFiwMBdAYHDOSkudee4VcBNZdb2ZIMeiJ/
	 PkndZsCjFova1Xhl09F8WXdBCNhG95muNbWU3ZkSqEHwkt0ICkGJuAnt7eyMQKAVBnVPD
	 STafNb26f6Tn7wemM4+uYX/XFDRLc1mqfl5BowGskXz/PTeaC0XovfY3BINVClClk6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpuRhK6n;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7C8606A326
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 21:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7C8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpuRhK6n
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso8521a12.3
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 13:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455805; x=1798060605; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=hpuRhK6n/umn3QXV3LnPNxptZmptrLmPBH3Fd702qlWIcGIF0qASDsiKGh7LI9XXWy
         OBA0F/eSRAY3Q2xAmEC26s4PVZaWWOD0xOIw6XglC9wL+gQd2vZuIY3fr+zh6DA8M5CJ
         e06kIUpIZSseJWUnEZH6usua8IUYNYlN7nw37eGZFGaxNCFYeELUJsZVx5a5Sm7fWZv5
         LDi6ITloy4vBw2+y3JumT/zaOdhyoxELCEuIpE4hKHJegtZejGtvK2ZOhF1ok9erbSLx
         Z/tcDgEnL+VIBvebolBH4LKA5QX+9q4ou1x51X6C6BjwBg2tKFlr2H2YArLk0iRJ2Kyl
         gjiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455805; x=1798060605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=sVeB8LVgqKLc1BKy8t0VUKOETBpGI147x8cLi732wAmBWPFcikvHoI8O8kWbYomu/4
         butw+FR9CejwC8/d0Jfh1+dqCQLzMva9534avazr94u2Gq4SKhAkU5bBjlog0zrf/kF5
         pxo+hxlth4jd4cAGC9BABPr+oEFSi6+ZZGUbfUJuqy6ei9PfnnlZA3T8z+79W0Lwgp5n
         BBW0rjFKnTkMoZuT+aOD+8yiHSO4JK9Jx98ml4U56alZiTKv6fQAzAIewGHxlBM4Qb3f
         4dDsZQ9NYFI5cgJYr/1zA6OJ0KYnGbUV3O1NDZUh/JgqNcpoH0qQ8Uq/i4kOLU29UaCu
         NoNQ==
X-Forwarded-Encrypted: i=1; AL+hErEyKGzUgPMsBhATOllW1FBLoecvi9o7rMzHnjHsrhYRCXROKYwYfz2uu03+J2mKmrQ5zH8zoCGibmQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uE3UhbRWi6HOrPZwzlDXzZlNjQXdniIqrs9UMJ1545y/qCUfpBe
	3dlvHCbRmmL/HFfyLbDCH4cSPVRc3rhdJzGit1MomPRgA7ftQpl9IbTm
X-Gm-Gg: AZFdTZfNlZsVgm+kf3Y1wW3K3HIHUO6P+ezsEYyV8Y9ChPN7WwfDKZ8Yf3h/d7NSOD/
	P4ODNXCBUTxBbA8az+Heg+XKJwYQ5AscZY//5ZQIMwT+wHBbuuUpm2bxLO6P/kmVrJS2xTq/9py
	TLXBQFbd08Vb4OAh3HJsfphyNAQlNH6DF3DYUO8U1R0LMPUqyu9ektWVnfnBnQckCrUpF2uNbv5
	GPNgsXQUSv0BdxlFc0TKBi7SHnEqL8x0zogcMSJoIHhmdIsB70ddUHLZh5R3GnUv1bwWap5UdqP
	xhp1C6cCdeLRikZ14LUmt6f+7afC/isXHwfcZlG0GQLkmqDsZ9yxSC5JK9Tewk8Zaa5f3PXwE2Z
	2YWbW20BjxrflX9aqW1RF91MYbGsOmCfQTz+VVvzUutZI/d+5/myjD71cwVq/jfZQkdh3cvGh/B
	67r2gFAU0jgzGHyzpbaD3cRK/P4LiqarRe6stGRSn8/SB7th1PWSIDMMK4Q7rPwxsZ45sM0jkND
	UyDbd1eZEb+0PONcNdQ22WozSrM27OeXF45/Q954l63Vfl1cWOQDiKlkalTMNcAPMTmy44hLk2m
	fbkXJksgO3m5Tl9CRjKTPvZiGJUQ/ntkQ09BsltqiidNhsbZ
X-Received: by 2002:a05:6402:1ed5:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6c95e0c462dmr2609217a12.1.1797455804448;
        Wed, 16 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fc9sm2297661a12.11.2026.12.16.13.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	arend.vanspriel@broadcom.com,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	william.zhang@broadcom.com,
	anand.gore@broadcom.com,
	kursad.oney@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Wed, 16 Dec 2026 22:16:39 +0100
Message-ID: <20261216211639.224928-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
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

Hi Jie,

On Tue, 15 Dec 2026 23:25:49 -0800, Jie Feng wrote:
> Doesn't make sense to have two people send it. You can add my
> signed-off-by for the patches I put on openwrt.

Thanks. Then I keep sending the bcma series (v2 is [1]). In v3 I add

  Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
  Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

to the patches that overlap with yours on OpenWrt:

  01 dt-bindings: bus: Convert brcm,bus-axi to DT schema
  02 dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  04 bcma: Translate core addresses through the bus ranges
  05 bcma: scan: Fix core revisions of 128 and above
  06 bcma: scan: Skip cores with slave port at address 0

If you want to be the author of one of them instead, tell me.

Could you test v3 on your RT-AX55? A Tested-by from a second board
would help, I only have the RT-AX56U.

One open point is the compatible: you use brcm,bcm6755-wlan-bus-axi, I
use brcm,bcm47622-wlan-axi, like the bcm47622.dtsi. I keep bcm47622
unless the DT maintainers want it different. Is this fine for you?

[1] https://lore.kernel.org/all/20261215223908.177979-1-wafgo01@gmail.com/

Thanks,
Wadim
