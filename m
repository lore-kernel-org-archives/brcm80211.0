Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175718;
	b=o0c79HisSvwoSc/WqBsnF2mGNUkcxPwF6+0ULNy/oBOC25cwI3zNDIwvHs0RcnOBXZgM
	 o1qgGy9XZgbci/VJOS7vTWIQZy/oMGsTw5VCA98maFdPtHTfUiab7Ui6eXGqBDNPuZY/e
	 TqhzMKsdCqdr4w7Dl49DNqj0kcElpipQVm8dq99Eyb/XDrfwcC10Pm4QRL35QSSsmwi2P
	 x1AdyQRQTGm8ulu1ExMSRASxvqqDB3sModi9ip6nQUMBZqNDy9adA59pVvcL1n8gfDCUV
	 2TnINFv7Rnl3Lfre6cMb6ne/OXNUJw76tOawJU5rabY6VWrj/ndb9oLPYG4qle917JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175718;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qij853YmqZZvJS2Hb/eYPrxIuSD/cSNjlOfdVRCBWvA=;
	b=Ehq10EBu457qPC+MmLp0NqJo7D3E5ABgB8x0+TNx2o3reQmFSoYSR8XnbggLBhBakGAN
	 n3uHVt+BJ++bW78gnijQBbXWnVTRvLm4V1efd2puOO6Wdbdwi2PPTax3pX0bimVJKcvhn
	 8VgcduE2O7fvx7TSp386CoC4i7hq5iD6iuAcbgWfz5I9nWwaNOpzZw5g/i7jS5h2hhJqK
	 gPqBptm1Pj7I7BpUxg7023s22uapJ/jrC3W1u+i+3dua58ykm3CnZw98f5lINmvl1MjRr
	 jkGCqs9+2iYUl2OVFd0arfR5jl9iN6ku+epHXzbfm+nBFe39wSXZhZtnF2I75KJeeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pBXNMH47;
	arc=none smtp.remote-ip=91.218.175.173
Received: from out-173.mta0.migadu.com (out-173.mta0.migadu.com [91.218.175.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615B9606A31A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 05:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pBXNMH47
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=hun+sL/knwinrpfizKIINZ5NLXVc3wwjjuLq9iTLYA0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175715; v=1; x=1798780515;
 b=pBXNMH47kL1+6t2BknDxGj52prx6p+h+CqFqASTWJaHqp7ZrIqFI070w1DOyc59mlDZT9yPt
 lEIZbP/VU1gXGPVnT8MwbDSj0ZwsQp2SxtD3Bp6W+2ljS4/5cv82DILyaDByL23uzbLBle7GMbj
 XnMYu47TLvA7jMj0YqOY/coQ=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 87a443e77c4513b8;
	Fri, 25 Dec 2026 05:15:14 +0000
X-Mizu-Trace-ID: 87a443e77c4513b8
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
Subject: [PATCH wireless-next 2/6] wifi: brcmfmac: do not wait for the reset work from itself
Date: Fri, 25 Dec 2026 06:14:24 +0100
Message-ID: <20261225051449.432140-3-luka.gejak@linux.dev>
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

brcmf_fw_get_firmwares() calls its callback directly when the firmware
request cannot be queued, for example without memory. During a reset,
the callback then runs in the reset work, fails, and unbinds the driver.
The removal waits for the reset work to finish, so the work waits for
itself forever.

Do not wait when the caller is the reset work, and only cancel another
reset that is already queued.

Fixes: 43b25879f004 ("wifi: brcmfmac: drain bus_reset work on device removal")
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/core.c  | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
index d1810dcf4a74..95e2938f0529 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
@@ -1211,10 +1211,18 @@ static void brcmf_bus_schedule_reset(struct brcmf_bus *bus_if)
 
 void brcmf_bus_cancel_reset_work(struct brcmf_bus *bus_if)
 {
+	struct work_struct *work;
+
 	mutex_lock(&bus_if->bus_reset_lock);
 	bus_if->removing = true;
-	if (bus_if->drvr && bus_if->drvr->bus_reset.func)
-		cancel_work_sync(&bus_if->drvr->bus_reset);
+	if (bus_if->drvr && bus_if->drvr->bus_reset.func) {
+		work = &bus_if->drvr->bus_reset;
+		/* a reset that fails can release the driver from its own work */
+		if (current_work() == work)
+			cancel_work(work);
+		else
+			cancel_work_sync(work);
+	}
 	mutex_unlock(&bus_if->bus_reset_lock);
 }
 
-- 
2.56.1

