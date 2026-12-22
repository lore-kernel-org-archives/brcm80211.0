Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955705;
	b=eosEZIR7zBAhq5ETDpJLzLFzvYjhuIpRH/N/7s7i6QejFGvlJgPmfkGnZNoGe77k4ysW
	 GHkjknKsd/aNz9W4J8HXAwzFdbQgX7MBBe20Ch9blJWnIzYZA/FmXsvDhDpj5CO85pyWL
	 0C+xDeLp2bMsnkhw2FSs8Ad4sVp7rXIv4rGVmv3aDElvp0l0rRNZWMCt9RVbAb+3/u2+p
	 pOs5NXZHK09wJEAYCTNO92mbDHaqi3ckgqrP+LowEEMBYj2hMfx0M1rEJ9YHb8+GMxAqC
	 HOvaAEMD+U3jaR/Gg070UPAVXevyr1gm3gwi574TVOfKAlTrTr7owLrCZiTGDmn0MgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
	b=w535Pk5IMpVUfgKWkVVdxYmdM91eO2itrgSiYQ1A4fj3XHbsTZw4hoMsuXlKIs0MDDVm
	 lgAlfTAal0l+IQdZOUPUY6wGc3/SvQdqnod93YvpsQtvxqoWZiZYoY0qbMv8dSIIJzsgC
	 sP1w95SeRV7nJ8kMEextD4SvVsxaqeH9h+OFJAlIlzq6z1dFykRNFmFD5ZzTqQ/xemt6J
	 xI2Ov0HQFWPjD7wZ31J40zo+Y7i4KJNvWrLq2EgLRFOCPBVidTOizBLYzx36NehKe3YIn
	 00qW3Q3ThAQwpQcJriGVOpgJ9YeNT5vTOg6b2tFr1uQSjQgwnKnqoSZRzaMvyoxgy1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHahsLRD;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F666606A681
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F666606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHahsLRD
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso1067095a12.3
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955703; x=1798560503; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
        b=FHahsLRDfpq7gU8LkVDhXyo7rUcO9GOfzCct1IzZlP3+e77SSoUHaLXW3fv2CH5k5s
         /lWDbFj6BOeshxOYWKStyz+OfEQeYRg2ZLaWLqmDFc3teYwDsFqzilAfIOPS71KlqS+q
         A33IvIE70JfAGqDR2RZ4WwvNFS8EuvwPg24m7OnGuuOUMHlkFE1wZ5+GpwK9rHKJEVW3
         3J3w9NLjCksO/aAKj4SMh8RK14gE8AORT3TEtSWi5LZWw0H3+kyQLRdjtz1gDtDChwhK
         ZpUZ7cx58qr+8+aJgUm7ojLKYHBygGRpPlzUoQjT6ydvpLOPIJrprvMrBXeC5M1UfBWH
         /NuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955703; x=1798560503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
        b=e+WHo6eBWrSAe9VN/IJhM3UdMMsn7h9pJzglktxc+UAiknZJIVnBwHkkEdAh7YTBqP
         n2opSRKP5aOPGGk2g44Kuzm2ZtYJPyugdz9xR5KxkeuUsPJrA+N3K7o84URNhPusrvzB
         lhBz6rPnjpipEUIb+JyX0kH48wr01q9DveHdKu1Emv5Q1f41nAh7rGw0kjETkGjldGNy
         mvw0RUSldO2HcSwJQV7jwhXbr9SoGaIy2neBH7R4QU2xODGZ/2mdJ1aARbAaIqENsr05
         t0xk28BgiOnLZOhxH6SxlvtU5QPUIzpLN3K4kaCLudeOVwK9eQbAFpEIf2MxTSjmvZFW
         cRAw==
X-Forwarded-Encrypted: i=1; AL+hErFG1hqzjxvrGbrTQkQnTHYCgh0epg4zhrpF9Y4nksYsPCMBtKG9/byQYZtgelQ7yrGZUtlSZpG+c9I=@lists.linux.dev
X-Gm-Message-State: AB4q+uFDIlL+GOHFTWb57EABlkyO6isPGKfcApW2wIyZ1BUMqLw73hD/
	qN23ZCyd0ciirsi9hjApMeXvAxgW1kA3RKs2x1pC6BT2auIqn0hQOF14
X-Gm-Gg: AZFdTZehXfsotbuYLmI/jLTEpF9bYFRE8gbvzL7JzVoDz0fjoHcHeM8KLfSEVAK835/
	6UMZkH2I8v2AVPC68NVvPnDRPpSJuM20I0OS8C0nrsI5PWm6vL0s+mFkNI+u3E365YvxjidxRu0
	i2iNwf1yRyFpebeklrBqB1+8Ptus6Qr6maf644/rGi+im7U2EukctOE5T3ouwS+H28yWUTWNVKv
	+G6c489578FTsMj6LUtrkqx2UIRSrQ3M3zxQR/zU1lVDJS/wS0VEYubvj15e774I2CU9ecjo0uo
	/R/5yCH2b7/tfvuie2undSwWtdFPg1qaV3CInJgDSRB5M211GuG0jQql7YBTj1RzvYH/bLgaHNa
	pdnTyHpb6xQIA6TatzzcdfKbKmq11g8vMI0M9k/n4IjYEn8+tvR8YAL7uxO6Xz1ENoyiB/KJ+q9
	zqc6GTDTCWnWaFzTpfdXFJWJXwGRdf3drNu4BxJLwvhycr7c0MQsU+9+Sz2H3z+f6Gu4afgmS3g
	zJ4lFiFC5n21pm7NI3eYHBMpjbA2b7mmLyOgH3dl45hO+3T7c+T8ruC2mtQ33edVRV8JmhdvDOn
	H0QmBaFAYjnEZFK2SgbOHTNCE/F6U4oCVzTgpK65JM4lx7iFGZ0Y7MJloGpjm6TWOd+W3RLjTp1
	r
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr1458592a12.18.1797955703313;
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 02/13] wifi: brcmfmac: chip: add the BCM43684
Date: Tue, 22 Dec 2026 17:08:05 +0100
Message-ID: <20261222160816.946121-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The BCM43684 is a 4x4 802.11ax chip for routers. The TP-Link Archer
AX6000 v1, for example, has two of them.

The backplane addresses of its cores start at 0x28000000 instead of
0x18000000, and its RAM starts at 0. The RAM has 28 banks of 256 KiB, 7 MiB
in total, which is more than the 4 MiB the driver accepts. Add the ids and
both addresses, and raise the limit to 8 MiB.

The PCI device id is the chip number, 43684 is 0xaaa4. It goes into the
device table when the rest of the support is in place.

The two addresses are in siutils.c and sbchipc.h of Broadcom's DHD driver,
which are under the ISC license.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/chip.c   | 11 +++++++++--
 .../wireless/broadcom/brcm80211/include/brcm_hw_ids.h |  2 ++
 drivers/net/wireless/broadcom/brcm80211/include/soc.h |  1 +
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
index 411188010f67..96065fb93a85 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
@@ -91,7 +91,7 @@
 #define BCM4329_CORE_ARM_BASE		0x18002000
 
 /* Max possibly supported memory size (limited by IO mapped memory) */
-#define BRCMF_CHIP_MAX_MEMSIZE		(4 * 1024 * 1024)
+#define BRCMF_CHIP_MAX_MEMSIZE		(8 * 1024 * 1024)
 
 #define CORE_SB(base, field) \
 		(base + SBCONFIGOFF + offsetof(struct sbconfig, field))
@@ -756,6 +756,8 @@ static u32 brcmf_chip_tcm_rambase(struct brcmf_chip_priv *ci)
 	case BRCM_CC_4355_CHIP_ID:
 	case BRCM_CC_4359_CHIP_ID:
 		return (ci->pub.chiprev < 9) ? 0x180000 : 0x160000;
+	case BRCM_CC_43684_CHIP_ID:
+		return 0;
 	case BRCM_CC_4364_CHIP_ID:
 	case CY_CC_4373_CHIP_ID:
 		return 0x160000;
@@ -985,7 +987,12 @@ int brcmf_chip_dmp_erom_scan(struct brcmf_chip_priv *ci)
 
 u32 brcmf_chip_enum_base(u16 devid)
 {
-	return SI_ENUM_BASE_DEFAULT;
+	switch (devid) {
+	case BRCM_PCIE_43684_DEVICE_ID:
+		return SI_ENUM_BASE_43684;
+	default:
+		return SI_ENUM_BASE_DEFAULT;
+	}
 }
 
 static int brcmf_chip_recognition(struct brcmf_chip_priv *ci)
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index f749337a0694..bbc5db6abb70 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -51,6 +51,7 @@
 #define BRCM_CC_4366_CHIP_ID		0x4366
 #define BRCM_CC_43664_CHIP_ID		43664
 #define BRCM_CC_43666_CHIP_ID		43666
+#define BRCM_CC_43684_CHIP_ID		43684
 #define BRCM_CC_4371_CHIP_ID		0x4371
 #define BRCM_CC_43751_CHIP_ID		43751
 #define BRCM_CC_43752_CHIP_ID		43752
@@ -95,6 +96,7 @@
 #define BRCM_PCIE_4366_2G_DEVICE_ID	0x43c4
 #define BRCM_PCIE_4366_5G_DEVICE_ID	0x43c5
 #define BRCM_PCIE_4371_DEVICE_ID	0x440d
+#define BRCM_PCIE_43684_DEVICE_ID	0xaaa4
 #define BRCM_PCIE_43596_DEVICE_ID	0x4415
 #define BRCM_PCIE_43752_DEVICE_ID	0x449d
 #define BRCM_PCIE_4377_DEVICE_ID	0x4488
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/soc.h b/drivers/net/wireless/broadcom/brcm80211/include/soc.h
index 824921191366..77c7acb253ff 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/soc.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/soc.h
@@ -7,6 +7,7 @@
 #define	_BRCM_SOC_H
 
 #define SI_ENUM_BASE_DEFAULT	0x18000000
+#define SI_ENUM_BASE_43684	0x28000000
 
 /* Common core control flags */
 #define	SICF_BIST_EN		0x8000
-- 
2.56.1

