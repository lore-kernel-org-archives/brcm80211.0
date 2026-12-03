Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289309;
	b=G9SvaWwwKj9oee5C41Xc0OCRwULpL7OApTZWZoOLS8s7jncnUtmSptBcaZxsJFb6fxGJ
	 9pyCxqHmPpbdfp5ZtoV8seVxYiZOVTiUjnI52950k4EzDdiSnyNvLDk4Zc1qFr5qFvUv0
	 uvk5e0vuf3Bd5FbZw80beqj8mIKI71w97f6gENm50GAOv7KkyARKI8oqtR0MXaxVHHiAT
	 DHmIpCtHa+q9SZS2c8lmNk1vKDRDyrhvMuhaOSOVMjBjHrTrrC4+KhXxNxeg7eBn4wHu+
	 HEfS+KfzNgbi87jYIVxkyxExh3bkLZw90Dp4esD4RoTLVb2yFt0QWJ/3gSfZACnahmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289309;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
	b=YfkmbyN2w3jKbTPXTLZE/Gi4XGEWI9Nde4dG+4v3ugvsjvdr8Udjejr+ODNsjBh4tRCf
	 xyHh1Hdjlm7bacqPOkV3Iv5IsvUFHuNcw5UKpdfx3+SxFpyHIlDGFVfQDnONvIV6GEo/m
	 La4tnnNzxdGBmHMIYE8ToY/nXpu0coq2XC+or69ZOYjaLb5MzV9EajGK+M5CfoUHkeZoB
	 3AI8D53vGpMhIWSisR/W+Li5sNsw5GJKvLLDefsZa891fhw9PS/qaBa+Rb4ZsbjhFkp0K
	 OBv5bqW8by+JO9iYpkdd9RNPXrUSDeAJdlNjcof/i8/YOMsRle9Qls2jsNvBdBlEWLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ab+bTcFr;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447FB60A6F54
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 447FB60A6F54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ab+bTcFr
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cc758830601so10077133a12.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289308; x=1796894108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
        b=KQw4ZY+V92TSr12sxx9m1cGHJtYfcbcMDDLmejsOu6+o8htlGlGZxzwnpfMxV0kDPi
         2jp9xgRJjS3hfm05wgXKBcknzDBMMveYVgL+446R7T8DPFvDWIrD7h+/N9Y01N+RjYmH
         AwriRIM96SLARbqLHKkqKc6heF0aP9qc/ifcM8zMOlbaCGE9ucx7/dpSKkpsPWI4G+9K
         vGZwsVjWrHqzyBdfAJBB0/Lbb2M3O0LF9q9dCVu6LOo7wijafhREi88h+tKp0I8VvNeV
         jiEnVY3wH9r5R7+tS2zfo1wgB3qeQx2PEctKzXpX2EpiRTJSHEBes/PL2SEVtV4HJPFC
         ePKQ==
X-Forwarded-Encrypted: i=1; AL+hErHpq8r48zU5OQByQ8ef1oe8E53BLr+2wIgoB3ferj2a5UyxxmOzlwg06Q5Hi2q7Kvds6YJ6w6QcOjU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/kNIME50glP0Fc8nSTIeaOzfe1QHP5QHAu06mdlYRbqtLfEca0
	t/RkF04nz9bKGW4vjumEW0PJRyHl1jzOI8IG/sIIogsQBJuMS/lVn7aIV+qJpHM0ZEEDaXcyug+
	rWpwH7wkOHnvHs1+R1QHaX2vA1oD/qbtbYV559qE1jCzghCLLHv50Sk3K4+xt6ctInsGCkVpJRX
	mrFIGKAE64l09tABKR4w5HTBVGd0BRdrStLr6xWsON9eVmmYR9y6tq8m4Ypqg9UG13x21dzWYxM
	4QKe512gD/8WHXy4Lnntw==
X-Gm-Gg: AZFdTZcQrwNW6ceyJoWDuOQKrb5PlNwUQm3IIYfBVKy0k24hny+fYSU0xy7ztiFRHcC
	BYlwAlEVry/uybkUZDjcFO9A735JXWsvDknzKz3ZIad2vqVKwR91x7jjYsfTsRnZrd8IletT9yE
	iCeL92wGNI7jaZMQwtDtJ1JSJ0wi9v6UfD34kHOZLOTwdnaS92E84yJUxLdp3CzfuyoriMEju44
	bCI6o5mw8LvdaOUQg6uA+vkuzkAd9DWZ2Ugu3X1E1Vckf8kZVQ5+zCVvQaphZEzC51mD7X/F+hy
	MQCGBQ1FwCF5pOobHDhQ30FtZCfddKvnBUyc9c/9Iw6rmxVymdAWuGuTgPdeRpXA/ZoH9fao7jV
	gYg+I6IrRiQjtN9UHoIt4ZVifdOlKn6eoBe2fw8GuluqKVf+sWd7181RCH+0PfvyAwBW9+PxQlJ
	lHgOi+KDURH2F7sEJd8el+qc4YIMMngiXdcN+Iw2GfjA==
X-Received: by 2002:a17:90b:2507:b0:3b4:d4a3:3a47 with SMTP id 98e67ed59e1d1-3b4d4a33fdcmr24450742a91.13.1796289308166;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7615a1asm1380449a91.1.2026.12.03.01.15.07
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2c49c3d9so191494061cf.3
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289307; x=1796894107; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
        b=ab+bTcFrhzUHHn5f3WA/fDXoojIclySUW/AD0ZDHP/Lz8/CQRMviJ6MwqZrugVMaZd
         fukpMwVm864VXmbSUl4LWnliaXl0cz9LivDQwo0iY0Vf6GK/0kBbBT2wdxzs4cEOANQ3
         e9jLJXFK9EmAsFK7x+RZISCUGtDG9LKBKwv7I=
X-Forwarded-Encrypted: i=1; AL+hErHiodkSD9G64X4jmxzzTKFpCYNFHLN8HOyAsrPIvMV1CYb+GcIBGUWjpv5/4DZKO7rljwIqTEhoyno=@lists.linux.dev
X-Received: by 2002:a05:622a:248c:b0:55d:3350:d270 with SMTP id d75a77b69052e-55d769f5705mr875825871cf.35.1796289307014;
        Thu, 03 Dec 2026 01:15:07 -0800 (PST)
X-Received: by 2002:a05:622a:248c:b0:55d:3350:d270 with SMTP id d75a77b69052e-55d769f5705mr875825331cf.35.1796289306427;
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:05 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 07/11] wifi: brcmsmac: move the PLCP and frame timing helpers to rate.c
Date: Thu,  3 Dec 2026 10:14:42 +0100
Message-ID: <20261203091446.3360602-8-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-8-ragulbaby@gmail.com>
References: <20261127061147.506129-8-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:37 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the functions computing PLCP headers, frame and response times,
> RTS/CTS durations, L-SIG lengths and PHY control words, with the basic
> rate lookup they use, from main.c to rate.c, so that they move to
> brcmutil with the rate helpers. brcmu_rate_legacy_phyctl() is then only
> used in rate.c and becomes static.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 487 ------------------
>  .../broadcom/brcm80211/brcmsmac/main.h        |  13 -
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 471 ++++++++++++++++-
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  50 +-
>  4 files changed, 518 insertions(+), 503 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
