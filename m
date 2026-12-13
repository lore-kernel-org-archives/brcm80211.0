Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161683;
	b=5ChNvnpXj0opYcK4lKJDGQcgw46rVWRfUeJ93IFY22bX5j7QUPLyg60Nw/nwoXPdHErx
	 paFYGpXsuijgEJPiLa/H7GVvsyZF9tqgy6W+hTkFA9RMKn/Pc26mf5fa4WP+41fsBXMn1
	 P//hyNhuOs48WFR09nUPlaaymX29r2SNLN78zD1hS34gHkjBblIm3PoPcZBZbbAwNpTBV
	 dCxcPyRcQT/BxcJNVNIl0r+tXp6k97dVrQURvztaCQ0rmcLF6gFUT92ynenXGMzdrJz3r
	 FwcjIFf2cKRA96SgUQlb7v719MBUx/yAQXMRmC+01psdv8GV9JTA8rXHtgkZjshBBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
	b=IHV+8IStR3znaezMJUcFM08pundwQ//e8RKIm9Fiexr0EJFyzy5rs2NGaN6GE+mSM8W1
	 gnBbN2yy8NOr07XQw/q3BPNSVTZDhcac+MIdp48wzf8/WJnLwWL+buwuXL7e1DsNRycGC
	 ujgy9WU93X1u/vDFYiZs1HBD9F604nVcGlXNb5rPa4HBNqwIcDYzQIQGepXfup9H7mg0N
	 7wBUFKZKuKkOkvTzLZ+/QyzaTpxNOFdjhmxesQ9aXQQvfKNk4j03T3N+Et48kBVIhhqxC
	 NUG9/PIl3vumXg8ZT+k3QbMbywCwP4XlGksKDRx/SJCEySA614hylVzPZ42jU4i/jVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7rKACWP;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4914606A327
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4914606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7rKACWP
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5272b99fabso341203366b.2
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161681; x=1797766481; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=E7rKACWPqdQqRawV/TfHlYBQKlO6MX/V9li/NDNy7/ddKfuTeKn4CQPmBGmFafyyY0
         6ksR5djdOoh3cXIwDfIW4eAX8IUahzZmOpv6CJ9FdHfsb791kbKRDlywmTIXgFdwg3Uo
         k2iKZtNx0CDV7RnGpfAIqAgWJy5Fk7Frx+RJ6gisR5b9l1qG3+I/SIDJqlIJyK9Leio3
         lDieQ7jei8nffV5z6OFkYOiR2PTCV9y6C5wHVni9GYAvH+gH/p7VYlcbr1lFi4h+FMov
         wx2thA/Yv3ecBf5WLcZIPBPhOPsHxMLh0dMkR5zK/XPBuc6GMDk32Cs5NlmAO9th4LvH
         kvww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161681; x=1797766481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=eqF2y2EeRtBDLoQARyZD+fQBzDsxWJSzRRKmvigVjylZl+RworRD2snqpdNEK8ZFTz
         OOoU+Kf3LogmGNAesKsGezh4vh3kIdOPzgDiQeFvkWkKQk2QbiZes/N0hlwWuaKseKfq
         mpFhE8HMKkkSGo2fMGqc1UQ4qbieC/jf/d026HHpQkfKmw9iyuhghpeWufe8PLnLctX/
         3PMdMqrmEvLXF3UYGgHHV1FHmOwXvZcz2c312tIhsdbsmriBlWW+HPqfXbiHgoKbv+ii
         sj1swEZOOgxSzaBbdZZAW8y/Guz/QZoZ0uFc6mNOg9JOPF39UuBAeJbBwwm5ZD2uKu5V
         MX6Q==
X-Forwarded-Encrypted: i=1; AL+hErHs4pqQgKh5F8gOjH3zMmndjad8XATwS9M/3hvau4JrLgxXKLUiGudfrS1gi1ZYzgI+qrXhGfliI5E=@lists.linux.dev
X-Gm-Message-State: AB4q+uG3jB2tEz1U05fAKoSXuguRC1HNkjcHEG0qbvnudVJEiQOX2hSL
	HkHv8YQgKhKrLe17yqZiMOa5nlB+adsgF5w1sTLpsZGfiAuuw/94jZiy
X-Gm-Gg: AZFdTZfW/8oOQvIaGBUdTiMKcvEgJkUcLjRTLW0fcU+jODdZl5kBlgYzeyLyTF8szle
	CjUg9CrZXk2W9dJC/FiW++CY9mfdTX/VG6FqJiU93n+iN4rWtB5OnzRZUmWOrdWwsbYMLAqsKWg
	Af95V1KODxSd2WN+UIK8OZUPWA/vAK132E/Hn0XUyvpROmFNRJUn8PFQkx+SJHkXq584V0GmfIt
	xTqd/AK47/VEXsurcnj+BOfv09Fjk29oTpoj+kcSMbwMvXeek1delsEWSHK3QCZnuYIkXvNUUue
	uL+D9eC3WRcC0pH5H0W1478XZgdj5JNYWhD0I2tIfZid0TxfuQRXRboXn3oTkiwMPSR2yQtZaVu
	dQlW4Sckw565OYv2VP0Y5tke3t4xkn0KAmRRHC4UAZNskQhQW1t4CvYCcYSs5j5nQAJ84tGvl9i
	BhKOll7pQIvmltH86DVNRqEewMM0yAQV2Qu22WMjcnhuWOsmbp5lbivDuLyWfBxdO9DuNzjLK5L
	2BPg9E+gHk/2iOf+qV47mbq+AoWg+OPoJ9blVY7AD7kmv2dDgiHHSZRAuwBe79WSjvmm/s6CUPN
	t9iMNJXp7Balou65jrKWWNPo0Lzge+eG916Ijy5/e8vZefU4
X-Received: by 2002:a17:907:d8e:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55edda78c8mr221303166b.20.1797161681064;
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181bb60sm56431466b.87.2026.12.13.03.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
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
Subject: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Date: Sun, 13 Dec 2026 12:33:48 +0100
Message-ID: <20261213113411.2139181-14-wafgo01@gmail.com>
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

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index d42777b7df8f..069e5417e10c 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -170,6 +170,10 @@ struct bcma_host_soc_data {
 	bool embedded_wlan;
 };
 
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -296,6 +300,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1

