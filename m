Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139656;
	b=EKtRvlNakl3mdupZIg82SUp020URGnz1qBf7V/btYSAHZulw+phCbqfucgZqJiTEsDIb
	 uYqULbpOUeUAEw7/KQaaBE+JolecRL0xUzK5UJZYd0I35wO7HG91roGpBUkJW6jUfTKO0
	 eZHVHIwndgR5DzfdQFpIU+IE7ulE5AUiG59i2wo6hVP5McXB6lv+w733gFUi6e16jvBpm
	 FTX19UUtJlP3WU7pNwlJzN/8qcmTo/4WpAZOMs0NLzd5YuLJ9JjJeQ+06cmP9MUCQw5yw
	 oPP6epJeLnp0ZREDDvJC3B5qONsqC6eVSeMa20alYvkKh7Cms8CZ2XavKfjGGePDeOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
	b=gyLROrQ96N4NAnfgI6n5qOZcGTscf4Q2zfIHbrdDAUSEU8zRzxM7lgodHnG33WrgszVK
	 94rsV9nERFTNZTbNOHVZyprV/wLW84NdVuquez45Ym4L6W+pfRPvTa1AvLtECz7U73B6d
	 4q0+HDzkixOk6aDdHgR/cS1Ipka0SWvb0aPTEb6j0RYbNuGz+hXRizKCtPIQqZG6w8VhS
	 g2v+NuKcUY3QbhKzRFbupFiqHLwvvyeKBSWimQO1TQaxszIuO6gq+taNRVu2/IfY7ZQxE
	 db9orRgga9gyAG8wZxg/DmSG2ReSbTgdFhjcreWf+2xcchoHt0CdTNMdRra3nxA8j/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0wSHBQ/C";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F8B606A327
	for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 19:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F8B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wSHBQ/C
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso22685405e9.3
        for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 11:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139654; x=1798744454; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=0wSHBQ/CQ84JOi0A1XDtBx0mv/ISGyJ9KvaeYuVKvlv/aO9q0DJ+yGWrw0QdCb/WNa
         XNs8uvR9vA0QlXatikhFkwA+sJbKBPzoGMIV3qVI/nmSivYneQPLclnzjSLT9QgMugc/
         qLjmYY1hKGlY92Nw8eEJTC2nejgrGm2K7ix+2NnJlAD6ij+XZtWKEeIIaa7Emcm+l+K0
         Xm2rZSHYc6M3/p9TgV6a1ISsnoLK5+bxPazuBu/NLzHKiOsp75kFEwVkEou8OoZcWP/0
         dyYBTlrLIwsUE5gNKo3gMqXVyJWZuWUKsu5EOnhj8f7SQeHhi4leNDPSTRR1e5PuzKgz
         ttMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139654; x=1798744454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=raxsEl5V8MdTHKsecYQ6NtbA0BKIpjd4JUStYF3yEi89i36YdKock5VNaI83iiGVe2
         G5k00akKJgiwMmvgxkHHXkKAuarNKJoOcHzgqQvDJFLO8X/i3tSG/ytynWU4ZAIU8Tiv
         kSVeO8hAdAMfOlG3D+U6vq+DSeOm2xbNjHWSNKRitn++ELkszJp9TX6BqLAP5BhEuc9z
         V7jWqxgPc5Fy3O+uRWsILtbDAvh0PNEbTUOVGyQk26p7LfKNY7G6Sfka+6ODyPT6z5Vl
         W+eeqtN94TL9WF9FlJfAU5Xk1iC20yjdYJVsndMeRCGdjoRqxXzPnh/AoD196sfjqGvU
         +lKw==
X-Forwarded-Encrypted: i=1; AL+hErFr1AARl4KzxEYZhVSsN5YXBtpwSD2Aj1fHqD0ZZDFEaixYQ7/gH4JI7ClH5o5l2J8wVk7LCCd2Y84=@lists.linux.dev
X-Gm-Message-State: AB4q+uHsXv4YHkhgfUqACodtDNOAXpWnqonhpJaZFM2ZLkgLe5dXZgOt
	g3tBQSsT27iasWfZy5TJCzxUxUuh05HnEo92LpVp0zQ/lO3T/WhfEak=
X-Gm-Gg: AZFdTZeE8+i1YcsHydJitGGF1x4gNPDR6PK2VxV7UKGZz+tJcM6KdEGcwspeKSUtI7y
	mWEYC6T6/VbDxcEvgAdtwTbIxYPJb3bdo9Al5msIdXJgWnHFcXLxkQPzeuAzm7dmJgdW4CZ30O9
	gyiRD+ucTwXAr3bjrCoOpR6N/jbiE0U9alUD4ccDE+bHbHUdA9bRoC20PlY28PKRBf02PMlw2LV
	P0eJPDHaRd4GfOL/OPybRZO3orPZUh24PLJJCbGhdrwEvu7RUsGEgMhgJ2L7SVAS/O677PLeLvO
	QhZSPujZydGzyqn87ATHyCinDoNwNzM0unjr2hw9mB1omqcko9SM2D3VrmSkrJm5xZ++vipeTHm
	xF99ixiFRhuGaz2bqN3ip7lguvTfywLhED7L2ZXY8+AMEa/HEPSpk5yDQp0xb9gtImj0EzpkO5R
	wUH1lZ6iwjxkqJD7CCmXsfdibLj5g1bDRilJn4g/4ZohrNHB7hCJcfkh0X6paR+0s6leu3h7N/I
	2FfhqOI8roMKMVSjbd4v/GzO1EQrT6SPaHUVX9/DuG7M7t8jakHhQgw5dvFnf8Bm1BODYmRxJEU
	DtlDqr/E68TJ3oOl+NeIKc3xBune2hGdsPKVxLiUyuP/330fWrmSc0zl9RFm43tKnIU9fsy+FAr
	ROC5LB9W+zYtSkAp0FKZEjHWVQ6DhWeyjCmw1tvkhCmAAd46McSOPw3jvo3ULuNUpriI9obdzjG
	/lBRJFgE2eCgpSYRv23LFV4GGppa9ba8Eh
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr181250155e9.6.1798139654029;
        Thu, 24 Dec 2026 11:14:14 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:121c:56e5:bcac:230a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm237877955e9.0.2026.12.24.11.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:13 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Andre Eikmeyer <dev@deq.rocks>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: brcmfmac: pcie: Select the PCIe core before the mask read at resume
Date: Thu, 24 Dec 2026 20:14:11 +0100
Message-ID: <20261224191411.2522142-1-dnlbtz@gmail.com>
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

brcmf_pcie_pm_leave_D3() reads the interrupt mask of the PCIe core to
decide whether the firmware still runs, and takes the hot resume path
if the mask is not 0. The read goes through the BAR0 window, which the
function does not set; the hot resume path selects the PCIe core only
after the read. After a hibernation on a MacBookPro14,3 (BCM43602) the
window points at 0x18001000, the D11 core, when .restore runs; a read
through it returns all ones, and the driver sends the D0 inform
mailbox message to a chip that has lost its firmware. The restore did
not complete. In the one run that left a log, the NMI watchdog
reported a hard lockup of a CPU waiting for the PCI config lock; the
machine booted afresh and the image was lost.

Select the PCIe core before the read. The mask then reads 0, and the
existing remove and probe loads the firmware again. Treating all ones
as not running is not enough: with .restore always taking the remove
and probe path, without the selection, the image was lost in 3 of 3
hibernations as well. For PCIe cores of revision 64 and later the
read uses a fixed offset in BAR0 and does not depend on the window.

Tested on a MacBookPro14,3 with brcmfmac from master (a79543c10b20)
built against 7.4.0: the image restored in 2 of 2 hibernations, and
Wi-Fi reconnected 4 and 5 s later; without the change the image was
lost (1 of 1). The same line on 7.3.9 and 7.4.0: 2 of 2 and 3 of 3
restored, against 2 of 2 lost without it on that machine and 3 of 3
on a second MacBookPro14,3 (7.4.0). 10 of 10 S3 and 10 of 10 s2idle
cycles on 7.4.0, with a PCI quirk that cuts the chip's power in D3
(sent to linux-pci), reloaded the firmware as before. A hot resume,
with the firmware still running over the sleep, was not tested.

Fixes: 4eb3af7c1df3 ("brcmfmac: Add wowl support for PCIE devices.")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
Andre Eikmeyer's series "wifi: brcmfmac: pcie: S3 suspend and resume
on the T2 Mac chips" (2026-11-07) changes the same function. Its patch
3 takes the remove and probe path when pm_resume_via_firmware(), which
acpi_hibernation_leave() also sets before .restore, so a restore would
go there with the window unset: the case above that lost the image.
With both applied, the selection has to come before that check.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..85e1466 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3098,7 +3098,11 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	devinfo = bus->bus_priv.pcie->devinfo;
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
-	/* Check if device is still up and running, if so we are ready */
+	/* Check if device is still up and running, if so we are ready.
+	 * The BAR0 window is not known here: after a hibernation it can
+	 * point at another core, where the mask reads all ones.
+	 */
+	brcmf_pcie_select_core(devinfo, BCMA_CORE_PCIE2);
 	if (brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask) != 0) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
-- 
2.43.0

