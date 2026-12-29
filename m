Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516592;
	b=bIh70/MfSfHkXxatynm/VLqcv/Kev+5kRFY4YByu6xGcl5Z9+IvOLqvSKBl3NpwPE4/U
	 uh7OVgvpjskE4NJ98dOE9nQXT1TNGMcRqwwgUkNBi0YJWwDSHF5T//XhO0QYIDVNNAlEO
	 RnIJ7iI8Fq3Vdcv9aURSpn/4ButQXKDuL5e8/fNLPy1RHXCVZEu8qTzce9FYhwa5zi0I6
	 CYCdFZDUDtNIKJPS+1pgsqNXzzb3OzuLPu140Yxek+y0WFRT+EjzY6QoyK1k8MXUUnr0D
	 ewB6ai1kFk0YyVeZfA/JNf6j/Ov/gkdPRyTHB4hllpNYQEA3kXNslGu10EqTYks/K/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TQyrciNT6ut/BXq1gWBVVxisAhaBsz0kyhZREaWW+GU=;
	b=K+OVQbP+wwsJnhukWvKM2vJlGz/Bbp6BmANyQyfgahacXtnpy0kMVcj6crSPdSlj8v49
	 IS32lRSQribgwAILFAX8RjPo010Vmo7GY6VxhsLxMPOOEoS5CoO5+cmUNgJfDWGzoPQ2D
	 wAkqH+y1gZVeFS6nMGTgm5jR2fbR4Mg+mNNZEeH51dB+DjvyaPz7jxmVbNR7QJ7Rfjc1F
	 xKZVLQCovKsyLcowrNWwWaOrk7BE6Z01ROhfDwPC9diKXX72wFfeAZyEfNQDuvKC/apaX
	 AWRVvpoVy4xVEvOI08R/LBnbGQBPhbj9w1owZigF/oBdp8LNSQL0YFsUKU/cI+b7ehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njfimuV2;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB21606A330
	for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 03:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB21606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njfimuV2
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f554371927so32914005ad.1
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 19:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516592; x=1799121392; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TQyrciNT6ut/BXq1gWBVVxisAhaBsz0kyhZREaWW+GU=;
        b=njfimuV2TpRKMjRhD0VLBp7OG5AJlCI2XYIM2QwCWmFnEsxkfZ55dpPica/EE8DP7Y
         o64tvFhxLMb79ZfT4amxZRezJA6lT5ZKcNMzrXXOF/ItQoScy4+xs9Kqo/ur5Xi9a9fe
         HYOkyxphrIsAR4Tb11ox8iuQftcJVHZbdSSW40NncwW/r+BdXLMvzCOX0E9tuKghfW0z
         jdhoRpQecYfVEhaLUJG2rlJliE9EH4Nvb77Ft0aB0g1FPoKmJMJh6Eq3KCR2TivhfZTS
         mhJHDOlgVvLliqsIgNMKNycSi0hU4y95l84zMA9mQCK4ELcAT6OaZgGmZiekre5liYwV
         r94A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516592; x=1799121392;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TQyrciNT6ut/BXq1gWBVVxisAhaBsz0kyhZREaWW+GU=;
        b=tzNeAKmk9+sIgt+xweW0xvMg4VMVvCgTZLQWt1ICc3mJ+2xZwN/WAaZ5w4QIqWrkHH
         AGOM5/tEm1b5CxcHo9+xiltj58p5g8Ngk5hf5H4N7ibmPi+kQZn/+aaju7mqKdfEvR9L
         aHYhZkr2jRGdAxThwOU7mo8bSWtS4igiCRFb+HUFWlFXS7LO63mEW6sGHyzP/AvAJKUJ
         W/0J2HSgp0pTyVqq2H2GUFtUsasMml/TCpdDcubOzpX8xVUZPKjbwPUbRiLPh0hVkktX
         q6IWzTUF9RsXjdwxhMxdK6+Avujz3hpfC7imTDooxZHpMohA0ouYOh50o5qqXUhe/0p7
         IMsQ==
X-Forwarded-Encrypted: i=1; AL+hErF6mxcUbrpzp49u8cRsG0M9i1p7kXo5dmr05rU5nJYwGl6o+7rVRIOWV4p1RpP+5eWS+t2vCqQ1tPo=@lists.linux.dev
X-Gm-Message-State: AB4q+uExn73tJRKiimK8n0zurUChbSsPK4AbCMNRstPwOw2fs9paTCXK
	7xO4iVUSDfro/vqerkWarl+KlO5QOW7Y8n/V5xUvZK8pNcfucIKK/8tV
X-Gm-Gg: AZFdTZe+IxkL5SY9GXUiEveROsWCJ+4Y1+XHkKEg1BnTub72MTmfAMcc5tCrJ6I7gWv
	zPe9GHLQ81LEFDbWIe19cm0C2XSHv7WI9RDxUF1JFnWvFiJSQ/NXCG6GFIxl7AQDnDpMkUV0ZU/
	6SETPMYtD0F7dWAUXrf3gAtYCfWtkdl+U90gsY+jiaHadbMko2kXwKNeAhcZ+kjGetk0NbNSTQ8
	JFaL3PQVOKvNOEHuRPCNkycdjkfQiAI/nWt02jR0og1NFvfq+1FrqiqnB5Em54We1IQt/ZZrNaO
	Mw1eb20hM/om+MzotlMUvblidh2nUGqAczGyH3bK2FXc6ph/KRD8A0lUO2v0Wt2X3nF/pd5RjLr
	B5uwVvTKkkHliphG/ogZg+Db/lTsm6WGj2Frn6UixxuTU9cLf0l+FXADzg+y9uCwamw1x9DMLur
	9qbE5tR1CATtlqzBCjmY+lOELOewgOaxmAmm3RY8cOIPr0qVZqQoym6FT7PV180Dvi4rdvFZ+3t
	hNx54Rdp34cHcxFulfqJu0cF5JeGE6U6/upsFGlNcWoVG0aey1WinSXhKLfoZ7XTMmwVT7y6h7n
	QmDJZOCY1ekurgBapFGnVY05rBEk1ZUy1welDIjUBw+Tq6VUly9NiC2dwS/NUNmpO5Rqoff2NVo
	L03ZGlZCz66RyQLvHEDepThJwQ0OI88ckUYC2BpwAoYKQfkHRFA5ZHkkG+kwG9IvyNwcTIpiSai
	SfhT9KKnYrM1aT1s+T5JRQ
X-Received: by 2002:a17:90a:e7ce:b0:3b9:5197:dcbe with SMTP id 98e67ed59e1d1-3bbada25d7amr13220841a91.9.1798516591619;
        Mon, 28 Dec 2026 19:56:31 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:30 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Subject: [PATCH wireless-next 0/4] wifi: brcmfmac: fix P2P and management
 frame protection on BCM43752
Date: Tue, 29 Dec 2026 11:56:26 +0800
Message-Id: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGovM2sC/x3MwQqDMAyA4VeRnBewserwVYYHrekWmLUksgniu
 6/s+B3+/wRjFTYYqhOUP2KypQJ3qyC8pvRklKUYqKbOEd1x1rDGdQqYKaNv+pawWVrfeVf7fo5
 Qwqwc5fhPH/AV5TebYeJjh/G6fvZ89SZzAAAA
X-Change-ID: 20261228-brcmfmac-p2p-43752-3d54641047bf
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=1719;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=4lNnZ2wZZbve5towgPkkCOM+2acMUXBt7SBaYnIQpHQ=;
 b=sVtiyAkqtiIWJ2ZvH6S99X1SLVcxzTOrqZRlIQjSAA0L/iDKXBGnbgZ2MTm6bM5sjii7YAxGg
 MQWSnIaIcPyDQ3+vv+t/Ysmjms+riNAlaXudD32om1c84LmKAhe4ZVb
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

P2P does not work on the BCM43752, and connections that require management
frame protection fail, both as station and as AP.

Patches 1 to 3 fix P2P: creating the P2P device, scanning for peers, and a
firmware trap when joining a group. Patch 4 fixes management frame
protection, which wpa_supplicant on the test board also enables when it
starts a P2P group owner.

The BCM43752 is the only chip I could test, so patches 1, 3 and 4 are
limited to it. Patch 2 applies when the firmware reports version 2 scan
parameters; versions 3 and 4 are not handled.

Tested on i.MX8MP with an AMPAK AP6275S (SDIO, firmware 18.35.387.23.108)
at 2.4 GHz, as P2P client, P2P group owner, station and AP. The board
cannot run a current mainline kernel, so brcmfmac from this series was
built for NXP's 6.18 vendor kernel, with small compatibility changes.

Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
LiangCheng Wang (4):
      wifi: brcmfmac: create the P2P device without IF_ADD event on BCM43752
      wifi: brcmfmac: use v2 scan parameters for the P2P scan
      wifi: brcmfmac: skip ARP/ND offload on secondary BCM43752 interfaces
      wifi: brcmfmac: use the BIP algorithm id for the IGTK on BCM43752

 .../broadcom/brcm80211/brcmfmac/cfg80211.c         |  5 +-
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |  4 ++
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c | 66 +++++++++++++++++++++-
 .../broadcom/brcm80211/include/brcmu_wifi.h        |  1 +
 4 files changed, 72 insertions(+), 4 deletions(-)
---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261228-brcmfmac-p2p-43752-3d54641047bf

Best regards,
-- 
LiangCheng Wang <zaq14760@gmail.com>

