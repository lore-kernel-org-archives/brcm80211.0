Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175756;
	b=jWeEBkvP40KZ4RiHZI2yOoFA6mBR+PVivjYyCJQikPU5z9GvB5Hlf4FY5m5qIvhXERt4
	 OrMUuogovSpjiQBSQCjXb2Vr0TPV5lXZtjc4lNuy18fzDdOTlsjidEPKk/DxAmJMwtRmz
	 tQFHZrw5hSw95BSt7OZFEaOrIpEEeM48Uw5FxgGAiqbJ44mPsww9k1kQZCcGGAL5LknZb
	 1WHVotKfdRtYWJv/tjx5wk5YxhWuWP9eCEB4GHtzlNaBez+FKI3BudwvJjFGedrEsst8I
	 4VeVf8J6GkdQ5kijOUfbuWDx7kf5Wd4h3VaRPo1AdxgERmjtleKm1qJiv9fNoBxvyAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175756;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MzYVsThgK/k2BciKljDUeUoSXkRKgMSqx3MJvqts3H8=;
	b=veLOV3ZmiA+nSTz2e/NlwzwjsOmcIiJsSJXMdz62WDLjTJnE3b2OelwNf/KIxGj9SFmS
	 0iV4nM6JDWQZxqZGW4agetV9po3V3JpLofkkNc+OUMChaR1/SXdGXUAuwe7SSN+tYLKV4
	 /5q1iIQsVVCyEYA10OEuiP2+uzblxta9quTM5vrHV4fB5R4g1d1PQItfL1w5E1ujD8iGc
	 Z/l/sjYliwKEZG9gXX1SjlwTIiiC16/upyxUUKtL1iY1nEJT9iCuCpN4N8yMp1HkEOhRz
	 wSD6E6QtIZQzG6ETtidFYfdC2c2m8VuaMEXrrOMo6FgcNtQ6YFhvmqR5PLGfUWp0GWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ocXLhspm;
	arc=none smtp.remote-ip=91.218.175.183
Received: from out-183.mta0.migadu.com (out-183.mta0.migadu.com [91.218.175.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5D8606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 05:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ocXLhspm
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=TRMPJZAvycVLEQ1J6cBfWWJl8uGdIrj9+CW7xWaBBKI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175753; v=1; x=1798780553;
 b=ocXLhspmiN4481iDJ4e0P8aywsw3EaBP23AdxAgvDsVK1Olw/Jsm+yPBPcCYzpzf7JFVMjUC
 zgDzQNICz72bejd95IcWS+fxp26OqryaJQDPzGzExqFAkgJHkMbhT4ZGdnsxUDCV3oy9Nh6Dv50
 mvEhTEPRMekndE39GgkdT1Qo=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2684848118ba1686;
	Fri, 25 Dec 2026 05:15:53 +0000
X-Mizu-Trace-ID: 2684848118ba1686
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	trijalsaha2012@gmail.com,
	marcus@means.no,
	luka.gejak@linux.dev,
	Michael Reeves <michael.reeves077@gmail.com>,
	Hector Martin <marcan@marcan.st>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>
Subject: [PATCH wireless-next 6/6] wifi: brcmfmac: pcie: handle a device that is gone after resume
Date: Fri, 25 Dec 2026 06:14:28 +0100
Message-ID: <20261225051449.432140-7-luka.gejak@linux.dev>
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

On resume, the driver takes any interrupt mask other than zero as a sign
that the firmware is still running. A device that cannot be reached
reads as all ones, so the driver goes on and all commands time out.

Treat all ones as an unreachable device, and probe it again.

Fixes: 9e37f045d5e7 ("brcmfmac: Adding PCIe bus layer support.")
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 1fa510daf873..1b4918f38932 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3095,6 +3095,7 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	struct brcmf_pciedev_info *devinfo;
 	struct brcmf_bus *bus;
 	struct pci_dev *pdev;
+	u32 intmask;
 	int err;
 
 	brcmf_dbg(PCIE, "Enter\n");
@@ -3106,7 +3107,8 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
 	/* Check if device is still up and running, if so we are ready */
-	if (brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask) != 0) {
+	intmask = brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask);
+	if (intmask && !PCI_POSSIBLE_ERROR(intmask)) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
 		devinfo->state = BRCMFMAC_PCIE_STATE_UP;
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
-- 
2.56.1

