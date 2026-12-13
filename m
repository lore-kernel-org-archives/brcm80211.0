Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161669;
	b=tZYgds9kjmlJZ4r/LET8QPvauE9ELQyVveYhXdof73RXr7re5PYAZ2SnxJJYugTce4C2
	 6bqwXEnkywxh566hPy/+oSkrE10BRZSliCRRaqr7cqHi9v3mn9a09OQ54B0xpmhMORc2T
	 uUdC4kekq3lCN3l/itnvqQAOujvtEkVbbSiGfm2eX0Sfl9xhJgTX20D6Q02mL1564uX/B
	 QIHGLTSTSe5WBJoysF+n75YRhSfuqcE7I85Yq0/XZA/H7nCdHsylCuBWRDgjOXlYQ01EB
	 jdBq4i72Y2hheKspVXw0UdQp+OPP+QK2gUPamvvi/RD0T0zYp5Le5USRGk9fxLg8UQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
	b=kr2TiEPh4k84JR75+IlSl5gpUnKVQqTWsySFb2CePhefrjGfCpMe2Vc7QjVLWWZyG+95
	 k0eUq5HyjAFrhAfa3QtK6wkcFwoy7NvsTDKNqt0LRe0YOKtSWyryF2qfoTuxbV9Yr9INo
	 MIscCWRIGKM/5dJB8KAssy3H+e4lVq/SY2rITFtQgor2MLCBqMLn7ECj2vL6xWnbra+A0
	 7xSldmo5Ous7hS4dToKGbCvY91vJJFBEC3Vu4Gir25A3GxjEuwAO8PWEI3KbgRgObnTD2
	 peRfIzbac0FlErH66F8HgVfGbXxtcxqCdIrnMq4+gMpNXUpEOvs3o8avt1KkgozRTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DwKwrw/X";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEDF60A2618
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEDF60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwKwrw/X
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2869697a12.1
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161667; x=1797766467; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=DwKwrw/XXPqjUyJUMicbavqLTJOpRwpo1nNy47lDn14pfzEJ5IsxXIlGOzAB9GWa3h
         LIZduZOgUiFY7SQDr4H9V+sLLCIDwGtnrOCqR3OpGyXzpFwbHFVGPRoZ9B4n01W0ZGSS
         uVbK22rTek6IJTH4SgzM+otBUz+xmVpbzmAg0DnrCrQDj5A5vYoYaxRHHvJiGGAZfzgj
         nU9kMNyHEgtKx/ZNsdafdMFnd1pJ9px2Pu6n29cEtFck2t6CefApF7uhkcHGZ30UWmYC
         +FFecX5iuTQpTOXGa9XINVaqnhkJPLRc+jI35zr/xNkpSJxMhxE53/40Ojdis9vFMnGF
         9Bwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161667; x=1797766467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=y0DQKH36l7nHOKLaJKByh7WkoqnQQZcJa2eQmQBHOLGle8VNJTtTFZQ+cgoI8v/oWU
         CqTvFsdNEmJmznEknKb5VJxUClPu9jId03WN5UNg30LtPTQY990x6SPZAO2xJn+weqYQ
         zriR1wYeDi70ZFe+gXTWS5ZldEc/FTNx6o4c//zvf6G1KWElxFwsROcYNTR3hrzjxgIF
         wXk3NJCPnH5zxPCbDvzROTfEbKF9XNomntdQ6fQ9gMPQmhiSy9ZMlSJo7bZi3cN105SL
         xrftnBt1lrD7kunWNx9t8qEXqun0PtF6jKvV/OqRI+J9bpbJXPBiwjHFEmundHfauV3h
         0ydw==
X-Forwarded-Encrypted: i=1; AL+hErFBddQJfJEvitTebvfCIfyNpBtdvKyYtYuqVUAQohMOxnZK9OMAWF/CQ4O7GE12fj17YC/1N6vdfws=@lists.linux.dev
X-Gm-Message-State: AB4q+uHPOab2XbarQn5OF0XNFD5WDxtdzfW9Hk23dHin/VxJc7sCW2Uw
	1VLGvia/5pL7NTSQ0zRDUuBmuMcbCTGKkD6HFa2pEdbiaHvL1hBANyOn
X-Gm-Gg: AZFdTZdb1WaN5dxTs4YPdY/XwJk4DcW9mwhUSHRch1ec47QKWMHU9MQJ2qwRE0RhIQr
	lx/ZTob7wT64vyc91c7C4L6chvwHRfyXdH9ptSlXBvE5I10ywiPEUddNpZnpTqTkSr09o8Ano0e
	dbGgPF/RX+zU6J1IeWOrq4WyOTVN7uYSpr0QiSDOjHFA8Va9jOAsjFI4XylNnvnYl1ZeL68FzlQ
	N+RCczq/qCR6XtegaQko8RF+iaS7W4JJi2+4XtrKAzCUAeQVNrBrofga/iVm7D9Yqx8WZUbVYkm
	j6jelXuSaD/Ttqwcnamom7e+4svsGJETgGvQigCx5PypDIOSk/ntupyEfqBi8T332Wg7p6BzCjr
	EvShT2k5NhZPTfoElwqpiAH9TJZK/tF0yp/2yGqTqYOTEVbqxfGk+447lfUIeoDmkmRpuK0Eayq
	xBqq+tpLjVzRu/zr3NlaDL0u81p7/DIHg2iNrC4ABbb+yboSHA9Kdyym1zLGhPI9DHZlmbCrcpS
	UOX1EZwjcyPZID1l2FBGSLNQk3PwrK4be4m5PSXTIDaQkiZAm8OglDf6d3TaLHSl7/mntIz3aKA
	Vz+PU5ASAdjJsC9/vX+x571VpQ==
X-Received: by 2002:a05:6402:2351:b0:6c3:a4be:d6f1 with SMTP id 4fb4d7f45d1cf-6c3c78ed8ebmr1429305a12.26.1797161667073;
        Sun, 13 Dec 2026 03:34:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1dcsm992329a12.7.2026.12.13.03.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:26 -0800 (PST)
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
Subject: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Sun, 13 Dec 2026 12:33:40 +0100
Message-ID: <20261213113411.2139181-6-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a small AXI bus with
its own ChipCommon, enumeration ROM and power domain. The ROM uses
internal bus addresses, so ranges is needed to map them.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index 14a59b4828b6..6aea7898e817 100644
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -26,7 +26,9 @@ description: |
 
 properties:
   compatible:
-    const: brcm,bus-axi
+    enum:
+      - brcm,bus-axi
+      - brcm,bcm47622-wlan-axi
 
   reg:
     description: ChipCommon core registers
@@ -47,6 +49,9 @@ properties:
 
   interrupt-map-mask: true
 
+  power-domains:
+    maxItems: 1
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object
@@ -57,6 +62,30 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-wlan-axi
+    then:
+      description:
+        WLAN subsystem inside the BCM47622 SoC. The enumeration ROM uses
+        addresses of the internal bus. The first entry of ranges maps
+        them into the CPU address space.
+      properties:
+        ranges:
+          maxItems: 1
+      required:
+        - ranges
+        - power-domains
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -100,3 +129,33 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/soc/bcm-pmb.h>
+
+    gic1: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    pmb: power-controller@80320100 {
+        compatible = "brcm,bcm47622-pmb";
+        reg = <0x80320100 0x20>;
+        #power-domain-cells = <1>;
+    };
+
+    axi@85000000 {
+        compatible = "brcm,bcm47622-wlan-axi";
+        reg = <0x85000000 0x1000>;
+        ranges = <0x84000000 0x85000000 0x1000000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x00ffffff 0>;
+        interrupt-map = <0x00001000 0 &gic1 GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pmb BCM_PMB_WLAN0>;
+    };
-- 
2.56.1

