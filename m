Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854320;
	b=k5aWsJX5j3OZJttOBtGPsFZ/VxhplMTnFveYQ4Vz3grY+4tn2rAswcsDdFgN1Hf+jGvy
	 LXEIZfAhg+PQ1m9PLP6LlpXOoTCqch1uw3slXM9jb60BHYOurc5nFBcKEfKIPz1oo3oWe
	 HjEAsKmkjSsAEiccNP3E/EYhv1Te15bTDAAyECg+RSPPwQGqWktB23OKILwi6UF2713sB
	 doXIBZaM3qM0cfra60+nbyn6h+GdYjXpUuZxg6Sg93y50jkQqUJImcw+c8206T0X47g1M
	 JPtJ6qlP+qcyzQWH0gGz5SrwfdJ63FZK7Jfh2VWQX47xD2Rl02dMhoKF3W+0oMVlFdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854320;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFsL/4TbVuBsSkbKAiICFdirMEFDySP5V4VfsZfkLUM=;
	b=YypNI3LD5tQ8OOHRg7o1V3GHJbC+yJ4enQbyZbQIx+76UpQEK1i3zWVYmitH+1D0+TXm
	 Q67b2lw5F07EFMRloxMa7Fn+EwCuYaqCoUbNZhQ/y1hcPFKAo4TZ+VmqPKrPEr6ovrVNg
	 t/o4Fwr6tjvtfvKY2H390SmbGlmb8c1c3+XVTG2crPw/LRAc/HWWTfEKvVv7riRgqPYpe
	 OJzSnQtqdP1X8F90v51c4r0JObSWWHT88an2GCiY+0pQ3ADwTNqM7uNhJHY3+WFyQUPwu
	 w/1HEXj9RkV9B6YrCTRIYiE84Nhj64q6GAFqQ1bPzFSVBHNbEsvZBkoTHPDR0JZX5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=rWAjxIu7;
	arc=none smtp.remote-ip=37.230.174.44
Received: from forward504a.mail.yandex.net (forward504a.mail.yandex.net [37.230.174.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3D0606A31A
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=rWAjxIu7
Received: from mail-nwsmtp-smtp-production-main-26 (unknown)
	by forward504a.mail.yandex.net (postfix) with ESMTPS id DCA9EC001B;
	Mon, 21 Dec 2026 14:58:31 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-26 with ESMTPSA id IwcgQXle9Sw0-7z9OmwSZ;
	Mon, 21 Dec 2026 14:58:30 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797854311; bh=yFsL/4TbVuBsSkbKAiICFdirMEFDySP5V4VfsZfkLUM=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=rWAjxIu7+JpFTk/nsKGRwcKPv4bw4B9VM+xwz4dPp10KopDKp2bgNhrEPMuJFcatX
	 Tna4yqYNf427a2BSlPbBDp0zgHTmQ7wltaNiykFKYqVWWAebvKzT7c1RRDdC2jAXbN
	 213mp44z9RHsjPBwjACXBwrnF1k2zwkQcMhLZoF0=
Authentication-Results: mail-nwsmtp-smtp-production-main-26; dkim=pass header.i=@yandex.ru
From: Sergey Armodin <dolph-in@yandex.ru>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>,
	John Linville <linville@tuxdriver.com>,
	Hector Martin <marcan@marcan.st>
Subject: [PATCH wireless-next v2 1/2] wifi: brcmfmac: pcie: clear the driver data when probe fails
Date: Mon, 21 Dec 2026 18:58:17 +0700
Message-ID: <20261221115818.238678-2-dolph-in@yandex.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221115818.238678-1-dolph-in@yandex.ru>
References: <20261221115818.238678-1-dolph-in@yandex.ru>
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

brcmf_pcie_probe() sets the driver data to the bus it allocates, and
frees the bus again when a later step fails, without clearing the driver
data. When the driver core calls probe, it clears the driver data itself
after a failure. brcmf_pcie_pm_leave_D3() calls probe directly, though,
to start the device again after a resume that lost the firmware. If that
probe fails after the driver data is set, the device keeps a pointer to
the freed bus, and the next suspend or unbind uses it.

Clear the driver data before freeing the bus. Also skip the suspend and
resume callbacks when there is no driver data, which is the case after
any failed probe there.

Fixes: 9e37f045d5e7 ("brcmfmac: Adding PCIe bus layer support.")
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Signed-off-by: Sergey Armodin <dolph-in@yandex.ru>
---
v2: add Acked-by, no other change.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..4fd8605 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2982,6 +2982,7 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 fail_brcmf:
 	brcmf_free(&devinfo->pdev->dev);
 fail_bus:
+	dev_set_drvdata(&pdev->dev, NULL);
 	kfree(bus->msgbuf);
 	kfree(bus);
 fail:
@@ -3059,6 +3060,9 @@ static int brcmf_pcie_pm_enter_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
+	/* Not running: probing it again failed. */
+	if (!bus)
+		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
 
 	brcmf_pcie_fwcon_timer(devinfo, false);
@@ -3095,6 +3099,9 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
+	/* Not running: probing it again failed. */
+	if (!bus)
+		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
-- 
2.56.1

