Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225352;
	b=rj6IeEXa2pkWB22zv2qSgBH6ZEB5nux5JEibEAaF7pgIvjSAKtEyTkCUaWKPP68Vn8AD
	 ZWSdKopOTxH1XgJfcJUN8u6lTZZ61rFHK2VUqOKMLcmKJNov6lA//0zc+ZYfJOBYrv39s
	 N/c4ly63CaDt81OrCIEoCItx+o5dkKXMswQ8DNgdpIdPQu8HUUXoETehJ3vcHSEMSnwPS
	 YXwkRN3jwxMVWz1f2nPvUu2irtrCQi1nZHs1tzRLY5CtWh9BF6RVNNIignIj2KGyHSgjt
	 JvSda3jLqTvV+Qe9OQYlr0NuptiuA9b1hSpjqFcYNAC2nI08RqP5aOfoJRYCGgXFwIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225352;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FcDaL4Wumtz20q+IRuPeAl8rEPKzHkAXHcumvRHTEEE=;
	b=qYOHbOOtC/fRLERtsmQw6DvQOBfEq24/lwau490tuq2dFny22xFKPQSIn2mFGw0+cZat
	 rXwGAk5HZxPXw1XiezRbcEU+qDxRSvpl/cX3BKLIjnHYkpl/fOWZtqW/aS3mfpxn3vWg3
	 hBruS9+zcDbMA3+Hi/WrWBmHPbfDJA5PMIkvLg5h8OrO7iM+jgD33K7/DqJLsAWM3mpFU
	 4B6XbyvsXEJKawz7fB/ABgQ5BCOaIe3zkj/uWxnOTFLI85ECG+OYxIKHtquBwz/xiwYVl
	 BvQPXnt0tMJIVn7+0zIAMRmHn5KrsJfV7IAnjB2prsvylOY4y65LiD8BuS8MgrwsPRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CICKisqw;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD46606A320
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 19:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD46606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CICKisqw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798225349; x=1798484549;
	bh=FcDaL4Wumtz20q+IRuPeAl8rEPKzHkAXHcumvRHTEEE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CICKisqwrIA2/dO1ihOvb5p1LEKml71OaztTNwktwP+/fy5E/+XzfJhz8b7lPYhNS
	 47oVkoC26Xv6OcwAP/USmbCg3JGuy65wXPRX+Vf8S2zT6WopSbPaSeVBGOOK6QuGmy
	 1eeC2ZuPI27Owv5MDpQJUgDcL4SJETkyynpuw35pGihqZuNkQpqwbByhrznVdUHkpb
	 ZcO3jEUxA72RFnWOmYBo6aP+r2sF2zzNiNETCV9dpJFRUyiMzacjUs/T45pz5243XJ
	 f0uKawFLp/ivgUvJoTi/6i865OKt7cpwPD+ktPZonoYvBmzAjYh/qM5IElMv/vLnxx
	 ejqYM+bANE61A==
Date: Fri, 25 Dec 2026 19:02:26 +0000
To: linux-wireless@vger.kernel.org
From: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
Cc: arend.vanspriel@broadcom.com, brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, jc@kynesim.co.uk
Subject: Re: [PATCH] wifi: brcmfmac: reset dongle on repeated dcmd timeouts
Message-ID: <179822534290.10858.5443436900338353593.robin.cohenselmon@protonmail.com>
In-Reply-To: <179822302707.87467.4656691703920747823.robin.cohenselmon@protonmail.com>
References: <20261225181825.86423-1-robin.cohenselmon@protonmail.com> <179822302707.87467.4656691703920747823.robin.cohenselmon@protonmail.com>
Feedback-ID: 36477489:user:proton
X-Pm-Message-ID: fef5e8916172db00647f5b03219803ff4398ed20
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Tested the escalation path on Raspberry Pi 5 (CYW43455, SDIO, kernel
6.18.65+rpt-rpi-2712) with a test-only module parameter that forces dcmd
response timeouts (this parameter is not part of the submitted patch).

After 3 consecutive forced timeouts, the escalation fired as designed
and the dongle recovered:

[    6771.781864] brcmfmac: brcmf_sdio_bus_rxctl: dongle unresponsive after=
 3 dcmd timeouts, resetting
[    6771.781868] ieee80211 phy3: brcmf_fw_crashed: Firmware has halted or =
crashed
[    6774.401624] mmc1: card 0001 removed
[    6774.619928] mmc1: new UHS-I speed DDR50 SDIO card at address 0001
[    6774.620313] brcmfmac: F1 signature read @0x18000000=3D0x15264345
[    6774.765479] brcmfmac: brcmf_c_preinit_dcmds: Firmware: BCM4345/6 wl0:=
 Aug 29 2023 01:47:08 version 7.45.265 (28bca26 CY) FWID 01-b677b91b

The SDIO card re-enumerated and the firmware reloaded successfully. The
AP came back up (channel 44, 80 MHz) after restarting hostapd, as the
bus reset drops the AP configuration. A single timeout during recovery
did not re-trigger the reset: the counter is cleared both on escalation
and on any successful control response.

This addresses the "escalation path itself still needs to be exercised
against a real firmware hang" caveat in the commit message. Happy to
send a v2 with an updated commit message if preferred.

Robin Cohen-Selmon

