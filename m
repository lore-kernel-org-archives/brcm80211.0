Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175728;
	b=hNJ8H/mQUq29X+8OB63hXbOzp5tk89CKOMO2drVFCdqELyUgFRFQTRWyCd4dBmow6UJF
	 OJnLFaaKEWw+I7MIQapRdBjy8sQuXAye+SRF0MMVlm8XIN8LBFvgVq7eryaGKrHHNpUo0
	 GGM63VnHYLevd2pgd1U0zROCyP78g2i8sb1nod19cokIs9ROFqRU2aPVxpgzTEADTSLj3
	 dFN2wMU5bbSvpJWbGyQFIElNSfsVYmPw7nl/vMfIqqVGYBpDufYCKeXCAJUQ34QaDV/iE
	 QtO6lv+/hqnwcmVQe72kw1THo8kVjtFMlHk4ZILp98biMm0q/f1fXP/1zdS3UQyTt4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175728;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V7y4uhTwbXWPb7a2Cp0Sh9PsyUpWPfeGjHsPJo9Z9HU=;
	b=E51HFRpbYHvw716D9wlPsDQemxCpd4GyiUQLjlWnUbTlEer0RoJtxTEPDhDDB7zynr5z
	 O1OfzFRdRifeiLdsBrGGcr2bdlu95nfxu6tTn40lHx46EqjJ1wN8TBurSfPVdk6c4jA16
	 uPQnKB+5+t/nr+tZXsYoYs6Vl4h6XO9X4Q0VF/ERz+L2IPDXVzzOVrEcExvej8x6wVDMp
	 eRd7TYZOiP5p/C9Czo8dCOqvt3RCUNDzf1gqlxyWX0v1wG37q0ZmhQQCpWIWe1PBNqymG
	 gVzlXCLfzUu7dlZzVM/iKprcAoUIrftUEuZ4PkpiKYJqG0ZrETetYRUyxgimS//r3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZXmhqtYG;
	arc=none smtp.remote-ip=91.218.175.177
Received: from out-177.mta0.migadu.com (out-177.mta0.migadu.com [91.218.175.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD13B606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 05:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD13B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZXmhqtYG
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Uy6a4BSH1jkR7CYBz3smiEpsU9hAjxPFqNM9jL3wNGw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175725; v=1; x=1798780525;
 b=ZXmhqtYGAQqAbGDqXDlKOjdkIur7HzrRmycckdj8Lmm+4H55rU22ZFj33KE69CUZoWAcrpZZ
 4u/zJEXX3FiaQFGHeOBVjc4bf5lm2+s5HkqHFfSHn1J6fp07Dskd80EOlpJynImdT1l7KLlb/EI
 Sh2ZdOXRcl7e73/1Hw3ue5bA=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d9c0050af6c5487c;
	Fri, 25 Dec 2026 05:15:24 +0000
X-Mizu-Trace-ID: d9c0050af6c5487c
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	trijalsaha2012@gmail.com,
	marcus@means.no,
	luka.gejak@linux.dev,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>
Subject: [PATCH wireless-next 3/6] wifi: brcmfmac: pcie: do not reset the device after a failed setup
Date: Fri, 25 Dec 2026 06:14:25 +0100
Message-ID: <20261225051449.432140-4-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225051449.432140-1-luka.gejak@linux.dev>
References: <20261225051449.432140-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

When the setup fails after a reset, the driver dumps the memory of the
device and then unbinds from it. brcmf_fw_crashed(), which creates the
dump, also schedules another reset. This one requests the firmware and
returns, so waiting for the work does not help. The firmware arrives
after the driver has been unbound, and the kernel crashes in the
download.

Block new resets before the dump, as the removal of the device does.

Fixes: 5671c8b56c32 ("brcmfmac: dump dongle memory when attaching failed")
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c9925c..06f52711623e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2623,6 +2623,8 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 fail:
 	brcmf_err(bus, "Dongle setup failed\n");
 	brcmf_pcie_bus_console_read(devinfo, true);
+	/* stop resets before the dump; the driver is released below */
+	brcmf_bus_cancel_reset_work(bus);
 	brcmf_fw_crashed(dev);
 	device_release_driver(dev);
 }
-- 
2.56.1

