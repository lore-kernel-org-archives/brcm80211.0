Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161671;
	b=oP+MCvMAjHChdpiyXFfq4ynH1X7Hp20AJCwE0Jr/m1ccvLqFlcyA+j0Cjq2epMI1oen0
	 aJllFqrgeumprSDq0eY9jyA/HmF+bWd58pNHETyBKH1hRBagQY29mD9G4ixzpeTAgrlwk
	 v7ujWcBwc9sJcXjAfAfsed4pWcXcdva7rFIg/s8Ebrwk4jyxsAZ0BCFmTDg9gDxLlxg1g
	 CM5+H+uuZ1b6JjlxBin2DygVJ+BWCSrOHhCQCQPnDgZ/OWXCqgOVzHyR2Qt6VGrWY+zyv
	 D4R3d3VpRhNGDpgzS/WRt7usxIw8T3Y9hMCMxTlGTVsklwMqJjf1JcIhBwl6wCqcXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
	b=ACEw7fNdKBrtp3cK5/eAnKJ//PKEuNMkGGBY/1yNXtjHtYvpX7Ngj4GtE64/B0P0z8SB
	 yJ2Flbezs42qCENMX5yvIymwMLvfGB1qayX/1f64ZrFHYUeemWrpd6SwuvxUX/PHFAOWq
	 L9XcbjxtiUpY30ZTah0lFH1dDqVgTGfpUkvlNGjX+nOWnyh9S1wVygx42XvfedFkP+VPT
	 Gc7DUPqfSHuzOEjL7ELh3k3+HGLtPucVOKKSfag5oIwakeGead1DVkfEFFlC97joQL/q+
	 eWIhoFuT+Xv/X78ejlgrjqQJD3ZON1xuh91fYTcHpvsou54xIhEr3Aog57guPdcPydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbeBRQ3S;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A284F606A338
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A284F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbeBRQ3S
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52640e8b95so459785366b.1
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161669; x=1797766469; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
        b=tbeBRQ3SGSv8kOBhhyfWjNhNwP6LkeOtmE29LMijIot+e9YD/gflJgd8tYg/plVRB7
         PRSTnPRwQIIo0fHmigWptNyhzArBxHk+iBp/LZQVKoC42xc0rUyCH8YUJ1rNHS6D49wC
         4Udv0vXx3dmX8zV7LzCe8mdbUCx+6UIZs4Bgzya1Kz8F3B1ot1DkPbYujrWDO7fX8NUe
         xEUjEsYD6YCziFF3U9gCxzkMpH1+geYy9UBXUQ35EyytMb4C+xfflDP1hpO7/YljVaUs
         klWSYjdKa+ZWVOLlvOow8SQ1KiTyol2Va2OXwtsGEuuEo6wyVzGyUQhiuNPsruhI7rJi
         9lAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161669; x=1797766469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
        b=Zp5QXJiz+OfzCREal6U6E+HaM+gSkYAiS99xEldsmcnh5yhs2O+zj3OIZXtC4jzEKo
         FqJgT8wTF0vuxknemTVyMPgz3T8JRUkLFzMItko+72HCzwXC1hvS8lqUtL4I1Wov32C5
         Sufk0xylcdV5YrHsFdV/+fWwyfBiUHdyXwSjbLOvS7I4yWa2n7sdTq+ICHaytNA3ahd8
         zR3QboxLAdaYqF3702V55DKvMnFKk5dldMsYz1mq08XtfBkA1nG1sAY+aJM3HaXrWZB/
         wH0oR+3QTJMVzzAvClfcmS7Lzw9ReWe+wK7RLJawmgFUpDFFey31HC33j5K9XgJj3/B2
         1prA==
X-Forwarded-Encrypted: i=1; AL+hErE+hx0Xr4M6/kdeNfCpbN+vyHHocSNXRyNAYXTDDbZ20FgB7yKW1aiWg3r1QVHODMihlEF0bZyN0G8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFeoZkL99UMTYR94lcEkWoFLt2TYCZo/m+RP1uthliFpEWgzWeF
	gSvUSy/BsGjLRD9Uxy/W3rhT+L6qw0kljfv2smVIrSbgE2IR0tbos5rP
X-Gm-Gg: AZFdTZcRPzVvNtQsxtSFZ9y4ehK+bF7eQPoO7dkTfchRpgNiznw64wrya9dt44epswz
	X2CIhbkq9Lb5ezLvSHZMycY4OWPzGv7xpKM9wjULEasWaqG5FstG1XbTovKrwgWzCY7igbTu0Mg
	qwWRVvXBgOl+vRr37eTy+3VGAApn1c6olCg+V9U6hHFQJHgibot08l1TSm/1yt3lUmGgyIRGX9J
	gXmzUDxdRZ/DHQBLQJ9V6DgDdE0opBk3JyWlONSoWmrkBR1m+o4j9HEQGigInGHoo+plDg8i09l
	dvCtISX/wl2El/VFK/gpDdzjJ33903F6kmJ182vcrQfhuGsS+6ZGd4Kxe46nIHDxl8m79hGC4Ny
	s/prZK7EYf7Zjvkt5LFwKyYSn1ErqI9ERqX28X6//uwxIO8783lK6Oi7DspYaVyc+c1DA7s5aa0
	sV/vkqMKSHUfQ9Cg9qiEwM2BUIRhyxe0JIAJw3BcCx2PB6+LLPd+OJL+BddeGGuM2PZY3i6SZ7v
	dzKPCSHjl3vc1cxdfAVVArm27Y2tHvANiG/TYj+rYNkFUpgSJ91SqgAYQrxYVNczU+Ut36mvKPy
	zeuC2UpAIItZPtqDzrxxnPMH7iU=
X-Received: by 2002:a17:907:9d11:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c55f397dba9mr197017066b.18.1797161668857;
        Sun, 13 Dec 2026 03:34:28 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm56332166b.81.2026.12.13.03.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:28 -0800 (PST)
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
Subject: [RFC PATCH 06/25] bcma: host_soc: Add support for an embedded WLAN bus
Date: Sun, 13 Dec 2026 12:33:41 +0100
Message-ID: <20261213113411.2139181-7-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices, each one a bcma bus with its own
ChipCommon. These ChipCommon cores have no flash, GPIO, watchdog or
SPROM that we can use. Add an embedded_wlan flag to the bus and skip
these parts when it is set. The flag comes from the match data of the
platform driver. The compatible itself is added later, when the bus
can be scanned.

Also update the help text of BCMA_HOST_SOC, it is not only for BCM47XX.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/Kconfig             |  4 ++--
 drivers/bcma/driver_chipcommon.c |  7 ++++---
 drivers/bcma/host_soc.c          | 10 ++++++++++
 drivers/bcma/main.c              | 28 ++++++++++++++++++----------
 include/linux/bcma/bcma.h        |  5 +++++
 5 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/drivers/bcma/Kconfig b/drivers/bcma/Kconfig
index b9558ff20830..3c0334b463f5 100644
--- a/drivers/bcma/Kconfig
+++ b/drivers/bcma/Kconfig
@@ -33,8 +33,8 @@ config BCMA_HOST_SOC
 	depends on HAS_IOMEM
 	help
 	  Host interface for a Broadcom AIX bus directly mapped into
-	  the memory. This only works with the Broadcom SoCs from the
-	  BCM47XX line.
+	  the memory. This works with the Broadcom BCM47XX and BCM5301X
+	  SoCs and with the WLAN subsystem of the BCM47622.
 
 	  If unsure, say N
 
diff --git a/drivers/bcma/driver_chipcommon.c b/drivers/bcma/driver_chipcommon.c
index fd91a39f02c7..e481a1138ff3 100644
--- a/drivers/bcma/driver_chipcommon.c
+++ b/drivers/bcma/driver_chipcommon.c
@@ -184,7 +184,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
 	if (cc->capabilities & BCMA_CC_CAP_PMU)
 		bcma_pmu_early_init(cc);
 
-	if (bus->hosttype == BCMA_HOSTTYPE_SOC)
+	if (bus->hosttype == BCMA_HOSTTYPE_SOC && !bus->embedded_wlan)
 		bcma_core_chipcommon_flash_detect(cc);
 
 	cc->early_setup_done = true;
@@ -192,6 +192,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
 
 void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 {
+	struct bcma_bus *bus = cc->core->bus;
 	u32 leddc_on = 10;
 	u32 leddc_off = 90;
 
@@ -200,7 +201,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 
 	bcma_core_chipcommon_early_init(cc);
 
-	if (cc->core->id.rev >= 20) {
+	if (cc->core->id.rev >= 20 && !bus->embedded_wlan) {
 		u32 pullup = 0, pulldown = 0;
 
 		if (cc->core->bus->chipinfo.id == BCMA_CHIP_ID_BCM43142) {
@@ -217,7 +218,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 	if (cc->capabilities & BCMA_CC_CAP_PCTL)
 		bcma_err(cc->core->bus, "Power control not implemented!\n");
 
-	if (cc->core->id.rev >= 16) {
+	if (cc->core->id.rev >= 16 && !bus->embedded_wlan) {
 		if (cc->core->bus->sprom.leddc_on_time &&
 		    cc->core->bus->sprom.leddc_off_time) {
 			leddc_on = cc->core->bus->sprom.leddc_on_time;
diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index 20b1816c570b..b40618a4fb43 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -9,6 +9,7 @@
 #include "scan.h"
 #include <linux/slab.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/bcma/bcma.h>
 #include <linux/bcma/bcma_soc.h>
@@ -165,6 +166,10 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
 	.awrite32	= bcma_host_soc_awrite32,
 };
 
+struct bcma_host_soc_data {
+	bool embedded_wlan;
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -205,6 +210,7 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct bcma_bus *bus;
+	const struct bcma_host_soc_data *data;
 	int err;
 
 	/* Alloc */
@@ -223,6 +229,10 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	bus->hosttype = BCMA_HOSTTYPE_SOC;
 	bus->ops = &bcma_host_soc_ops;
 
+	data = of_device_get_match_data(dev);
+	if (data)
+		bus->embedded_wlan = data->embedded_wlan;
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 72f045e6ed51..4b35604260b7 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -348,6 +348,10 @@ static int bcma_register_devices(struct bcma_bus *bus)
 			bcma_err(bus, "Error registering NAND flash\n");
 	}
 #endif
+
+	if (bus->embedded_wlan)
+		return 0;
+
 	err = bcma_gpio_init(&bus->drv_cc);
 	if (err == -ENOTSUPP)
 		bcma_debug(bus, "GPIO driver not activated\n");
@@ -421,11 +425,13 @@ int bcma_bus_register(struct bcma_bus *bus)
 	}
 
 	/* Try to get SPROM */
-	err = bcma_sprom_get(bus);
-	if (err == -ENOENT) {
-		bcma_err(bus, "No SPROM available\n");
-	} else if (err)
-		bcma_err(bus, "Failed to get SPROM: %d\n", err);
+	if (!bus->embedded_wlan) {
+		err = bcma_sprom_get(bus);
+		if (err == -ENOENT)
+			bcma_err(bus, "No SPROM available\n");
+		else if (err)
+			bcma_err(bus, "Failed to get SPROM: %d\n", err);
+	}
 
 	/* Init CC core */
 	core = bcma_find_core(bus, bcma_cc_core_id(bus));
@@ -488,11 +494,13 @@ void bcma_bus_unregister(struct bcma_bus *bus)
 {
 	int err;
 
-	err = bcma_gpio_unregister(&bus->drv_cc);
-	if (err == -EBUSY)
-		bcma_err(bus, "Some GPIOs are still in use.\n");
-	else if (err)
-		bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
+	if (!bus->embedded_wlan) {
+		err = bcma_gpio_unregister(&bus->drv_cc);
+		if (err == -EBUSY)
+			bcma_err(bus, "Some GPIOs are still in use.\n");
+		else if (err)
+			bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
+	}
 
 	bcma_core_chipcommon_b_free(&bus->drv_cc_b);
 
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 17fc50190014..f71e96b53121 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -343,6 +343,11 @@ struct bcma_bus {
 	bool host_is_pcie2; /* Used for BCMA_HOSTTYPE_PCI only */
 	struct pci_dev *host_pci; /* PCI bus pointer (BCMA_HOSTTYPE_PCI only) */
 
+	/* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
+	 * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
+	 */
+	bool embedded_wlan;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1

