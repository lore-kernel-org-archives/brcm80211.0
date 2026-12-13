Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161672;
	b=eVxX/lkpMIHfDHCN9GkNU9YSwRLU5AI7km0I2j+DkZWXqT8Vrdzvj1izLCankG1sN+YG
	 WWeMTvSNmwFS+jZZB3JBq7KFEGK8sSlYs4dIbdpwq4xd+6ncUO65Nr7FFZcgTHyeVQSVt
	 Xp57DGoASXjf31TGEnEIdTi1CAT9sdLD3p4r+bJ24b/ovrTiG4KYotfBly6F/03DX29vU
	 PdvHXeD6Q8Ok8b+i7fOKjtWWVT7advTtz1ui6J7NqOVl/SPAGM65xwmvQdabeHvorfo8c
	 0qCO0Xrz6y5nr+oxJzjdvqp6i9mSQ2y1S0Hp+IgozZ1DvG7YHDEUE6gyR0UwVLAtWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
	b=AmtSG1NnPKFGDZW1fFPK/Sp7cUJKcJ5OliB6cvLFp9TEd6i+VnGKwhVC8Mt+WKM8eryW
	 ki0910yW4cGp9QluvBAPeYAf+XSAvJLBC+hMwtDpY1a8JaYVNPm1uZ/WqHcNZdI8VHLVR
	 WxAAhRsU/ZEdu+Mo5EESJpuru+iJJwNl4ssOryJv5D1ijI8PhpmntFyw0pmYRZ/k7V5+v
	 YrpO8XN7p8NiHTHqmbmsFyfFjGU2NrjF8r3WdTVt5DD4ugD2MQxazx6qWYSHh5aKFti7O
	 gXr2Pnn4l5JHzBbU1e0cs3LYeCDNvfWyLsBWR43sA3ItofISa6ukqz5co+WToOy7uHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TY8nnGWx;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E88606A6B5
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E88606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TY8nnGWx
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ceef2408so339764266b.3
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161670; x=1797766470; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
        b=TY8nnGWx0FPNjBMQMySLRWJpJFw0aDNadiD2le4MbYCcsJXKs4ggaHr0Iu5qERgTK7
         RJGie+UCboDQDn8DVk1TZb2b/gzgXKZhr79KiZhzSAS3HsM2HBYruE9xPIEWJkoOFRsZ
         SnPiUII8r1GG+uyOhfxoZecculdzX7RXCxclK3/NYIhgoA7WiasoJlt4T3iRu9uJEjPP
         QmLycxD3X7K1ineUhj1cI0/0RPz6JKs26RGENJ7ubXgJ/m8gPxxoqFW8I0FVmzuFfGjw
         jlAAeEUqvkfUrR06R9+xdi8vdU5MwO7TC8R0r4agnjjCgtDSeOOCjLVDonBMMnfB2rqu
         5nTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161670; x=1797766470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
        b=iH6bjvwFLO2r5Y8RvRyYzg/ADPyvpAepe8AuzjKfWOZdDHWsCWJB+wq95kAeHlwCm7
         Remmj6S7VA5WI/A7qj+SP/nNaMCvrMKsDO9j0wpC0X/HqentbMiiwIO0zM+VRUTUGosB
         mE8AwBwmQcMK2gOGxAnqF3ICsKo6UZ3JifDZ/Zj+siCU6dkp0/JtLL0V9/xi0LVq5Ajp
         9x/6zNkZzH4KoTAZ2odznwLBv7DxdmguCWYVevz9jvn8Aaiy9PTd9aTHueKnPOJQ0EXx
         4tutyGl++1vIjRCF1DK1Zmi5oxzasQ04fh8eqDn4MTYxKvT2CP5TOPRJ6fZjIVhPtCcw
         Ag9A==
X-Forwarded-Encrypted: i=1; AL+hErG4sNCdKho+e9bQ2xU60566oXJC6k+GKFLl2k79c8fKGg0Wj/VzxFmQgkJASHbOTDR9yUgoMtmAQsE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFgtNEg7lixTHAS4zF4LbLKsDsNvRc554ERLe8sKLT7lYDTmw3p
	P/CTI94lHqyMT6brDzwiE2eXMtnKRc6iJlHHbVKjZUDZdAwAXrUue2uEyiuqTWO6
X-Gm-Gg: AZFdTZcw88NlXdES4gc+E1UJzKhOwXkNrAJ5qgpFuMEb4HnjO/C7xrKh8egDfKj1p+P
	imNjay3VwSr5cmx10kgaPlocIYSpiy8RhrK+aB+lkcJfHfCnx5Mce+TYEbYjsNzIyEwcTpBumyV
	BEF0/JozyOpnD8D6qgOzCluEF795qvNgYanpYpXaGqjrpJfsLwu7vUoE2kxt22D+zz6vXGAHNSz
	eqLCrVpF4byexf0SyNDeC+NxrIbJGpqeQGUvKsvZQPYMGdnb9qxq/UhFHdsDmt+ZUWAsCYj1Z9Q
	SUDWG2sXYmwSXMyecrJqqWQhjvm3naTxdcrKT/8zQMv/2JGiADIErJBVoQ2G0GOaEhFuXGJf8Cu
	9GucN7SyY5b2sG0Kne81xxLNmXm8r3mycCJ4NqXzEIu0nfBnW31geJnp+ymugNdRMJgV76Zwz9e
	/FHYwgXdaJ3n/Z6w340hpMDZPiNGEJLeONrNBpMQ+tweQuAV+tTraIyj3+SV1zicQdd1uS6Ziqf
	+Ublp6HuEB2EIYbvvlZlkkKT2l7mt+A8lt0pzwRYpZ8OdTfUIPReUmdw7go3sYqGcX2NviCTLu/
	JIzC8EDZTS8Oc4ZEtG4T3Pz9CZan
X-Received: by 2002:a17:906:794a:b0:c52:1547:76ae with SMTP id a640c23a62f3a-c55f3b63958mr205252366b.33.1797161669886;
        Sun, 13 Dec 2026 03:34:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm57087566b.38.2026.12.13.03.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:29 -0800 (PST)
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
Subject: [RFC PATCH 07/25] bcma: Translate core addresses through the bus ranges
Date: Sun, 13 Dec 2026 12:33:42 +0100
Message-ID: <20261213113411.2139181-8-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus the enumeration ROM gives addresses of the
internal bus (0x84000000), but the CPU sees the slice at 0x85000000 or
0x86000000. Read the first ranges entry for this bus and translate the
ROM, core and wrapper addresses before they are mapped. A core outside
of the window is skipped.

Other buses are not changed. Northstar also has ranges, but there the
ROM already gives CPU addresses.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c   | 35 +++++++++++++++++++++++++++++
 drivers/bcma/scan.c       | 47 +++++++++++++++++++++++++++++++++++++++
 include/linux/bcma/bcma.h |  7 ++++++
 3 files changed, 89 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index b40618a4fb43..d42777b7df8f 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -205,6 +205,33 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
+				      struct device_node *np)
+{
+	struct of_range_parser parser;
+	struct of_range range;
+	int err;
+
+	err = of_range_parser_init(&parser, np);
+	if (err)
+		return err;
+
+	/* Only the first entry maps the bus window */
+	if (!of_pci_range_parser_one(&parser, &range))
+		return -EINVAL;
+
+	if (range.cpu_addr == OF_BAD_ADDR || !range.cpu_addr ||
+	    range.bus_addr > U32_MAX || !range.size ||
+	    range.size > U32_MAX || range.cpu_addr + range.size - 1 > U32_MAX)
+		return -EINVAL;
+
+	bus->range_bus = range.bus_addr;
+	bus->range_cpu = range.cpu_addr;
+	bus->range_size = range.size;
+
+	return 0;
+}
+
 static int bcma_host_soc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -233,6 +260,14 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	if (data)
 		bus->embedded_wlan = data->embedded_wlan;
 
+	if (bus->embedded_wlan) {
+		err = bcma_host_soc_parse_ranges(bus, np);
+		if (err) {
+			dev_err(dev, "invalid ranges: %d\n", err);
+			goto err_unmap_mmio;
+		}
+	}
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 84742408a59c..a351c808f4d0 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -153,6 +153,45 @@ static void bcma_scan_switch_core(struct bcma_bus *bus, u32 addr)
 				       addr);
 }
 
+/* Returns the CPU address, or 0 if addr is outside the bus window */
+static u32 bcma_scan_xlate(struct bcma_bus *bus, u32 addr)
+{
+	if (!bus->range_size)
+		return addr;
+	if (addr < bus->range_bus || addr - bus->range_bus >= bus->range_size)
+		return 0;
+	return addr - bus->range_bus + bus->range_cpu;
+}
+
+static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
+{
+	int i;
+
+	core->addr = bcma_scan_xlate(bus, core->addr);
+	if (!core->addr)
+		goto out;
+
+	for (i = 0; i < ARRAY_SIZE(core->addr_s); i++) {
+		if (!core->addr_s[i])
+			continue;
+		core->addr_s[i] = bcma_scan_xlate(bus, core->addr_s[i]);
+		if (!core->addr_s[i])
+			goto out;
+	}
+
+	if (core->wrap) {
+		core->wrap = bcma_scan_xlate(bus, core->wrap);
+		if (!core->wrap)
+			goto out;
+	}
+
+	return 0;
+out:
+	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
+		  core->id.id);
+	return -ENXIO;
+}
+
 static u32 bcma_erom_get_ent(struct bcma_bus *bus, u32 __iomem **eromptr)
 {
 	u32 ent = readl(*eromptr);
@@ -419,6 +458,11 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 		}
 	}
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		int err = bcma_scan_xlate_core(bus, core);
+
+		if (err)
+			return err;
+
 		core->io_addr = ioremap(core->addr, BCMA_CORE_SIZE);
 		if (!core->io_addr)
 			return -ENOMEM;
@@ -466,6 +510,9 @@ int bcma_bus_scan(struct bcma_bus *bus)
 
 	erombase = bcma_scan_read32(bus, BCMA_CC_EROM);
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		erombase = bcma_scan_xlate(bus, erombase);
+		if (!erombase)
+			return -EINVAL;
 		eromptr = ioremap(erombase, BCMA_CORE_SIZE);
 		if (!eromptr)
 			return -ENOMEM;
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index f71e96b53121..b7e79176dd3b 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -348,6 +348,13 @@ struct bcma_bus {
 	 */
 	bool embedded_wlan;
 
+	/* BCMA_HOSTTYPE_SOC only: window to map EROM addresses to CPU
+	 * addresses, unused if range_size is 0.
+	 */
+	u32 range_bus;
+	u32 range_cpu;
+	u32 range_size;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1

