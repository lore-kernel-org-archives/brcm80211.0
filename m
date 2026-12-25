Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216301;
	b=ZwszOphkOrS8k/P9iyoaWKQhDrjJ4wdfT4s5FhBiuwMIaLzPlOjJHLNVGAkq9Srs5qaY
	 KtNYwKuRpxfKqQimaw0J6EFod6iz3v+MamPynj3NekKGdiJdiKjxiX4fR8W8/6R285s6i
	 QE/3qC5r7iSJvLXEQJuwqoiVqQIZOgMff19/yPItw3vtnDZfZUqKOOrc9VZB2B7/Tow0+
	 jGljmxbq6B9TSYajHw3fmbVKLhXudcrOK/Ko0xsYLr1dMfZraW4DsGKcMZVJuVws31FFA
	 3GYBQ9tcOiVyy4NuhB3oq8ZmzOulOuxIaNR2ImhQYd+ZkjBv45hC7IWWhE+Xfm43FTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216301;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfU6OQwYZr1I8f+0qYJmnGI1JKY4RJeLfW6GbRWavos=;
	b=iLkmZqUVxqg9q1szSjR84z5BNLUwd6MCeVE7jdjAv8KslWZkyXrhb5JzLuWkemEuk7ZH
	 oKvglqr4UsDkIM245YL0uxE5LF7P3QZT9p/rvL9sdzHvKsutppX0DK8TGVbyXL5gVTV41
	 i7XmZXLgbULbBJiOFPTvTr2R6C7U6Gim9TLuYL/2sBCB8R7Oz0Zlr5aeUclC/oMlpsA2/
	 sy7MsrSpZ1R97j50na7xR8es4jKLUc7NVjPpnT9YLGyxNJ52YmejTzqMFm2h9OH4ixtn0
	 BUuGMGgn6JLQZTeWel6IEmKHBoVfABK1vMW08rfFwY03x4gVtf4jy5EUO66GhMR9p4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OlQMwL4P;
	arc=none smtp.remote-ip=95.215.58.7
Received: from out-7.mta1.migadu.com (out-7.mta1.migadu.com [95.215.58.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911CF606A323
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911CF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OlQMwL4P
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=gWJpsdVwywmCBPgvMhyVoVZiUXbxNTGvZ3e3BUqqAIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216298; v=1; x=1798821098;
 b=OlQMwL4Pvo2Op9+TU0ypbjyMl1lS1fZ0g7La9HzPuoachRhxL/okvN9FTjK9iWRTUmwvvxfi
 DvF4WS189x8zLgBC7ZRZGqVtk/O9sWI1C8IHFWQkBe/kd+KXH2qywUGGz0M1MUMfRobCN5C11Rd
 4/ZwuXQmNeAjfEMFocisLxCY=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ca33e1785e5f5570;
	Fri, 25 Dec 2026 16:31:38 +0000
X-Mizu-Trace-ID: ca33e1785e5f5570
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 05/15] wifi: brcmfmac: pcie: reset the function of the BCM4390
Date: Fri, 25 Dec 2026 17:30:53 +0100
Message-ID: <20261225163108.685822-6-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225163108.685822-1-luka.gejak@linux.dev>
References: <20261225163108.685822-1-luka.gejak@linux.dev>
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

The BCM4390 keeps the indices of its rings and the state of its
interrupts when the driver is loaded again or the host reboots. New
firmware then fails to start, and only a power cycle helps.

Do a function level reset before the first register access, and fail the
probe if this is not possible. The PCI core holds the device lock during
the probe, so use the variant for this case.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c   | 8 ++++++++
 .../net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index e0a1adcf3649..4890097f1952 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2362,6 +2362,14 @@ static int brcmf_pcie_get_resource(struct brcmf_pciedev_info *devinfo)
 
 	pci_set_master(pdev);
 
+	if (pdev->device == BRCM_PCIE_4390_DEVICE_ID) {
+		err = pci_reset_function_locked(pdev);
+		if (err) {
+			brcmf_err(bus, "function reset failed err=%d\n", err);
+			return err;
+		}
+	}
+
 	/* Bar-0 mapped address */
 	bar0_addr = pci_resource_start(pdev, 0);
 	/* Bar-1 mapped address */
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index f749337a0694..96c952179b30 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -101,6 +101,7 @@
 #define BRCM_PCIE_4378_DEVICE_ID	0x4425
 #define BRCM_PCIE_4387_DEVICE_ID	0x4433
 #define BRCM_PCIE_4388_DEVICE_ID	0x4434
+#define BRCM_PCIE_4390_DEVICE_ID	0x4438
 #define CY_PCIE_54591_DEVICE_ID		0x4417
 
 /* brcmsmac IDs */
-- 
2.56.1

