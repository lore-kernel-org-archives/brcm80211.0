Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420392;
	b=lAEvh6MmDPe2EdTmiXQP+2S9oSuZdtuylnnQQUyu4ewBgJITu+IANFiInDPZyb/o4Q8y
	 57Qix1/C+26Uj/LK0BGC/9Uc8dxcqwgpp4jd5/Z5+OizHa1qtDrccwXE7GsZaH7h9hrpC
	 avNPQf/ggZCywUoRR6p9+TKf//3JNEUS+TI/ZAKsiBmPWlnjCp4A8xgyCKYgY2D6yHtrK
	 EmfxVs1q+TF8MiIOBGBqrY48iMuQN4TNzL0eYZ2QgiA3VN57GNW1ol6Rbpjf2bM5XXJ3j
	 VvebjIy5yGIz7AfD2AzXKlfYaZDxH5OEUPZdNPqeh3+KV3x35VFWgpLJBGMIPiSg8zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420392;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
	b=Nl410lSk5R3l/PMDy5PcTxiq47wvZ5Vl5+of13NiBx/5k3CGN4TMjb3GA/2cLtaxTHe5
	 5x2LelluszGee10dRy7zEiZO+ucVB2Low39PO/axaQ1vJc8/wUwVW6/LI5EC1DzSFdleU
	 ZbWZQXqaRUt9QgrGxAWXt3M6TBRcJRDBaExzMFjyIMAfXF87itwh8QJpcP2kX5YqitfKs
	 TmjTrIbQkCC3mlA4Wdy+gFxHWpuy2exCo6QlyRN0MUx/rakD59pQc8i/4VzJ2G2+KStdp
	 1mvycmCx01XXDdn04PTCg6r/C8OAbIhEHyST9dN4UX4kqs6ta7X8CndO2xPKYahLlqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OipyRaMY;
	arc=none smtp.remote-ip=74.125.224.98
Received: from mail-yx1-f98.google.com (mail-yx1-f98.google.com [74.125.224.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20FB606A332
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 11:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B20FB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OipyRaMY
Received: by mail-yx1-f98.google.com with SMTP id 956f58d0204a3-675617e81f9so1817764d50.3
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:26:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420391; x=1798025191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
        b=TyDEZEaxTNPKRP4qmGompZ4RfZcmJ7X1kY1JvIKsqcMDTCU3PHaPrqqGJh1oGwjwSP
         fpewR5DHA8XTbl4BRwUqpbtxFJ1u0X3x46cxIjgfVJxenQ5rxGPAIqVcEmUcgIRrQySY
         asWyMKArpp9TpV1FWGX6tKaJ3wu/M8bTuJ84HX0PKGfkvGmMQWABgq5LIJY0f0uuolcN
         5Jy1x2ndC6yP2U5n0vH0aXTX6V30pOs6CP5UGNf+D5qr+bvk1zKbr7KINgI84mlWrRMm
         0ykarKPyAm5648eYi7N47Ry6qOsWjbBxnNfbSIVgzka7WBFrUNKAhvFZGoWbIuFl6dLH
         FKgg==
X-Forwarded-Encrypted: i=1; AL+hErF3oRJ+ayMdWfEaoQZeSvbdUgKJzduLreurs2QhJMqTQGisOu6nJeyu+D9P0FmfLmXOVpDSx5eAI74=@lists.linux.dev
X-Gm-Message-State: AB4q+uGGWifual533gpkuz6lPcl45s40U4iAEBBuRrDfMBSUXiyIb/Cb
	CteI+8ecl1lIrOEPXw1FQ4Rt1kwXeBDf1cZHRiOKOuNsvPLbNsvA7FtS0cRNjyDajJCTrXoIeou
	kZDDijADTlSCR1S8yMUVd5imgEMS5ZiGqIYC/7QnPLvdc373rF4Lgty25fiCophIicC01aJuDRE
	NrATPCkIW5IDq91kzctt7Av9p6V9/lNeUfvepqBiVCzvAiV3hPM0UBWClE4DUDjwy3h5p6Mdo82
	ArvkbAar079IQ+Y+LCPgA==
X-Gm-Gg: AZFdTZfoSihsjzwjAWPbJhw98q2CaDTde52Ea07M1axqdWu/fHzMi1pCogd6pHVNrjq
	ttCzayYRbdWhuKEAnpqXWksXHM4yd7oLCDZDW4LPRF1kJf5Psne71go6HDrsRf0sM/2kpuWz6Cg
	DGSUNVYd/PwW8RSubp7OUPXJTdY6IK77JY1c8n7KFKHHMiPTo/7A+3DXYlOyHOmz0NcRJYv7tQw
	e70+mbsix6KdCn1Ox/a8Dxy81lF94uj2uDFw542cZzuUr16gsJdaVuKuv0BokrwpNoLOgUvFTpj
	uKutvm9g+dtCVmeRmER6wnWLbipXHaUZx/VQHyrAsYdANTB2IF60BGo0ecGki7CbCXbtIkV1ib4
	BdFwknvYkA0nm6W1khE8h+ihFSzn2dxtTiXoJwKS3MkLvOHwqP/YGwV0fs2K9IklUmOyU0smL+A
	==
X-Received: by 2002:a05:690e:1905:b0:67c:1ebe:3847 with SMTP id 956f58d0204a3-680a3dc695emr907750d50.2.1797420390183;
        Wed, 16 Dec 2026 03:26:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680afc7eeb3sm10171d50.28.2026.12.16.03.26.28
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso4710871eec.1
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420388; x=1798025188; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
        b=OipyRaMY8n1r2cIUYvxPkmT4S3zMclfCSgto4Rt2sRXQ+kcTpkrC/ajb85PksWOH3i
         FQcWhz4MHBTdbGem4f80hsJkVyEwJW5rMUZRj6QiEHA50hO5uN3Z6yC/x3hRR9RUjAVx
         RL340ei8vtv3bMf4plq90HcT+J+ANU/oswrB4=
X-Forwarded-Encrypted: i=1; AL+hErFad7MrnzCuZDRys26uh5TLmx3Hkx5dBoZ0jvQANYIYO1ggVwZInZJYgZi3RvuSlLz4k3G6lkxE0PA=@lists.linux.dev
X-Received: by 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr3389844eec.6.1797420387878;
        Wed, 16 Dec 2026 03:26:27 -0800 (PST)
X-Received: by 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr3389561eec.6.1797420383276;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm12435628eec.27.2026.12.16.03.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Hector Martin <marcan@marcan.st>,
	Alvin Sipraga <alvin.sipraga@analog.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Kalle Valo <kvalo@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: pcie: Do not leak Apple board type strings
Date: Wed, 16 Dec 2026 12:26:17 +0100
Message-ID: <20261216112618.2011275-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
References: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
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

On Tue, 01 Dec 2026 02:56:23 +0400, Arina Kharlamova wrote:
> The strings only depend on the board settings, which come from DT,
> ACPI or DMI, and on the OTP data, so build them once with kasprintf(),
> keep them in brcmf_pciedev_info, and free them together with it.
>
> Fixes: 6bad3eeab6d3 ("wifi: brcmfmac: pcie: Perform firmware selection for Apple platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/pcie.c    | 92 ++++++++++++++--------
>  1 file changed, 60 insertions(+), 32 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
