Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161665;
	b=I/siKAlHgutryvuD8nvlArh25iGos7eMbuFmqRYdsgxEYvHaj4jZyTOlLIxVRhsXepix
	 EU1SPzhnHULoetD4Dz7tLI7pIEv6FBc0amtuycXNtjwFSllDUYiGGmrUAbEpwMiSiPazP
	 yAhDr+io38Bj0MSi5G3FtQF3xkjL+oVzpWC/OlIf85a1QLxW0Nom/2gZk0U+wo0xg3Lp8
	 QBIPfkvEsgbNH7yI3ZSYMCzo59d2UJpiZj43s3xFYlaLXFvQks9XZ2evgFl9FWUY8l0h4
	 fWU7ZDmxlI5tQHZ3W7UydVGyNeO8h4YIh6mnTonwMF/ez/d0AMxNcF56bkPZb84FrPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=b3HtReO8tEgxFNp683ZJRdCiHEphlV3dsCM8YqJUODIb97jmddvKifg4L30/lhGemEaI
	 XWO9KibquyiWlfM+S+4SGkoUIc/R2QlRq9QJlexLzJXxJ2bAPonQgr1+Oddd66Y/9+/Jf
	 noNTqVXaQCxCCxMumPCKPzRy6gVwZphsQ10AMN/R4nti4H50iD6u+v+rIoO30wPyF3E+S
	 Vl+ByUCV58YW7vfllCfp4/GHrGqsdaPH54BHmUg2A3/9StyfckHPKRhjIChVKxWcrxDiz
	 9CuT27rUZdlNTPKBlwiQNPQC2F3TF7/Ycmn40wZk3nXJn1hzb+xUv/6XSu0mMXDCrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oawnKX/a";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2739606A6A2
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2739606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oawnKX/a
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so314078766b.2
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161663; x=1797766463; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=oawnKX/an8W2RhrZAl7NTcBJSlKfN91Huqy8044i006UQN0CHjZFjK573ME39HZefu
         VLwFH5hl3vxQuVuKFP1hz5sXqgB9w+escrUibAgtJnj4n0II8+D35QNTqksBqzEB/Twj
         Yrqt8LU5g6NNSKPoSYQDI7K9LtAfuYjGMvegVC4GWMX6gN9Of6CbjXxWN9F9lcRlr4Tz
         zwVueb4P547IWg50C3LSQ0kZ0UmNOCPXSwRyAKRc9Ny1jB++GlIonOJzLAPvNpRmPYo/
         ueSeEcsushU4J8vz6GlW4GUsb78RbabycL6hH7uMwYMQpjdT5p5scRCiAwJ6N6m3Se1j
         SbPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161663; x=1797766463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=hF2rb+4JTwCzTMSacVwg6gdlPA5AkvJQbYKlA8qJlgnJ/j6Wb0CTQ29d/naPlIXEvs
         ObJZjTOVXeyx1x+kF6xMemRjtETFZA3zJ8K/DFJM6F78sWbVs5IoFFk/aC2JggDOWdzC
         a4FcG2MqMcjxzaueNT/nBqtRub1nQ72gS3OY8LKfwU6Uz8tVhKeXJoMwgiJmU0svCeVC
         Lmjf3TRSKbAo6g+UOl/D5X8OaJQiKZDdHJ86qK2PpoYTyQXPWteVWub0zlExBalae39d
         cwGMlJHKheaisqjX0xsO7NNvIaY1KmqZoR/ou73CA1vb29jgD8uPIJ7XX9uhGJoFpZOk
         8LFw==
X-Forwarded-Encrypted: i=1; AL+hErGKyAIPCh1MbZBlz9wuCLeK6TLQ/UmLZYy0ygfeKNl9+6vmrrETDv2OCLMuvghhkQIxeRlADhg5LxM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/4oFEK6IOicAtBk1vjggxZqUtycVaFPeA30bKDLqFJXK7TFMvk
	WoqPyK9tf8EUm9H/7qFdYaJh/WawKErKUb8vTiwsJx3Wn3c2YI1TDTZD
X-Gm-Gg: AZFdTZd7LVGi9zaHd68YaziDlIWpfnsIclIu4NIPXp0XJ27eCDVojcNLjjkOq8sd8g2
	AH1rs2/cluNugeK0h1gKhszzFBSFwgOMZaxkBCJfaf/WlCBp2y9pzBXUmr+SVbI1WkJj/1C5VC0
	0RO9zQXa7tli/AKvA8+f3vPgpjp5m+tpLiV1lWcFGdWtY2TTj24eNnyjyt4bMzO/zBXDU3yMFXg
	67GbCxUWq25rsu7ldmYCARhcsOqzvqEPKgr6Hy6QW6EJyS6b+war86biaNaI/qYBoSKuxSDl7pn
	U3sX+wA3KsFNt72FJzvo2wY+JiYEz/2eoWyiT7O+SJHkHLopSovoKrnTxIBiLU5U/MzlLuuVT4g
	TUoome2/slzHTkRKSCWyUETa9AaMBkYMZ08jw6Cuk5sYjpRCyOlEyRI5ehb+seyP/T5MHD6R3Fc
	2AvcgYockKmfGNhxXZr3aGzY7yAndmvhuzuq2rm+ZUq+iTmdXnJsJwubTXwDWE9S1AFl1fxbP9j
	TNsZz2PST3Y6G7f41RN+O6L6BZ4xNocnYzwoqdm1ecsNShiDw2oHnbhXDueIAp7Y/qLbQUr1EBT
	rK8cJOIaT6rUSiWi/rDZDCJw2Zw/49kaawH2P0H3cNw3Mz8=
X-Received: by 2002:a17:907:6611:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c55eddf01e2mr229392866b.49.1797161662804;
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560180735asm55964766b.63.2026.12.13.03.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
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
Subject: [RFC PATCH 02/25] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Sun, 13 Dec 2026 12:33:37 +0100
Message-ID: <20261213113411.2139181-3-wafgo01@gmail.com>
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1

