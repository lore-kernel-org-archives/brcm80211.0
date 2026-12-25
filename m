Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216290;
	b=hFRtsALUs9g8D/VyPZ6qwvPQy5r21oTv98yfmDy7AHjLsK1cm7vwnv5T4DUznbM3mmiw
	 hoGrpHZelVZnqHZ4AdhWmq7LggzFGhDTbp1XtmZV5O1YaSF42AiaY2Jt7Dxtp6JD1i6wQ
	 sAbKaNN+69YJwWKl2fh67K7NKpdYN463PH4Vapp3GCszjiU5Ktg3XQzIr5DBjxkwwRcvb
	 ZQ3iPK80YsXQYJGi/goSUf7jvZ3wgTo0BEzVxK32Q5wNxd+7tmvUPIRhcKgTwJaxtvuJX
	 r0dVheLbH+t8wbhkRCagdtSl6fOOVkJqcsgX07lU38U3naWFgDZbPT8cZCfSRWtPJYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216290;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Oma2q486mXt6mee9NUt+uRAUgjvJ/XzohuEQ7IZFYHY=;
	b=nEm0OTIRjPYJcJhboNBy4jWZp/I7jLksZHh/Gk8Jx0gcYOGhValyuRH2fM7vhhckhVPO
	 5MIvqgFnScmfOgiF5HQDCO2x4F+sup5vka0bjKrd1/n35J7wCFV/lFUEArIRjGe9R7Lfs
	 RYXffJak4Uuvs8CCQctUlyTy/LEOq1DgZjlE1Tn6PZzS2Idv6zSbQy7ZQiHFkeIHQXR8p
	 oPcWZKK4D0ah9xNZETH4KKuezzARUDzsKHcLjltlM8pM/xkU6tsf5E0CphbfIRHdF1EvF
	 4pejYGt+iK73Vee5rNtl98UMUp9bgJMyawKAp0yrUcjZ/HBqD+2AClE74j0dSYYpiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yq2p1y1L;
	arc=none smtp.remote-ip=95.215.58.249
Received: from out-249.mta1.migadu.com (out-249.mta1.migadu.com [95.215.58.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E96606A31A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yq2p1y1L
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=YhtxVRok+IuQLdmzacls/zGjYREoWaj0GdaR/QpoAPU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216287; v=1; x=1798821087;
 b=Yq2p1y1Lqd68DYCFuyYMWaIxiTMyZCwIhqJ588alEXWza6Xa/chpFPcrrsBGJKxCep2rWBGh
 rLCkoMV2ZNts6zhJL++ddik1dd3To/icDytkwe9IbnHsaO2+3CwFrnum4ytAD6Qs2Tvd/MlcYAI
 4/zLSQNaOXoZt0W3quV7FZ0w=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 22911d2edc18cc27;
	Fri, 25 Dec 2026 16:31:26 +0000
X-Mizu-Trace-ID: 22911d2edc18cc27
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 00/15] wifi: brcmfmac: add support for the BCM4390
Date: Fri, 25 Dec 2026 17:30:48 +0100
Message-ID: <20261225163108.685822-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the BCM4390, an PCIe 802.11be chip used in
the Pixel 9 phones. It covers station mode, as AP mode and other features
need more patches, which will follow in separate series.

The series was tested on a Pixel 9 Pro XL with downloads at 1.1 Gbit/s,
unbinding and binding the driver, and system suspend. No other chips
were available for testing.

It depends on "wifi: brcmfmac: fix the recovery after a reset and
resume", so that series should be merged before this one:
https://lore.kernel.org/linux-wireless/20261225051449.432140-1-luka.gejak@linux.dev/

No rush on either series, enjoy your holidays.

Best regards,
Luka Gejak

Hector Martin (1):
  wifi: brcmfmac: describe the BSS info up to version 114

Trijal Saha (14):
  wifi: brcmfmac: support chips with the NCI backplane
  wifi: brcmfmac: pcie: move the BAR1 window to reach all device memory
  wifi: brcmfmac: pcie: support version 9 of the shared structure
  wifi: brcmfmac: pcie: wait for the complete shared structure
  wifi: brcmfmac: pcie: reset the function of the BCM4390
  wifi: brcmfmac: pcie: keep the BCM4390 powered for transmissions
  wifi: brcmfmac: pcie: enable link states only while the BCM4390
    firmware runs
  wifi: brcmfmac: msgbuf: clear control messages before filling them in
  wifi: brcmfmac: msgbuf: use separate packet ids for received data
  wifi: brcmfmac: support version 3 of the join parameters
  wifi: brcmfmac: accept a handshake that waits for the group key
  wifi: brcmfmac: do not reconfigure self-configuring firmware
  wifi: brcmfmac: add support for the BCM4390
  MAINTAINERS: Add BCM4390 maintainers

 MAINTAINERS                                   |   9 +
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 131 ++++-
 .../broadcom/brcm80211/brcmfmac/chip.c        | 265 ++++++++-
 .../broadcom/brcm80211/brcmfmac/common.c      |  34 +-
 .../broadcom/brcm80211/brcmfmac/core.h        |   6 +
 .../broadcom/brcm80211/brcmfmac/feature.c     |   3 +-
 .../broadcom/brcm80211/brcmfmac/fwil.c        |   5 +-
 .../broadcom/brcm80211/brcmfmac/fwil.h        |   3 +
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  |  63 +-
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      |  50 +-
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 537 ++++++++++++++----
 .../broadcom/brcm80211/include/brcm_hw_ids.h  |   2 +
 12 files changed, 945 insertions(+), 163 deletions(-)

-- 
2.56.1

