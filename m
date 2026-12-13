Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161667;
	b=ce+fXeUaZil3QmXcq60dQjr95qelSiK64BpoTuu96fJqy0ghbYB1keJ4T4P37pV8YPLb
	 1Jg+inUd3UcZ/7KAH5hwSdk1pAuDydeNUH/PRfCqLR3NDbDwj2LN2t4o0JRp200mFdfeb
	 c0NKn3Y8N1byDjrdPxs7SCdNQZFAvep4oDy1y+mAqhOBvMvX/yPC6TJiRY1gapsodZJqW
	 H/ZvxhivHv6Ba1kJ32PLAqgCGqdyLZ2HKyA1FCmcAroAPHNwhucPyCcpZnRVK8tmZe4bY
	 pepKUgiDkUOePrOKXFc7geLAG4ZSEp8uzeRZIsKI/VyXIjvU8UoEUe835ZrOzlbX8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
	b=LypSSV2AoQB2Tf+HKzVuafdY7qFiWNcO7DRnMkGmFFnwLSZwjvPV7ieqnWBlJdMADhYT
	 FdXzFZYIsPRjSchfQwhjYDcA68C8dFnZpEC+bofVFL2IJ2OWy545emCUAhj1llZ+bk/GC
	 ry7jEa75gH0fXdsjQEZwoITuEjDvzXfziXjtcqvL16saefwgxo5HmO+VVN+9FvuPQE8J8
	 GFZUZep8v8yjrJs0Ui8g3fonWpuo8sgVUueDXcEuoWFz5pDyyZ9j8F28oB6GMcqYggb9O
	 Ot0tYrVEz6h8G0O8HgXGX142nuoqkAJd230n2LJT+srYrAgRrtc3Qm1H8iFzcuMNEIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYTXA+IQ;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DFB60A2604
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DFB60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYTXA+IQ
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2500141a12.1
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161666; x=1797766466; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
        b=iYTXA+IQyanwZ3F98YaeZop5jiL3Zv7jaUPLkMg2AkI2prnQWmNRtMN5b5OxAVepCa
         Zj0HB+bdnxzDzzuojWGQBYg0U1/Qv8/Q47Rv46KqOXHGYY7xl5rgfeJGXWkeCgN8IGlc
         DRFKV8YOn5jSdUagieQTBQYV5KPGFjXZyM2Oqi0Cz0EIn3BkikIISePVo35v6VRzokl7
         NmH66y5fgeb2Zfk9X9+zn7cA1+Fy0qE9z6D/JCECJ+mmxKo3Q3t8XysDJfMI3YPibadr
         SBVWA3k3DlIJ9KImRlBGcKrXPUAD7qOLJ3oFY4DtwG3Aaa00cZuotl9QOkQL1e+c2VaV
         o2rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161666; x=1797766466;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
        b=ECnh/agcBcaulJIP8tA+zbLqfCnZG1d4q5JVps1UGEjZ8gOmCIpMDopF3Jj44PWSSh
         LSnoFKSnYhhSH9DNObo4LhTp1FrqUa89jRAGBqDxHzkpD9RPyoZOyyg/3DNJf/XQULXr
         ZrQx3WUXS/SLES4lUJnzR2v0JLLtrFixtEeKvfu1qHbD1ykYnuNdSvW0GmnXL1ajEwPF
         5NUqrW+Kn1MgH5ZY7uSzcOu17OHNerRgy4eOlJ/0Am2wiMxlutEF5mX5NXQ3bw6FvTFT
         ktHEsQ7rIVqeuUFL21FOhjAOb95cddhByN/ngjSNKMc2Zypw1JFXjrZ2l5+/5LiPqmD1
         eizA==
X-Forwarded-Encrypted: i=1; AL+hErFCH8qtVq8QHNvCCjHJIrBlMJwG+R1iqPTvS+WTykJpBBHUZGpLF07wEUtAOyDqrYyHN8WCzyRqoaE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGh6Gd7nZ8/hnlfSYzKVWFSqIzutdYMrb91GLSUtOilq0pnxic2
	Kh99H1TuNp9PW+cHr9/vCiiVH8lErxl+T1w2RfxSSkxu/sUQkNVznAQO
X-Gm-Gg: AZFdTZdcZpsyWELOM/puCbIysUXfct064wLUmvW5EWGff0zgdc0r87TwfPMFmS+Vo4y
	LWu+AUznGCk6m4IhKewM57Qfw0lKlV5CfsqQpfmZwrouerfp06Eq3BZU6/kzunr83RnQEOZ7+0f
	X/Vqo2hdTB9/ZHqbPZKLtoLkSjl39d+/Aljjhl5VbW8PbCqCTeZKRgMZ4FIUrv3h/1QzhPACWvD
	kcgdhae3FjC50GYnkeFwrRbQJHMLrNijt/tjTxMOd9veJCGUvKLiOQeQYmA21pAYba+HqP6AJXf
	gwZpwZWjS5wf/NxGlEZX6/n70wPB/cVU6AOGdW84NRIbZSQc++TEA6Y0F1L5lWEoJabDve4ddmL
	0gSM8vRtxvmXDzEdztlhkUH9DCN4zqWQYV43AkDblQ6NvgwhVaREaWqE3GlIgdHuyBmoHE8AKaz
	Be5bb2WgyAzKRYIpR05tb8Lj9BETFd2zEv0aBYSKK/V1CG9DA3qBT7OHtbvBfiZYgEhaFa9dBVu
	TRuhGqC8uYDV19AKDvEgvz5EaDYGRm4zbgW5R660yB9uEJBMeml/k6jZAnkxQnlNdVgy1dcaoFr
	6eBqY6QwPd65pIDlVMCBGwBNKw==
X-Received: by 2002:a05:6402:1f87:b0:6bd:304b:8cbe with SMTP id 4fb4d7f45d1cf-6c36c5708a3mr1810524a12.22.1797161665691;
        Sun, 13 Dec 2026 03:34:25 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d533093sm1010559a12.17.2026.12.13.03.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:25 -0800 (PST)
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
Subject: [RFC PATCH 04/25] dt-bindings: bus: Convert brcm,bus-axi to DT schema
Date: Sun, 13 Dec 2026 12:33:39 +0100
Message-ID: <20261213113411.2139181-5-wafgo01@gmail.com>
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

Convert the Broadcom AXI (bcma) bus binding to DT schema. I also
fixed the example, which had a stray semicolon in interrupt-map, and
added the missing node for the GIC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 ---------
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 102 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 3 files changed, 103 insertions(+), 53 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt b/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
deleted file mode 100644
index edd44d802139..000000000000
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
+++ /dev/null
@@ -1,53 +0,0 @@
-Driver for ARM AXI Bus with Broadcom Plugins (bcma)
-
-Required properties:
-
-- compatible : brcm,bus-axi
-
-- reg : iomem address range of chipcommon core
-
-The cores on the AXI bus are automatically detected by bcma with the
-memory ranges they are using and they get registered afterwards.
-Automatic detection of the IRQ number is not working on
-BCM47xx/BCM53xx ARM SoCs. To assign IRQ numbers to the cores, provide
-them manually through device tree. Use an interrupt-map to specify the
-IRQ used by the devices on the bus. The first address is just an index,
-because we do not have any special register.
-
-The top-level axi bus may contain children representing attached cores
-(devices). This is needed since some hardware details can't be auto
-detected (e.g. IRQ numbers). Also some of the cores may be responsible
-for extra things, e.g. ChipCommon providing access to the GPIO chip.
-
-Example:
-
-	axi@18000000 {
-		compatible = "brcm,bus-axi";
-		reg = <0x18000000 0x1000>;
-		ranges = <0x00000000 0x18000000 0x00100000>;
-		#address-cells = <1>;
-		#size-cells = <1>;
-		#interrupt-cells = <1>;
-		interrupt-map-mask = <0x000fffff 0xffff>;
-		interrupt-map =
-			/* Ethernet Controller 0 */
-			<0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
-
-			/* Ethernet Controller 1 */
-			<0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>;
-
-			/* PCIe Controller 0 */
-			<0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
-
-		chipcommon {
-			reg = <0x00000000 0x1000>;
-
-			gpio-controller;
-			#gpio-cells = <2>;
-		};
-	};
diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
new file mode 100644
index 000000000000..14a59b4828b6
--- /dev/null
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/bus/brcm,bus-axi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom AMBA AXI bus with Broadcom plugins (BCMA)
+
+maintainers:
+  - Rafał Miłecki <rafal@milecki.pl>
+
+description: |
+  The cores on the AXI bus are automatically detected by bcma with the
+  memory ranges they are using and they get registered afterwards.
+
+  Automatic detection of the IRQ number is not working on BCM47xx/BCM53xx
+  ARM SoCs. To assign IRQ numbers to the cores, provide them manually
+  through device tree. Use an interrupt-map to specify the IRQ used by the
+  devices on the bus. The first address is just an index, because we do not
+  have any special register.
+
+  The top-level axi bus may contain children representing attached cores
+  (devices). This is needed since some hardware details can't be auto
+  detected (e.g. IRQ numbers). Also some of the cores may be responsible
+  for extra things, e.g. ChipCommon providing access to the GPIO chip.
+
+properties:
+  compatible:
+    const: brcm,bus-axi
+
+  reg:
+    description: ChipCommon core registers
+    maxItems: 1
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  "#interrupt-cells":
+    const: 1
+
+  interrupt-map: true
+
+  interrupt-map-mask: true
+
+patternProperties:
+  "@[0-9a-f]+$":
+    type: object
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gic: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    axi@18000000 {
+        compatible = "brcm,bus-axi";
+        reg = <0x18000000 0x1000>;
+        ranges = <0x00000000 0x18000000 0x00100000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x000fffff 0xffff>;
+        interrupt-map =
+            /* Ethernet Controller 0 */
+            <0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* Ethernet Controller 1 */
+            <0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* PCIe Controller 0 */
+            <0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+
+        chipcommon@0 {
+            reg = <0x00000000 0x1000>;
+            gpio-controller;
+            #gpio-cells = <2>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..9ce38a52a838 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5716,6 +5716,7 @@ BROADCOM SPECIFIC AMBA DRIVER (BCMA)
 M:	Rafał Miłecki <zajec5@gmail.com>
 L:	linux-wireless@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
 F:	drivers/bcma/
 F:	include/linux/bcma/
 
-- 
2.56.1

