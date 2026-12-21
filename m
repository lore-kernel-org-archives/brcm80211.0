Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852839;
	b=fKnVfXgqL0RB59xHockyhEaCPoAy38NGcfrUFv/g3CSCFUmAtG4kSICAYhE4kCp7hc/d
	 JoIzfEdZEwYUycTCVfcN+Dynf41c28q/KIh+FdnlAlOh/JjZmmMvB8deCluoUF1D5HiY6
	 xzAj5DW720OhBiJ8c3lOQY+luVEuWNZDCf9MbuVhu02Qkq2Aij07d84AvYZAnJjI50AtU
	 Ivxk7j/xKGl4Dvh3AtwkBPXxK/PWMoQ3cxHG5h7g8A3LKjj6DivDbQxva1CYHSnm9CLXu
	 9m/Ks40QHRkP3C09n5PLq2Cbp7beHrHD779V1whkWDXNUhisJ1oQA7VNnVUHj2BxuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852839;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
	b=AwLLWyjF/66TrWfAhfV3bfqn1k339Di1d/T4RF9xu75vxOmTmyR4Yletx4wHz3nicNGv
	 KgXMavwFYrFzYyCm/80XVZpq6xRgxjj0xOhFLd/M/BCO5vaZhy/x21CtaZDYNKwmXUOXG
	 g9LUMmW85h6yLGkN9ugAk18N3Rxw9aX3CCW5DJyC8TzArvhGgC1SlwLuQww5x2k23tsp3
	 oSZ8tQFBg1iFw4FZceHUyo9U1vp7uAfPjGshygPWgHzeJ3rbklPyxAGNimGYs5uYPf6Jo
	 04n7UtMEnrn4ou0uUxojbC0nt8UPoXxiUvihdOSZEk/kQXQlXlhGFK4UWYqS5/NbOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eBPkWQ9n;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C238606A6B6
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C238606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eBPkWQ9n
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1813095b3a.1
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852838; x=1798457638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=1BtVSy82gFJiuz+2cmUP5bDqMxQ8NGCKy+5BtxAxGnqf6vBHlP9LMllcgiani8ks/4
         DYr7tJErZFrXlh9ualSuJb3qXrD5SBolkblEhE6M33XB5wtKJZLprFYiVjcRHtc+5GBS
         nwma3ZA1L/a1ky0z2PYeppyKwuRXGqm5Jql248fhMofSc3Hx3O4QYdnu12aDG3ug3iFX
         XqTmNKFBaIt3EsA7/jMZYGFRiwK9goZN2D7hLY83OlLlUGtvIlCzNtCZqIubUgbD9WFe
         567LjwH/vI5MRk9hyquFbwtvF5My0O10PaDvPHZ1Oyekzq/BGn7vNOise5ni/v+91JoF
         bvKw==
X-Forwarded-Encrypted: i=1; AL+hErHGZ/R2CoY/QeDBY+HyyhBIwIPhRrL82rqiGt4s/P0flRFq7sDrUR7xRKmh+M/JEeATIA5z3Btu05A=@lists.linux.dev
X-Gm-Message-State: AB4q+uHLuS2KV27PZz/2SLbYRPxPPNpcGbjvKtx5GlPlkF32dg+FKNDq
	J+X9wq21M+SQ094TXFM0DWsQX+a619v4vH4cHs6Zw/qmVcFSspQxq4mzTFkekTDasqwTOVkFoC+
	swNP2uQ2TF+fXTSVpg1jCAw/7kBR2Z2rzYrLTNnrGKOah7hXXiXRqpW/tLJNmA7ycYk8NyxvJ15
	s4cYvh/DcJxaSOU19Gs9/FQs9EqAupp6q6sd6RComcYg2GfkYGXq3IqiT7rzlEHt6AOSVMdSveP
	WgWdaQdUKrJv4PJQCkHjg==
X-Gm-Gg: AZFdTZf2QzdwcjJstqqTI9tB7ywh7apySaxvugSRDb+o30PXHr3CRuowjYdZT3ccW8+
	el4F/juOvlVtBNnuozmYbjNdZQG2K299GfcKjO/hmOUzLSAogAlF17KcQ2fb9kQyqpXNZOOQCn6
	tjgObVPbzdyTMs9yecBnr5C0TgJZ9L8ePG2MjcVxf65MhGo5OM8O2KgkF/acN5VH5Y2ohmw0RBS
	g2DzkNpeNoz3pOa2qG/qsBPfyUOILnXkgCiT+EwOKkqYpAYMD8WkOYx7aQ/u/vrqrtjSRGD2srS
	egLaOZzaO/5iVQJ1h0EnoWBOjudkGxo/5umm4opny7rrs8l07OzfjzAl1s7zcMo6Q7ktGcJfADR
	/r5x+tQCprXHVOgtV7f0xPIXS1MJYFVI341lIR1nTUFdcj6s/OrmDYYIyWX/PGuBidrXXpTzl+S
	oa0+2xg0rDP0a3yBEEfufeBgeVUjsFNQscCEvpS8ZFzIcz4FhygELW
X-Received: by 2002:a17:90b:2e4b:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b9b3adb3b2mr5009834a91.32.1797852837459;
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c556adfsm3328606a91.4.2026.12.21.03.33.57
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so741112285a.3
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852836; x=1798457636; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=eBPkWQ9nZbTOVccY6wvOiDcNFkvOkPO/RRi+G6IN0cb0NxZ9UCgfrH/26G7sv+POed
         3i8Yy6lbRbPOssyDmlW29NCX3Cbb3amsnZFv80c+oxU7qB2Ip+mjvHjjHaTMuAsKMmSg
         +SiVNpYEuJWrIqRgvqicsAQWqaBOd0LD3gzsE=
X-Forwarded-Encrypted: i=1; AL+hErELn5wJwBzU+b0YZwNwMWVFvULlBlUJXxVJ/1GpCSCBjuB0SVWdjOsCc1aEPPjOx83jav1MMZfXF8s=@lists.linux.dev
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888659685a.64.1797852836157;
        Mon, 21 Dec 2026 03:33:56 -0800 (PST)
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888657085a.64.1797852835732;
        Mon, 21 Dec 2026 03:33:55 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v3 4/5] wifi: brcmfmac: msgbuf: do not wait for tx status on the BCM4377
Date: Mon, 21 Dec 2026 12:33:44 +0100
Message-ID: <20261221113346.3527575-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-5-dev@deq.rocks>
References: <20261127173549.29335-5-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:48 +0100, Andre Eikmeyer wrote:
> Send the delete right away on the BCM4377. Its tx status still comes
> before the delete response, so pend_8021x_cnt drains as before. Other
> chips keep the wait.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
