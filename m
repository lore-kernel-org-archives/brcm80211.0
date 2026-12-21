Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854321;
	b=TCH4sa7zLROOLju98hTS3ADBubm0ghlrinqXySp5Iqkv6LXX5WdR8E7KBLIpBPOVK3YO
	 jcDB+MOddItrOkleEPIBB1sBqmJDEL7EC4q4Su+kPW8yTMx55Utaty7CJhLC88tpjp8mo
	 y9/nqt2Eo39SAoQovBXiXCQcc+fKr1Hgxb/FK18rEXpX1tZw36eN9cy7yfxYrasGoNU1e
	 xfoCeqNftBzmL0tcImu63ubIjULjYfB47Ulq1Icynl2qiD5F4aPM8iOrc4l4rE3Sq/arr
	 m/RXcleBX9Yu4qLNd/719iDxhMGmevLNm9VNYelnSsF6MME0W7+xURKFEQhE0oz+Pwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854321;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=147+5dE9QhuFgKir6Xac4ZcYalLsieS/p6cz86d/sQ8=;
	b=Hn9Z1chLWAFkzHg2zE9Mp3bkSSjQ4vMQ/TncoF/60UFh9jGss9ZPo4PfZcI5pBETBsAy
	 PnmAF2dzJ9Ec8x82oCAEZaJ20OuTC4Ry4JTcYUZiPh/gjP5dT2wbqn/0yhQc1x3iv1KrR
	 6yC890dlrQlIgf6lig+C24pycW/r4C8pqE7RbQWLBF8IimLKZkgeJhe0GXqI0XFLoq8Ph
	 UpYF7/zXzM4a1gsA/LA65gPhYurfNlP7Bxp8FGVZkDdQVL/6Z1vN17wOxqcWhcyMKyaJ7
	 EQHtgM1451q/7VfMkHD4ksGxfvEdn450M74OoxOYMmRe0I6yc/t19su199C3draUkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=O5iGL6ay;
	arc=none smtp.remote-ip=51.250.60.163
Received: from forward103d.mail.yandex.net (forward103d.mail.yandex.net [51.250.60.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB49606A33B
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB49606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=O5iGL6ay
Received: from mail-nwsmtp-smtp-production-main-26 (mail-nwsmtp-smtp-production-main-26.yp-c.yandex.net)
	by forward103d.mail.yandex.net (postfix) with ESMTPS id F41AAC00AB;
	Mon, 21 Dec 2026 14:58:27 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-26 with ESMTPSA id IwcgQXle9Sw0-YbiSdflV;
	Mon, 21 Dec 2026 14:58:27 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797854307; bh=147+5dE9QhuFgKir6Xac4ZcYalLsieS/p6cz86d/sQ8=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=O5iGL6aysmRNfMO+G58MyJwXcQjPLZNC0jU7N2sj8vBz6LhJG93qxVTw9z61XHhtq
	 ZHWZI1kswaIWXdP66Z5Qxqh+0e+DQGriol5/DROplXaqL7H9uX1td9uNCPK+bpIr0a
	 WxWx4CGp+73JkYs08kqyrD36nfT69caMdp5d/JA8=
Authentication-Results: mail-nwsmtp-smtp-production-main-26; dkim=pass header.i=@yandex.ru
From: Sergey Armodin <dolph-in@yandex.ru>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>,
	John Linville <linville@tuxdriver.com>,
	Hector Martin <marcan@marcan.st>
Subject: [PATCH wireless-next v2 0/2] wifi: brcmfmac: pcie: survive hibernation on MacBookPro14,3
Date: Mon, 21 Dec 2026 18:58:16 +0700
Message-ID: <20261221115818.238678-1-dolph-in@yandex.ru>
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

On a MacBookPro14,3 with a BCM43602, Wi-Fi does not come back after a
hibernation. The chip stays powered while the system is off, its
firmware traps, and afterwards the chip's core registers read all ones,
so neither the hot resume path nor a new probe from .restore brings it
back.

Patch 1 fixes a stale driver data pointer when the probe from the resume
callback fails, and makes the suspend and resume callbacks skip a device
without driver data. Patch 2 takes the device down in .freeze, as an
unbind does, which resets the chip, and probes it again from a work item
once the hibernation, or a failed restore, is over. In v2 it does this
only on the boards listed in a new table, which for now holds the
MacBookPro14,3; other devices keep the D3 handshake as before.

Changes in v2:
- Patch 1: add Arend's Acked-by, no other change.
- Patch 2: restrict the remove and reprobe to the boards in
  brcmf_pcie_hib_reset_devices, for now the MacBookPro14,3 (14e4:43ba,
  subsystem 106b:0173), as Arend asked. Other devices keep
  brcmf_pcie_pm_enter_D3() and brcmf_pcie_pm_leave_D3() for .freeze and
  .restore. .restore is set again for all devices; on a listed board it
  finds no driver data and returns. Retested on 7.3.10.
- Cc John Linville and Hector Martin, whom the cc_maintainers check
  flagged on v1.

v1: https://lore.kernel.org/linux-wireless/20261203163046.107857-1-dolph-in@yandex.ru/

Not addressed here: when the bus reset after a firmware halt reads the
RAM size while the chip returns all ones, brcmf_pcie_setup() writes past
the TCM BAR, because rambase + ramsize is not checked against the BAR
size. I can send a separate patch for that if wanted.

Tested on 7.3.10 with the changes backported, compile-tested on
wireless-next.

Sergey Armodin (2):
  wifi: brcmfmac: pcie: clear the driver data when probe fails
  wifi: brcmfmac: pcie: take the device down for hibernation

 .../broadcom/brcm80211/brcmfmac/pcie.c        | 114 +++++++++++++++++-
 1 file changed, 112 insertions(+), 2 deletions(-)

-- 
2.56.1

