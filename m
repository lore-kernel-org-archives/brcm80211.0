Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681181;
	b=q4Iqyp1WqeIciyVFSKemqqbAMTMLyR+jCI8OVI20zInmKSY+3Nvt7ocVaJg7MpDGCZI8
	 7z/P2d9ZCGV4CHpuhOsIKet1cHLUcC3D8NSIaS5AkF6vIrFk1uaAdTiiTyeJceLDOluk6
	 cr9UFrvMQ6vSeNj+VBTwCwwpQ8DvNDeOy17W5yGqPOIyvqxOyFQyhRH/aP7eRGlfImQZr
	 xx3AMeN11mDo1JXMvlGXufK23pWqwLBiGfVQs5Uy0JOoe/UJ82sE2OHdZ6WKvEW0KTp3G
	 I01BaXLzpBoe1mh43lWhofm0OwR6xUCwzwxrFZqk6wxsgkYBLUU/QpG9UY2X7k6jgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681181;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GNIMeKsQlnxURgDScPREhqYx5+J3zlNEGRHo0N8r6mY=;
	b=WAQsEJ7Y3LS4Soj+E8CV42VQsVLA1sBNxvforLNoOpYx10g3e00AEtn9L/LBe0bAGYX1
	 jOuQSJCXy5SuTzyjT3ZAtJASIhembiYUFEooJcGPatZaKo+gFVr78zt/PYsfoSEMI+zQG
	 qvylLqhV6H+05F2Znet3AmnJqEpWuglni5t6aDsmSHPyRZHiXlRS3yqoqaxhFJ8mPlgnO
	 z+qEKNW1oLRwHK9KvdSjdqfNXQdFeSaU151Sg2NXMIXziKYaH3fiAceZ7hI/xY9V3dIRQ
	 nLX74Q6Cnfb5IQb7PLH/nDDP2Wzuz1Ke+xXkIoII4yCpUwVM8trN2o9QbiAYApHWf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=vbfox.net;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B53606A683
	for <brcm80211@lists.linux.dev>; Thu, 31 Dec 2026 01:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B53606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=vbfox.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4587394f8f.3
        for <brcm80211@lists.linux.dev>; Wed, 30 Dec 2026 17:39:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798681180; x=1799285980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GNIMeKsQlnxURgDScPREhqYx5+J3zlNEGRHo0N8r6mY=;
        b=Q8MW6yLtF7OOPmzQA8gFPlfPPdF+OXSWg/rOzG8BvFhJQ/whhczUiE04GBB8Xmr8QY
         EfiAxNjBwwPBV7wLyCJMQ/wRGKod5BsoxbiqMevkJTx6uW7bx3P6T9r7503ZwiPBD1rh
         Mvoa/HtqOb49YL1vFQ1u4xt3JOuw/iHkxOeejtibSPNzLGaW4LGwpp7ZHPoAmx2NK9DX
         /m6ZvYHhr8EFBxTmdLYr2sLgkU0rdN4kmmWqFtTdmqe4PTpnjLP2SXTa4u7pZYElBj1Z
         FvjsthbKDciO5ScbZVx/6wgaWUfMp7ikEb381APi/Z+mZIjMAH2B4bMaPsYXPnX9qwqM
         oTsQ==
X-Forwarded-Encrypted: i=1; AL+hErGbpHD7J97eyt9xPNhrDLR0l2Nd5yWySBvorl/10ezoj29Gq+Fur3HKkiRgs8bHPdJEw37g/MlIZCA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFxda1GCWLWEJKA6KaXsXarPOARyeq+tjXlEBYfrYNkL2oxDxPJ
	UfB10iuy59FiYfnwweNJcOTdD4ilOSCNYNbLqN03pE54gfKfQ+tinTqY
X-Gm-Gg: AZFdTZeWy15oDkXgtKzqQXwuwCRFpTHXzvlzj19NT1VNI3OIGfr2O4jdmMC3SHhLthf
	yany9or3/YpjmqGr8KTW1bob5t7CdgnWqQVknLh9FTDnMvMsVTWucqxGuoovHay5/XXbmeFDrWE
	j3H5uQMxohFHqKq5PxiiT7p+Rb2xCdD6t9E0GRxe8KQqAxIfcsj11uubdy3QptTka/SVGcAgWKO
	+zKg9ysauAsUH7xe1HERkMO8H8giimlq57gY3UBw02aHh0Fu/6n8o0parBlZKFk3Tb0FV0aDUbI
	2I/svPudOGpP0GSrTsTxlCtfPUu3TNXIQZdP0ox3lG4FyuZpIdIIjfqOxwECIM4IAKsxaJEBPJf
	GfJjgnuAJw4d8zJl9KmVl4idcwbBiSq+PVrjywM1GaS9tYSfD4UvfXNYViJO7NeAaWZLLx2sgHF
	0uQKpKJ/V90/QkaHeEOTKPdYOs1XpBlAVKZgtMInxY85MDvDHOxevk4/vNVwwQOaOJq0xajYzxz
	0xsZcemwlCRJzWcZJWJbLu9sxZ7/gXhFxxCdYO43u/jOj9qhaHb/mEcnkc+6wR7IoHAhNV0bRBk
	/NXYLT/tlOOgEHpNoZjzrHMYlWPeWQDejNkY09DmmsSLICEy1aQ4Wj0lHkn6Jbf5BJmt5B0x/MZ
	Tl+OXcb8=
X-Received: by 2002:a05:6000:2002:b0:4f1:51f8:c476 with SMTP id ffacd0b85a97d-4f151f8c69dmr32573806f8f.29.1798681179515;
        Wed, 30 Dec 2026 17:39:39 -0800 (PST)
Received: from localhost (2a01cb040579f9f1000000000000060f.ipv6.abo.wanadoo.fr. [2a01:cb04:579:f9f1::60f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm51500944f8f.45.2026.12.30.17.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:39:38 -0800 (PST)
From: Julien Roncaglia <fox@vbfox.net>
To: richardlanedev@gmail.com
Cc: arend.vanspriel@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	carella.chen@infineon.com,
	dberlin@dberlin.org,
	girishbukkasagara.rudrappa@infineon.com,
	hsin-hung.li@cypress.com,
	hzamani.cs91@gmail.com,
	jason.huang2@infineon.com,
	johannes@sipsolutions.net,
	kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	marcan@marcan.st,
	michael.reeves077@gmail.com
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: probe VHT80-capable regrev on, BCM43602 ISO3166 fallback
Date: Thu, 31 Dec 2026 02:39:20 +0100
Message-ID: <20261231013920.126585-1-fox@vbfox.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e303b3b7-8f2a-4059-9ca4-e7e3095ed241@gmail.com>
References: <e303b3b7-8f2a-4059-9ca4-e7e3095ed241@gmail.com>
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

Hi Richard,

I have the same chip in a MacBookPro11,5 (106b:0152) and also wanted to
be able to use 80 MHz channels, but needed to find which country
revision to use.
So I had Claude (Opus 5.6) write scripts that list the channels and
maximum power used by macOS, and the same for each country revision
in Linux :

https://github.com/vbfox/brcmfmac-country-tables

I ran them on my Mac and the results are in the repository.

For me (in France) it finds that macOS is using FR/204 and that FR/261
on Linux has the same channels and maximum power, so it's a match.
Revision 2 also has 80 MHz, but it isn't the same as macOS.

Could you run them on your iMac? It is a different board, so the result
may be different.

In macOS recovery, from a USB stick (nothing is installed):

  perl ask-macos.pl GB DE > macos.tsv

In Linux:

  sudo ./ask-linux.py --versions all GB DE > linux.tsv
  ./compare.py macos.tsv linux.tsv

The README has the details. The two .tsv files are all that is needed,
and you can send them by mail or send a PR on the repo.

I have a patch I'm testing with the values extracted for my MacBook
and I hope that this method will make it easier to upstream, as the
channels and maximum power are the ones macOS uses.

Thanks,
Julien
