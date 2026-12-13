Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161682;
	b=wPibFITxs4y4xOoufwpxLyhRYJK/dGkM+uRkSBRIOF2GzodZDXxTpTfL9w+G3VXqxf75
	 2AROH8OKUux265UV3LxV7BvMAJRhQVKWD2YSdMe+cUlQOVSbZHYw3jK47Go3B+U9DvluW
	 /kImVk1wH45cNRSRf0VeNbl4NUoGQYc0w+4GnSp6qib0UQ/ayQ/Q6oTBP2lVIrdSUCoZO
	 j2JgeTvx4X2QH2LdFgtwil8M5phxuxsCjDo49EmLLlURwdcs8lAigRurW0tCLK/0uPb0i
	 cfJ30F6ItLlUKM4LefKXS8FbXOcpc8AJVEJwsapOO6A0NOfmr7AAIy6bRcgctrbwiDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
	b=PpCz4WxN/OKfonVTXs4OCltM2xfjUoU42tQuuUAk/WMKRIj8T8jEdEypeDzhGn3b8uqa
	 yq6MsYP4EPybUY1G+xZFL9RtukfauxXe95xV0mTitBwrErQVEmET4r0ijH0duJUFjF/Y+
	 CP/dL2jl/K36uv0H+3BmVCV0ddU/qAnpwZ3n84HXL9cRoTmORg/j3mBVSAnktCYKtULDK
	 RrNCzvuJjlgd8edSgg/kjr5Q6ImYLgq6TR6ehx7f4PjTOTW5EqJvvJ9kEQUxUus05wTLx
	 d6UwzbNhObuw+CamNo0EH3FPI1qxg+tLT7L9W67wGsEdMU9jdLLH/ZK29pen9CneFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pxPIvCY/";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A8F606A687
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A8F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxPIvCY/
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c554563b826so401558666b.1
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161680; x=1797766480; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=pxPIvCY/jzrfck4JKMML5K5JlbmipTxHwENbOhN+wEjaRCQ9RmIPoxc66+d7RyGUqb
         WM6wsNIwN2Jn4zDTIzCaKlQ3fR2K3TtbJU9afRhJgWBwYvAEvPtplGSSdluaXaXZgKbb
         0EkQ+T+saSIJB5l+S8xPlESI8e1UnP/pK3A1gToTiHaGmrwy7nTFIFzM9QUyronHRiU8
         2oLEpRmpo8BJvfhIDyJLwysFvxL9KZwKnKyeBmdCqzMCMs5fSq6R9jaXZ2q9Nh3BYIqq
         ZtVdhURvb1/LW9R5SFVP9VMK8mZ1/6ffixrWetWwR2wEBetxCmy0TBW+XZ9Zk4VFWTty
         cLBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161680; x=1797766480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=C7mFrd3UoTjXVvBtd/JDoj35+tBiE7BKSZ2xWZQ6B8E1GrrYNFcGQnzKkXh2TN0vQb
         7zZFqYT435hlZHa2I6acVirKvc/br3lOhRJGBNyhPbU8MhzSpcHkccTRWrHzQqHVg36s
         1rLx+/pCii9Z2ZJJ5cdnwYktRuT4Qmo6Xx7/faN4TjegyQzIsrSbdwfC9FsSE0Pb/A1E
         D0IZBoLIohCtS+/J8A27qEgQjOxRqnLKsIaokwOlBxa6bt1DOz0T52hPMj2onR5iX7aR
         vrTH1UvRPJnUOxLkfYNGax6PPR7pZyzx/YmQRuM4hYX/2tPYQoJ4P1lxsUyym9CBRHlj
         Zj2w==
X-Forwarded-Encrypted: i=1; AL+hErGawSrKqO0/6mW/06KYVEnO45MIv1Rykv71HsoZOLBQaWhZixnDtZ5NfSMQwfxE+5NGWG+40cpL0Qg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGBIgOmm5aM/b+tb+HME8gf7Gmb9w6riW3E4dFn/phErtCtTOXg
	+P3Tu/JRSS9w7IG/Tkis+9cwI+p8UdPkzLTcjOLJXHvEKgoDzUlyrKnF
X-Gm-Gg: AZFdTZeDEWLlKlEjasxguqHXg/svUgEFxWU0ZUJEtzYYU5eWKZz8HGOuiideOz9KH8B
	dY2AD+t/63tvPRAkLH3UTje9v/ahCGHVap11pZusccptlLOs/hJVIbJxADK78lLt6ZMl7Kr0I+/
	nroS0pbQ/yFpYyh7O5rlHzxIgxvzmA2TSKQL31U5g8BYWYh4C3gFVV9G4e58WeS3Qp8Ei2+Tzrf
	n2ziUT3b08t/aMQYzVSdnfSojk7jDPF00uMTukAlzcfojF1jg18RCmSRkDSKpcr1MDZ3MlnGoBP
	kH6py95g0cpjFzPUfYC2O0Z1yO7aoTArqFfc1N1Rdtb3UmJd8GGoBbOfv+w6/vBRyGgkSkY1Cyc
	+sLbLodfJx8lB9bg+9qYyNIn2Q+I5H7SC/dVdwAkHNOyHWJyyP0rMxwDnjkCSaCI6ST63LDGTAv
	RP1uvqFjWPLOOnEKP8vdXGx4HGfuNhpCIs1cFYP073aqLjGVTxHqBXfrV4cOW63+udAuBQlFaS6
	GfEzcwa8jVA3py6uuCmoF+JienOtrfAOZmWDykkBcZpQNKxRXE2cwK8NBkEV18Q1YGP346gfPHY
	iJKqtmTSFAy25aQWQPSsAx23rHk=
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr301583866b.3.1797161680159;
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef8fsm947498a12.21.2026.12.13.03.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:39 -0800 (PST)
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
Subject: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Sun, 13 Dec 2026 12:33:47 +0100
Message-ID: <20261213113411.2139181-13-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 1cda615a5a21..438a771f5bd3 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -80,19 +80,40 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

