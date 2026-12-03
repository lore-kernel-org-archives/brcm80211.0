Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289296;
	b=mg6gztb1RK8tfRfFr94n3LOEwBbEzEbxzCa5dEVNYFF04YWWEvclW/bdEjX8L0/nOZxZ
	 484GDucxcR9iL5ZXIog1hqUcEfgMtUZeiuMBWbs9nY5COfGdzscWJdc6WmwvSMFvav013
	 BF5L0g5zLD+75ufiobvbYzUszObdaCqfIpObr2fsX9o3uVHtai6zucYG+VQkSLLPCfsW4
	 Q70PBYHnFbtmE7TGGK8xXuClj1fJsG7EWK8iSWrfYde9X64smDi8kD8kl46DMCs4tN1Wk
	 a267G7CWlkHjPDQ8YQdbJhWvSeEUIhuBbvv8p9uNthgHVUJeYHo4Y51YsOB2IiCdtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289296;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
	b=HWArl1ZbMI39JQ7GRXw6hFg6sd6v6jpYJBti654f6MNnN50O3aHVGB7viMdyh5Z7vxtL
	 GPTUgw5kX05+wcCXEwmTOXC7c4SO7BeozOX911FPJEDAf/tM3uz9ACiXO1RCYh++kq8SB
	 rTNfq7X/T8NR6wYoUZjSqq1FroZt9CsqXOrV3hXVa7PaNPTJeChkYW+wXN6sUN8jYX21p
	 7fAc68e+EGZ6K9hluFKjIycHWacyBpbmUgI5yJK4p1mmZ/bQYD++GE95TGiHPOHN7qxa+
	 +4esc1LY5QHm69suEYf1i4MMe3nhLnl0WBc1OwfKg4d2SNn7t+TqAT2kd/gLp2ROR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=f6YGctfZ;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A313C606A33A
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A313C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=f6YGctfZ
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cddc250d815so5637839a12.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:14:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289295; x=1796894095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
        b=mQ6aXV6089n5QrY1WZD4ZIXHoO+A1eCfBhEA7yRCN4ijnZ2UfIRxYpy+NsA6JjlZpD
         viapiab4sIU+S8UQUnTSuqHrnczOKtDq+SHLh9E3z9TqPdAI3nYIOQcy1exXtHh2vVyz
         XuwDy9D9a7TWut8/ZX43frzxxJdXC1M9O7KVaeCr5ErPhhrss8uruJ3qal4uNM94wBEE
         rgj1PewXSoF614YrKgwUnOV6iPVCN+DThQq+WZYueZZGxX7RgBTmgiejKEU2obadibqF
         jOpC95kkSQ79gJTXDNS6yRcIM3RchttQ+Q5NqNLqRXhdcg2i+CXDK+6ceaP7Ko7meUpX
         oAWA==
X-Forwarded-Encrypted: i=1; AL+hErH9Y0oZO71Gdu6xQ0qmt9KiQOBv2XBPdbItkaLucjIVoWSL2Ve/Ldb+9xLB5eDh1hHH4Rn+0QCT7tQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/BwIP6YW9OvqivhaBKIrqcBuqseaVAzNU5AyZ21TzvAKbjqVFu
	RE09UfWNEEpGjsxwKjL4jVDa3F/xNR89xbPbX8GIFlW1Xd5zJ94i1NdRC9a0AE+dm3KSOrtV3RE
	qSRglirT/cTMH+HLywNawCgkPfI9tjxRJft1zFHeRR+Ydv36qn8b8PKZn894Ymna/W0BDIg1CAx
	SCMY2ugmT+2IGBIOFchiW5D0kavnuQT72Abe1uc3S7stdvIq7pyCqNmVeWfCL9pKZf0WIdLtVYB
	pboRK4da1uoL/PsqqhPvQ==
X-Gm-Gg: AZFdTZeVtMQUdlx2WiTd33NC+SHLyj7SPt8sEMWGBjxchZmvVU+FmBin7HD52v+cwAF
	Io0HV3zcYyptS0hS8YyBlSfZfOxUFacCNkI+01kSrJGscwdzPO1YeUQgb4lw5kFgIve/jav+Tsv
	Pcsnz+dKuX9uqzZLdAmwjKE1685ztTqPMwHWq5OdYUfIcPfwmyDm+7kICUJTR8H30CbZLZ+d+V7
	sJfsk5SEqr8HWHaKJNRJfZThGUEykdVymyLLT4NjOo4CAcn6p0mvbfm5OdUW2sy9zbfdjuYIIca
	bTmtDYdjbev8LARbIwP2LkCugx11Fh6YUfPd59ZI9/Wzq+b3jtch2jfwtscu/aAjxKFAsrW1Uml
	V5dQstVUYQnjrhyYEfiDlGmRkwdL1/HyyMgpN06NrzaSpTVX/IymllEYDZLmdKHI2wk8IpIHzQk
	hSV4p5MuLTsCeH/NESxHnp+DvA1+xK5xQlUFTTEDY0kQ==
X-Received: by 2002:a17:90b:3d50:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b4d31292ebmr33262853a91.43.1796289294734;
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7853d63sm1483506a91.7.2026.12.03.01.14.54
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ba5fccc4aso169472921cf.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289293; x=1796894093; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
        b=f6YGctfZ5lTdjZLpuzkWWWp6xnBbkdfSJkBBzquIuwVIncrx2K28d97waw8L7DEsQQ
         29goutQcihjIYo6rYa3XzD23ESqcYeIPBxeqHWmfKkIfQrXS6/+edFKbYTLmKqyU0ra5
         e0/Et+G3V26g1guMYZM12NriWaTK5yvxeg7xU=
X-Forwarded-Encrypted: i=1; AL+hErEAHte7Yacbg4I3KW+95kfH22eFfX+26EfHpWI66/veYA2NTuJDKoUSaV99+xNvdh4Saik/ygUJdyo=@lists.linux.dev
X-Received: by 2002:a05:622a:549:b0:533:983b:e53f with SMTP id d75a77b69052e-55d76a5e027mr861701261cf.59.1796289293655;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
X-Received: by 2002:a05:622a:549:b0:533:983b:e53f with SMTP id d75a77b69052e-55d76a5e027mr861701071cf.59.1796289293241;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:51 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 01/11] wifi: brcmsmac: make d11.h self-contained
Date: Thu,  3 Dec 2026 10:14:36 +0100
Message-ID: <20261203091446.3360602-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-2-ragulbaby@gmail.com>
References: <20261127061147.506129-2-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:31 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> d11.h includes pub.h and dma.h, but it needs only the two DMA register
> layouts from dma.h for struct d11regs and nothing from pub.h. Move
> struct dma32diag and struct dma64regs into d11.h next to the register
> map that embeds them, and drop both includes.
>
> The TXFID_* masks describe the TxFrameID field of struct d11txh.
> Define them in d11.h next to the header that carries the field,
> so that it can be shared with other code.
>
> pub.h and d11.h both define the PHY types of the PhyVersion register,
> with the same values. Add the ones that only pub.h has, PHY_TYPE_A,
> PHY_TYPE_G, PHY_TYPE_LP and PHY_TYPE_HT, to d11.h, and drop the list
> in pub.h.
>
> This prepares d11.h for use outside brcmsmac. No functional change.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |  1 +
>  .../broadcom/brcm80211/brcmsmac/d11.h         | 43 ++++++++++++++++++-
>  .../broadcom/brcm80211/brcmsmac/dma.h         | 27 ------------
>  .../broadcom/brcm80211/brcmsmac/main.h        | 11 +----
>  .../broadcom/brcm80211/brcmsmac/phy/phy_hal.h |  1 +
>  .../broadcom/brcm80211/brcmsmac/pub.h         | 10 -----
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  1 +
>  7 files changed, 45 insertions(+), 49 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
