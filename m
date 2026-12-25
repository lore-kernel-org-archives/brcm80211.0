Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175703;
	b=aFOl8Pq7d/0X6TsBjDDbbvXbP3SO6XX95TJCH2rQY2VFV0LFmB2oKetT6ZlqpSvI75Y2
	 jV+IgQIPlegMR/aoPkafa3iiIe0NHyAjq9Wyj3wW/c9JdCKf5kEG4F9tp9NSzMM50SBDs
	 pGXihZRaGAHixK8zl/MA15JJVUwfhwwxEc8hW2JIybhwbJuioADzI7m/+fXJa2K4kq65j
	 ldmzl/NXU4Joljl4ubm5MKqH60kiaaWx9BQHoI/hpKoP5+dJtkP21qnLKESKJqofo4yJr
	 fH7Z+sJ4dPJZVH9MxGnPqMiTXrZPTYnhauwYaKjdUKjjp77M/M8QJd7710oBE8ISYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OaBOzx4wdmS3ujSG6JHBodBObCEngwRaPlF8rwoLGv0=;
	b=GwawFWz9dMrAYtGaffaDez3x2b6LihH04m9LGf68HRwnJN8L2wKJ9he/hEIRoyk5+220
	 5/X1VbQp0p70Q0pXKuS0t1c5C99YBFOu+czJJTifLO1s6jDKBgUWN3k5zOXNKMSL3x7Ia
	 moKzaHdp5yfxD1MlwVCtzozly+fkEKMMTbycTxJzGiepbl/zRGxlwVPXxkZ8/L/SUAASU
	 xA1KC08z8nMPFB7353PaQxwqyFhmsOmVVMTjrvrEj58W7VSn23RgdDqYOUqhU+FqpvT5x
	 PiDg3A+uWaZyzhExuqcj2GDr843DVzl65C64r+Zw0NJWImpJgkFoH9gA/QeIxgUu+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lVd3YPEB;
	arc=none smtp.remote-ip=95.215.58.239
Received: from out-239.mta1.migadu.com (out-239.mta1.migadu.com [95.215.58.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C38606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 05:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lVd3YPEB
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=fCClKx0g7nAM4L6kuoasju52s+Iw3e+MJoCjtQjShBE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175699; v=1; x=1798780499;
 b=lVd3YPEBsK269OJqZGiCfADxVpvIU/gMHAm5BXz69z/E00wEnx/aglhwUj3ikJAs6nvYaONb
 mUd+ZSaru1YKmKAIyi8RDlQFAjJwPpeH7wsJQUEK9ak6gR22Mv5IQVcBZuAwRlQatTIEUtYNHaq
 cAVSUDYkR6PbsB8n3/XfjNfY=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f3481fdc12b62dc4;
	Fri, 25 Dec 2026 05:14:59 +0000
X-Mizu-Trace-ID: f3481fdc12b62dc4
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
Subject: [PATCH wireless-next 0/6] wifi: brcmfmac: fix the recovery after a reset and resume
Date: Fri, 25 Dec 2026 06:14:22 +0100
Message-ID: <20261225051449.432140-1-luka.gejak@linux.dev>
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

These patches fix crashes and hangs in brcmfmac when the firmware is
reset, when the setup of a PCIe device fails, and when a PCIe device
does not come back after resume. Patches 1 to 3 are for the reset and
the setup, and patches 4 to 6 are for the resume.

The bugs were found while adding support for the BCM4390, which follows
in a separate series, and the patches were tested with that chip in a
Pixel 9 Pro XL.

Trijal Saha (6):
  wifi: brcmfmac: clear the pointers of the wiphy when it is cleaned up
  wifi: brcmfmac: do not wait for the reset work from itself
  wifi: brcmfmac: pcie: do not reset the device after a failed setup
  wifi: brcmfmac: pcie: send the resume message in the up state
  wifi: brcmfmac: pcie: fix the pointers after a failed resume
  wifi: brcmfmac: pcie: handle a device that is gone after resume

 .../broadcom/brcm80211/brcmfmac/cfg80211.c       |  5 +++++
 .../wireless/broadcom/brcm80211/brcmfmac/core.c  | 12 ++++++++++--
 .../wireless/broadcom/brcm80211/brcmfmac/pcie.c  | 16 ++++++++++++++--
 3 files changed, 29 insertions(+), 4 deletions(-)

-- 
2.56.1

