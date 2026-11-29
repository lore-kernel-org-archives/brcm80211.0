Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982865;
	b=subt6uOe7IyGvxU8MC8WWAUgoSFAjd1k+rocNLdIvU4/wfEC8OcCrifwwfgpjeWyEeC3
	 wMq1xLKOiHukMBrCywxuMa9Kp1sE68yaD6OWmC5eI2RvM+xk9Gd0bG4Rhz1Ih+BdM0wnh
	 McRPQ97W3Sc26bCB4JzlO7N2+tzIAApzPb6pABqVe17fmkr9yEinP2AzSHxJiCiCLyiFa
	 VEiVNG+wzibnoPQC07ISPWpvceOwNBDYi6jVPmv7snlR3uni47aJEtPg/yFunz7m/+65X
	 8GIn9NVZOMqUseOhgHYIWcKPHe1D0pN8v7+AOkfdDNfo3EdgDda+uwRtb4/oC5nyc+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982865;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
	b=2LwKVCKabEorOgjH2INZoBtJ8uA/aWpqb3/0AYDQAZpirM7vHXYwW0WI8udGQSQwVxGF
	 romTr8e6jQL6mWwwnPRAJcXlUuSs3ytRPaOZpXj8fD7olLGExeWUR+pD88+4awl52CGlM
	 tHLIRc/Q4BeVSziWxkXbe+BkX/FJx5llT0ZudXcz+Nngmh8zxVzo/w3Ga8ZizY2NxwhHN
	 AavLfkMw7nZwx2+qQJwykICQHHYUOU5YgGN9M02rLnfitlav20+8w0Ic+i++9dtL8QtJO
	 FS1eTHWlGbEvmkC0RwdhJvVhKaO9/trVGe7LGp8LjNjYSF1A/GPk2+zl3AbuRxKgHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FKW3GxCj;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9D0606A32D
	for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 20:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FKW3GxCj
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f01f296937so71852095ad.3
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 12:07:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982864; x=1796587664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
        b=U0ZNqhrGvvSf39OHnhzEDqP3erge7k6idFFJ/2jD7NP1xdPfOA0MwWtChDNbyfu87R
         typ9zOuHzho0pu4NEtl4D35jSaFIDWCgkme0haw6rr1/mQmO4aPhzbpkqvGBKIKCm8Kx
         yH7JsRcF4sRM3yGld/t9kqEWLjsGep4G5HX5YV8OcqMoG3DknLZvhdQmA9q76bL9utZ9
         IJclaxYfoP/HZslLgoFCdiphP6w6/Yu4uRveVG+eSLQXKDfDsOnBdKcklvLrxCA5oQjn
         usn2v241H7L0GS7Iza05g9wYJj18sapOr5taZJ0ugTraUZVJ/Q9dJKj0uw8dz/ptHP0b
         dygQ==
X-Forwarded-Encrypted: i=1; AL+hErG3r143aArafrtgAJGwzh1eUFOJreNuJpfxay+Z3dk2vK2rjDIyYqvz1SpUpBuqVHJA8QyIP71nOwE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/ymFdXdnbknGsFMl+tH+YoJsU0yNKWnZZAizcsJEn1M0J8WdiI
	YrDUk8dMVybAaIhnJefXUywHxbvkiURFzLj1lOun87NBDGsQWp5F3306FuaAew8lrbu9+TpMFK6
	FcOntVKfsPxRIQCVU4WiAGMeVK1QH4FS6fRPKJApfE73P+c4bOpHCaZ6KAwU5vTKFIVGnI7xjpH
	NUpy1oudB8VPwahSwqRphDytSO3y/Y64V5yD0db7UdXy9CbgmGi1iyM9YXbR8GVH8N0Gdn+MhaY
	1jHOavB1C6eL4wYXpNcnA==
X-Gm-Gg: AZFdTZdWizAIT4AC8/N3xCWmWOhZXhqS8lMjlxNwF1QvUdwP+b9e8noZpYjZTCdEH9b
	CoDgSzpCjw7J1cmaHjVtQvBDSfAItk+TfeXvC7Cx2AlV2HRP19sGVhJblG7TvDzHOaladAie1Y3
	BDfsi0r3LO7+wRTjNqL9O6Q4GNUNvdLd7QVIheNRGh6w8vjP6mCTEiYxkP8yDiEOOaOq+qMKyBC
	Ys0nKHPpv5FfWMZn4DdyFCwfoTdbDZoSNfHnQWQvb6h/+jxH6iiEBBUlsWBM3w8C7N9CzFUfzRZ
	ZTs5Ix8yxf5ctCuJAUsnZHr7rOY0Jr4myqy9ZcuGxYts9ULeHqd0aNFOQqqqxamVudHlRg5YCQB
	soKDR6cWfP2hmOhtT6bzxRRZhsGd3fUL+vEPsN4099iP/9+tJOhiM3vSHJNj6zMAskQmeBExtFg
	g9xF6ksVUvTlp4i2qupRsaGYCJ32L3ds9MJnBTh3W9/g==
X-Received: by 2002:a17:90b:17cd:b0:3b4:1aec:3a43 with SMTP id 98e67ed59e1d1-3b41c9032camr28685568a91.25.1795982864459;
        Sun, 29 Nov 2026 12:07:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b40625d66bsm20703114a91.4.2026.11.29.12.07.42
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:07:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso1316682985a.3
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 12:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795982862; x=1796587662; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
        b=FKW3GxCj64Bl56w4VkWZk5GcxGvJjDKNj/vVP1vUeRq/liKbdjD8vPmngAJ8QmETpF
         rzOELARFq4kkBanJQAGa9nmwYkgpcw16ibLibR9YNk5wyx/+MfwX4z/hc2voMmGzwKRq
         jT72LHk19tM2tR+xYtE45JxfnuLSBWEQyGO68=
X-Forwarded-Encrypted: i=1; AL+hErFZQdwu5dyd97ntRWEdA9hth+Mbqqt2d9gndoMvntfQ1BVYOQTE08Fl01PdDBjVjsgazQ77s+tjprI=@lists.linux.dev
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id af79cd13be357-949ba823b7bmr5709347285a.3.1795982861909;
        Sun, 29 Nov 2026 12:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id af79cd13be357-949ba823b7bmr5709342985a.3.1795982861489;
        Sun, 29 Nov 2026 12:07:41 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921366d853esm268734026d6.27.2026.11.29.12.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:07:40 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	llvm@lists.linux.dev
Subject: Re: [PATCH wireless-next v2 0/7] wifi: brcmsmac: embed fixed-size allocations in brcms_c_info
Date: Sun, 29 Nov 2026 21:07:36 +0100
Message-ID: <20261129200736.327846-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124215040.1261999-1-rosenp@gmail.com>
References: <20261124215040.1261999-1-rosenp@gmail.com>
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

On Tue, 24 Nov 2026 13:50:33 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Changes in v2:
> - Patch 6: remove the redundant core pointer and use corestate
>   directly (Arend).
> - Collect Arend's Acked-by on patches 1-7.
> - Link to v1: https://lore.kernel.org/linux-wireless/20261111042554.232998-1-rosenp@gmail.com/

All looks good to me. Thanks for the additional core cleanup in patch 6;
that addresses my only comment on v1. The Acked-by tags stand as before.

Regards,
Arend
