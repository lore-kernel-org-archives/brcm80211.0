Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315466;
	b=13LTiBOB/EEYKdWCto+yUSA4bED2ra7hOMUv9Lp/UM5quposzpUgnbRWYIknWXV8FB0P
	 q14YC+nN5T1ZolqHJEPjCDcetAA9HmQZBxBOSeNhJxae2x/R0kz+fC7Q2IjCcwuTDgbiU
	 OO63t3yglt3rTkxPEx1bhzdy7e2GuvPWHhSsKMzoI87u/TtIxCYqgqjmiHfiYEvfgE5+F
	 juW5mYli+2wQ0e7VE3xuMEUr23JrAaJoAth1LK7WNYCqYih9kUTLJzG+Yl5q4yznNhu7V
	 YER0Mo/wduOl74PrayWH7+b+FVF+wUyIPMQ2oFOkl0Go5i1qCRWFu6+CspFp4CaWO+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315466;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjw41vMGVBM0y6pPKTN8qmDpKG0ZKSNyROnRCafhcy0=;
	b=CujdM9f9QEvNZsfT+IDTDX4f9wTVupb/KXEIg3cGaaipgEdAvvbKaS46NXouE9xB7zYE
	 BRmNtkSh08XFoksj/aMVVegw5qJrO5AB0odPV+qy06crLhb9+wz+8iF1bdY0Y4Vm+wzhB
	 Hyckg+v8Q9WoyKEq10VUxVpc6rlL6Zx6EKp2kDukvHYmoc/E7JPd+g+ososbH1SI7cBtA
	 vaehFuYG01B90zy0Zh6fCckBuHq8mSx7OrZMxcJzioddUlWks8nSNSN9jbbKsGylxkSU8
	 H4tVUIp45luearGdY3hMTjk4OIAQWwmHFOe1LEhKgGZkB+50VyHBu4WTfqxuZ5puPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=gdFjtxBV;
	arc=none smtp.remote-ip=31.44.14.18
Received: from forward502d.mail.yandex.net (forward502d.mail.yandex.net [31.44.14.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042F3606A33B
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 16:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042F3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=gdFjtxBV
Received: from mail-nwsmtp-smtp-production-main-67 (mail-nwsmtp-smtp-production-main-67.yp-c.yandex.net)
	by forward502d.mail.yandex.net (postfix) with ESMTPS id B333AC02D8;
	Thu, 03 Dec 2026 19:30:57 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-67 with ESMTPSA id lUP572BWEGk0-DNRJLNGr;
	Thu, 03 Dec 2026 19:30:56 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796315457; bh=kjw41vMGVBM0y6pPKTN8qmDpKG0ZKSNyROnRCafhcy0=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=gdFjtxBVgecKQd1HGJiJrip321DFrxnEEurVhDghRPMazDo0J6MtG0LtkUD/43j6n
	 0zNUgCE/mvIH1LwIYWHlUPL+g7YLwqp0VfNBZ/3H0U6MVWLpGzQi+HpiEAzQt9n7mH
	 GppKGc0QtV0fKqL6HYqtxV7XsI5DYw5Vq0CBleoA=
Authentication-Results: mail-nwsmtp-smtp-production-main-67; dkim=pass header.i=@yandex.ru
From: Sergey Armodin <dolph-in@yandex.ru>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>
Subject: [PATCH wireless-next 1/2] wifi: brcmfmac: pcie: clear the driver data when probe fails
Date: Thu,  3 Dec 2026 23:30:45 +0700
Message-ID: <20261203163046.107857-2-dolph-in@yandex.ru>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203163046.107857-1-dolph-in@yandex.ru>
References: <20261203163046.107857-1-dolph-in@yandex.ru>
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
Signed-off-by: Sergey Armodin <dolph-in@yandex.ru>
---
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
2.56.0

