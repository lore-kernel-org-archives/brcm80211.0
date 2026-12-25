Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175740;
	b=f49raTXlpOXreEECfiqz4fxLm+E6DApUYQDvWUB3vy9LMZ5eX0TPqzsaIviRMBu+J2b5
	 liSGoJI6hAvH1jbk6/DSwnpvGzJ5/nAXerbw/a6/8UQDOEfdyElIRh02j0DpqIKQmaGMc
	 3FSHKxMdlOUqMpufCBpqpb7smscCuDRdn73rrfFfswRs0PWgeR9Xpsp83Vyuf3jFOMiyU
	 Y9vPfcKPYpU3ouTP6ZdugfhgAKjocOT1te/CeB6KKV7XHHOdqRqOo+HZbDvhdZa7+A0q5
	 i6bHStUW290KfVmEwNY9cN2rVpCj9QTrcOB+E169FZdqGTDx55RdGEDh7sastiC3Lrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175740;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eohnl5xv5sFLHIPXk9C8LQ75y+tD7ZVHnY4t+X1kAEs=;
	b=3X8kZxcpoQnYjMT5mLevHiVqJUfJL2z48Rbw6VMB/isyaGTkr7ipnUSlwVaFLXCOyFy+
	 KYCSwD8dtujMlBolWXBMynGHWdEYGhknIAKt71h7Mr3O3A49TmwSEgqny05BcAUiHl8Fm
	 Jt3yrrRCmS5M1kg9D7+A/MaSWMSn3LQ9uQLX4bjmaUAumppnczZ5wTf1Rqg74aplHENiP
	 G53DslRUw10/NkDGNJcpodD+92l4elIGi05x/Jth0Hc/fmO+b2M2R+neQ1r96paAF7xjp
	 zZndRkHM5ksZCe/a2GOZ96kTrgn3wWdhFQnl1MMgsBxYJyXJJY3zw/62SwYBW3LLPlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qa7Xhduh;
	arc=none smtp.remote-ip=95.215.58.245
Received: from out-245.mta1.migadu.com (out-245.mta1.migadu.com [95.215.58.245])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBDB606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 05:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qa7Xhduh
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=PcGq9bqodY4Gql+6ZZzWHhswXbZfRt+2/hsnollHorg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175738; v=1; x=1798780538;
 b=qa7Xhduhn3wz2CKLx93JN/D+1lqtq9Nx8Hu02Tc1ut0rjPli0oKPB/rloeveP6UAPPcT3CBz
 kEHZL8zkZwcvCVCN/5OxNiqmAqnNvMYhrJAtsFHh2s2FPBwKm/CgFd43giRH8v8mqUXmRDjfA0k
 y1Xh+luPQx6ruohd1T9PQsQA=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b67d2b72c862a951;
	Fri, 25 Dec 2026 05:15:35 +0000
X-Mizu-Trace-ID: b67d2b72c862a951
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
Subject: [PATCH wireless-next 4/6] wifi: brcmfmac: pcie: send the resume message in the up state
Date: Fri, 25 Dec 2026 06:14:26 +0100
Message-ID: <20261225051449.432140-5-luka.gejak@linux.dev>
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

Newer firmware takes the mailbox messages over the control ring, which
only accepts messages while the state of the device is up. On resume,
the driver sends its message before it sets this state. The message
fails, and the driver removes and probes a device that works.

Set the state before sending the message, and set it to down again if
this fails.

Fixes: a83a99d063a0 ("wifi: brcmfmac: Negotiate PCIe mailbox transport with firmware")
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 06f52711623e..132543a231b0 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3103,10 +3103,10 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	/* Check if device is still up and running, if so we are ready */
 	if (brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask) != 0) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
+		devinfo->state = BRCMFMAC_PCIE_STATE_UP;
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
 			goto cleanup;
 		brcmf_dbg(PCIE, "Hot resume, continue....\n");
-		devinfo->state = BRCMFMAC_PCIE_STATE_UP;
 		brcmf_pcie_select_core(devinfo, BCMA_CORE_PCIE2);
 		brcmf_bus_change_state(bus, BRCMF_BUS_UP);
 		brcmf_pcie_intr_enable(devinfo);
@@ -3116,6 +3116,7 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	}
 
 cleanup:
+	devinfo->state = BRCMFMAC_PCIE_STATE_DOWN;
 	brcmf_chip_detach(devinfo->ci);
 	devinfo->ci = NULL;
 	pdev = devinfo->pdev;
-- 
2.56.1

