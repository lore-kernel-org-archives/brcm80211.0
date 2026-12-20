Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775105;
	b=fIg9Mq1cpmiMaL0hfmSC4gPJ8PW959X35KY5s+33s+7pRD88v7qbt4inAkh27xcEqBmU
	 fD5oZQggX13mtDSsTaqIjmpXWPXfFogwIRTjsoIrp1K5qhyDPzy1AFwp/Zw4rTjuN8YHj
	 dezMnZzXDkXey7FQx5dZ8L/NNRg9ya+e87zrODpqL9tzWe+hMFCybefdg1kriSFAnOsQy
	 Y2WfM7AUvy4rCy5NFtaxTZmuPVs+tyB39xbtz/cIJaEAxaYGllSMbFb7QtwDSRki+Vifh
	 uxdxlss1mwRXdtjTOFD3KwZ7WT1/f61Up5iG7W5DiMn50N6rxecwRGxicHrmluyGncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775105;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
	b=C5l3bmwtcGlFLKZJajsNmV2oeFDj5/TL55lrW9NJkD4Ip0ayzopwjV5n6zldfpx3NKH1
	 u9XoR13M7dM9rfJFiE18XMrJpPds7IwU4LItWmEM6+2GzmmnylHZhp1mv2lksoM9ERJ4L
	 o5fSPp+YWonZSnlvtXQABUlIDvPTcss3U9i9P7Qw8q+rJHzGyqzwvekIeBTdS9Z4F/bos
	 YRWGV8ZstZ7P0b3NcGizHEQs4iUUhoYWbIWDQZIKlYcG/Ek10CK00i5U/PjumRY6OAKv7
	 f8KodnuXXradBFkGocW1NoSl6RS1Sdu2FUWYSPt68I7NQ48xUt7mInFxdq8E0MDWz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=h5uGZABK;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F63E606A31A
	for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F63E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=h5uGZABK
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so2453911a12.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:58:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775104; x=1798379904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
        b=ZeUBts3BaHu8ZIiJYIWWFYvCHNfmJBlVKRHqDSr+vbWxZ3L3My2gUrlUY8Cg6yz9j+
         Ms8yKuAeYEPg77ZGXoGX/ZqiLqavWNVaIwtA9OGoi584A9f+86EFflpHJqWiMPOC+Ct1
         4K02tev6mbYcRu5IQdKQinmRcnx9xXcNI5dbfOHYUXaPURiIL4j6Mf8CQTq+ZWlw8rdA
         lAGgWFYqopz46RPje8u4Hf62eSaoq53fTAOe1DDAFeMZ9qE5ZvCzdWyLAuOfFx0o8J5Q
         BB96czA6FNDjnKJtZhhN9AcCc6hmPVTECYfnEM8MGYl4AwEKv9W3WjzqCTRD91FtoC8+
         JziA==
X-Forwarded-Encrypted: i=1; AL+hErGK2/XEiOi0UkMhcVFCmZvJSElfsVx25dMpKJK0dMr+eMV7sC3R6FL+oEZGJ8rS+VQJCpDX90uGJIQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEtaWmEnw3t4PFuBgd6/X7ENGYkp/awHPrjlnLiz50wJGDbPgks
	BYgS3PQpGpCYMgh/3CZibj2nWXeKm1EsA4da+Y3gXVpap0S6EsLfzV8J0Se7KPdSJWf4VRyh+Pt
	elFbULbLRL9eoicVAGFiYH5e2oQPX8qx5F4HaJtbAGuOK4/VuuZR8NB6Vm1YLBCRocXrl/9yfNy
	iu9kobfR5KDTqWjVi+pyJ9WHwQnvLKqI7N3zrMPMRtKbFQ60zbK0ovcabOs6iQHieFbEqnnQjjQ
	JoAvg3p0kCAKFX3c+ftjQ==
X-Gm-Gg: AZFdTZeOx4IAc3XELaJRTAQuQyQ2mtLViRsG8+cdtmTohtPYbYMPGA/gbcCclkHz86e
	5PbYOu+/1+yYFX6U/FDXoBhUkCnKMNlddIu7C5mTZ/49j5Rwmnl8NOvgQviBX3EoiM+j9Ii+Vb6
	sx7XHu39yn16YrTtdbvM7OegMCWsBo13HsEG90bP/G0+IOO1Qlzeb1ruiqO9Oo4Bpc+FaKgmvmz
	+yIYPSFkx00WCvINLfjWHd/JbiPjdrtmpNctwZXao7L2LiMcjpxQMuYoTGi2mI2dlzBHU6m4Yqg
	5fBrZ3nAbHiM2KqdVHTUZOXDrK63ZQDPo8Qhrxwi7U3fUH6sUk09POLtLTTfENqeFwVPLYL8bS3
	L4czxdB77K37SbHe45tpIi/tqRj3fR82qAYWWak8+OvULJBre1alSXnxujzrd8QFu2AvsItEAu5
	wcCPvC++QYqTat/He52RQPtEhwsggBOT95yNLNWAIWXEwUtYWwjw==
X-Received: by 2002:a05:6a20:7490:b0:424:ab04:7c64 with SMTP id adf61e73a8af0-42cb3a97645mr4285978637.5.1797775103844;
        Sun, 20 Dec 2026 05:58:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce41cded28asm40422a12.2.2026.12.20.05.58.23
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:58:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aae88a7b5so2278777eec.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797775102; x=1798379902; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
        b=h5uGZABKPGVKoOXtLp2R/Ibd1fs3XpEcfI1AEKkgMuiZjasFw+c0JlhJhmAH5erpWO
         3u2PqLlJK5jgMGtruWhquxKMcE6s0M6icWs/mr/rQ3DAy3Tt56me2+vIH+RI+JWpaUQO
         ZtZLOEQ9EM0zxC7C7x2kVnVchzU/2HSaIqxPA=
X-Forwarded-Encrypted: i=1; AL+hErGeE5OZQFs0nxAUH573KZNvT0j8m82jKbqJzxl2+opg+tTcs2e8bMyN7VqY1x+jhfkhqHtr7UhZVQs=@lists.linux.dev
X-Received: by 2002:a05:7300:8191:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a9a4c05bcmr6382639eec.26.1797775101823;
        Sun, 20 Dec 2026 05:58:21 -0800 (PST)
X-Received: by 2002:a05:7300:8191:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a9a4c05bcmr6382610eec.26.1797775101147;
        Sun, 20 Dec 2026 05:58:21 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm15504231eec.11.2026.12.20.05.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:58:19 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes
Date: Sun, 20 Dec 2026 14:58:14 +0100
Message-ID: <20261220135814.1928924-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202144422.4187803-1-tristmd@gmail.com>
References: <20261202144422.4187803-1-tristmd@gmail.com>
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

On Wed, 02 Dec 2026 14:44:22 +0000, Tristan Madani wrote:
> Check skb_tailroom() and call pskb_expand_head() to extend the skb
> when necessary.  This is always called from thread context so
> GFP_KERNEL is appropriate.
>
> Fixes: f935e48bd9a60 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c    | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)

The commit identified by the Fixes tag is currently only in wireless-next for
the upcoming merge window, so this fix cannot be applied to wireless yet.
Johannes already mentioned last week that he was off for the holidays so I
don't think it will be considered for wireless-next. Please repost it for
wireless after that commit reaches mainline at the next -rc1. Please also
drop the `Cc: stable` tag, since no released stable kernel contains the
regression. You may carry my acknowledgement into that repost.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
