Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175710;
	b=Tz0FCwDOI6DTQzPLrcQMB/6FcuUvzWFAadGwJ9vNdZI4liA97zRfKHsvnHdUvO57c6BC
	 XtW+9iOAwBzDbm3AkJ5Q1NKMxorrUOT/eFJnnGzJOKsvTTy4yoRdA/7D/oPbRt0uO5b3K
	 4LQohjaFBVsEkK0doDiIWa3MNVlLNJ38YBFCXNiY0PaNUZ+tOwtiEiL89X7XFsd7Hh82f
	 7SB5s8sP6iXJ6beuU4JAWnH+L+ZYopbDjjvpcpXhpS51lej1yPBIenIkSrV9PPStxlb0a
	 zg+GtFXrMkfZTkb9MiEgIMuvggsJxFpvY0luy9Y+0xAKUO+3qSvfbUJoimXCZ3jdWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175710;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wMAM8jiYsHcgygmAahntXaKdy68s/YdIhWjfdYqDza8=;
	b=qgJjDOXiRsXJKg71suPx8U3R9QfcCBuPIPts8yVD6Khvm28hpEDqEvKHASAWmgvDshyc
	 dhRqF6O0kGXoE/wHZYvRHddEvMSTNRuOET5g99C7OyP3O0S8zAp49tSw3NLecq1O9EinY
	 1h03qWwZjPuhD5HCfRmB4p6ZzFCc7G0p7F1AEYwNib9LzJW6i8e9EMLW5Co3CSnUelV4Y
	 xMd9t5KqM+i2XoFLWe/R34IOX65+0HOQ96tOv/rEyW8UxMb/j91/dAQOH6FQM/6L+jt/X
	 7xKETr2QPMQzsWoyhZuFHm4GegF+nhZGA/vZPPkECY6vx0/iPab4EauU0PGKFwTFvDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wNAZgtae;
	arc=none smtp.remote-ip=91.218.175.171
Received: from out-171.mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC0E606A31A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 05:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wNAZgtae
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=GTEsEGQ+x1hPUoafaPWr8DXNP8N1JcKbGyqgYAg1kVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175707; v=1; x=1798780507;
 b=wNAZgtaexQB/PjEfF0dDUtxT+4fkVT7LNFsZYi0gHV+ukqZ9I/YZOqTQ6jQFQMpV733VVFjX
 HDiCQ1l3OGwu7H3+D3MbiT9pyVlNFRIvJqKqamv/mEa6sEPVexmrRrVSq+QcJRHiJ7kIcgMEQC8
 02F/IIgWj9ilfHZ15uzJFgu4=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e526a26c51f8dc03;
	Fri, 25 Dec 2026 05:15:07 +0000
X-Mizu-Trace-ID: e526a26c51f8dc03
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
Subject: [PATCH wireless-next 1/6] wifi: brcmfmac: clear the pointers of the wiphy when it is cleaned up
Date: Fri, 25 Dec 2026 06:14:23 +0100
Message-ID: <20261225051449.432140-2-luka.gejak@linux.dev>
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

A reset of the firmware detaches the driver and attaches it again with
the same wiphy. The bands are freed in between, but the wiphy still
points to them. brcmf_setup_wiphy() skips a band whose pointer is set,
so it does not allocate new ones, and the kernel crashes when the
regulatory code writes to the channels.

Clear the band pointers and the interface combination and WoWLAN
pointers, which are freed in the same place.

Fixes: 54d861b6cf25 ("wifi: brcmfmac: Handle larger firmware band lists")
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 28a94d94b6ca..a049b25ade5d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -8497,17 +8497,22 @@ static void brcmf_free_wiphy(struct wiphy *wiphy)
 			kfree(wiphy->iface_combinations[i].limits);
 	}
 	kfree(wiphy->iface_combinations);
+	wiphy->iface_combinations = NULL;
+	wiphy->n_iface_combinations = 0;
 	if (wiphy->bands[NL80211_BAND_2GHZ]) {
 		kfree(wiphy->bands[NL80211_BAND_2GHZ]->channels);
 		kfree(wiphy->bands[NL80211_BAND_2GHZ]);
+		wiphy->bands[NL80211_BAND_2GHZ] = NULL;
 	}
 	if (wiphy->bands[NL80211_BAND_5GHZ]) {
 		kfree(wiphy->bands[NL80211_BAND_5GHZ]->channels);
 		kfree(wiphy->bands[NL80211_BAND_5GHZ]);
+		wiphy->bands[NL80211_BAND_5GHZ] = NULL;
 	}
 #if IS_ENABLED(CONFIG_PM)
 	if (wiphy->wowlan != &brcmf_wowlan_support)
 		kfree(wiphy->wowlan);
+	wiphy->wowlan = NULL;
 #endif
 }
 
-- 
2.56.1

