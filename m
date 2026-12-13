Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161686;
	b=MUdtASj9xuHhmGdUaSvqmdwcZkdM9LZ7KcVb+Pnt1iFdC1g/KDAN7RwUAiaKtaMRwvVT
	 B0paTaDtz+mYK4v0/r3sEA+Y5B/IQ48YQqALVRTH4q4+6oS6JUnDeDWin/sNe4oIBvD5w
	 2GEVUAJ+7KM9KzHDfiYRVWD/WDDU2QNygWudzefXh5UOrE217LHVQ1eftghgegfq8aSgx
	 1mWrJpfCJDeLX1dgErOYDHgKVLxdVNaJVVQORzVrNsSaeRXhfHED7f/KYS1N1lmLKIubm
	 RpjsSH6IEkqxnXyARcPzQ6v5YZeMBbJSrT+bPOrcsPE5dyYXP/Ij4KXsHmWeI8+VvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
	b=fHVnVP4GmTXDE/GP+6VG/phZbrW4kSBZT8jFrplqvRFeHZtJ8seOVe7qTfA34nsBPmJj
	 HRK95mERsB/OHFPdd5iTYuamud5GOw17q0IjOb9gIj6pYRtOQmLTD91apct07IQ31J0Mz
	 dRjF1SmAIhKiD3fZywLBcEUoGcCsR44kLVgnPKX/gzVh0R47erjjrQJfkSfI6xeiMhUoY
	 uyQv+9JUw3K+nVo9KN9v1gpbERUR/Wc/IZzcd1+f/q8I7+SJ5sI6SZYeKQmzIWId9Ig7a
	 jfHNjIleSd17r3M/Oi5OJu+/hWibPrigBr2ty4k35vyQ0yqCOuNN7DbHS42Khtqwk5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIohrXnh;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01AB60A2611
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01AB60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIohrXnh
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2109185a12.3
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161684; x=1797766484; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=hIohrXnh9lAS9csAjX6mvYpMPt13iyhRe1dgme6EKAbkeqfKCKWsu2CCxHD7ZXqjUI
         fRlojqOqaGf5HEmMwCRNzxyEfBrOhTwIILLK8mJykHrnsfw2nxG6FwoCz5wWBnFse/x5
         2Nog0240DxXqcxAxoVr7cV4t1JLuNd3XKIC4mCiavQTS6+/ARiGY8S1wwH7zDBQV/2VO
         82GS1yDDlZ7QKKRp9X7ucz+CYIw+uAMWum5qdMn4oOfH78iAsh/0KzJjfRbTD5K1Qn+u
         5PSkYD8X0c8di3nDK5dHQ47ey1wUvWMeE3YX6JCWOcditpIsU4jeIoRClT2SwXkULFpN
         XaVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161684; x=1797766484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=PLOOuNc5gVMuY5rLC5T+wVvSq2qfyqfz+nzIH7sUcTeaoVDE8g+sgCLvQVviKWYGlF
         aOEYc7/oM4Siv6NtJYwQqLEnrPYDkubvhPzvMvit5O353pRu3YHD3+W2KZoFYrGdzeyb
         EEyEP91jDOsHmRR0ZCljWVhqRKEujtcUn5x5fQmMG8zu9ZtrA3hCFF+byxOSZH5HoA3j
         t9a0HblG/rTdWG+fOuslLmJJoNPnnCPd7bZ8XXN/GM/TZAFfczYBD0CZEwQukqdaCCx/
         CaTi5Z2CLSuQ+0P4sk53iYiqJaAJu42L8iMaCMs8D+QIXERI5mgFsfbePITunVj7E0fY
         +dmA==
X-Forwarded-Encrypted: i=1; AL+hErF+b61cnfE4bh7XA+YTP0GHByCBKRwlDWivjqzjuNHvaKhKl5PXnNFalSy/0MK6UaMP+f9uku5w90Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uE6SuktuP3N/uHFTU5h//vEVpIv53NoGPZh3t4d+XIk156RXv+i
	ugonHkw3hmDVmCh8p//kves8WjydlVHFQA5M3O1DvAfP0jg/bRh5Ooxb
X-Gm-Gg: AZFdTZdMzOsWZVyuvbnm0tlY07EVV2nhjlOWhq7dx+zL0/aSXgoLOZ7yCNPd4JHhDKV
	SgC89l2f9ezSKCOJO0hrKxospnmsJkrQ/IxF09DBqEiPYUmpvtXq+rF7bbMsUV1WRSvl9mn2gsj
	2cF4rhGb1GQ1fb1JvyZZ6Rj6CBkOB0JvnYwxx6NRijFcXlMRiPtwBV2EWj5X8O11TmRE/lfVVla
	7FXFS9cf0pcWOQs9hJnIl6mANbkdmBGtWtu/hN/A/gs3+6R/8Gu7wi1jR16fAmFfPzYQvEz7sgy
	KU94Q75YNO1uh0jzncIhIi4Le+OBXyoQ0PHgSF0V9I7X1wRPi6FT9O22KZA6EbbOL1yc5NTadCi
	cPsXVVQvp22akAp4nKEgJ4OzhEIbk/cnopGqBHm4/k0KHc97Jzd9RwimyIJB0pGcO5labe978yP
	mOOtygx+Pvr6/dn9XUdPg3AyJXx/C0z/XV+mwy88uF63FOyjTqWOzSWItLYB7bP0aMP4lpLLSzE
	qhpOvQbneODPklP1ZFU7cn4u60po1EnQhPxXgUWtufYk6efwsw3QDVC7OFWvchxF0PdstlefW6R
	lH+IqG4MWxNQEpgrk1MutigteA==
X-Received: by 2002:a05:6402:440b:b0:6c4:4db9:1310 with SMTP id 4fb4d7f45d1cf-6c44db914damr1080769a12.18.1797161684007;
        Sun, 13 Dec 2026 03:34:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba171sm1032954a12.1.2026.12.13.03.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:43 -0800 (PST)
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
Subject: [RFC PATCH 15/25] ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
Date: Sun, 13 Dec 2026 12:33:50 +0100
Message-ID: <20261213113411.2139181-16-wafgo01@gmail.com>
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

Add the PMB power controller and the two WLAN slices as bcma buses,
with their power domain and the D11 MAC interrupt. Enable both on the
RT-AX56U.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 37 +++++++++++++++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |  8 ++++
 2 files changed, 45 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 4e9fc2a85b26..760cf136e084 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -5,6 +5,7 @@
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/soc/bcm-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -102,6 +103,12 @@ psci {
 		method = "smc";
 	};
 
+	pmb: power-controller@80320100 {
+		compatible = "brcm,bcm47622-pmb";
+		reg = <0x80320100 0x20>;
+		#power-domain-cells = <1>;
+	};
+
 	mdio: mdio@80411300 {
 		compatible = "brcm,unimac-mdio";
 		reg = <0x80411300 0x10>;
@@ -129,6 +136,36 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	wlan0_axi: axi@85000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x85000000 0x1000>;
+		ranges = <0x84000000 0x85000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN0>;
+		status = "disabled";
+	};
+
+	wlan1_axi: axi@86000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x86000000 0x1000>;
+		ranges = <0x84000000 0x86000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 51 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN1>;
+		status = "disabled";
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
index 329b79bbcb1c..d36a574d6b1a 100644
--- a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -148,3 +148,11 @@ partition@f700000 {
 		};
 	};
 };
+
+&wlan0_axi {
+	status = "okay";
+};
+
+&wlan1_axi {
+	status = "okay";
+};
-- 
2.56.1

