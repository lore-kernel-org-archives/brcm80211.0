Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289319;
	b=jIBdI7GK1N5lvNKU+Q6/H4mivCht7s8J5l6WEgALtzQV7+HhRxFN//BggAXHg2hIwClc
	 1pQrO1dsVHb1AmLRjvSCGr2igJmVbubif0AsHZ++Nv7t9rPkZCtZlwJ9KoytKrymPxaD6
	 Aj8gU6DylY2iasR/Lh5TyHuaNsra4FiEcA2RsqQ5ReEMHAFvkQRPDk50k/cGVDiSJGmbU
	 RDRg+t05cIZypZmDyWH6h3A4RpNYmiDaRfzAk9wFu0Ow1aTS383UVClp790/IQKFUUO/N
	 86WarirHvVUmfqZ/+PjPJIV5OjP7cT8lDhp0p329SQghPLk3nz/ly0E4PhYh3chgjUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289319;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=9SwawU2POOrBv3Vb2rRZIUSLQfJQdncU79uKVLFEDYk=;
	b=IX7wIztBU6x/6CZjYhxFZMYKOC6KGqwW+4TxZIG1bxmNfWjiM0TWHwiW9ijmRBZ1aAhT
	 Izd3Z/taG9UJHH+lTQR8Ztn7uQBBLgvlFijB2CRfrqlLrw3Jysd2e7SX63W7n5bxpRU7R
	 hRcqHnocedAxii+MdxF+h2CEh0pZjG13Qjhx5SzAIYNF1KwrQKTLuqrYaNh5rGPzp+Yip
	 yLeIYC3ZnA/sZ44zrpJ7720SKmpi4GyqeUTQVuzuTL4MGjXTAfIDB3ReQPHTf0yBFwLpg
	 ZBuOYsJHlgqT2hCY3pNzWds1k1clR6fuu7wC/4ZABrHlAyibUf9zLo6xCjYLhCQV64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EK61PCgm;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD3060A261A
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD3060A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EK61PCgm
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so7105431a12.0
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289315; x=1796894115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9SwawU2POOrBv3Vb2rRZIUSLQfJQdncU79uKVLFEDYk=;
        b=OsVGDenuWnogmoGHWWVCfwAFIfyvqH62slP8w7VJWOY/5t6gE8o5KbCa7HgmGMNsCZ
         LK4zoRXfZ3IzqiKJQUf0xgE8GDTA8HtqzPeta3Z3IUAIaylizFslqQMXppOI6azZRHEh
         i1mu8dCIQyslBISWXsDjAwzS7KfjzexnyPcIV1ssBCskKqovvEdyjwwNlSbag9/Oa6sT
         Ux1V861nxTevRHj4mEQyQd+8h05XmfnkXVLyI/EDthYc/LcZihZfchyo2TG5bw5EPkor
         M0FjSBwO4OWNSPNurXuWIY4iKVVjS8E6595+1PqJPTtjd+nH4P6lrwwKN65reXyhU2Pw
         b9Uw==
X-Forwarded-Encrypted: i=1; AL+hErGBa4v6nJWBjCUb+KXx/DdcFlcH0ksrY2z9K+89E9MuXTosJRgtKYGOlve3rq5UFoWhUXG2VuTDCis=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ZCJxA9Z5RpJhYTIe36GolsGIZIkNaw/jANsEFj8cW2qNAhJ6K
	OrNKfwrOpxKFgJHoz8iALmWwCwR+euUlZU3WlTLmQUJvXaRcehVdQh6N7ubfWXDXzjWhMnBOfkS
	QEKfvvwnpkgI0M3FFDxVC1k3UMRn1wlO2cESTBEIR/mrnweHxD0iIwHgtuzeHDfiosijHpjkUX3
	8pOcwSvZhPnQzUbyrQxUI7tGDzR8rr8IIK1BoStb9Hly2L6toRSRaeNDjT3oSl33Nt19oBgrvi4
	RjxPex4HJbara0S+5hgmA==
X-Gm-Gg: AZFdTZd7ZGsNvWcCq/YhDDlIkmCIRDOxsSfsQ4o2qnyPrPnc3jxwvXa0o2EM5MewcEk
	SLgbYNBNLspBNFinSafYuVU5xsGEU3ywOPIecup23nyzI9cXD9HVhbENqgZkhATUdYMvsDVDCGD
	e2WBIWtNB+0td8rpHgRkdW1ageTaEvKCcd7FYoR4K6DoHW6FjWn4BwB+DL7C2b9OhtZR3HmZ8N2
	KWKS8s2bKAxcIT0EJiHZ51e6F22ALxqSsNuhi37KGpC+fX8M+ZfhF0FJF96wqbSx/3uKomZ6kMp
	WtCLyB1BdObkdRrbM8pK/fyguv8n0n6PqGv1VpWjZjTqBHN2gY0DwK3LdwzK83LSa6ncc76uEqH
	B+cCmKeeQJ3eT+O5159RzhPkRsoqoQlL5tZsSHqAgGbobiOTF+p3wI3FBTi2Q31DXM2p0Xv2OQV
	UdDRNgMsqMyEWrKF8VuiRJjbsNWC+/01vs+TeyIDM=
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr42070131a91.5.1796289314599;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bbd83csm1342405a91.6.2026.12.03.01.15.14
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso196467741cf.3
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289313; x=1796894113; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SwawU2POOrBv3Vb2rRZIUSLQfJQdncU79uKVLFEDYk=;
        b=EK61PCgmNWY9Jb5DIaVKT/gVSj3itE9WhsCdOa/NffY/R0O65mmsS40J5GZXsnTSYL
         iHGZe50UVAeMAqc0OFU4xcw4b6EstPi8SAdEGs08GYFYLbuobAdsJxpNmUsOI9J2au2l
         kWFUWfwRcBbZ6ptGVPhqkAHBfLYTrF2HpuSqU=
X-Forwarded-Encrypted: i=1; AL+hErEV90s0yN6HR1omoXWXtMtGAAZkcOEEMEhsvnXUr/bAuOqRF2LlToG+r/P4dgKmt0ePPtKAaXeu/mY=@lists.linux.dev
X-Received: by 2002:a05:622a:a05:b0:555:50da:f038 with SMTP id d75a77b69052e-55d768a3faemr821606781cf.1.1796289313071;
        Thu, 03 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:a05:622a:a05:b0:555:50da:f038 with SMTP id d75a77b69052e-55d768a3faemr821606291cf.1.1796289312507;
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 10/11] wifi: brcm80211: move the channel and rate tables of brcmsmac to brcmutil
Date: Thu,  3 Dec 2026 10:14:45 +0100
Message-ID: <20261203091446.3360602-11-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-11-ragulbaby@gmail.com>
References: <20261127061147.506129-11-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:40 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the 2.4 and 5 GHz channel tables and the legacy rate table to
> brcmutil as constant tables, so that other drivers of the d11 core can
> register the same channels and rates.
>
> Also fixes a bug where multiple instances of brcmsmac share the same
> channel tables.

The per-instance copies fix shared-table mutation and are a functional
change unrelated to moving the tables into brcmutil. Please split this
into a standalone patch before the move, add a Fixes tag if it should
be backported, and state how it was tested although I suspect it has
not been tested with brcmsmac devices.

> Put a copy of the channel tables in struct brcms_info so that changes
> to one do not affect the rest of the instances.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/mac80211_if.c | 151 ++----------------
>  .../broadcom/brcm80211/brcmsmac/mac80211_if.h |   9 +-
>  .../broadcom/brcm80211/brcmutil/Makefile      |   2 +-
>  .../broadcom/brcm80211/brcmutil/band.c        | 140 ++++++++++++++++
>  .../broadcom/brcm80211/include/brcmu_band.h   |  26 +++
>  5 files changed, 185 insertions(+), 143 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmutil/band.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/include/brcmu_band.h

Regards,
Arend
