Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161666;
	b=Vnxj43qo0z2a+vaiQ9a2IKwhEjiq7RQrkfHMS71tLZOPD2+BXI3Y61hXA5ZRF6c9ec+j
	 TIb6fJXGfJSfnjRXk3WxTXwh1vEpHcCO01wJpJ56PMSee4JDyj9YOdqJHlmcd4Pf6o6xu
	 1wxx55xJCgkYzSuCjuGF3V9ZgqTP88tpwM0+kcB6FZm2PLjcETdIKi0ZmnnEqw1isIUhO
	 xdd05E0S5hhixnHmU3ouVTaKUYRT7K8R9o++sqc+rHcPsnOjZWKMe5OZ1eogQDcVDkCKM
	 LqoN3LxltTV+iAahb2nrSPPD3oVJlQhT8bKZ2I8E7QmpS/StwEAkRysSG7LZYvaXi0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
	b=BahQcWznI//dpf7uKaTN5xaHDJkxnmxA7ht5Ke3UE8LGV0V3DiHTmhizMHECoL4DAyqv
	 8btxXPrJTZYOddmWwIL6dFzVepD7NoJbWKUi8oeoTHBWbMoHcy7hmQA+Rkf2KjeQDWmE2
	 9UxYcm4wx2EIJM8zXB1pTE6jfQIVlq4EKMaysxGKk9WuhQylPlYiAx9QtkARLbDaOdefw
	 KnH9msOp+rx97PbMbl6UtS1bjQ7Y2eUlfghCDKP3Q3K3lJZ/F87tkAay+1+OFrJz/zErv
	 OvBUH3wJUyETvj5BWDQUeOiJbI2fSBO2on1s65AWr5dwcy6yxhlo6IxUCd73N2HUMHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XK790TMN;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05562606A68A
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05562606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XK790TMN
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2516930a12.2
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161664; x=1797766464; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
        b=XK790TMNja3rDrh6Ars8lJXneC9j74R6Rs6f+sVVJlHemObLQp+QAjUspwKtKxpvZi
         /LgG1uBLljZc9VE4/O1MfR1a8wlkRecgKTa8YUfBgWfaIqbTWPXdh44rJBzIApSpR34W
         U+rrS2gauKxY3PlJ72CRIfFD4XdwnXAIijjhfYdIPwncNxmbMPiEJ7o++5h3jy3RuNCB
         P9p7P3k9Hu2/Y44D+r1f9BFFceFVaxDKawMwkREs+3yKe9AlXV1OvKqggyavRQrIQ4eP
         qIJNzj/TiWvNhl4e6shTP7ALh2RpI4h5Yn79C2vs4NOLJYNh7ZHTyCPfQqPZleiQsY/k
         e7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161664; x=1797766464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
        b=UknEuQRVuIvUDz6oPgTwZWBItTYzEl/4n2V4PT8dvPclMURauQv5Eo3aoy7xAPRhuv
         ydtwMf8kmtzo0dZshEJ79mg5iJO64YsTRcR/nNpF6oHZ/flLnGjqC6PgyWgNkDhAHK7W
         myGjhc35i5qdLFaShsEE9GWeaumXp3wQeffueazgegN2zoOh8IU+4yGxqKHmjLp9h3eu
         ijpcRXi6ARVu44pEjHVQqszaLeRCpO6aRxIhk0zU+Y2+kh+UQbUGhfz5oY/+jcBK//B2
         BD3/jbVTpy4aH+Qq2TTuj44Pnwg2ipdFWq2cWuGAGiS1OmaIx9eq0p3JBLdYYtDNGeIH
         6qzw==
X-Forwarded-Encrypted: i=1; AL+hErFbBRM8UdsFJ3CmSFnm3vGhAHl6+LpMM0ZCEi7NbAEPMlTQGG7Q+hWkfKfU9abcpHzNojuuYtG3cBo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGW3UKApuR7V1w53+zK6sNePzH6yf0z6tWbQpuQ4jnv9Yu395Ip
	B95Pj8qF+qGnMqcqMfHhwKlHKn2j424Vp2kWedqKjfshE7BKG5+50FkG
X-Gm-Gg: AZFdTZf8Ol+x6/jXrEm5LTFT3wyKPeqoP+weFrT2fFReSh0iEIqDsTI+bcxZ0N36rCt
	vHY7r2j92MZ2Tl6cOaCT11KEbaDtns73F1MIHbrkmZnzUEd2oTPYwpNzHtmIuB2N80rBkrhMEB3
	DzSQiP3JLpC0w9K2y2amK5h/thJdVllaUKNK+yXZS+eVAbr+Kb0jqlixkZLMJ8IbqZLYFXC/72E
	jMDNV1BFsPgsnZvYvNpzoEkIFSBZ90CezMGCPrmjPl2HuzjtB6KrPd3DVpfjTCxE47CW/Ta99kn
	cgOoskCS5K5eROODB8O7Q/BBMzPQNV1py8edAKCeGpwj63Kw3ttCnywioDMoYIBi4TCwI7uX3Al
	8E+d+AzXhc/l4+2Yq8A1DaRTH1aqGWBAAxby9YE3IQNXNj7bX/0+YbWUdBx7djpDVIbRRqpHaIB
	73aPn0C1NDOOSO+0opLFe//SUeYbnG6/BlFnFPg6D6yrGqTWQWrm69HhFkQUHzRbJZ78/RUanFr
	EFJJzZVwKxmH1A6q+FmoJGknmzTjFlsCtDELIaPVwvQfsKXx+UT2/1eam3bxAU/yAb1fdToyMQk
	/geX5YctFRfwnsgSy3v56P4OhaKAvRsM1z6qhEzyMsQA7+Y=
X-Received: by 2002:a05:6402:27c7:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6c3c214d4f1mr1531673a12.2.1797161664261;
        Sun, 13 Dec 2026 03:34:24 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c4ff79a6c3sm387572a12.35.2026.12.13.03.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:23 -0800 (PST)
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
Subject: [RFC PATCH 03/25] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Sun, 13 Dec 2026 12:33:38 +0100
Message-ID: <20261213113411.2139181-4-wafgo01@gmail.com>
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

On the BCM47622 the PMB is reached through a PMC3 keyhole with a
hardware mutex, and the BPCM registers have another layout. Add this
backend and two power domains, one per WLAN slice. Each slice has three
BPCM devices (MAC and two PHYs). They are switched on in the same order
as the vendor code does it.

I could not power them off with direct BPCM writes, zone 0 gets stuck
in the power down sequence. The vendor code uses a PMC firmware command
for this, so I keep the domains always on for now.

The bootloader leaves the domains on, so I could only test the
already-on path. Power up from the off state is not tested.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/pmdomain/bcm/bcm-pmb.c | 172 ++++++++++++++++++++++++++++++++-
 1 file changed, 170 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pmb.c
index 7d6b73e7514b..0ac8170baaa4 100644
--- a/drivers/pmdomain/bcm/bcm-pmb.c
+++ b/drivers/pmdomain/bcm/bcm-pmb.c
@@ -5,7 +5,10 @@
  */
 
 #include <dt-bindings/soc/bcm-pmb.h>
+#include <linux/bitfield.h>
+#include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -66,6 +69,24 @@
 #define  BPCM_ZONE_FREQ_SCALAR_CONTROL			0x0c
 #define  BPCM_ZONE_SIZE					0x10
 
+#define PMC3_CONFIG				0x00
+#define  PMC3_CONFIG_NREGS			GENMASK(29, 20)
+#define PMC3_KH_CTRL				0x10
+#define  PMC3_KH_CTRL_START			BIT(31)
+#define  PMC3_KH_CTRL_TIMEOUT			BIT(30)
+#define  PMC3_KH_CTRL_SLAVE_ERR			BIT(29)
+#define  PMC3_KH_CTRL_BUSY			BIT(28)
+#define  PMC3_KH_CTRL_WRITE			BIT(24)
+#define  PMC3_KH_CTRL_BUS			GENMASK(21, 20)
+#define  PMC3_KH_CTRL_ADDR			GENMASK(19, 0)
+#define PMC3_KH_WR_DATA				0x14
+#define PMC3_KH_MUTEX				0x18
+#define PMC3_KH_RD_DATA				0x1c
+
+#define BPCM_PMC3_SR_CONTROL			0x14
+#define BPCM_PMC3_ZONE0				0x80
+#define BPCM_PMC3_ZONE_SIZE			0x20
+
 struct bcm_pmb;
 
 struct bcm_pmb_pd_data {
@@ -73,6 +94,8 @@ struct bcm_pmb_pd_data {
 	int id;
 	u8 bus;
 	u8 device;
+	u8 num_devices;
+	bool always_on;
 };
 
 struct bcm_pmb_data {
@@ -255,6 +278,108 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pmb, int bus, u8 device)
 	return err;
 }
 
+static int bcm_pmb_pmc3_op(struct bcm_pmb *pmb, int bus, u8 device,
+			   int offset, bool write, u32 *val)
+{
+	u32 nregs, addr, ctrl, tmp;
+	int err;
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_MUTEX, tmp,
+					tmp & BIT(0), 0, 1000);
+	if (err)
+		return err;
+
+	nregs = FIELD_GET(PMC3_CONFIG_NREGS, readl(pmb->base + PMC3_CONFIG));
+	addr = device * nregs + offset / 4;
+
+	if (write)
+		writel(*val, pmb->base + PMC3_KH_WR_DATA);
+
+	ctrl = PMC3_KH_CTRL_START | FIELD_PREP(PMC3_KH_CTRL_BUS, bus) |
+	       FIELD_PREP(PMC3_KH_CTRL_ADDR, addr);
+	if (write)
+		ctrl |= PMC3_KH_CTRL_WRITE;
+	writel(ctrl, pmb->base + PMC3_KH_CTRL);
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_CTRL, ctrl,
+					!(ctrl & PMC3_KH_CTRL_BUSY), 0, 1000);
+	if (!err && (ctrl & (PMC3_KH_CTRL_TIMEOUT | PMC3_KH_CTRL_SLAVE_ERR)))
+		err = -EIO;
+	if (!err && !write)
+		*val = readl(pmb->base + PMC3_KH_RD_DATA);
+
+	writel(BIT(0), pmb->base + PMC3_KH_MUTEX);
+
+	return err;
+}
+
+static int bcm_pmb_pmc3_read(struct bcm_pmb *pmb, int bus, u8 device,
+			     int offset, u32 *val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, false, val);
+}
+
+static int bcm_pmb_pmc3_write(struct bcm_pmb *pmb, int bus, u8 device,
+			      int offset, u32 val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, true, &val);
+}
+
+static int bcm_pmb_wait_zone(struct bcm_pmb *pmb, int bus, u8 device,
+			     int zone, u32 mask)
+{
+	int offset = pmb->data->zone0 + zone * pmb->data->zone_size +
+		     BPCM_ZONE_CONTROL;
+	u32 val;
+	int err;
+	int i;
+
+	for (i = 0; i < 1000; i++) {
+		err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
+		if (err)
+			return err;
+		if (val & mask)
+			return 0;
+		usleep_range(10, 20);
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int bcm_pmb_power_on_wlan(struct bcm_pmb *pmb,
+				 const struct bcm_pmb_pd_data *data)
+{
+	u32 caps;
+	int err;
+	int i, z;
+
+	for (i = 0; i < data->num_devices; i++) {
+		u8 device = data->device + i;
+
+		err = bcm_pmb_bpcm_read(pmb, data->bus, device,
+					BPCM_CAPABILITIES, &caps);
+		if (err)
+			return err;
+
+		for (z = 0; z < (caps & BPCM_CAP_NUM_ZONES); z++) {
+			err = bcm_pmb_power_on_zone(pmb, data->bus, device, z);
+			if (err)
+				return err;
+			err = bcm_pmb_wait_zone(pmb, data->bus, device, z,
+						BPCM_ZONE_CONTROL_PWR_ON_STATE);
+			if (err)
+				return err;
+		}
+
+		err = bcm_pmb_bpcm_write(pmb, data->bus, device,
+					 pmb->data->sr_control, 0);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 {
 	struct bcm_pmb_pm_domain *pd = container_of(genpd, struct bcm_pmb_pm_domain, genpd);
@@ -270,6 +395,9 @@ static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_on_device(pmb, data->bus, data->device);
 	case BCM_PMB_SATA:
 		return bcm_pmb_power_on_sata(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		return bcm_pmb_power_on_wlan(pmb, data);
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -289,6 +417,10 @@ static int bcm_pmb_power_off(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_off_zone(pmb, data->bus, data->device, 0);
 	case BCM_PMB_HOST_USB:
 		return bcm_pmb_power_off_device(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		/* Needs the PMC firmware, direct BPCM writes get stuck */
+		return -EBUSY;
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -344,17 +476,35 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 		pd->genpd.power_on = bcm_pmb_power_on;
 		pd->genpd.power_off = bcm_pmb_power_off;
 
-		pm_genpd_init(&pd->genpd, NULL, true);
+		if (e->always_on) {
+			err = bcm_pmb_power_on(&pd->genpd);
+			if (err) {
+				dev_err(dev, "failed to power on %s: %d\n",
+					e->name, err);
+				goto err_remove;
+			}
+			pd->genpd.flags |= GENPD_FLAG_ALWAYS_ON;
+			pm_genpd_init(&pd->genpd, NULL, false);
+		} else {
+			pm_genpd_init(&pd->genpd, NULL, true);
+		}
 		pmb->genpd_onecell_data.domains[e->id] = &pd->genpd;
 	}
 
 	err = of_genpd_add_provider_onecell(dev->of_node, &pmb->genpd_onecell_data);
 	if (err) {
 		dev_err(dev, "failed to add genpd provider: %d\n", err);
-		return err;
+		goto err_remove;
 	}
 
 	return 0;
+
+err_remove:
+	for (e = pmb->data->domains; e->name; e++)
+		if (pmb->genpd_onecell_data.domains[e->id])
+			pm_genpd_remove(pmb->genpd_onecell_data.domains[e->id]);
+
+	return err;
 }
 
 static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
@@ -365,6 +515,14 @@ static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
 	{ },
 };
 
+static const struct bcm_pmb_pd_data bcm_pmb_bcm47622_domains[] = {
+	{ .name = "wlan0", .id = BCM_PMB_WLAN0, .bus = 0, .device = 5, .num_devices = 3,
+	  .always_on = true, },
+	{ .name = "wlan1", .id = BCM_PMB_WLAN1, .bus = 0, .device = 8, .num_devices = 3,
+	  .always_on = true, },
+	{ },
+};
+
 static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_domains[] = {
 	{ .name = "sata", .id = BCM_PMB_SATA, .bus = 0, .device = 3, },
 	{ },
@@ -379,6 +537,15 @@ static const struct bcm_pmb_data bcm_pmb_bcm4908_data = {
 	.sr_control = BPCM_SR_CONTROL,
 };
 
+static const struct bcm_pmb_data bcm_pmb_bcm47622_data = {
+	.domains = bcm_pmb_bcm47622_domains,
+	.read = bcm_pmb_pmc3_read,
+	.write = bcm_pmb_pmc3_write,
+	.zone0 = BPCM_PMC3_ZONE0,
+	.zone_size = BPCM_PMC3_ZONE_SIZE,
+	.sr_control = BPCM_PMC3_SR_CONTROL,
+};
+
 static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 	.domains = bcm_pmb_bcm63138_domains,
 	.read = bcm_pmb_legacy_read,
@@ -390,6 +557,7 @@ static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 
 static const struct of_device_id bcm_pmb_of_match[] = {
 	{ .compatible = "brcm,bcm4908-pmb", .data = &bcm_pmb_bcm4908_data, },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm_pmb_bcm47622_data, },
 	{ .compatible = "brcm,bcm63138-pmb", .data = &bcm_pmb_bcm63138_data, },
 	{ },
 };
-- 
2.56.1

