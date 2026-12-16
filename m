Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420234;
	b=fE/5Vi9Qf/ou92qujSgKKJkzAiUMoCZMr7lhUsUoJrdFIlO5CVydrVxoz5ZUehupLcxy
	 0ya2VaTduL0anle7psQrgvfaaR41z1xoaGtSe4IgiIiu0kZ9Ass9F/dj1kv/8TglfiF/2
	 JfIMwdjey8X2Bsqb6NZsi4oxVKq+edo/1mgxCyvw7IV1ZTdrQhC6ppTRWjQO4qeATf7fW
	 cTAAdvYZ5MaOc6Cwyw7ljFZ7p6I9uMzoFay9MgXp7Y5s4eWa90eKLAZ5WdQ24+JByVL5B
	 AHhB3ZTt4cPIbhlYGuMWHjAgw+41FLSqOjobWYR7IuDAyxAzGV5GLWQ+GdHA2Kw3kCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420234;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
	b=e8BpjCWcsvZ6CQ6f6B36WV0bfSQjr2E+8/4Cyk2n0Nk5TWLd5eXCNKocsnTtb15LVJBy
	 d25v1XQ5aOkPvonMNWU8hhh8dn2RpfoJCPqDgkS5M2K2/OyXZLOiIe1wjWvUqsWMYySf/
	 8TCqy6Azh7yF8cOgkdjsBc6+EVhrD11GkiXEdt2JdnPhlws1qhAZmk8k0egP2h5IYp8Ax
	 AFriu0mdicAFHAfJk4IBcBjD33OI4+ESrNPhdeIQsGTnUJTWgcSY0wKk9/k0BbfWUWClH
	 CHGPmnHHP1t5IwPbCIlio4Sfuhc0eGFovg/WOvV35dA1gl0S15fqmzRsgd2PumLz3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LhZHxzvr;
	arc=none smtp.remote-ip=209.85.222.97
Received: from mail-ua1-f97.google.com (mail-ua1-f97.google.com [209.85.222.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CAB606A322
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CAB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LhZHxzvr
Received: by mail-ua1-f97.google.com with SMTP id a1e0cc1a2514c-99075306daaso850647241.3
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:23:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420232; x=1798025032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
        b=Mnp53ivn1XCO4eMWt7kJZHCKzWtEyY8gc3uBJDXrTyMX56kcdEXciyOmoMrL2nnfNq
         6zHrM4I/jnUPVjhiOtasZSY4CzApLCRRnwvjy3LVBUVijLAMrnzEpj5fRU/3MS8ZrW+x
         8aR7iCxJBqiHn/cudeOtwcPcD+2R5Zd0kCYk+pIakIXlUT3UwvJV84g1+7Hn/2R5v5PZ
         IrIY7EwSs9GFIpjqpAGXHe+cQ9luAiQWGTe8fkCExEdAJM6cThBxUS4ucBBWUDpxLajo
         td3XfJ+rhOw7J/p+duJNUo7bf2HM1HlhVj2wR2RNMstcCt0xxB9BqBc7pTpcqNLoCFE6
         sBuQ==
X-Forwarded-Encrypted: i=1; AL+hErHXnOY4yEhX78OqFb0IdwvAQiwPwWeVed5Fi+JX0R+Jb5YKIsQye7aQlVZYn8in50fWIi5yvDymRd8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+/afeiuaSvSt9ykw34M40wVBa/OEflwESTKq3Ci6Dad7HoEn9
	VhIvwRURP0sUIdGEnfAKkd3C6Y07yiJLUi7DR1Etp6HUwnNUjOgAj5tGBFV7tM8c3lrRAv/dUZb
	Qrxz0u/YLxDWFE07e49WxtaVIAjzpAiK3Gx/voL9qfu7HyRDg29JN+vmq4+if+MBaTxCnkof5ve
	VZnwb8tkeOZ9d/QfvdCqafU7GIhSXvzfeJxlECu3gvCQTkke/TzyogBiwcIR4Oz2xqLEYM+9FsY
	YHSMKNpzf1v24VJIl0StQ==
X-Gm-Gg: AZFdTZdpEvuUEOGi4Ybf0WYs6+JI+MhWzznCsGQ5PVkMgeUVM3BgTJALKCMwmU1ZoNX
	cMJFdh0vhYYvVDObjR5f8ncHmA6DqmLZaNEIwvQmI/7ypBkjNNGUzUQVzf1AT6NCp5Eb5YtxCgP
	vTOk2H7529ixynwHGD/yZdiV0D/x82p7FbsZTRs3AJlsMW2QFPfFynQrccKsVh3VUsCd7eQHyV9
	BABdrDdIuS60faoHZF8shPSt+AyFFIjxXg0AP/8jAiSM2LaRxjfV21U6avYko8ofLtHoFMNX2AK
	SdPoqp88yxfSNNseFhGhmD/Ra99E2F1Az34FEZR2JB55iVsZ2ZpH4Te21rE306dQnLDryD5oHMN
	ulwhNsUY6jfgSUnbQpYwFZCqgRYJ61tL+J59GV92mGaw1FKIuUD+mWEQUGtl7nEwLR+OmVIRtVs
	QK0t3/96mPkNfm2AnKIw3scH8eBoiVZsAqFSTCT1UTAuQlm7dNSw==
X-Received: by 2002:a05:6102:3f07:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7dbd25e923bmr659189137.27.1797420232541;
        Wed, 16 Dec 2026 03:23:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a16fff5cb0sm279163241.9.2026.12.16.03.23.51
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:23:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2235731eec.1
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420230; x=1798025030; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
        b=LhZHxzvrcYOji1x4BulLoiL6EXhqLzJc7NTFsxdgxa3DjJu9PkalyfTyI2yoNUAaXh
         6gXcdaJ8ozEElVmDG+emeUOxoR+cz93jTxh/1nAruWrIrgPp3G8DQE21eyY8zz9pEiqa
         04ce7IpYYayWX7txVHLEX4ZfTn6X4/7hvJAm0=
X-Forwarded-Encrypted: i=1; AL+hErFE3leNrjxLY+2cTv5A4spOVaInqmxHfCGvcm2LGacXTJ9cRWpmEJY4BbVOAOC86s+HtJ7y+Jh5EaY=@lists.linux.dev
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a577dc502mr2142349eec.25.1797420230471;
        Wed, 16 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a577dc502mr2142316eec.25.1797420229805;
        Wed, 16 Dec 2026 03:23:49 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm858890eec.2.2026.12.16.03.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:23:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: clamp SSID_len to IEEE80211_MAX_SSID_LEN in BSS comparison
Date: Wed, 16 Dec 2026 12:23:44 +0100
Message-ID: <20261216112344.1996677-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130212446.85622-1-ertanuj96@gmail.com>
References: <20261130212446.85622-1-ertanuj96@gmail.com>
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

On Tue, 01 Dec 2026 02:54:46 +0530, Tanuj Sharma wrote:
> Add a check rejecting BSS entries where either SSID_len exceeds
> IEEE80211_MAX_SSID_LEN.
>
> Fixes: 89286dc94520 ("brcmfmac: Update connect setup/handling routines for multiple bss.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 4 ++++
>  1 file changed, 4 insertions(+)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
