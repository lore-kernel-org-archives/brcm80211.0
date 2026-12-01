Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116340;
	b=F5BkYga5pRJ56HKd94qg2Xf4ANeApZl8HYkYLcBHID5ySKWRzacdVz/DeTIKRFy1Lww/
	 ho/5I/ln0GBnb8rRdrdt+XY0FDXi+K9l49GfAPfvLPvtKjSAd3OIlqw84z7IbNsQbEnYW
	 54ejDAJrjlqNY5ve3AEXM8AcTINEziEDWByHX4G4SmWtCnpdJFlywQxxI4ftMWmSl5QW9
	 Zd37s69w5PA9t/ybOFASn675KkYt4n6Auk1p35/GgnpZSQ28Wo3eabNnyyCV+KZSIEFDl
	 kaV5ZOLqcz0H8AryliG1KUlQG2BkV0VjSllbjg48xYa47JpYqTOjBTYHSjWYkiOtCiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b2WBIYR4vw6Hv5C7gxVCZ9XULc218gFgH4DqTDTtBEY=;
	b=FUzSLE8MCPuJTetifuMupBRHa6Rg9GbCA+F9gQSuOmbY0xWH4C3Ew/shgkjT52+3MukS
	 9A/c7Tw81hKz9nOMLUJZgka7ppbFmTCO+jyqD2kHZ8ZIyzfJBxqf8VI7nylisK2tYumdb
	 N+/FpE7786p3bjCA/4I3NM7Ul6VUONQSLm81rqMbxxZ1pkPgRSbXgBbRtuUJDyg4D7gW+
	 hO2/SFv2/2G9t4KajfeQdyOLQJC+xk8dLRaLIFilxhQbX4noijE9rJLIqQYPjCRLpTgMz
	 Mos59089DR6woYyV7uemE64MCU6/lSKxotPJRo+CDFcd/oyJWcvVN8ti5MdG3y607fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgGkQinA;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94C7606A31A
	for <brcm80211@lists.linux.dev>; Tue,  1 Dec 2026 09:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgGkQinA
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so19975366eec.1
        for <brcm80211@lists.linux.dev>; Tue, 01 Dec 2026 01:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116339; x=1796721139; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2WBIYR4vw6Hv5C7gxVCZ9XULc218gFgH4DqTDTtBEY=;
        b=KgGkQinAxVAUVXVTcKjtTt95OLrkp3BaiRS8HIfOIabWt+1M6c2iXmtAY4LIdmSP1Z
         zuqpgYnoLGYnjTk11fCedpAulZSJ7/TANf8Nd6JSllM7t8e4joHtQYdPtDRWFqUwKOly
         nVUw2DItVXAHUyv/q2pZPKULqrpyJagmmag7RYMG+Wcm7tH2sJOEQMKOyJqqH2BFeIkn
         aCtMg5W58zyueF+Y6hDu/vQPeoOVsjVQNEhkgBnH9lvI55f8844XStJsZsNqK1vQ+yLO
         PqsSq1LReM/2MSglqwePYCZyZpmeD99JQmn72tlThrsThlOQ/w5yCZ5389jTcdde/QQi
         VNbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116339; x=1796721139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2WBIYR4vw6Hv5C7gxVCZ9XULc218gFgH4DqTDTtBEY=;
        b=NE3Zr/lNrA0QwUm8hg/9Smz7labi5p3IM4WxdhElj7W97md+LrXfxV2DQILVzmfHZ1
         nsjXLYLd1cl329p5OB65trKUQTp7tRBRpbLNYN0vtyEGQ8lWaa+9JyOa0thrhmwx9PVT
         VwQ46BcVIHPyUVXGgwN3t9Qe3NGzsEx2hvKMuYTcgH+2Dv01MXlh2hNUfUCBqbduwL0Y
         GThIEyhxisbSECsIPylQ0EF15DUp9QvWs03m+wNLms9uDYGi3nxQLyILqQ8xmx3HJqOo
         6wndLAEBD/TLdoaid3UxczkAFjd681NI7dz8b0yDBsDWUYjzdKjeZ2GLQETgOay5hOI+
         eYlA==
X-Forwarded-Encrypted: i=1; AL+hErFHaYGtV64iv0Yh2nbk2DErKr9HOsSpekuawOYXs8YSbA5okF0MQHWfUI5m0aL1iteXu5pSs2So3oM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+52/Qy5WGiLKPrtQJb823JG5tM4+EP/ElYaiJnHe9boZz9sNfa
	enoHsExaBMEHaXmQaaX6mkkhS6CzOixdHXd9kzwhaxasN90D28qyOeX5
X-Gm-Gg: AZFdTZc1LuVKDRQJ2l7HhxobrBOlibmaIK8U2eh5EwBT6MxYUJTTAIzmHFMFF30iZEM
	iNbve/9birQ0MvmpRnYjRmwIZCYos47u48815DrjIRMxfi81wLNCZhGOhvOrJg5r2PvITqq7KVY
	aOvaADOmIK2FxmDE/JD+GrqotkvAxMQvHx7siIFuk29yEXQi8SbVJs8Xw+CBlImbUsa3bh0DI0U
	kEvs9DVkLQ0RSCLvIzGPQ0PDVPLawqKoQG3U/hcYTVtcXrE2Ev2GZegpcGXfiAHKwP5Yvi3muyH
	7+GbXcHlmXeQr5M+7uhvZtnO4iZMz54a79CcByg3a3Fy9dr1SPkj6MZFlho4CdS2GQ0EiC402j4
	aHHA7GdvbcixQ/y3yfxpN34ZOV4IbPGGOzuFYNnCN4D+mFgU8MYfgWoXNiBxTqoZp/uRf3TV7mS
	L7dCxJ/GDftj3P57BawsAG7nXiOvHI+L6FQxrI9+KB4LBeFyQIC/uNEMyUkggvt/hB3obbUjW33
	RX011Cp8nes7H61DkByldmwjueq5YODTeWBVXCYugI1P/RikG4HQX3FBh3izG8/jtzzaO6lxxC8
	jKDLvIpTT0cZ2sZg1XqNp5YZQjXX146GQXmxA7JUlOpYXbfNtpI6hA==
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr32867679eec.11.1796116339017;
        Tue, 01 Dec 2026 01:12:19 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm107323886eec.28.2026.12.01.01.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:18 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless 0/2] wifi: brcmfmac: check a glom length and a ring index from the device
Date: Tue,  1 Dec 2026 17:12:13 +0800
Message-Id: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

These patches add two checks on values that the device sends. Patch 1
rejects an SDIO glom descriptor whose lengths add up to more than
U16_MAX. Patch 2 rejects a D2H ring write index at or above the ring
depth on PCIe.

Both bugs were found with a CodeQL-based static analysis tool that we
are developing. Each bug was reproduced in a userspace harness under
AddressSanitizer. Not tested on hardware. Compile-tested with W=1 on
next-20261116.

I used an LLM to help write the harnesses and these patches.

Maoyi Xie (2):
  wifi: brcmfmac: sdio: reject glom chains longer than U16_MAX
  wifi: brcmfmac: msgbuf: reject an out-of-range D2H ring write index

 .../wireless/broadcom/brcm80211/brcmfmac/commonring.c    | 8 ++++++++
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c  | 9 ++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

-- 
2.34.1

