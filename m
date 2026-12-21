Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797879044;
	b=T9YgkXZEJMKLIpgdyvia0cQE9swcE0B1JaLqqvYk9xREzJXpKDIA+ICDCqCLRF1Wq96u
	 Aoh191qmBMYvEkukZ0XVAo71zzmg4vrLQxZVCIArOenqt3hhY/vmvCCHxPld4Bx1fbHjo
	 qTzTFkLCC1g5zD/hGNVWOZZtUK2JrkUKFTPC1gfFvPyoaczFfLBm65Pyjfv3M5+zQIXHN
	 nxNG0uL9uixEG+Ryv0Wlte+vnrRoVAbXQCT6TSPAM/EXs0BMfQnu0IPZqf0Y3MyKV/LGE
	 KhqBfzOrkJzrTq4QIcrEFvimabXGfGKusjIPeRzBWBpVNeH3TDUgKMnkpFC/FtO5GTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879044;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LkiRO5b/gNj+Pur7Tb8THxonTdXgUe5TEkaX4iTcBSk=;
	b=zPNY+AtTrT73gKpngde+Z0RRIdqcjtymktHXHFFHdnC7T6Fi4rExqzL9kx1PkGXQV+ay
	 CEEMPFnEwLHD3fwopQamHU9/BIDGn2Y2RDjx18qDRnkc5erDERAZFBuZyCQ23QfVvcmZH
	 4LQUUY26f2eo+BR0KaGV04DnIuT0Of7NDl/hia+8RjxgR/jPLc3w0/jL0DhHFggiDkocH
	 6NDDkA5SZKrGGgUpuyd0PDf0oANCpx6sAbmxKWjTzd4hBlGTsAYBnGpHf3eFnuAl0q5tF
	 N3xD6lxXd90EUbnC9QKmLjph5/LyAcPIH6AAuPMDQF0UGnqdB+tNjIZcOVz7/cjR2fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n2JdQ/hQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A882C606AB0C;
	Mon, 21 Dec 2026 18:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2JdQ/hQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797879044;
	b=rlSD0bd8pn71GryvDX6V/EvvKdkvPHEsv+1IF6rLjmTueK6U/6Dp3R6HPuRYKnt4X1Ct
	 +Hl8HyAjoGBV3Tmsqct+2rD7iMTZs2mU7lMKqwJPdwhn3HrU+dh0bAzDfXu3+avWC6mEA
	 OPvELnultYMi5IuSJNDmVRfJYIC8HMoIJZ+DGT+1E1oRhBxcms9YrAaz5shlBW85k9oeW
	 Jv/xr0DLOQDzq3eI1X35f8rQ2gFodMUujlQIpfAqcL1uxOfSKDaPIW/I/B8HNFfHgtdiH
	 lqH8oO/x3iZVyhb34iYgSweRVVvPSF5a43ejpLEd0ByerUH0ZwAZgsVQ4X+BXkMvKeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797879044;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LkiRO5b/gNj+Pur7Tb8THxonTdXgUe5TEkaX4iTcBSk=;
	b=EDbSoZ6Juqjtes8uzs3SH+M1KjTTiw2VS91l87lmHUw6edYcaRX8NTFM8xHI8koO/MQ2
	 X8/2iT+H4XhYX7V3FPx1vaRx0YvAn9xc0HxW3qiNmL8o5DKZvyiGzLAii+k2MosvTusRW
	 NabezsFhylr+SGWd6BxtMJYxnBniIw04VOzDyNfkPUlKx4Ufa5CsrB7wxVD2DihyO6Tfw
	 MSIo2E+YZtb5jRg/WqmeIv81sGh1KHgYEjNVobgTRKxiNEvzStBfnOrAtLuey5eFqVJty
	 JM1XnjECo95e4PNQ/iZ6SCUqut1ERQZ7+9CB2tjXaf18N288pTVMVVfpJXaefFipsIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEABF1F000D9;
	Mon, 21 Dec 2026 18:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879044;
	bh=LkiRO5b/gNj+Pur7Tb8THxonTdXgUe5TEkaX4iTcBSk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=n2JdQ/hQs/Mrtk+y/xcS51QmLkqwVni8YdIxzmmK0ScdBp+Wu4jx9pQoHbKxhlGiV
	 hlrO4M+iV3p48DX1adRFaV17tc6QiBOAkFrPvmMLBQCGM1KtHEm/ZpYSWILhrr++F7
	 D/XovM3VHBCbrQukBV96OKE3d4orn22OszBlkxEvt1ay40ohXwPZJjWeJJwzzMMj8N
	 8tvWgaN563OS1heId7t7oMiDZ5eEBSyt5l0ccSXlP+NejfVuBUgXvtw5+BHPmQK8/J
	 GEdWrh82c5Qag46mTFjVvKeAxTNkd6/jMRcg7+t8N2ooTEHocZPoKDH7n1Y5imbMYT
	 lwgpaud/01QhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4344B563E1;
	Mon, 21 Dec 2026 18:50:43 +0000 (UTC)
From: optopia via B4 Relay <devnull+c729985301.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 02:50:43 +0800
Subject: [PATCH] wifi: brcmfmac: select China revision 6 on Apple BCM43602
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-apple-43602-cn-v1-1-1ffbf7708c5c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAJ1KWsC/yXMQQqDMBBA0avIrDuQjBqKV5EuYjLaKSWGREtBv
 LtRl2/x/waZk3CGrtog8U+yzKFAPypwbxsmRvHFQIqMJiK0MX4Zm9ooQhfQDnr0ynP7NC2UKCY
 e5X8N+9ftvA4fdst5gX0/AJdTn1ByAAAA
X-Change-ID: 20261222-apple-43602-cn-ab1fd0de5865
To: linux-wireless@vger.kernel.org
Cc: arend.vanspriel@broadcom.com, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, optopia <c729985301@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879042; l=3376;
 i=c729985301@gmail.com; s=optopia-wifi; h=from:subject:message-id;
 bh=dW6cbZmuDSaG6H0ZbB+/Cq8JH1eXftuGV92FSZf/3go=;
 b=K6amLDr5WBHNT8dJD5CKczOh7yusezT+jA1Y8vEoSWfyy+5nfi2Kvzw2J/dfMP2ifig/a9y5a
 cFc60S5iSvvCMzjrgg9Y7ncrzz7kN5dgqZIxOwhkmnL5MKlQvSCWUE5
X-Developer-Key: i=c729985301@gmail.com; a=ed25519;
 pk=Dxkk8pijzhgN9MB2aO2ry+hFNX6AAwpw6GzZ5GgwVT0=
X-Endpoint-Received: by B4 Relay for c729985301@gmail.com/optopia-wifi with
 auth_id=1952
X-Original-From: optopia <c729985301@gmail.com>
Reply-To: c729985301@gmail.com
Content-Transfer-Encoding: 7bit

From: optopia <c729985301@gmail.com>

On a MacBookPro12,1 with a BCM43602 (106b:0133), a passive scan
misses a channel 36 AP when the regulatory domain is CN. Without a
platform country table, the ISO 3166 fallback requests revision 0.
The same-country check also skips updates when the firmware already
reports CN, regardless of the revision.

Request CN revision 6 on this subsystem when no platform country
table is available. Check the revision before the same-country
return so the driver can update CN/0 while leaving CN/6 alone.

On 7.3.6-17-omarchy with firmware 7.35.177.61 (r598657), two cold
boots used stock NVRAM and the same CN AP on channel 36 at 20 MHz.
The packaged driver missed the AP and failed to associate. With the
change, the station associated, acquired IPv4 and received all three
gateway ping replies. The firmware revision was not read back on
these boots. A separate comparison with a board-specific NVRAM
override showed CN/0 before the change and CN/6 afterwards.

OpenAI Codex assisted with the patch and submission.

Link: https://github.com/omacom/omarchy/issues/20802#issuecomment-7633191550
Signed-off-by: optopia <c729985301@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 46714d8..16d2650 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -8,6 +8,7 @@
 #include <linux/kernel.h>
 #include <linux/etherdevice.h>
 #include <linux/module.h>
+#include <linux/pci.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <net/cfg80211.h>
@@ -8177,6 +8178,19 @@ static bool brmcf_use_iso3166_ccode_fallback(struct brcmf_pub *drvr)
 	}
 }
 
+static bool brcmf_apple_43602_china_revision(struct brcmf_pub *drvr)
+{
+	struct device *dev = drvr->bus_if->dev;
+	struct pci_dev *pdev;
+
+	if (drvr->bus_if->chip != BRCM_CC_43602_CHIP_ID || !dev_is_pci(dev))
+		return false;
+
+	pdev = to_pci_dev(dev);
+	return pdev->subsystem_vendor == PCI_VENDOR_ID_APPLE &&
+	       pdev->subsystem_device == 0x0133;
+}
+
 static s32 brcmf_translate_country_code(struct brcmf_pub *drvr, char alpha2[2],
 					struct brcmf_fil_country_le *ccreq)
 {
@@ -8185,6 +8199,21 @@ static s32 brcmf_translate_country_code(struct brcmf_pub *drvr, char alpha2[2],
 	s32 found_index;
 	int i;
 
+	/* Use CN/6 for channel 36 on this Apple board. */
+	if (!drvr->settings->country_codes && alpha2[0] == 'C' &&
+	    alpha2[1] == 'N' && brcmf_apple_43602_china_revision(drvr)) {
+		if (!memcmp(ccreq->country_abbrev, "CN", 2) &&
+		    !memcmp(ccreq->ccode, "CN", 2) &&
+		    le32_to_cpu(ccreq->rev) == 6)
+			return -EAGAIN;
+
+		memset(ccreq, 0, sizeof(*ccreq));
+		memcpy(ccreq->country_abbrev, "CN", 2);
+		memcpy(ccreq->ccode, "CN", 2);
+		ccreq->rev = cpu_to_le32(6);
+		return 0;
+	}
+
 	if ((alpha2[0] == ccreq->country_abbrev[0]) &&
 	    (alpha2[1] == ccreq->country_abbrev[1])) {
 		brcmf_dbg(TRACE, "Country code already set\n");

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261222-apple-43602-cn-ab1fd0de5865

Best regards,
--  
optopia <c729985301@gmail.com>


