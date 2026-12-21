Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852841;
	b=Slek7vbIvO3Gly9SS7eFLa5yiGe2qLPcvUu2qXdLKZR77UOTtoBUVIoedIQwu4xj//wb
	 H90/4LWqUFBrXSZd40KxAy4gIHtdRKfDuYLJMH7O5lBXV3wDnB+X73G+/4fPWTy9rclcO
	 Z6q0o1cbzEwlJwBnZgDn+cmPhDnUM+PxKTI53le6gWFvL0KwTba1mGCxRJf61CtVMizH0
	 ffWDAJPrZho7/WNwgV/zTYqEGegyArVsniRw9xUEuOFt4oK0UJYIkTx8SDK+FjB7WrLjX
	 ImFFNdY6MMUlJjfABnYZbwW/pWAuboPoPEgIi1pQqcjKg332L5xqnpSFLLVSE5vd8EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852841;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
	b=i9GH/nqRDmecsi5EwPsQOuUab2d8FbH2e+f4LDmi2lrbx3jrFP+sT0/8B3FjGjpuyM//
	 QtMEP3XbxqFmYONPDsNeiqxWwTAeOc2DEGdI3smD9YQBaM+NnDux9dbDr2UdoxisvgAF7
	 5dyNxq3Wdcd3QXVUrKCBgIiagS22ahWIyLFnZy15LQHNf5ZoTL8NFMJPM22JmpzcbzNyH
	 GdaiqDsGAX9bWDcgSedADIztK6uYnQTN+uTzOWqChyU23p92aR+qybHxZ8sOTHtF4MLIz
	 Ukvy1W8VchWtHgjdFHZF6uevBCj8bLybsV1qntH5NUu8yP23iybsh+oobdDKwRcuofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GIzDz3Gw;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4881660A2602
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4881660A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GIzDz3Gw
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso2123889a91.1
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852840; x=1798457640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=GmT5ejNuG8EWrjgKEMZ9r6ZF4eVRrl3kLsU0NO14zExb9x5QUbyc7FSNDExLoE6QAF
         4h6eQqy0MjlCPyqEIGY+/tUCAsNa7Zqd4YTzUoYZS23yqkKwa2ITHwlc4QPNKU4QzVMf
         79gIcdwfCiL3RDUuxgF6nc6DqzqncvKl7zqx6Ga7moagHiUSzmoduSENss4U+jakl24P
         4V89A+royfa2uBK71I5+W5NotXvMP9U1XvCv+7ma8/0MdP6/s14eHHXvcQ8609ua6wWc
         czQZVgTfLrUiYdxMLl42/0GDkJxtlOo1WE6xVjMWzYelYryApcLYIAIB4zHbAM0CZzF0
         Jl+w==
X-Forwarded-Encrypted: i=1; AL+hErHgC54D4MVaWTMV0+cKW/l/Ql6qacG0WfRVyiua51g4FywWUMxLIbf/MORB7t412/ODp+vRmiLKzvY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPJIbkE5zRm01pf9OYLu4C4okMHqEA3Y253dnrkt/7+x9LIZiw
	SjY27HDRxrZupEilc0wo5yJGMrlE/ZcdByJNhQ7PmyfGMLwZwgXs0PBTFgA/a/+9zBL1FTthmOq
	mpKvywyryxVRX30UGCnw8WmPt2KtBxBdPtgP83bxqq4eeGz4tlUDJk/EHH5i/16hrRs45YeVxhJ
	R5jJZhAvLT8LY+5b1iXPQ0TIsMD6mSw/FsUi/1sosUVXtuLIerw25vYDX9cHaIDKmmuEz7zxSaw
	deh2BJS0r7dzyFXoIBE1A==
X-Gm-Gg: AZFdTZeyAbhvaWNgdwpkQiP7t1fpzrX7zpoByMRsbVzOsLxrtO8VyFI1NGXQ6EjEiFK
	pRZPtSVHH8pcEc6n1uWTerN8zyjzU7PAmn421bJt0FViPrc18GSPnJa3FS5hMHHvPuOyOmYuogp
	sGVy+W0E3R/+ljDq75ZSquYhXMRlxgpuaGDSw2mGZe7AyvCJB4kdJEJBph4Fe43YTT1Gw+F/c61
	l3J4mKYO6NKZvfTBs69RpVusx/DzNCOSjGL6VYg0q+71U7SSiD2FW4I5fczIU4garcpGWGj1XgI
	opN1j+S8gzswWDRCsbebzGLGPd3Yq88ZPE1fI95NLcANtAZ4A4o+WpLx9h/+lfhsvyP+Ns1+R62
	tmq9pacazUPsCSgXaP9jN6UdCgJGH1vOBT2oB+zCSF/DvLXOSH2OWQZhGJa3f4fjmvRJvrvxNfu
	j9Wz68nbQKpzzh83INyLiyWOLYPd312s9tnJXCl0Kga4wTujNZaQ==
X-Received: by 2002:a17:90b:2745:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b9b6960dcemr6057778a91.41.1797852839600;
        Mon, 21 Dec 2026 03:33:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b0910d3bsm4855614a91.2.2026.12.21.03.33.59
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9524f0b3854so530847385a.1
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852838; x=1798457638; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=GIzDz3GwVtErzodaOEXqS/ffhAy8adbBuMWoVsfzngbUwSOnFgzGpA7+61eREMkFaz
         hbVGjPEDQaJiaX/hDnzgcyHMCz+TkbJVU8rlz2bcZdQg+YOtoH9Bt5aYvCCTQcd/9w2O
         nrP3N6hL6PVmaDRE4b/Glu2IOLYdhFv1oWCqU=
X-Forwarded-Encrypted: i=1; AL+hErHFENaKn2JLLK3WbsR32Z1fpopUCx1YaA7GQBf8PyF9WqPQ8F0fpgzR0OTtWBSl/aXGSkrbdEjg90Q=@lists.linux.dev
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904516885a.26.1797852838562;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904512985a.26.1797852838142;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 5/5] wifi: brcmfmac: pcie: support inband device wake and deep sleep
Date: Mon, 21 Dec 2026 12:33:45 +0100
Message-ID: <20261221113346.3527575-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-6-dev@deq.rocks>
References: <20261127173549.29335-6-dev@deq.rocks>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 18:35:49 +0100, Andre Eikmeyer wrote:
> On these chips, advertise inband device wake when the firmware supports
> it and the mailbox goes over the control ring. It comes on top of no
> out-of-band device wake, as in Broadcom's DHD driver.

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/commonring.c  |  14 +
>  .../broadcom/brcm80211/brcmfmac/commonring.h  |   5 +
>  .../broadcom/brcm80211/brcmfmac/pcie.c        | 295 +++++++++++++++++-
>  3 files changed, 311 insertions(+), 3 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
