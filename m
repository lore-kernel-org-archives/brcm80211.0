Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161677;
	b=qYi8aMZwfkVLl8IGwMUDzWLupf8TBndzA+ul2o1yYgXpov1bmB9taMXE3sNx2h4kNcJu
	 CrYI1OUfeKxxyJeIf3ki1XOQ+pJLMWIXqkgtKknuAHXSTWmDnhgm6d/MrqtnxjifGO66w
	 4IUJpoByXpDRkpv32Jo7G4o64gSv89fmHhg3xK2EA/4OYCEmJXLe5GOr2WcxN0ymyxfTf
	 2wdR9lyjiWGm7CrVRCkOWt0RIAqqkLg+KmaInqMw/OIV/tJakyBKOq1gDgHkoJypoyS1o
	 cryJ+Zf0xSluaHDK/2dcl2zaN72RZdgAEKqk9hl3847KdB51TNEAvor0HDs0mZKRLFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
	b=J+oInqnEdloZlVs66tTrWw+KKm+Wxkw+M7FU8lSjDAfhADgNrFqwPz2TPd+SynV81zDd
	 /oNyXsJ/TWbgq92bZYTcxX/Wr/SvKVs22T8uLpZhGOfm8WFw0mTzhjqDLzscYfgFJINcX
	 OnwABy3mxnadOj2upzR6ZsihYEaqQov4tTzXuzmdb7hXH8/x3DegYMxKs4MkgkPNB8J7h
	 UCgLQSsl9RiijkN7WM5SM0uXCKlBHCaMvVZXAqD0cfISkjxLu2jOx/puIIJebSDwCEXYg
	 cNYqG0H/H85Lo5pSms+DjM9qo7ZRKdIM0J9joffLfswXq06+KjedKDdtzGkKyZi0FhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x16oKnhj;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD52D60A3816
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD52D60A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x16oKnhj
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2672702a12.3
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161675; x=1797766475; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=x16oKnhjGI84JogNM1LgD1DoO03YDe3latRQg5y//oFybbLAQmr2TrsCvK7C2WtvxG
         kV4nEeOKIAv/qSHTB1WVf2HW0fpPatDlbx6lCG1o9dkN1us4+y8FZkdihLpopR2ZGqC3
         oqr9QoN7lNRN2Nv1J9ZqmmG4lBjBwK7rkxtQI42HuoZcEh4C5LjWWwk6fP8TjfUrJIm3
         V6RSSCdJDzTLZ7lkPQ38b8eozVP89tS15aYetCL6hH67rUP+0rMO5IHPQ6j/UPvXPAn9
         nFDZHeESk0cO5vC8X4T2/UAch1Vh0oXxoklbxrD5/gRdVqlTQRtL1FwnOno4E/X4P9z7
         J2tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161675; x=1797766475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=h5D8m9q3oE5wSkeGqzNU0fZPyXaibocMP3ywwrzt1kggOZeCKbJFxlobisSOMpPiRG
         FXccALXHgOL/+0parm1idqUuFaHZk6jRbNFaW66oKmks1o17jSVZkFTgUewYkyxo2khC
         p3wtv80R134w5f9qSPB5RP4mEEV67cWSZpOjUR1LSHeVu9tq6b5kUQUhOVaIIvXxiZft
         3SO7AS2NTEXH4Jv578Lhw5IJqRzZBvsjPV4AAiwkVuS5trydbK089KPIZ5FuqOcp6b62
         df3EiiDTCypYznuL556icS47X/1olZMC9A2fSFYjkZhN33kqR39KrfU+poEkJjY8rA4z
         U+iw==
X-Forwarded-Encrypted: i=1; AL+hErH2UwtUC29dsyvFAYGnOMV/mKNDD70gkmgymJ7Pd1foggWMojEmeUzi76MSsi5DFmXAMef6rBfI0Os=@lists.linux.dev
X-Gm-Message-State: AB4q+uFTBXTY5wjs4cCyg0IKuRp4BM3DiZp4FOZzXBPtefnGRW2n5ar6
	DVrbJlxs5R+Zavh6dMgbg3bhttaIOh+n24e9rgNlPl8mZs/hjGrWPfoy8L27oiPN
X-Gm-Gg: AZFdTZe7tDmP7TgEoopYQbTOIOMDQflFgEiYVW9cco80j9Am2qnyD5oGf7WeB/FDJ56
	xJeIV1PVXUkpT9vzlTPa0Z02C1OPlgkYM6W25RLAk9dzhz5q+82WlsgjYkPUyWL0jLviMB++mEh
	tOYUmb+3skGaOl3Z/ugr2TdbYl3xQAeluU83rbxh3dW0yE9lXFBN6C7lCASEc5NUhXmfkOwsuGK
	3UxQk4Ely+AUhWFtzuGWokaUnx4/kniKXJ+YPAF/h5spnn5SzvJhkdTi5TMnirj0nQp9LTbpCrt
	bMh1ReFS4b9GqTNyDedYlZxRDhp/hEntz6nx02YyDaF8DVjp93lHP1ficOXiTDeVFd80u+w798/
	BKW07xuwZMpGCjkVusZSfcOQC5qyl5wgn8TmLEQmYLyOAcSwmFEpSR5Hte3eRRQsgqsTtQ+VSPc
	e4LKN2VRVuUrqd3lGFyGusTVBxeeXSUrwSQQpMTshXAdW2jzEc3g9kJ/1K48/XP2rdt6QDXjv5a
	7zQ4YIz3b+BySEF/hgGQ5hibwABNZypSf9KGvVTUes1GPWMzBl41CF8uITF34yCzndg6SzSFq4e
	PSKatG7I0cLLk6pkLU6v988Rog==
X-Received: by 2002:a05:6402:4504:b0:6bc:ab23:6f79 with SMTP id 4fb4d7f45d1cf-6c3c3abc80dmr1455697a12.5.1797161675091;
        Sun, 13 Dec 2026 03:34:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm1031457a12.31.2026.12.13.03.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:34 -0800 (PST)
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
Subject: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Date: Sun, 13 Dec 2026 12:33:46 +0100
Message-ID: <20261213113411.2139181-12-wafgo01@gmail.com>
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

The d11 core on the BCM47622 WLAN bus has two master wrappers. The
vendor driver puts both into reset and takes them out again, the
second one first. bcma only knew the first one.

Remember the second master wrapper, map it on the BCM47622 WLAN bus
and handle it in bcma_core_enable() and bcma_core_disable().

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c       | 70 +++++++++++++++++++++++++++++----------
 drivers/bcma/main.c       |  2 ++
 drivers/bcma/scan.c       | 18 ++++++++++
 include/linux/bcma/bcma.h |  2 ++
 4 files changed, 74 insertions(+), 18 deletions(-)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 37a5ffe673d5..1cda615a5a21 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -9,14 +9,30 @@
 #include <linux/export.h>
 #include <linux/bcma/bcma.h>
 
-static bool bcma_core_wait_value(struct bcma_device *core, u16 reg, u32 mask,
-				 u32 value, int timeout)
+static u32 bcma_wrap_read32(struct bcma_device *core, bool second, u16 offset)
+{
+	if (second)
+		return readl(core->io_wrap2 + offset);
+	return bcma_aread32(core, offset);
+}
+
+static void bcma_wrap_write32(struct bcma_device *core, bool second,
+			      u16 offset, u32 value)
+{
+	if (second)
+		writel(value, core->io_wrap2 + offset);
+	else
+		bcma_awrite32(core, offset, value);
+}
+
+static bool bcma_core_wait_value(struct bcma_device *core, bool second,
+				 u16 reg, u32 mask, u32 value, int timeout)
 {
 	unsigned long deadline = jiffies + timeout;
 	u32 val;
 
 	do {
-		val = bcma_aread32(core, reg);
+		val = bcma_wrap_read32(core, second, reg);
 		if ((val & mask) == value)
 			return true;
 		cpu_relax();
@@ -39,37 +55,55 @@ bool bcma_core_is_enabled(struct bcma_device *core)
 }
 EXPORT_SYMBOL_GPL(bcma_core_is_enabled);
 
-void bcma_core_disable(struct bcma_device *core, u32 flags)
+static void bcma_core_disable_wrap(struct bcma_device *core, bool second,
+				   u32 flags)
 {
-	if (bcma_aread32(core, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
+	if (bcma_wrap_read32(core, second, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
 		return;
 
-	bcma_core_wait_value(core, BCMA_RESET_ST, ~0, 0, 300);
+	bcma_core_wait_value(core, second, BCMA_RESET_ST, ~0, 0, 300);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, flags);
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(10);
 }
+
+void bcma_core_disable(struct bcma_device *core, u32 flags)
+{
+	if (core->io_wrap2)
+		bcma_core_disable_wrap(core, true, flags);
+	bcma_core_disable_wrap(core, false, flags);
+}
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
-int bcma_core_enable(struct bcma_device *core, u32 flags)
+static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
+				  u32 flags)
 {
-	bcma_core_disable(core, flags);
+	bcma_core_disable_wrap(core, second, flags);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL,
+			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, 0);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
+}
+
+int bcma_core_enable(struct bcma_device *core, u32 flags)
+{
+	/* Like the vendor code: second wrapper first */
+	if (core->io_wrap2)
+		bcma_core_enable_wrap(core, true, flags);
+	bcma_core_enable_wrap(core, false, flags);
 
 	return 0;
 }
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 4b35604260b7..9b67b3db6ae0 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -123,6 +123,8 @@ static void bcma_release_core_dev(struct device *dev)
 		iounmap(core->io_addr);
 	if (core->io_wrap)
 		iounmap(core->io_wrap);
+	if (core->io_wrap2)
+		iounmap(core->io_wrap2);
 	kfree(core);
 }
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 7c4dbac4206d..70a037addedf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -185,6 +185,12 @@ static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
 			goto out;
 	}
 
+	if (core->wrap2) {
+		core->wrap2 = bcma_scan_xlate(bus, core->wrap2);
+		if (!core->wrap2)
+			goto out;
+	}
+
 	return 0;
 out:
 	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
@@ -446,6 +452,8 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 			} else {
 				if (i == 0 && j == 0)
 					core->wrap = tmp;
+				else if (i == 1 && j == 0)
+					core->wrap2 = tmp;
 			}
 		}
 	}
@@ -484,6 +492,16 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 				return -ENOMEM;
 			}
 		}
+		/* Only tested on the BCM47622 WLAN bus so far */
+		if (core->wrap2 && bus->embedded_wlan) {
+			core->io_wrap2 = ioremap(core->wrap2, BCMA_CORE_SIZE);
+			if (!core->io_wrap2) {
+				if (core->io_wrap)
+					iounmap(core->io_wrap);
+				iounmap(core->io_addr);
+				return -ENOMEM;
+			}
+		}
 	}
 	return 0;
 }
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 74ff88ef0bec..aa306df8a53d 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -281,9 +281,11 @@ struct bcma_device {
 	u32 addr;
 	u32 addr_s[8];
 	u32 wrap;
+	u32 wrap2;	/* second master wrapper, 0 if none */
 
 	void __iomem *io_addr;
 	void __iomem *io_wrap;
+	void __iomem *io_wrap2;
 
 	void *drvdata;
 	struct list_head list;
-- 
2.56.1

