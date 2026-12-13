Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161703;
	b=iepO0x2ftXL2n7PQesAr2RSXMP8AqdohYWoLK31iVGIjXLuzjV9DyXRLaeBGlQIvCGoX
	 dBzhcIvn/EMv+JmjNkscBdnFbv4m65cjXhQYJkQsvah61ZVUB3GoQl7BoKu2cR6OwMbhc
	 IQwXGErbtf+JNhbl0+9HfIYhEBRkvVG312EcnnsTgNesnePfOUQOLayMdQw/W9TubYfjR
	 /MwyJDa1IKTAtoesaoJn3OiP8i+sI0LQfVySozK11lyr21c0t23wAEs4eGnNec5iWSSxc
	 isltTG840D0xsA/wjPTEaxGWLOembQAUFpNOIPpR0hYqCJmEAB79T/jecqThWNemNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
	b=EUheBBSKUXkzJmiD8brta63Cenwj92cZkeEsH6emD8PrlEr+PbzH7TxXlPFeV6UGqhlJ
	 NXSs1v3/s00RahzOfkUWo0Sjp7uJWvzEBQOpSYb28vjrqpKdweuejsA/Dmr/w+LnmSLRH
	 418/imkarU6DlMNV2dDrIfGB7o/IQRxpIIAvrw0Af0zeIXAXD99dlcCRZ2KL5kvC+XRfZ
	 vIRPh0RtdDCnyL4Z6q0wGbr1T+VQxkJXczRfRAMB1Av9oMtr18A13Wv+eQHEL2lzfUwQ0
	 Tg1XSsUkd7wL0zYsPbXSZOb/Fyr6mwu90wBJGAaC3oHhqpeVBJar6pFxbAq5U7cONeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCPaDzGu;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06532606B11C
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06532606B11C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCPaDzGu
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so311145466b.3
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161699; x=1797766499; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=pCPaDzGuLO+SMtkvhJfq0UGgdYqjMxPyVMzi6m4GFCmgsblRF236pK4NIOCF1jISnB
         hKjo6ZjDngH0j1B1Q1254i0BXpXkw6M/SURvL8wB+DatLQenbN3AzQielzFV+Y4MeMsl
         XnJm0x5SWbq8zxS96paGSjRoPsb4COxRTMHWOHjVVd/jZwOrF+YTnr/H6yAbBb+jKiTc
         R95I45pll7b+72w+ZJrdFpwHJ1Z4HHDQsTn/PJQkJxWBnM4ojkS3Il3PO+SkawinntqJ
         MZI+sSC3lnTmkaNjLTuoLm2moFRJdsl6T1gTcHUMyUFinipt6CpBZgGO4p8nRpCx0LDE
         dqFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161699; x=1797766499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=LShSLyeFRB/Wq95USs4W7hNTDx+X96llsPqviKKvLSCPIEC/flRDEEOMuAhvNuUwDB
         O6pAu+iQAiBwH8T8UM4hOyGd66QPXvkOsk7kSRjtf3L0l2xIN6CWrPm3C8hb09nvqJGl
         y/OITZyRwjOi4X2l1fbzC6tk3kISqlOChVu2QZv58Z7F8HIi7CXIcKZ1mk2OUaRRwvGJ
         7KgUaq3gBMTPDtKbYHqP7FyJdrvNm5EbRZBvxdj9Pk99ghmiwBJD2LocDd5dHXS/PFIt
         8p4mNONkfn8Tb+l7sTHAp5tKXJ5FTwhZSsR8UNfDJuLaKh+nzrnOSz7Pcp0M6Yx68l2e
         /bJg==
X-Forwarded-Encrypted: i=1; AL+hErELugARw439c/iHk++PF8xHGOwSeeYaVwVmAvV4SIfP79biAj0+nhofhZnvNXVqKnHrBdcnejeEXwg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Q09GB33seVMb/Q07egmwM1Ua+tx97VwFNGemhuGsQtuujKyeS
	RRRuENx5UJYCpZokhCs5oONAvgaEcAtXcXgTTSF/sf125zcXOa9rBiDs
X-Gm-Gg: AZFdTZcAKK2ECkmiC7Gas3tfzssEfaOfJvfEiR6jELjKJxHBHfxPABt34f/Kg+6UxPA
	LCzJ3/bdMSrW700u7et+S2YQ1zVJRN+BAyDiiB7laL9MzAHsHAfiHvSvRYntZe09i2AF7Yvy98d
	V1cgzum0haedGKVMgIWiENRaxp3YfzlQeu9TsQu9TRWJIrtYdV/1cnst2G3RRm3UMTniBN0Pi59
	1LIv8vN5Oj/6+zDpgr4O7PusiR5YRTBA51/7QwaMB5j/8bMs1wYflRQR7XsmYiIt2jtbVF/ISqG
	1mqPsd2XzPJ2WXyDxMnzMPcQv27Tr+ZDGuKOD468IA7WgSl56q1PWt7ARDCLelGq3vF5nSibsS6
	ICWfKBLox+UMPF+l9eA9zLD7NWHagU9Q9uYUTob8FMCXAQndf8ddRXBothJJf68X/+bMgsn6eEg
	KsyhS23n6Zy2d7yAfaAGmrugvzmdYiT/0ty6TzsHyl3oT5YwKZdoWUmZhKDq2TaJWtWu5SSf6kJ
	IP8/0V//sY1v1Ity5gV+Hh9tcGTKhblxGxWiQhXXP7MZzo0K1DXb4kyDT1t517oRLCa1FTWtABa
	LtZJGyapP3R2aEu5Zfo8s3jB+w==
X-Received: by 2002:a17:907:86a5:b0:c52:77bb:df6f with SMTP id a640c23a62f3a-c55edd7a134mr175172366b.28.1797161699332;
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm56163766b.83.2026.12.13.03.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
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
Subject: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Sun, 13 Dec 2026 12:34:00 +0100
Message-ID: <20261213113411.2139181-26-wafgo01@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the brcmax driver and add a MAINTAINERS entry for it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 MAINTAINERS                                        |  6 ++++++
 drivers/net/wireless/broadcom/Makefile             |  1 +
 drivers/net/wireless/broadcom/brcm80211/Kconfig    | 14 ++++++++++++++
 drivers/net/wireless/broadcom/brcm80211/Makefile   |  1 +
 .../wireless/broadcom/brcm80211/brcmax/Makefile    |  6 ++++++
 5 files changed, 28 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index 9ce38a52a838..101efc7c8b13 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5345,6 +5345,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/brcm,bcm2835-unicam.yaml
 F:	drivers/media/platform/broadcom/bcm2835-unicam*
 
+BROADCOM BCM47622 802.11AX WIRELESS DRIVER
+M:	Wadim Mueller <wafgo01@gmail.com>
+L:	linux-wireless@vger.kernel.org
+S:	Maintained
+F:	drivers/net/wireless/broadcom/brcm80211/brcmax/
+
 BROADCOM BCM47XX MIPS ARCHITECTURE
 M:	Hauke Mehrtens <hauke@hauke-m.de>
 M:	Rafał Miłecki <zajec5@gmail.com>
diff --git a/drivers/net/wireless/broadcom/Makefile b/drivers/net/wireless/broadcom/Makefile
index 1a8384daed2c..fb42a9b4c5b9 100644
--- a/drivers/net/wireless/broadcom/Makefile
+++ b/drivers/net/wireless/broadcom/Makefile
@@ -4,3 +4,4 @@ obj-$(CONFIG_B43LEGACY)		+= b43legacy/
 
 obj-$(CONFIG_BRCMFMAC)	+= brcm80211/
 obj-$(CONFIG_BRCMSMAC)	+= brcm80211/
+obj-$(CONFIG_BRCMAX)	+= brcm80211/
diff --git a/drivers/net/wireless/broadcom/brcm80211/Kconfig b/drivers/net/wireless/broadcom/brcm80211/Kconfig
index 19d0c003f626..64b275d52a3c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Kconfig
+++ b/drivers/net/wireless/broadcom/brcm80211/Kconfig
@@ -22,6 +22,20 @@ config BRCMSMAC_LEDS
 	  BCMA_DRIVER_GPIO driver, and it only works if LED support
 	  is enabled and reachable from the driver module.
 
+config BRCMAX
+	tristate "Broadcom BCM47622 802.11ax SoftMAC WLAN driver"
+	depends on MAC80211
+	depends on BCMA_POSSIBLE
+	depends on ARCH_BCMBCA || COMPILE_TEST
+	select BCMA
+	select CORDIC
+	select FW_LOADER
+	help
+	  This module adds support for the 802.11ax d11 cores inside the
+	  Broadcom BCM47622 family SoCs (for example BCM6755). It needs the
+	  firmware file brcm/bcm47622-d11.bin. If you choose to build a module,
+	  the driver will be called brcmax.ko.
+
 source "drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig"
 
 config BRCM_TRACING
diff --git a/drivers/net/wireless/broadcom/brcm80211/Makefile b/drivers/net/wireless/broadcom/brcm80211/Makefile
index 88115d072624..33c0158f3c0f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Makefile
+++ b/drivers/net/wireless/broadcom/brcm80211/Makefile
@@ -11,3 +11,4 @@ subdir-ccflags-$(CONFIG_BRCMDBG)	+= -DDEBUG
 obj-$(CONFIG_BRCMUTIL)	+= brcmutil/
 obj-$(CONFIG_BRCMFMAC)	+= brcmfmac/
 obj-$(CONFIG_BRCMSMAC)	+= brcmsmac/
+obj-$(CONFIG_BRCMAX)	+= brcmax/
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
new file mode 100644
index 000000000000..34620ca2b0d6
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_BRCMAX) += brcmax.o
+brcmax-y := bmc.o cal.o core.o dma.o iqcal.o mac.o mac80211.o noise.o \
+	     phy.o phy_ac.o radio20704.o seq.o shm.o sts.o tx.o ucode.o \
+	     beacon.o key.o rate.o tpc.o
+brcmax-$(CONFIG_DEBUG_FS) += debugfs.o
-- 
2.56.1

