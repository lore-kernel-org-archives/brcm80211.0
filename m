Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161675;
	b=ug7wxdssnpb6ABZboEPkUd1drk62O4IWskGN2S04NDeHxHNXhASjoR6D/0P1AkAg4FG0
	 wNd49JaGDpNWY8m+SrYLPoP65QizGDk7YK4XcgI71OV+jS91DDZ+uS+ZOBXVcVs1qZvg4
	 cE9kQXkNM09jOEnvC6UOX3sUu5Hu3QfFE9fvsZjUwz0HthcJoLFe/I53h86o4RVCy3REW
	 739pZ1H5TZid89ItKb9Uw0bLXbreqMxbLm5VOz6EGdGMwIicAt4avLpm7WjtUPVsRMS57
	 Ng1LYT4qWz01uxG7yuMg/XK1EJCPPsJ0QKCcfLkTTgqdLj8YuU7BZ1skFA/1uU/8m3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
	b=l8HOefFXne960UFoKyo8/GT8Nx2sa9d4X4h+lDCYMo2+XrZMyt2WwkV5IqFfZ2wQhvpL
	 +NPoIHGG2GcfQ8zRydjVggHwTvI1HIKWc/AhqwGkcKdE7B4jFcmx+mJ7Er+bHO23hL2pG
	 rEJYrsEt87Gc6fUl+hCUwHNxAv9pxeXr+w7NglgAp6schFwFEf1Tc89G2nOxi6DcoNfCQ
	 aNLrYSP8B6Fl0bk0w+2PERRaVKLGhvIaApWOin7jcxpEiLvixS0oDv+z5H/PLoCjxSQYt
	 2kifC3Lxe/WgBDR3uy++olu5sSiGAZpbCzdEMPuzbusnkCF7VYpa3HbUO5sYqCxNzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kxZUiO3/";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758AD60A3807
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758AD60A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxZUiO3/
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55410acdb0so330442066b.1
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161674; x=1797766474; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=kxZUiO3/MI9J/pS1IwS+KxiEz/gs1KvCkKvnsOFVwQAB6X3q840lhtgDzh2O1Zhx4R
         4YEykv/vK7Au7t2eeUoC1cATT3a0J4GM8OBVlmpL3AWolx+HYQFZVMxkvyGbBroH5Swu
         ZNgozlY9T8+hFJYssA6jZh9jQ7mzXIfw/Tyn8PRWkTX7gac5JdBOKi5sJPhDVbwD+WeE
         P33H7O9HHgvEQLsDBQs8uvo42r+vHMGGMi41suyn6hm+XYqjciPiZNKPkar1dYuxOvIE
         IxPZ+E/vocRYd3br4sk1cLS2AT6+IOGvj5TAGjtNkHzxAAtDGLA+qd1j+sYXOi+Cf2KX
         uopg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161674; x=1797766474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=HzBkLO/8Yzg43/dnhOO9T4w8yrhOP9ZtF16GnS2yvKNoS1PAujyLPdPXPRMD8OHNyQ
         drwIZtEAuA5V3cf+EF55AmBTPMGTEVVMolsQ8JHWrTKtVZqBi8TU8p4eFazEbNAQxYn1
         ucvGxwWnIZBNuX3yGkOXM9qDhtBSEOpG2hyXLVldzhWcCDWp4V5P8yRK2sCzItUZi1bT
         6MT9iq8Yc0DDyf2Iu5tsRDhBMszxH4VVOZPu+sZo+MY/fneA1CROnQFxfRGd8rhfKDUb
         nbRdlC9M7BqcnzRqy6UbIq82eDrl4tm5ZSLMuBIBGAnxAv/o0TTKGWOcEJUxWEg8TvWJ
         SbXA==
X-Forwarded-Encrypted: i=1; AL+hErEcACmb0jBh2dXNGZORJN2i0eIqW4I8uM9T0Sj6OixmR8jxt+KaVg7qcpbRSf3ZsHJz8OPqmWnlsx0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGFlCQOnQ4CE7PRSbHP1xCE5D3NqPAEkXrTRbe7dWpouNno5Hpx
	1FhMoIxGwCmkhaqO8nM6UbmPlTj2iNB3VT25F38i3L5Ldw8+JQlIz+VQ
X-Gm-Gg: AZFdTZc9rT2yGSAywcW39RTZrqL6yZmUpAwyuN3OHOx3CvBcNWIOcnvjjr20s2pz59N
	B6bjlk3ndyROFsSaVn6rWrrTE8MHHUq7sWV0sZwmpoNekP18HfG9krx+R6To3E4qRIkTCT+5oUB
	W+gTbupoC0pxS4pdo0ePdVauL1YJ3T38iJinfZNgxTym73u9sZHbd5t6BJuALXcgcH5jVhakw3q
	KtOgjbqe4hMADIst6qxZwADXHMeURh2IYODTGKwbuxOO8ETieLSenj48uzpbyrwou/nSqtCu7H8
	pQKbamRn2h3h+zhf/sSiglQgrdqnC4HxphyoUn3LmzhYI8ogJqOJfRDeq8S0HPBBUxiozjuMgNP
	L/5YN5trZfmtd4q3Jva/Hv0CXsq/4wEOWAwoqw6BZv1yF+OfNFSXwEvrmjPTkpGUss9g6WmvTxb
	WF1aKj7N3m5T5RZVHZKg4PvwxR0/cwnKGlx7b32avBV+UfMPdP6UwKtUhVy3g9UoFOLGwrTJqPJ
	nFm+yyMGx/WUIwXQyiq/jrrwyyqhrUF5RFnTBGPIoadWY9dR1z4lm1cUvec1oCA7QzE/aio25Xi
	XPTslpFVK2DHFyiq8YYwU3ci5nSTJMAEfcalKCqfbp1wq+g=
X-Received: by 2002:a17:907:519a:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c55f3841e88mr193809066b.6.1797161673623;
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f56sm58094366b.22.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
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
Subject: [RFC PATCH 10/25] bcma: Add BCM63178 chip ID
Date: Sun, 13 Dec 2026 12:33:45 +0100
Message-ID: <20261213113411.2139181-11-wafgo01@gmail.com>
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

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index 263ef6fa1d0f..9100783dca20 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1

