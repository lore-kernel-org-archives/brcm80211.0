Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142005;
	b=R+jrRYF55UMpRGcMxY9yoK3zPYnu2+dIXyikpj5FWZjG+MdRilmOsUpt3cOM/0k6PsUo
	 1nUh8mld/xxZ12X9Y9hGkLEciJoenCuxvu9LSmdqnlLf3HIkfCnVsySUFrk5NS9NOIXHb
	 38HGe/rpM2bND86KzlU9gO2qn3zpcS0V3yIVoRGyAYmJ8UspHxbnZPmukav713ht5sBdr
	 m4kDY7qDbeVwfypIgIZLIwJXgub5WASC03nk8MkhPrrL6l9cI8GEsJWVVvs8OZsIPgAGs
	 u27V1xxbE6iYOeoR1qOOUNFczia5yCduxqt+5Ux74kLaay1bA0OvEf2ir3Qf01LmFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
	b=Er8i9OelzqisEGDLuO18aJ+DXCX9tL2LObv/vjz0Ailjx9RVbtjmfgtZUifXDV9585Ep
	 nFopGHv5chY6Q+tPSDVz6xnq3K0uuxYmgpg6DXZpu6N66myDomAFTv7Lkndv94V+8EAgz
	 De+jAK5WbUqPq2cqOymjsar9b5EapNzGFD1pPFabAsIG3wBU4KqccmwejUgeqR98AlA/y
	 GWclSYE4YwgJ2POpA0aA6i+lbXmfFHJ2bvs95o4fB1w2Imf1HmgOmnVHm8xmt0RVqM7oh
	 /T8VnOPsU6VJ5D/HT6gGfpFPC8g8BjlTdqz4NSJ+H/Fdt/A/9YiM2ok4xlWUYhIQMwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwVaveJ4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB847606A31A
	for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 19:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB847606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwVaveJ4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so28934895e9.2
        for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 11:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798142003; x=1798746803; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
        b=LwVaveJ451Gqa2IfQMZIIQlmDGR4JmvEXZw51jBoowmtaDHhmk3fgj5OvrdzkT4IEV
         AZx63tTyIjT3NdjxOfjQpImjXXpsXSoVkhGBdANijAxMxnHKGhcPiapQBMLNKhHhGRfa
         RuyM8qLJbt39ayJB4LteXf+QckiVupYJ9NPbiYKAQr1ly331u0yHyJ9Gop2Zjum5sry0
         8ACKz5SGKmrmDPVpuGcEMZHWk2BKrVZ/HkIJlsf02x6YWM6hfbUGI+JPn8xdBX+ZlBC+
         bWizoqpAHgcJvBK663K7wZa0T7XeBzwzG14/fwHXMbu/SS2D9TbgpxqztM7Ds3NSxfBK
         F/4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142003; x=1798746803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
        b=vYuuLcWUuwIv99GxTmFWPCuixc1Uj6k+46P27zUtZYeu65ZJdoW+HVucsFfXYemv10
         01b0R5xcsExK/YadsBudskIxO/HF8yN37FZmXqL4xtJoNwC4Kga0OP6NZkIQ2YZhOPWm
         ulUh7XPvHlGQVYQkKMCGNs1LTFTwnK1JnCqDVcDXf7tHLKbplAg8B8C6+mt7QXbuHy2l
         QrUG+p5y5LFMtY27zG2WEx2+pOpmoFknFAmVVcb93o1hvZ0qh4H+mu1l2jRKuavsvZ7F
         IoMQHMI5Mq5JKOZmgYHhgQUDqFu+cjdEbZe9CD/EMDUGaWy65yeP3GNmfGXJE+LfuGs1
         s3Sw==
X-Forwarded-Encrypted: i=1; AL+hErGoHwLmp4KyKI2nBjmaxplxYHtvRzHJJtU7F1hOz11pxh1PvrmJRMyAumzSB8oaXoHPXYl6J39KaaU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGXYmag/jmiG4+bno8OtF4+HqOFaWeZ9b73pQuWDZUWfvvfaywF
	qAWs/08YYlU+zre8V9/WIHRzAOUPyz+fBCSs7Sz9CYYD2iEXt2hc5pw=
X-Gm-Gg: AZFdTZcuMImn468c3MWbIS8HCyfPpRdSZL/xAbuwP16dTM+F75w9tCX/AiNA90xvYsT
	WbzyhDjPdPdb3w2dWvUkHqUQ1YTYCLHkUqZND1rD0eGTajJZ3ZiBJpkvg7AnIUb97f3wa3kGZeb
	g7toepFQthRMEs5wmff5lRpgxF9palkKLzdFbsVjzK2GdA49GXOSZTze7/46bmS8B4PhXIdTr2s
	ZeNgEXwOsEvtIbVl3EwB6qREJGb87Hcld80S+snOCzuTglaZFnDow2Mmuus1LkMcCmCeZp25wZg
	KXZ2KyFkMjKq5H82p4oZoEQ342dAf8hW3zeMvi6Kyb+c5irFBVlMJ413osaEnAH3kKpy1tp21Qk
	tVN2WucTg00x8VaIqcI5zMZVJYIJ9DujAjGjZIUFgswX10xSz88zzrwDBK/hHGX93yGiO17fFHS
	tPMdguMF1ip/HaBAvmSdyTzka+3eZwjponV+tyaBhj47T6mgiePrX53mOxIOKvOGDl/zcNENBof
	N+1KoWRNJZo2oTe5ARXYwspaV8opDw1NRtLjegZACG1GLnVYEs1WqL3KPe7VrVmX9ujk9YQgzwY
	HGzHcLAGOnoD24204d+pfkv6k58IIWOF/PeRRsvUP1q1WJZZFRreG/g/0KJbrlT4GzutAOdEjzS
	+lhPDM/IjcHK4Y2oecpBbTN8AmQ1za1VttW0eE1vP1sbk0j6/Rzc44mY/ODHRDsfdiahz7H1hqI
	uNbfpofcVaQNT/Vq3S1kOt/rXlfvl55w==
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id 5b1f17b1804b1-4bdd38b44c4mr118308115e9.35.1798142003037;
        Thu, 24 Dec 2026 11:53:23 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:121c:56e5:bcac:230a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm308010165e9.0.2026.12.24.11.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:53:22 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Michael Reeves <michael.reeves077@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: brcmfmac: pcie: Report the chip revision to the bus
Date: Thu, 24 Dec 2026 20:53:21 +0100
Message-ID: <20261224195321.2547887-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Since commit 7726f533e634 ("wifi: brcmfmac: pcie: Report the detected
chip ID to the bus") the PCIe probe sets bus->chip but not
bus->chiprev. brcmf_c_preinit_dcmds() takes both from the firmware's
revinfo only while bus->chip is 0, so on PCIe bus->chiprev now stays
0, and the chip name in the firmware line and in the debugfs revinfo
shows revision 0. On a BCM43602 of revision 2:

  brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43602-pcie for chip BCM43602/2
  brcmfmac: brcmf_c_preinit_dcmds: Firmware: BCM43602/0 wl0: ...

Set bus->chiprev from the detected chip as well, as the SDIO bus
does. bus->chiprev is read only for that name; the firmware request
and the chip setup take the revision from the chip info.

Tested on a MacBookPro14,3 (BCM43602) with brcmfmac from master
(a79543c10b20) built against 7.4.0: the firmware line reads
BCM43602/2.

Fixes: 7726f533e634 ("wifi: brcmfmac: pcie: Report the detected chip ID to the bus")
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..5b5cd94 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2937,6 +2937,7 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	bus->ops = &brcmf_pcie_bus_ops;
 	bus->proto_type = BRCMF_PROTO_MSGBUF;
 	bus->chip = devinfo->ci->chip;
+	bus->chiprev = devinfo->ci->chiprev;
 	bus->wowl_supported = pci_pme_capable(pdev, PCI_D3hot);
 	bus->fwvid = drvdata[id->driver_data].vendor;
 	devinfo->fwseed = drvdata[id->driver_data].fw_seed;
-- 
2.43.0

