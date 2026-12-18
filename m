Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627617;
	b=nmsz4zahGxvnI6LR+/PbHoP7xWlhSE3xeFFdKP/15K1BfCtlQ/lvUyzYrQuk876x3YYQ
	 IOYnZqg7duhrg8sECL7e5FuCBHzb8fBg4ejqNEMYSorJubYwqWZIchP3NoUunLP2/M3Ex
	 wnGbGiw5MuKhEtid43GpBbx4Ifhz2j7h6e1S0UOBZbOSUYnO0usPvpgwwaC2rzbgIM8Jq
	 iugRxAs3oA68WKhhzI9x1yp4TqQQ4J0VRPFDbleu1uroHpI/tl2xhWtAfFVNbCXpp1ZZP
	 fCsjrRjvSNhMNKoOaPmSR5C1IoZtS1eKfOtb/yTByHudiqILcga28Lx46MFMo7XnnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627617;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=OG1BW5J2ov27Qx2IbKv2t1YFb5T3GvejhddY5JxxlR0=;
	b=PsDWUmZwa1nMTbxf0ZUt0mL8955FsPKO5K3pbX7TCZb3ztMNUmFbhP/Cx6wyKIuLRYbQ
	 haKFHsS1vJvhZaWZr80dAyNIiTKuuDNgi1XG4u/5ZKCt81BPcF58iphckvwfObNMfS56n
	 2LIOmeeN/LJCxOoCPZ+qfnKLvj4PSDG5HoE6EC7xIL4lbE0LCLmzwFhHLSYE79DamFmAc
	 JUnnIm2S5IQxqwIygq2LoCLM8cSCWR2Q0J7KW3JbU7ioyZr1qAVEAv3w2c/6UVSHSQEfo
	 syKxDliL5Pc8XciAdvYwzcQ2J5SXHcDT8KRRmNJw/n1aNhrvUbXweyXpqA8in1bjkzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BDzFJFyT;
	arc=none smtp.remote-ip=74.125.224.99
Received: from mail-yx1-f99.google.com (mail-yx1-f99.google.com [74.125.224.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0916606A685
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 21:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0916606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BDzFJFyT
Received: by mail-yx1-f99.google.com with SMTP id 956f58d0204a3-67da69e7c31so2389939d50.3
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 13:00:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627616; x=1798232416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OG1BW5J2ov27Qx2IbKv2t1YFb5T3GvejhddY5JxxlR0=;
        b=Q1tjwegM2uV3/alb/dWGAHTJ4aAmSXgad/9dtFfug7NCDSgWzfILt707zK3QZOGqVx
         jf604NxAhpiVhcW9rddYSKrMBnNfRcJ4o40wtFhTdguIXj8uOzq78Z7NJVhOOZtD9a88
         4fS+AENGc5rDCA1TFqAxV3zjvxQa2U746ghcjW6BMY11ISm+Me3BXjz7R5+MFhH7LQYj
         4w50CLzZvAM+2vXb2+FTsXK4EaBX4qAdZCvxIT7WhWRGM/8lEQYDgre6RkHgAuMAwnKV
         3dHP3krl8XttqS0UNrICJUbkgD6RVbjhD5eQmwhbnc3PnKbSTqf8iN45ZA9GsOKtSZee
         PSYQ==
X-Forwarded-Encrypted: i=1; AL+hErHcTw+413bZR72/l0RjI0Pk1x5zScbbwGmtJRhiXefcZk06VoNKcyNSYo3VQhJ4hUQtDmexh3mYooA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEkr0tfgCeqEbGxJQu4SU72XN8x3+I9gCePgdhowCaeSmCeFq0F
	8uiJUFb8oEHz1Jj0rL5xOT/bmNSjv3BX9KpIB7F3qauYGtx6VtFb1G97TU1J2Ute4QVPla7UDaL
	/CT+jSGDWLrC+sv8RAG25FCbsddqoWIPWwsaFWfKV0GdmnqqznTZqsWztPfZLw84DZInFy70RxU
	jIK2hk4X0v+2SAwqLsjLRcnG/CZ9ud24sR3VCfmJt5+6PM+8W6apX7Os5fYXl5XNEtnhvXMkckx
	KEgfgO4R+bGOd/WFkSJHA==
X-Gm-Gg: AZFdTZfMnGC/IQw9ffM6p7tNoaUnRGs043tBNpqpeucnjHC0XBsTybiLorftiSrliy4
	AYb+uEcOTgQTGSfvf//y2ZEo4x6y4nYBc/izm4e6yYQ8DIh2x5tkVG7FWX6mTaVB40SdSmVnURR
	iqt3W3kjmZyvHX7TOKPMQ1uDAyXt/sMuIPz6EciVCl9K3LajYIco18IfNp/+Z84qYzSqAeiwFmL
	BDZkL2Wnqih7A+jITajwUNeaskP/oJbhhZ5eKuGr+xWnwyzn7MyggnkAf7IoxGELTsc4kotPZGw
	HLs2BmFVKA26DDiP0K1O6RL7+Vk6gXooKWwYW3JvWWfxzuKtWKjf7E+dTbA5KAhQHV0RUV8vRdl
	q/jafi5WJChuytYnbGDK7mlqkV/UsM5VlbFtydyx51CAGWX2yAdKnML2MCf3v891mx74u1xjNOu
	PmSEVY3+K6EvSmDD2RSwAk6YUboJ2IMA6Gv/tJ2pUNfSMF4yLhxUHt
X-Received: by 2002:a05:690e:441c:b0:680:b37f:e751 with SMTP id 956f58d0204a3-680bd49e1afmr2070691d50.40.1797627615774;
        Fri, 18 Dec 2026 13:00:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680953c67c6sm358608d50.54.2026.12.18.13.00.14
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:00:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5ffcf15feso1195731c88.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 13:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797627614; x=1798232414; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OG1BW5J2ov27Qx2IbKv2t1YFb5T3GvejhddY5JxxlR0=;
        b=BDzFJFyTtkSpeN3zPHxlZitUtn2S3fHTBRV0/T/F+zlUJfSjgZZl3gk1nizAr7WO3B
         Unt4MT6iyowdel4+QzqAGY4arg2bZlWvmzSPxtuOvT5pbN+kMUgPvCk+kX0bZc4FKogR
         bWhFSR+xUXMYYXxrI9Hv7ro+H5iN8096HwQqc=
X-Forwarded-Encrypted: i=1; AL+hErH3WWij7npbB7jPa5cLOUJHclpVNdHrpLiI8ZRmnez4RXSBRIFxbMpOBtmn9h2AYXak8+Fxm3x4XOA=@lists.linux.dev
X-Received: by 2002:a05:7022:b15e:10b0:1b6:2eff:94a with SMTP id a92af1059eb24-1bc09c55a7fmr6115059c88.26.1797627613613;
        Fri, 18 Dec 2026 13:00:13 -0800 (PST)
X-Received: by 2002:a05:7022:b15e:10b0:1b6:2eff:94a with SMTP id a92af1059eb24-1bc09c55a7fmr6115001c88.26.1797627612833;
        Fri, 18 Dec 2026 13:00:12 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm30019322c88.11.2026.12.18.13.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:00:12 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Richard Lane <richardlanedev@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Hamid Zamani <hzamani.cs91@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>,
	Johannes Berg <johannes@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: probe VHT80-capable regrev on, BCM43602 ISO3166 fallback
Date: Fri, 18 Dec 2026 22:00:05 +0100
Message-ID: <20261218210005.2931143-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5bbfff95-a4c8-4fe6-a56f-01ac8bf4a473@gmail.com>
References: <5bbfff95-a4c8-4fe6-a56f-01ac8bf4a473@gmail.com>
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

On Thu, 26 Nov 2026 01:10:48 +0000, Richard Lane wrote:
> with no 80 MHz channels, probe ascending revisions (1..15) for the same
> alpha2 and compare per-band channel bitmasks via brcmf_chan_mask() to
> select the first revision that:

Country revisions are normally selected for a specific board based on the
radio front-end used by that board. The proposed runtime heuristic instead
probes opaque revisions 1..15 and chooses the first one that exposes VHT80
while preserving coarse channel masks.

Channel availability does not establish that the selected revision has the
correct transmit-power limits, DFS/radar behavior, bandwidth restrictions, or
other regulatory parameters for the board. The cfg80211 regulatory layer does
not provide the missing validation of the firmware data and radio front-end.

I cannot acknowledge runtime probing for a more capable country revision.
Please use an authoritative board-specific mapping backed by the necessary
radio-front-end/regulatory data and output-power validation.

Regards,
Arend
