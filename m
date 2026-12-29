Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573338;
	b=5k+1GJMeI6Ok4Wk3XZQzuMDWTDGwMvEdqMncsrGUMNTl1YJmlMsF87G54GCND4nyNAXt
	 vkCBUml5bq/uhFN7yRk44+MxIZzOXK3TkVmr0fj1IGX21Z71STtuXNmxiytceYjVKItad
	 nkklUuIHLbVaRMm3scpT9HvNXQXaCmgM1+JfDDiY8c3FScF3KK/so/7Z3Hc8cKH8K0MzE
	 7XRYoxiOdqZudv6v2EyqxC+cyWsaRpaVwRsrFRJfPEtVM4QKG6e9eV/bQY9BD1/zsw1yb
	 7oFWfMga8CLlJGfLjih+8W2OITXc1E2s0y3H0gxlsQIPvllfMHhJ+AO0sVfNLli+k8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573338;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y+I5d10HcRRBCDv5vyjcW91q7oNMaPGwSe+4o3fc0Lo=;
	b=gwtXprV12cPMketGdNVJhrg03jbZ/NFS28ZXMKSL8WVJSvHbjXtIalBEEnoFv5oAhaDy
	 ezrMkMOuMLPkABO/SLXrKgL6Gx4QD/6LlFNrfbwMeoaXgd6N2c8TsnHiJtNuruQYyi1ZY
	 lEIjUcoxaDnKC0+53sMZwSMKAthRfDwAYd26z8N1+8kvAhPs94jxQZoYCEJlNuhtexTbC
	 9Ja92W0Npz2CW6ZmY3ZuBBi40E/fg37s2s26RfPP/ad8q4HgFzpgvf9AbYPZ3UnZWdtFQ
	 BJD4dbJq3JB2jZ0xiAoP6HuUAOaJAWFaAps+6Of1ABfsjf7URycWjRi2Uojpu4TOa0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uKPm4Q7V;
	arc=none smtp.remote-ip=95.215.58.116
Received: from out-116.mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B181606A335
	for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 19:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B181606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uKPm4Q7V
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=QV15fiIqYYaLQQUw2aor297ivwaiKLtpvxPGWSC+Yhg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798573335; v=1; x=1799178135;
 b=uKPm4Q7V8IqLYuYXx8RaYRnxRKNnj0wN0paFQGCDnerr3mtJhXmag/OzJWZI21j6LJdcYnqY
 kwU/rmXpOI1rghs+rwQjvO352g44MGLcrjMdecgzVbpo41J7ofZqZ8zL/JxZIwVoUwVsyB50gJ8
 UCyayJZq6U/6/DfG2slEF0Ww=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ff1ff4625c94d86d;
	Tue, 29 Dec 2026 19:42:15 +0000
X-Mizu-Trace-ID: ff1ff4625c94d86d
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 20:42:12 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Kordian Chmielewski <kudzo51@gmail.com>
CC: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org,
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com,
 trijalsaha2012@gmail.com, marcus@means.no, Hector Martin <marcan@marcan.st>,
 Michael Reeves <michael.reeves077@gmail.com>,
 Jason Huang <jason.huang2@infineon.com>,
 Carella Chen <carella.chen@infineon.com>,
 Darren Li <hsin-hung.li@cypress.com>,
 Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
 Daniel Berlin <dberlin@dberlin.org>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_wireless-next_1/6=5D_wifi=3A_brcmfmac=3A_cle?=
 =?US-ASCII?Q?ar_the_pointers_of_the_wiphy_when_it_is_cleaned_up?=
In-Reply-To: <20261229192146.853299-1-kudzo51@gmail.com>
References: <20261225051449.432140-2-luka.gejak@linux.dev> <20261229192146.853299-1-kudzo51@gmail.com>
Message-ID: <A121BCCD-FA63-4F86-A632-8ACC8690B34D@linux.dev>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Kordian,

On December 29, 2026 8:21:46 PM GMT+01:00, Kordian Chmielewski
<kudzo51@gmail.com> wrote:
>> A reset of the firmware detaches the driver and attaches it again with
>> the same wiphy. The bands are freed in between, but the wiphy still
>> points to them.
>
>I ran into the same bug on a BCM43684 last week. My fix would have
>been nearly the same, so I tested yours instead.
>
>Without the patch, the first reset through debugfs ends in a panic:
>
>  WARNING: CPU: 2 PID: 378 at net/wireless/core.c:972 wiphy_register+0x510/0x8bc
>  ieee80211 phy0: brcmf_cfg80211_attach: Could not register wiphy device (-22)
>  Internal error: Oops: 0000000096000005 [#1]  SMP
>  pc : kfree+0x38/0x23c
>  lr : brcmf_free_wiphy+0x90/0xc8 [brcmfmac]
>
>With it, six resets in a row worked, three on each of the two radios,
>without a warning.
>

Glad it was helpful.

>This was on a TP-Link Archer AX6000 v1 (arm64) with no network running.
>The driver was the one from wireless-next with my RFC patches for the
>BCM43684, built for the 6.18.67 kernel of OpenWrt.
>
>Tested-by: Kordian Chmielewski <kudzo51@gmail.com>
>

Thanks for the Tested-by. I will carry it in v2 (if there is one).

Best regards,
Luka Gejak
