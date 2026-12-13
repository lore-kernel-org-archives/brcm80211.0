Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161684;
	b=yDECGJA+iZc+C/132YBRClGEb1w4Eoli8aifxMliLXNHL6/1Wt+tX4izPpjELmKyKWLj
	 Axu211Zqkdsa/5Eqwf0WqT9Aua2yyAUL0qQmmfUVKQwXv5HeDreqCDjuua7BMm0VnQ0aR
	 JdZJJl3CoMuwuMyNaojEiDVsyyWubDIu85pKT2RI7bvWbt7ILNTnBOgaQSsW0HSXlxPBJ
	 dbTk0A8cx1U5h/n5xNn4+sxxggDNIUhgOAskH9gcsILMoLE4b7NUXiTihrYxUoSBN8/LX
	 I3BjBpH9s3cVWxulR992BI5MDPV9n2a52BNbA0Dcqh9CWEURSZE+S9O7U1H1GFDOx+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
	b=Ic/AIMbjbH6BEnuUC7LoK9wXo+wrf/bVcUEizpjrTtc3jnh2VyaIe9OmTJzVmi1Sodnf
	 kjJ2MDYKOv+9ihGfL+Trnrm/GgFthqJBaVEmiqyC5HuFx0JE1cmL9KEOMCD6xxjjFg6Bj
	 aCQ6mBIPaZa7VEj4NMaU6uwTJ5fmaIRm7h1U5Hh+Ydou+vW4VCOTqVCYDErZUI5jo0Xfz
	 nYpV2XgFDyxAtUFGQtynJ/S483n/q4ifkRuwYgNvSK/OxuuqlVePRGX6nYnsig+VgyTOj
	 hrSA0+MI4FGLREG8MmdgOZU9mPkPcOBVnFp8Ikj/fVyeYZP1Tz5RPu7g/QiZO65gx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtnJxPId;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332A260A2637
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332A260A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtnJxPId
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2525941a12.2
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161683; x=1797766483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=PtnJxPIdlLh4/bQwdwnMOzQ48fN0me/kAkIsPZTc80WMutz/i8xr2ZJhmQlFVT2fk2
         xFj4CCZJ5nm1BeIOtZW/uAgbBL/rL894rMHNcHSLEzd9qja0g6vWEWI+AOpovtHxyHQ9
         TCy6VWjcf0HpoFC+ptlpxMzxWwut5XZeTD1OBdSOfFxPR4FRNU4KkpqdN9j3baiQK9Et
         9I5gJygb+SeIhOgO3TNa5ShRJVaTt5prFuX8CqX9hIcY5i3b8OycLCSi66kLWo01DOuH
         Um2O7nFarre6oMBisuFe1Wn8qOzgcATjSU2UjmuHIez7Z0Tea4k++3uJxW6hzxMPtBq3
         1ydw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161683; x=1797766483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=N5UowfnQf0D+9ShFm19ZrvNZMmKLLk4FSolPP6Di5dpfqP245MFEam2Z0220RBOxgT
         LcyRmH+L10g+MQVVvNB63yuFRMPGL+R1R4AsbzNvAvdoIPIWnLpccW4j67cwr6HIfrbj
         UYXkIfis02zS8vLL1LoLiOd6Xp06qHo7/WgtHLZsPf9Yy3RKGzWht24wTCtD2L4Pk3xn
         RYEG9edqjMb6WLKzu8wEkD/MC8WP/TbSYDSDg4dhPfKFbaJrYEULwyleh0Bc/z8a0K19
         eqsklbKgDwLikpisXTOvQL30v7BpS0zCHL2AHl6kxcLf9n5Md9r194yOiqk1Di5+X+/Q
         vgZA==
X-Forwarded-Encrypted: i=1; AL+hErFDR+ZhWRW+rf9Ea9dS2F2A8MZzBh1AqtLXrtSYuqcTZMu7sd5AouE8I084xuG8RbS+e7KC9wJj4YQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGQ4eBDQ8k4/EI9TfdDsGhYmiCO4yQdumC1jyuX28sLivovEe0b
	hSOQ5Q4dImVPKh2zoTNsWtUnJzMtruMTT2BkghrZu1ZiLbFUtXPASw+K
X-Gm-Gg: AZFdTZccTV65BU0B8wE6glszlMnVFAOUsgInroJShmD2ZuXDKd+gF83Uhevr/VjG/O7
	Eprqjx9uN4h1yY74zCYLQWySEROPgvNAfHoMq9t4tP6SWjDRrfFxqEhp7U0U06WI1XYplpFQpgW
	myGjhLY6YjXox568Qd3eOLY+t5wqH/ZMUisKeZyRV6Olj1dVP/wMhlNcbWFPM7vhKL12vyCBjpZ
	bPv6+NOIoum89EqdJHm3zwJRhA47mVnhuDyI4maEGhFKlL4HueRNroDcaNagJSyhtoPTiD/4Wt7
	hNwb5pnslCtHYqC3IeA6KOPWbRH4ccu7761l09RSeqnflHBjZ1UKXrT3YIwZkVrsBjzD72fy5sw
	u21eWQR3sSO74HTRDtqxMPcFNVpQ1r01SOKZFDpAiwtgqcryGDgHgfziLDsfiHO2WnRPUXCrg6B
	HwBVh7qrQj2yw2EJsTD4Tt9AlspI0YREbWJ4t/TzVHnfQqjKFTlDFh//MF3GoPlYhmxXZGaJEdw
	NYbFbopE0eWGchoEmGfeqoL9VphPFOtn8dvGmTSO+9wdN53w7bAqzPxIrcv+EeWtfh8S+5fbaPZ
	HD5fFc3nn9Os0a9b89kfTYMGl5Otj7LgUD7KLfy4DFO6LMk=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr1723780a12.2.1797161682496;
        Sun, 13 Dec 2026 03:34:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036535a12.19.2026.12.13.03.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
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
Subject: [RFC PATCH 14/25] ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
Date: Sun, 13 Dec 2026 12:33:49 +0100
Message-ID: <20261213113411.2139181-15-wafgo01@gmail.com>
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

An interrupt-map that points to the GIC needs #address-cells in the
GIC node. Set it to 0, as the other GIC nodes do. A following patch
adds the first interrupt-map on this SoC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index acaa19bc858d..4e9fc2a85b26 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -119,6 +119,7 @@ axi@81000000 {
 		gic: interrupt-controller@1000 {
 			compatible = "arm,cortex-a7-gic";
 			#interrupt-cells = <3>;
+			#address-cells = <0>;
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 			reg = <0x1000 0x1000>,
-- 
2.56.1

