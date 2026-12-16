Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420015;
	b=OgccF6jkdurkxO5Yc8iij7l6VmU9VUJE/mCYAm7E0aP+ugszOf2/VOdymB+cL8qDBdHk
	 6Dd1b3bpQKxrf3XoxuChAqHyTk80wnD0PFhOFEiuikVEXjAw36Hkz+E5+CJqxX1eZyyNT
	 JGydCR3Z+ZBGI+NLCk2cdUA1m1+TlWsZu5PvSGZ/UvERh0nYAAopMSzl5Y5P6/TabDAsL
	 w8vPTREzLREO40Xwc+zD674RvAcxUhg2hk0+Ncr/29jKKzqVJna6cHO96NoYpx736B3+F
	 NLmM/HwOV1hZabm9eihxOeD7njV6afnGypA9t6+HIocHpryCQfQPlYBUG9WNilOyWnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
	b=2rv7Qp9VjH5xw28fLoFPvTzPySbl0PvgJ+ME8PgQcX9vJ/nuAMSuVmiCZhcLAR/qoB7v
	 5EPB4A7saBG3vLA9abwIjJzV8ZgL7VR1J6js9aI1T7YvZTTEngz3McUdeEduwbiaI1+Ke
	 oGI+uxhf/pBYE85wNv3hd5HFTsq8lu+oIF4tkANltFRU7sT0VIsWn2V+kHAVnORpBJvRK
	 mWx/gUX1ill1n5Bb/X3JAIA/v4ho398MCrwjea4b93CRH9SS72/4gEDYemvzXbytvEW0R
	 oeoEe/HdOCtvCyjr3GIF4XT+2JYjoJB4QeK9ECokkFu2/zV6DGTmNslQvCdiB+rlCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TXurXACA;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF8E606A32C
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 11:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF8E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TXurXACA
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3356794eec.0
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:20:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420014; x=1798024814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=1TAEO4oqXYbgYTpPrX+KUMr2QISYQ3JE2m6+R64j08iLZXzOEfEiFsP4ycQjPb9Y09
         jgNMAp2mStXcNuLoFk/sVVfzIoGbgJ7CpnY6Aq6vWDFpNyDBwierGsLwnYN1Q+guR4zt
         BbzBteQQZ+erSi6sS9uQogb7V3bEBZN3dnmBi7IZ0aFtd/tlYwEbrwAKWylzWuocTk1G
         kqRovbV2Vhkpwiiv684ymcrpdLCwh8IDc3rSyceUJs/yS+BxSE3L1t6ZqFIfu02qzwfs
         d+OyA/MWAe5WXPS17qY+Y2Iewe7bhx7mJOaoInhlHSer6QVnmMt37aOpaEpcqZu3Fa/6
         iQBg==
X-Forwarded-Encrypted: i=1; AL+hErEPD9eC6VctTtlj5aJ/3KZyeNeSFoy0/kRlKy1XHOzt/FoaNsqlwMpoP6FQQtTIJu8LY3eZLOuTBE0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFjT7E4h+mvSIv9GddGSRILHidycBx4YP2YoNv2yT4NJv60YNNk
	891LYVGjPGfJgl9MQjdaAeK9kgmIrTXP/DIs9XNQCQQqk+xw00/dMqWwIydpxCwm3ddw22JvbRH
	nbjvj1RmyXPQxoOerZxPlijmdL9QuUPwiSTl8IPz61/Iz8myN+sHzhhdKoJRJXSLiMC483wEdD7
	dVYKqI1hQv9P84wYt8G+lIvClRcqqrQT5C4WM0Galin2mdyUMWjpx6AbYlaC5jNjnARQjI0eFRS
	PK8CcQUEgR8KSwIGbYkbQ==
X-Gm-Gg: AZFdTZeB6UCs5nmbVzT7g/EPm5jUr35ug835YPrglEuwprBhK95M5pcFaDgRDjIXgO2
	b/adRiZl/SGAC2GLSz9jaTerrxQ4fjWQrzpPlwvJY9mIjMoeF3IRPkFWRx2ge2fXleuRnSbVhek
	dBqd09lkevhl/XoHxLJEmyoY5PR1/9O75g3xYedHFXpPGZQKMiZzdvtS/5viNjPZ6ZBV84bZ9mC
	Go7PJhQ5gMYgRhc9qPi99jjKvasS73UeQ6u23ono1BlqL7YuTK1ZjRE3DLjvLfkf3rvt/sPT2+O
	BUdm9irt2YPnlqYNjn0SKiA1tn3pPWLTVEF/KQF3eIIuUmEL9SVINXr7exPHjRFR1BpohiCrUEa
	c+aoWsdM/k7yRXYtUJS3AdVdpChs6lrP3GPN89nC3uDzoTxsGTedbOvCbZeJSCzr3kMVFVJ1GF2
	klVM44rJbmAEvZt6yk9T1Vs4gRhkNpNNCnWO3PALugoL0nOxoOHQ==
X-Received: by 2002:a05:7300:8cac:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-38a5442706cmr2734976eec.24.1797420014160;
        Wed, 16 Dec 2026 03:20:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419709ebsm497134eec.18.2026.12.16.03.20.13
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:20:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso2539607eec.1
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420012; x=1798024812; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=TXurXACAEK37tuUcYiE6f+mS2W0ROsXDhgJkPnCqVeplqtXEnwDOn7hV93oqG9O3mC
         cgnBIQ96GXq5VERynP1AJl+jdq2hWaHZjnTVWXz9uXtoGGVTxAk/5JvHxTGg4pISSO7E
         4FuRCwofY/nnJcCJihdtykEneBd8huXIdR3II=
X-Forwarded-Encrypted: i=1; AL+hErFQRg0IIZOSZ2SmDU2hTiLIWqpkme1HszzJOXTVWE/WywNFdUkHuf1eg8mFgT/QPxd18cgFPJKN6eg=@lists.linux.dev
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423230eec.11.1797420012116;
        Wed, 16 Dec 2026 03:20:12 -0800 (PST)
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423182eec.11.1797420011321;
        Wed, 16 Dec 2026 03:20:11 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm13231396eec.8.2026.12.16.03.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:20:10 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: attach P2P before wiphy_register()
Date: Wed, 16 Dec 2026 12:20:06 +0100
Message-ID: <20261216112006.1978118-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
References: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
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

On Tue, 08 Dec 2026 22:48:34 +0800, Yuanfu Xie wrote:
> Move brcmf_p2p_attach() in front of wiphy_register(), so that P2P is set
> up before the driver's ops become reachable through nl80211.  Because
> P2P is now attached at that point, the three failure paths after
> wiphy_register() (wiphy_register() itself, brcmf_setup_wiphybands() and
> brcmf_fweh_activate_events()) get a brcmf_p2p_detach() call, and a
> failure of brcmf_p2p_attach() goes to priv_out, since the wiphy is not
> registered yet.

[...]

> Fixes: 9f440b7bc786 ("brcmfmac: add peer-to-peer group discovery support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/broadcom/...cmfmac/cfg80211.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)

This is a long-standing race rather than a current-cycle regression, so it
should go through wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
