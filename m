Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315464;
	b=jlOubxvHqQnPiVOy+SeeKL8Z6uB8wzH/D5Cub7FQqFCuELjPzA5DZtPKnLtwCQIMhUYb
	 ztKLwNgolMERUMkBTmIArYwR/FyfvY0lh11mWesyCfvvrk8stVF1hbucZr+8r45aasYjb
	 VSfcOaKQi/OGkWtQhFAuUeVJPuTpVrU4M+Ej4h5L8ynT29nFukobaDiXNjNA27OK2jawQ
	 rEI7HrOXn9n0deh0svgJvYAj1Nokv51hi9Ruda36wZKtd1fpe0NKlx56uqnqgl5reIzyp
	 DmUwTPLlV0xCTq01XQZnIDcmqMAITFjp8oKoeqZnhYXE8P0SWcfLj1kOzIz/KJeMjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315464;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oE/9FINCXqB4fDdIkE9nMobgEbdB8WJ8cSHJljnv8gQ=;
	b=f9NvjTTKXIRebiCeaH2CagXDnD5o2Zqwo5QfWrXZOk7BpfmU3AxgDAMtycgJlmoESEtB
	 oLo1JJ/vNhp+1uTCgNhPbs8IS54mOPVOwlAWzXnNGvmlEp/pPx9KG/f+Kt+kfUshpxsYB
	 lQ/s0hE60TBbVQ871CQa3EvuTzlOv4lD0ctaV6fGPU71CApP3f/ksQfhEyeOVB9jbtT2G
	 md6bl7Wf8lCm2fKIElQnUCXde9p53g8wwEU7f2N4RzCFMg+d2Be671w1iWiT9GfEdiV/P
	 EdBk+CbG9vIWDpW2P5ZC/+9aHeH90BtTMAd8iQCorJsk2/WvZ7dRoIaAGnpxJp3FmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=hBJczwVx;
	arc=none smtp.remote-ip=51.250.60.162
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FBC606A32F
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 16:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FBC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=hBJczwVx
Received: from mail-nwsmtp-smtp-production-main-67 (mail-nwsmtp-smtp-production-main-67.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id E1CFDC0176;
	Thu, 03 Dec 2026 19:30:54 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-67 with ESMTPSA id lUP572BWEGk0-ffzMDavH;
	Thu, 03 Dec 2026 19:30:53 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796315454; bh=oE/9FINCXqB4fDdIkE9nMobgEbdB8WJ8cSHJljnv8gQ=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=hBJczwVx09AlI8efwp73bbs+BRSGImRChsxIXNnaQLov0gZvN34rgrTJuBQETTtci
	 3CG1mcSTFy9bO+h2N9+GZDqZAeqznR375sb+S95Fiwo6juddivH8dP8DiUPli8o9Nl
	 Oh8MgsgaU7ti8YfJoLsBhEiV8SV/nyuLNNctPWp8=
Authentication-Results: mail-nwsmtp-smtp-production-main-67; dkim=pass header.i=@yandex.ru
From: Sergey Armodin <dolph-in@yandex.ru>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>
Subject: [PATCH wireless-next 0/2] wifi: brcmfmac: pcie: survive hibernation on MacBookPro14,3
Date: Thu,  3 Dec 2026 23:30:44 +0700
Message-ID: <20261203163046.107857-1-dolph-in@yandex.ru>
X-Mailer: git-send-email 2.56.0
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
once the hibernation, or a failed restore, is over.

Not addressed here: when the bus reset after a firmware halt reads the
RAM size while the chip returns all ones, brcmf_pcie_setup() writes past
the TCM BAR, because rambase + ramsize is not checked against the BAR
size. I can send a separate patch for that if wanted.

Tested on 7.3.7 with the changes backported, compile-tested on
wireless-next.

Sergey Armodin (2):
  wifi: brcmfmac: pcie: clear the driver data when probe fails
  wifi: brcmfmac: pcie: take the device down for hibernation

 .../broadcom/brcm80211/brcmfmac/pcie.c        | 92 ++++++++++++++++++-
 1 file changed, 89 insertions(+), 3 deletions(-)

-- 
2.56.0

