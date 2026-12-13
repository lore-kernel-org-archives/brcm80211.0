Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161674;
	b=vhQobVwxV0QSkVynKReP4hcp7qRNIree8WZLVi5iRHI9OipbKztCrOwzwLr2nomHPkIf
	 Ek8tLbGp2MBVfRW9wGKa2umXVdCNKPt+6GaO8c+qr06f8y7D/g2jGTnRvTICaIO9Aw0O1
	 /AViuRTFFT7yZzXjgyVJTGEPrN6MXP9vRICrblFYKrMpZlN1oXEVhIt5hauWbBSwhcNk4
	 hh6tHdx7nMjAtGY7QCkwbfRwTiFF5Cj9cbEHwZcjQ1ca7tZojNW1jDVc4M8lJ59s/aQo2
	 6AozgzjkUyJ+1iDyyBSMClSNueMC9Wf58URqLT5xl5E34seBDtgKKWa1QTeQNLiOKSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
	b=quBlptEEvMy9QeZQ8/sdNcYEJ1geNEHSpI6ZAIN2oQ0LvY59BkXhJGqfWdQWgnqdD2hw
	 sGDiNr1erPxrEv6NLoEb9eMr7MRH24wJkqn16haALYLMNCV5AxexHbY//a5IyR4slt0N9
	 NXaKpGzqhSFCsfSfGfdy/6P/jIOBHacxXpTg1qSt8rWOexWi/vpzfiruSuJrHWdet2Mqt
	 JthPgZ3/fZZJjZQdeaWPMTX+R7frDuETMWlE5nMPfheb+1IeiEPOUJoeBpVjnha1JVH8w
	 zDo/DpUksNrS65q5mJCWw7memjbmQkn2zKHV85y50h/MITf4mGvAVsct4tLI6fa9e0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DDrvbU/0";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5420C60A2609
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5420C60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDrvbU/0
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so392206766b.1
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=DDrvbU/0hig2mGJ5JEnmTkGmEpvRE9wk0btR+cUc6GxqV0sBzaQb2Xum+qEQCQkSDP
         80J8h+wfRm0Z1Se7GGC6GR5GHpmF+GYKB0QycrchcJBHTrdclm+emvznD+UD/T224QTb
         FbVDekGSj2AEYLlYV9dTW22t8YTVoUQUUYZsOvMeCTU7/VKyIRxFf6lI0Wtb3cZ5TIbd
         YlGQvr7DTv0is50a6fms2vzjxvLHoqwj3Ob+6++XhlBtj5G9WldA/iHwj8B9AyxjkVWe
         TyNtKDwuEpxsEPAd0Zk+WpsMLHfBbUdvDTKm2Q0zpBI00yd29VxMcbWQIC6zRtRCafzK
         cVCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=VhsGTOi3SETPDu5xxye91iD1boNwo2nR564iBPvUwqErxbhegdhip83Ej8MYsbSlyW
         ItTp8ng090wDk10SDTKWmGUiBR46gV0a1IanRPwXX+tJ9+dWfxehO/2Ar4XQI0m2izaF
         yZn8Q+eGUK7RQmA6/11PGenEwSNq8BugpPlTXJoBO1f1T1KDjyTmbF2AIgmZjQjeQJvK
         uaDLQvE3ha2kGjW5CTZEgine4gFgWRrFnQvU/BXk0DCP7JxneLhqYXus/ZJrZd8I2RJu
         S7kqmX3IBiTjd3xdPhRl0TEQlLmbikZ5l7t3R6D0H271s7VZog/CPZeuHY/b8V10FkEx
         sQAA==
X-Forwarded-Encrypted: i=1; AL+hErHw52biCOofasXfWH33N/FEL3zHbwMRPgPdmhNSGDEyX/reMn1QY0ey1fqGzUPermNSZo9kRRyBl+I=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtvcyjlqNQB7lc9oi53dMC2YjV6Frp4u08OgOZ7/ADz2knXDmb
	OHIqxjYIl3+X7p4c4oJeoqnt/sNIT3XJrwR6YcBS/jcqm8PyAYTqXTKw
X-Gm-Gg: AZFdTZdCm9oNj3J4DWS2TKYTedsPBvrfrcBVZEB2aeahwOO0eb6xrxmBM/wz+amiK4S
	g2ay93CGhxFFdtRFQaNKasw7q6jsjl5FkqF7vRwppF/tUHkhbHhd/FBKDcI/OiWcTMBhTq9MV07
	og5RUphIod4FCgiQ3WxHrzXfcUO8ICg8wHWDCZwpJ0yWpC1l4q3Jm6/Ieyfu43KV1Xo3TFMJCTU
	g33wf5IZNAAmvOgv2uAXe0clfrCW+pVc2nI/VU4/Rx6AkOXr2bgxoP/a5jND2jUhsOPtXo512es
	NjBjOnZ/o9eolX3kqRWZRVhkRJiMdAibB2oU0LouQHTr4JMhN4Ga5glNa/vXiEAn19lMfvGsFE/
	JM4mcfetrma2pUtzLnnG7bHPIIUzk1XLa32yzeGLH4EanhI+1Mzu6tOTQBvlj2wVaQsoxoKq+Mh
	QdL9X3eNm1+MmDTh8CFL8MuwM0yvT5Lwb5wuEywg+y7APeZisWWS/bfMze4AVbFytCDVeLV2dFR
	sUiTbmSXi/XUhdxoGC76dmJm2evacuWZp66vEYrePzvlMdhrsCPE3Vkn6uklDqPosyF53ENmlPO
	CLiX5FwCwUq7J8Jwnk/OV7S/Dw==
X-Received: by 2002:a17:907:944c:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c55ed956a3amr211557766b.2.1797161672482;
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm57297766b.47.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Sun, 13 Dec 2026 12:33:44 +0100
Message-ID: <20261213113411.2139181-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index f764e7d1c573..7c4dbac4206d 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -393,10 +393,20 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
 	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+		bool zero = tmp == 0;
+
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
 		if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+			/*
+			 * A slave port at address 0 is not a register
+			 * block (e.g. the BCM47622 UBUS bridge), skip it.
+			 */
+			if (zero) {
+				bcma_erom_skip_component(bus, eromptr);
+				return -ENXIO;
+			}
 			return -EILSEQ;
 		} else {
 			bcma_info(bus, "Bridge found\n");
-- 
2.56.1

