Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345859;
	b=StXUJhkLMNKuAfduGMC4TOdb9JDXnNezLOG4ObNNDXXb5VF7lVZpIzDOuVdoYhWSZoLO
	 9wj4mmOmIT3ixYZM7R3dVVHOTfqrHAZeMwk/K/E1IE32KBdmquRGt0SFK94iFAGO1Cfr9
	 HRczO3H+HeSd7WuzkO95yrHlLNtYBTktrfkSYsmoAMnfFBpEWfyFjlQZLq2LT8VeMvgcH
	 4K/hUTewABg3yigIdHLy4s2lnhaz6d2Yx9ZcgeaXMdAO+Zm3GEpVXA1SVLMj+R6aP1n5o
	 9S7uxAWE1mQrZxnFVcvcMlIMq9tvPHsb3Y6BPCznEbcOvp+1hyLvjjTEA8qtziUXP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pRmoxe199j1aF2EqmPUrR2l+124gYTR2OPb3gRK9NPY=;
	b=r0RLkgbN2h1eWE+mtKKD5wflgYC2bwh+jNl0hWyg8vsM7Q12ABlP+g605zDdHRZPTzTr
	 NiI4Dctcn6n+eat6t5qSUul0+WjrJQzcGY1uR6d9R/B6TBr6D62Nw/D3nVrX47yk8wZWJ
	 tZNYep0e6HbyEZ5Vv6YJ8D0UMOM0klEPgaE7+bnx9rR5eAzBmU05xYqWyD/shpoH+63eH
	 sg05yxWrD1MJ05WxRsJ0A3rrLQhnEsviX6GwepwhuuuMHzYRUrE8LTebLtl1lKlHFRWto
	 fhS9WjmYapw3d5eJfuTmzDkKokFG39ZZMWekgPsz/Do88r5rd0ymo/MOZERh4rFkjVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q2jhsUQ/";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED063606A33A
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED063606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2jhsUQ/
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1342037a12.1
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 06:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345857; x=1797950657; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRmoxe199j1aF2EqmPUrR2l+124gYTR2OPb3gRK9NPY=;
        b=q2jhsUQ/Pfb7tsU+8d5uYmJDtHF7H7PvY0fIhk5RWpknEvjU5Ft0s8DRgPPdMVscff
         D8UfSLgLL3eb+E29XUGFT1LzsqKIUjuvb44wJSDcHuzFkBl+TzBfIAeaAw1Dq7OPPfq6
         jHwHDCy9+ph9givGeJfZT+kl4xZTOEO6SLt0UsLtdcVSk8MmJ1vgV7I14gwqxa+1BDyr
         +zl6rEc77becZCfhwUdsBeh1gar88dDdaR+XarWoSjkwf2REzqTWjeMFmpP6gPKX7Mlh
         O0V1cTfpr7kLla1r+yn+TT0ZfeKBMNKrIW+p63xjzL+bN7+rOCysdbAxM4QBNMIiWPbU
         qStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345857; x=1797950657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRmoxe199j1aF2EqmPUrR2l+124gYTR2OPb3gRK9NPY=;
        b=KvFXKyGs/csJY5gLN3zM73M0yRK7T8Bt6q007pV+utuYD/LhUZI8iZfcNA6DD15vFz
         +y/SRAe28Qj/rOUQtRtJGWRzINDQ/stBXBLI1M7FkshwBvwH5xAp41ejL0Pc9L7f3alZ
         vCaR8yrk2PdWfnUjD9/d74bgy37mbW1V9mvS+5w7/6siygqZGe9D6P7zgo6Ua67xipJd
         7VizbzAby0erMarsTiPxZx5qEzjFl3EBz6gNkpi+70HpKL1Jv31ol3dT8sTjcLSO4y+j
         eAoe1f6WYD8IPYUjfeVh7hp//zPwBb9fJzeGNYGQsGbvLbqkjeg70ozsYbbc+1LFpint
         fJhA==
X-Forwarded-Encrypted: i=1; AL+hErHK2x8D82ombiJ5vL51IjlO31J1K6wAplplQ28dFfRNBt+ne9V+QGNgPu36V4ObA+npLKbxrjpvtHU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUc5GYWDFTQYCzu90mdZcrntlXfyUWiQ/aqBwTSpZ7XGQmRiuh
	nHfHwtqF7brsNTGCxi5H+atrWKfOcDRhzhisklBV8aZaY4sYUrz3uGkUmDWJlSsq
X-Gm-Gg: AZFdTZdFXgWCp7mGTsDs8Obmz1HR7RTJ0ADCNutux+Jvs3AAs675AMr1sCoOmN83xQJ
	N2vr6L2R4orev3/pT/x7VQVgcrwLkiq5KXQYFSZlUAqe6UQBKNqhoHVo5mLlOho9R3DWVWLpfeg
	3+F1xzMFuNapFue8U/zl6hoY6tnx6ffC9nYG65YVdZaobY1BOqCkIeaqRneb2w5YQzeSReI1sNp
	XGSvDIPg3gROogMWwQJjTlTK1P6klhl8zxyuQEbvz6yxhjOFjLIVEcjQRZQ6N/JoC2JOUNOCKAc
	Z4oy6NDfqjujbzHYWvLU4U+RQiVrbjyKZgG6Ktk1x/2vtjAlI6iKKdIVQ2ovKU6eGWUNZwlVx4d
	Mi5k0v+7B+9myiw/csJP7mRm7aRf5dioG4S1GHvw9e2bRPmaR5x4kXau2NdZq3m7PQq0SMN33bE
	ufA9nw3zdXEa+PbsOaL01xUIDz5SHIG2OYjQcsOsBGUlpwPjnUXb3YxBLhkxA//MRAsimo1CFu6
	zc1iF1ztDRRWpWbbr146f3ZeI7Q/t4WFDnUKh6b4rr3fKAes0mf6KrUmayvU08vqx1djTt2aIoa
	Sxy1/usjdrK2TEBwrX9Ez4zLP8RtG1LgOAVVGRaNlaW7aC0exhermhc=
X-Received: by 2002:a05:6402:f10:b0:6c8:7d56:a0e3 with SMTP id 4fb4d7f45d1cf-6c87d56a5b8mr895484a12.10.1797345857199;
        Tue, 15 Dec 2026 06:44:17 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm782772a12.28.2026.12.15.06.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:44:16 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 2/2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Tue, 15 Dec 2026 15:44:12 +0100
Message-ID: <20261215144412.31778-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-1-kudzo51@gmail.com>
References: <20261215144412.31778-1-kudzo51@gmail.com>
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

An access point has a flowring for each station and access category,
and one for its broadcast and multicast frames. The rings of a station
are deleted when it leaves, by brcmf_proto_delete_peer() with its
address. Stopping the AP deletes none of them, and neither does a
link-down event: delete_peer then gets the address of the event, which
names no station; on a BCM43684 it is the BSSID of the AP. When the
interface is started again as an AP, it keeps the old broadcast ring.

Seen with a BCM43684 whose AP was stopped and started again at boot:
the firmware no longer read the broadcast ring in use when the first
start ended. The broadcasts of that BSS, ARP included, stayed in the
ring, and once it was full flow control stopped the interface for all
of its stations, until the ring was deleted hours later by a change of
the interface type; the firmware then served new rings normally. The
vendor driver deletes all the rings of an interface on a link-down
event.

Do the same, and delete them in brcmf_cfg80211_stop_ap() after
BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
every ring of the interface.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    v3:
    - no changes; patch 1 makes the delete safe when
      brcmf_cfg80211_stop_ap() and the link-down event overlap (Arend)
    v2: https://lore.kernel.org/all/20261116124935.685189-1-kudzo51@gmail.com/
    - the call in brcmf_cfg80211_stop_ap() now comes after BRCMF_C_DOWN,
      in both branches (Arend): before it, a broadcast could open a new
      ring between the delete and BRCMF_C_DOWN
    - commit message: rings per station and access category, what the
      address of the link-down event names, and the restart at boot
      without a guess at its cause
    v1: https://lore.kernel.org/all/20261110231145.206744-1-kudzo51@gmail.com/

 .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
 .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 28a94d94b6ca..b7381ea696fd 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -5496,6 +5496,8 @@ static int brcmf_cfg80211_stop_ap(struct wiphy *wiphy, struct net_device *ndev,
 
 		if (ifp->vif->mbss) {
 			err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
+			/* the BSS goes away, and so do all of its rings */
+			brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
 			return err;
 		}
 
@@ -5511,6 +5513,10 @@ static int brcmf_cfg80211_stop_ap(struct wiphy *wiphy, struct net_device *ndev,
 		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
 		if (err < 0)
 			bphy_err(drvr, "BRCMF_C_DOWN error %d\n", err);
+		/* the BSS goes away, and so do all of its rings: no station
+		 * deletes the one for broadcast and multicast frames
+		 */
+		brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
 		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_AP, 0);
 		if (err < 0)
 			bphy_err(drvr, "setting AP mode failed %d\n", err);
@@ -6754,7 +6760,14 @@ brcmf_notify_connect_status(struct brcmf_if *ifp,
 	    (e->event_code == BRCMF_E_DEAUTH_IND) ||
 	    (e->event_code == BRCMF_E_DISASSOC_IND) ||
 	    ((e->event_code == BRCMF_E_LINK) && (!e->flags))) {
-		brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, (u8 *)e->addr);
+		/* the address of a link event of an AP names no station:
+		 * the BSS is down, and so are all of its rings
+		 */
+		if (e->event_code == BRCMF_E_LINK && brcmf_is_apmode(ifp->vif))
+			brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
+		else
+			brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx,
+						(u8 *)e->addr);
 	}
 
 	if (brcmf_is_apmode(ifp->vif)) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index f03d0c68d67e..be879c1113f0 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -479,9 +479,10 @@ void brcmf_flowring_delete_peer(struct brcmf_flowring *flow, int ifidx,
 	u16 flowid;
 	bool sta;
 
-	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
+	/* without a peer: every ring of the interface */
+	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT) || !peer;
 
-	search = flow->tdls_entry;
+	search = peer ? flow->tdls_entry : NULL;
 	prev = NULL;
 	while (search) {
 		if (memcmp(search->mac, peer, ETH_ALEN) == 0) {
-- 
2.56.1

