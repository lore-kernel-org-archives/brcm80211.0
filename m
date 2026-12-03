Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289313;
	b=Gc/jSD0K9WxkLC5Pg/1ljoFwbTTc1XZlkiMK0mAG+1edsZV5gWh2dq7GgBaDuahg4fKt
	 FWT+WaNvu5QNhlrU5MpmiTDyCmeGDNVXLbzrKiHaHcIBvp6gfh/pcWGhHabj3W2Guo53L
	 sk4stjsmqEHbuX3U3VM64ze+DhMDasnwuZSd4WnxKIz0xoPjMmByfs+eXZlXyY/4LA7yZ
	 nMVYOrCigWnWlhGFGw+5HM3M2jjN3we+Ky6xAY52t3D6RElL2bJJdpitMNuWrRXuqu8CQ
	 Vmm5y78ohuhVgaUghpAMQE3a5QWCZgn9aALn62EHEAVB/7lol6CukpzWA3s8f1NNN6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289313;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
	b=OKoNRWl3EsCTGTJmxzsbfQjnCvX75uLsrMVd6uMdn0Pa8JXqoFMTTEs4NwYSpMUp/PaD
	 3RSd5AEvkb7I/yYaMzH2WOxcjkZtr6g+CYAfsK2slZXqD68aCaCcHyVFagqLBC+E1UYwe
	 X933/7pK2erPNhLcqNAPlZ74Z9PvikLc8Dze1UkGz4p5u5+3k6Qlqz566ZVv742zEuoGZ
	 Y128l7PzLG6y0ju1OM3pgVhNiF1NTuV41ubQRi2Ue5MVwvKifILSbLjZHSidL6zVh76C7
	 tS3Svy/9uJ1NAKaCwvi4xduzLel74nnEOVLeW/YCGqkFTFJZDTvdNlPTVD18Z41xt3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J2FOMh1h;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBED1606B2C5
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBED1606B2C5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J2FOMh1h
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2796513a91.3
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289312; x=1796894112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
        b=vdejvsiWgeRjZJU0UPDH8hAvU31g01F/9Hj+DXnozIHnl+Nb5oJod+p/kvHEXjlrYa
         kGBmH9Sfdvtg/ACFFbMri3lO6AxAruLv82Qhowr4VgEv0vC63pKjc5+bErU8xeGFDoNk
         8AxN/q1F2LGJD2UwLaeNnwk8ZQjJ3+/mB4s82ZM9cgHA+OLAhtuqmPd5P4mJiIAHSVHQ
         owrRAebZs/qX0yIpfDY1gyZ/1UZn173rDyCi8qbUBW2Elzdne4f/Uvy/7yn3yJlf6Fp1
         5MRZlCO/9+NupGRQegZOPuCmWPczYe375RZx9mxoXKyzozFNsYJRtfzlnnC383iF0ktM
         ttyA==
X-Forwarded-Encrypted: i=1; AL+hErFcjd9lj2xgJyOupJvzBTin7CLYkgUAhLIulQw1z2ad/yKegL5Mlh0tbSvAolJBDPF2PCVGYGWaJ/c=@lists.linux.dev
X-Gm-Message-State: APuU4Z8/AK5m9XsTNE7/e3QHu6dCDsCxcVUPyInxECXRXbQ7Py0ibvvu
	tLSkYQ5cxz+NcrB2umMp9xRabJWIVx6qPGbkzhAI3R71vIif99HhU5M4BDkx/S+gRP5stbCWSkL
	68evKdeQ1QcsDWnQXiGzzw8saWfOs+bYEt5Lqmrehj4nt1t2R6UlBdKAesoC+B0VgEvCMU/OxXZ
	vJFaWB94OmWlXaGbOHvCQXQJaVf2RRpGsbvoRKodpCsI4ASV0MFNK8LDlZGv2Mff/HtEYREvBgq
	q4GOSm4XKLHM0xRl3LVew==
X-Gm-Gg: AZFdTZc884j3wSBZTxOTbeYiSApcokgLNU919P0DCNmYQl/7BT8DToX3+PoZpoh00EI
	qng/JRohm0cnmvPASVopjDdBTSPT1eDeRCORloukaOsLHGTdCO5nAaiXfbfYUl/ZrkpYG2Z9vAo
	lyVyyyNiGrX2RTUuxjsAl8PpG60xTTuZIvHnLs4tq7krebCaSman1HgL6a9LBPORTpOrlMQVajY
	E2SomdTVUxHGKjdevN8gCdfUoYaxntRFS9MExR1PVdH/aclab/ehbXYyIwRpk2gdmsclGDztl86
	Er6KqWa6rJrdvzP1FYLqzes7vq5PqHXXiT1k5T68AYUwlldnhF/Ft70kEN32LqTVg8nwQFAIVVX
	RdBm8W1kFc2iWTuOGJCqN5HlW5BCUufLrmoEf0lImtfhkfyyttIuV9nFlEtxNXCniNtzqNH++if
	KbhoGc5dk8RmAXFF0EtFBnp9qv1nEU6J29mR0Cpwiylg==
X-Received: by 2002:a17:90b:4ec4:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b41c8fcd3fmr40605771a91.10.1796289312095;
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7853d63sm1484054a91.7.2026.12.03.01.15.11
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e2a69fd42so8789891cf.3
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289311; x=1796894111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
        b=J2FOMh1hEs5LSDAkX2bKloXNHNJ40dV345AXxezTVPPAuoIbngw0ZN0vZGFsKcWVDN
         nU9v9CtXSnZnzo2bvu/LCQMS7tzjNxHWgviT2f+R+1z8ELy4AQZWLJatWqkqDO+clsAR
         c+i0IQuj/rPrmWUnCiuYga0AXTBW2GVgLuXhY=
X-Forwarded-Encrypted: i=1; AL+hErEzNvIYsircgYcgr5oaSvsLM4wUPegaNIUEfhkPpeWhe3mU48h9j19p3zFSpRWAcHUj6R1PAPHlPO0=@lists.linux.dev
X-Received: by 2002:a05:622a:2283:b0:535:1b18:202 with SMTP id d75a77b69052e-55d769ea03cmr797075971cf.16.1796289311075;
        Thu, 03 Dec 2026 01:15:11 -0800 (PST)
X-Received: by 2002:a05:622a:2283:b0:535:1b18:202 with SMTP id d75a77b69052e-55d769ea03cmr797075371cf.16.1796289310557;
        Thu, 03 Dec 2026 01:15:10 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:09 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 09/11] wifi: brcm80211: move the rate helpers of brcmsmac to brcmutil
Date: Thu,  3 Dec 2026 10:14:44 +0100
Message-ID: <20261203091446.3360602-10-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-10-ragulbaby@gmail.com>
References: <20261127061147.506129-10-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:39 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move rate.c to brcmutil in preparation for the new driver.
>
> PHYTYPE_IS() depends on the PHY configuration of brcmsmac, so
> brcmu_rateset_default() compares the PHY types directly, which is the
> same for the N and LCN PHYs that brcmsmac attaches. brcmu_ofdm_rates
> is only used in rate.c and becomes static.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/Makefile      |   1 -
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |   2 +-
>  .../broadcom/brcm80211/brcmsmac/main.c        |   2 +-
>  .../broadcom/brcm80211/brcmsmac/pub.h         |  25 +--
>  .../broadcom/brcm80211/brcmsmac/stf.c         |   2 +-
>  .../broadcom/brcm80211/brcmutil/Makefile      |   2 +-
>  .../brcm80211/{brcmsmac => brcmutil}/rate.c   | 142 +++++++++++-------
>  .../{brcmsmac/rate.h => include/brcmu_rate.h} |  38 +++--
>  8 files changed, 118 insertions(+), 96 deletions(-)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac => brcmutil}/rate.c (85%)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac/rate.h => include/brcmu_rate.h} (89%)

Besides the move this patch converts CEIL() to DIV_ROUND_UP(), changes
several conditions, makes symbols static and adds exports. Please do the
conversions in brcmsmac before the move so the move is easier to review,
or at least list all of them in the commit message.

The shared header also retains names such as struct brcms_c_rateset,
struct brcms_mcs_info and BRCMS_* rate macros. Please complete the
brcms-to-brcmu naming conversion for the shared API.

[...]

> @@ -7,4 +7,4 @@
>  ccflags-y := -I $(src)/../include
>  
>  obj-$(CONFIG_BRCMUTIL)	+= brcmutil.o
> -brcmutil-objs	= utils.o d11.o
> +brcmutil-objs	= utils.o d11.o rate.o

brcmfmac also selects BRCMUTIL, so brcmfmac-only configurations now carry
rate.o and, after patch 10, band.o without using them. Please make these
objects conditional on a driver that needs the shared helpers.

Regards,
Arend
