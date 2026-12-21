Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881317;
	b=FhEHWy0kSMLWKQID1nrNIsOrDK9/8Ns9U3fvDQTiy2zILUwxLkckmzmOsuVJ54+B97g0
	 MGjy9JwzuhVNg/d/0v4W/DT+hw8mBf8WVIFCVywcVfa8Z2w7cewof8byyWp49MnhndJST
	 qRg8v1JteYFbx3CLi2rqWSHjnEhGls1QLxTqFL6MCnkLqV0SHxRzW/8Q6ECTP4X1EKGh/
	 NUZpcpDxITlMmfVj/x0Xco7ri5Gvag/6151EOPzYNt2LZTziUoyRirDdmAY/Atci0C6JI
	 JFBZ9+v4Rai/XLm8a7YRa3SIjyas6fjBrhLp3Qhq3LxvrTGFJ7lMR96fs0duWcVihHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881317;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ddUiNIfOMAFHnLJ+RanM965/937K90l9mjGcJ+hhfgU=;
	b=JKckXQUX31gLLFgAG/kna0vmAZccIQRnwC1h11ymF/YOhAwHsYeVIJ/LJqMkNGrBLLGo
	 zP83Q/SFSjdS7hPJ/lF6TSzdRB7l1h75CCuuKxjJ59/VbwGlgKjJHeeqVh2z1Ov5Z8dL+
	 PwzAslO8b9pexeyka1lbH/pnIUuDIKP/fPGnKKJIfgj9dUbenjava0tf51/0UN/1QJXmX
	 AvCueKZxdcvnAMG/Lw+CmXtOoTRd3PblC2xB9boIzzZ6OJ64OZ/8R8bRPiWvCzNXPn3dV
	 /Z/n/S+C2hOJFS/I9dY+Mmwd3cuDeE83d3mWjArkNgKBp+I8fIrfgSlFNk0hKooSs/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BIJd3blG;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4A7606A330
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 19:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4A7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BIJd3blG
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so5776a12.1
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:28:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881316; x=1798486116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddUiNIfOMAFHnLJ+RanM965/937K90l9mjGcJ+hhfgU=;
        b=1E05SPdCAPWCza7B1TvYjUlkFRyCscrr//Wr2DfCK1SVTJ9jK2ZYbIJYLNkoP1FQO5
         gRIGKWgeKVIQ8JNN1vz3pKGazNsAZWAhsxJVKFOBuDkn1rXnLeUFEIh8EJwGoIM17/W5
         EgsRnGFdCpCsaV6j6HlP/4EcpxAHOlMh3Zz0ru2l2CzmIoQFhUy3nAR1reH7qq821VpW
         9g/b5xGMKqUfzrOW3KEAvjheuBrS7qajYsLtSjxheLDLaSVeQtvQo8I9WESUb1O5rcCf
         UZ+Xa9j1I0Xi3LPznz9chC1M/RkUGHeZodlG0D9PJxpyXrn/QQ0MwMZigG/lX//G0++C
         rI1A==
X-Forwarded-Encrypted: i=1; AL+hErHtKx29t0UkzwySYmy6diRpJGImuRH/fngPppGd1LYanTU5noi9+6IQT76m58yCXqtZIu2QMYgoisk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEMcScWEtSeBqmlurP05BPBSx5N4fnnALqYvryYdHfkWQUqoZB5
	vgqemH8EnmFHeFlVYNA6lUGB/9wxWwF2tPwoD1yGaTrdau8FHZLbuPNGRNU+uNzD4tJFmC/X/K3
	DaDkea5utzyEEiCQinNwSu6f+fdVUwqnUbtkKn7VnnCO2WO7KMfwne9rZzAB+SWrBvA9R75LDiT
	v9brDOs/k04ijLLvStomPtGg7LFBwMwMcGMxah3zZ1HEXyOqSeWxIAe9t2RwHAQmI7pA8mDDHk9
	0wfFMfV2heb+PTToFGycA==
X-Gm-Gg: AZFdTZeRy4xdiRBle/CgOWLhz5Rbi+mtHPZCIIAm0xXGQ6PSpe2wgcnPnsul3ku5YsY
	NpxzGPuTorGsH8uzUyXmL9YFfLuCHsWlEaAlVJwOeQO65FvQV/8fAJtximG4PM/EFghgDcnTLZt
	9mbKLJ8lykBJcNoMNCWAAPg4ftuMDgOb3XWmYmoitEJ6YhPrSlIzkLxN5T+jMEqXH+Qm+p/WtlB
	ONo9HsG0ZNjR2Cx7Zsa9yaOWai3dVgT9a29uYX8xysLISXxojEQq4pMswUPj5hAkPxDGV/bBtPY
	unjcefKItxkcsjwXaAa+p18VcdG32vOVTEh7Mm/j83XKiRAK9NaBjfSiTinUgNRF8+IaXOR/vHj
	RG/0+ykAzu2FxGEb+VoqT/IUUSv6jM3cjONY6Ee8+kxzlLLKlsRs4H/nJB+NUWfHb6GXupOIcGe
	w1Cdon5Zs9OJDtPCoZnLHg8YJro+amvJCXsjQDYxREMdeXEeKGjw==
X-Received: by 2002:a17:90b:448b:b0:3bb:7487:6390 with SMTP id 98e67ed59e1d1-3bb74876434mr4279833a91.17.1797881316090;
        Mon, 21 Dec 2026 11:28:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm627181a91.6.2026.12.21.11.28.35
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:28:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593936so293755185a.0
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797881315; x=1798486115; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddUiNIfOMAFHnLJ+RanM965/937K90l9mjGcJ+hhfgU=;
        b=BIJd3blG8DAiL97FizUSZasJL3Rb0QsdLHZy0Vmn+IkYA30eJB11vsovHNh7MOm3g6
         s5uAKiIwdn70GLyd/zxlie1MH7uN6MEz6E32zCH8O8lz6Ncveh4B6B9gG2dgNTL28NZe
         lypd+phKpYRWcy4GySST74ParmsTTcij0wVLY=
X-Forwarded-Encrypted: i=1; AL+hErFS30pAMOtJP9wZdV2NpE2V4AGyccue0YweVOxCUSsk5l+v4NyGsKyK22qjJJlg2b+A2h7K7qVqGdQ=@lists.linux.dev
X-Received: by 2002:a05:620a:29cf:b0:93e:c12c:f137 with SMTP id af79cd13be357-9520c70b3famr1499681885a.82.1797881314575;
        Mon, 21 Dec 2026 11:28:34 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:93e:c12c:f137 with SMTP id af79cd13be357-9520c70b3famr1499677685a.82.1797881313952;
        Mon, 21 Dec 2026 11:28:33 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm621463285a.16.2026.12.21.11.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:28:33 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Jason Huang <Jason.Huang2@infineon.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	wlan-kernel-dev-list@infineon.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v2] wifi: brcmfmac: support external authentication v2 requests
Date: Mon, 21 Dec 2026 20:28:29 +0100
Message-ID: <20261221192829.3304935-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217085353.2400559-1-Jason.Huang2@infineon.com>
References: <20261217085353.2400559-1-Jason.Huang2@infineon.com>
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

On Thu, 17 Dec 2026 16:53:53 +0800, Jason Huang wrote:
> Firmware-initiated roaming can select an AP that is missing from the
> supplicant's scan results. Without the target AP's information, the
> supplicant may select SAE hunting-and-pecking even when the AP requires
> hash-to-element, causing authentication to fail.
>
> Handle version 2 external authentication requests, which can include
> the target BSS information. Add that information to the cfg80211 BSS
> cache before requesting external authentication so the supplicant can
> retrieve the target AP's capabilities.
>
> Signed-off-by: Carter Chen <carter.chen@infineon.com>
> Signed-off-by: Owen Huang <Owen.Huang@infineon.com>
> Signed-off-by: Jason Huang <jason.huang2@infineon.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |  7 ++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.h    |  2 +
>  .../broadcom/brcm80211/brcmfmac/cyw/core.c    | 68 +++++++++++++++----
>  .../brcm80211/brcmfmac/cyw/fwil_types.h       | 13 ++++
>  4 files changed, 78 insertions(+), 12 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
