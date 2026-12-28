Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462422;
	b=VBtxU7C2HiaoFXGwAH0RSHPVJIZd+6CVfBStKOFuiWv6jdIBoHx3Q8HWKtxL7Isz+eE9
	 u4pFqmV4ot/TUUDDlMTbKSAoEXIN9Z67IOuMQLwOrV0rBaW4eCFMCTkhcYzOfeLfTl19B
	 Vesx/oKLSzWTxW1mW91kFqkcDGx0LeBxiqPqKYI8mbI5HpFTOkAxfEd2XUBhHR/PCnkcB
	 bvZGkzU8/jHDU4MwjATpGyGQeSCCB8JK3p1osvw2aJEb/6zsWNPoQlkoQ17JYsmMCIJFZ
	 TW+xehmagdVVs64Xa8tnGy6OL/hrrDJH3wAwv8v+NpdOIFGWUGaxuQqOPjBX3iM6+8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dtQGDEZsSW4rIa+8jCJr9dZCnIO7m8LzyagpD4dOqQw=;
	b=4tfl+JXq2sN/WI01zzGl/v/f0Ca8d3hT+RyPLnvzHIs3enZopd+cVL8TRgZsDJyLs8ED
	 8m7PCBdDAahBP0E4Kch6B5leSW7AKv+YGa+SWrQcl01NZ6Gm9hV6WeSYXI9gafW3r+SZF
	 7Yn6CPiB1h9SWYbHM3qiacmxji84AYLakdtwarMW7xJj60xBWI4w3mVsSzUwEeEkt5KAy
	 yMWMQ+IwylugPNCax0CUYHah1Pd4RIMAstaEob447p8nGsEMMs1cPi9dzATptZwyC9/R4
	 7fRhcC4qIL4jbVA0LeTaQdM+H+8L7WE4RZkSPxzvJtCuzy301cMLSZMcCVxfg7wQ7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvMykwEp;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E9B606A690
	for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 12:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E9B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvMykwEp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso9878954eec.0
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 04:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462421; x=1799067221; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dtQGDEZsSW4rIa+8jCJr9dZCnIO7m8LzyagpD4dOqQw=;
        b=wvMykwEpb1sye4Y3bsphsW/n6vgjnR6pJGhnSsKz9BMpZhZF+Xga7y8+Qrfxe7D6nr
         of/SRYER3MDpixYwetEJPX1TOjG+a2LcL1sRhNqg1YCcTDNUzw37CURJsLDzrfhxRMqu
         OmP1k06x/B8+SioxNmWiIcZ0tLtBkKHSP3OGgnkTT5yMJqA17nsdvY4oMZk2wiPfYugt
         KfUJ2Zr/FBXWu8y5ip7IYaF27AobQL+367ahRDdnk+rtyy45JREY/TOAryno0NdfNzUu
         KlIjCnC1h8mT/k/baXb9LK8oQFJun6zSNMB6evVx8SSkQ7Ihw/J543yPRItLAPSB+H2T
         g+pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462421; x=1799067221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtQGDEZsSW4rIa+8jCJr9dZCnIO7m8LzyagpD4dOqQw=;
        b=JkvYcpoXdhI1KQwFGaGf9V3gfl5/xSoTNTajP8D9bN541w7iCPgOCQGyKZG5N/69Rj
         Cq045RY2I4fRwgASgnsHhprf7wXQQVqQviFt24PswN35hCeHQggMoJpaqrkSN7znra67
         5oxArEKUyAh0mfd4F/B4fKMUy7aJbspJ7lE26st5LHWe/GWZo1hI+oVhm7gmxAGEXqt/
         fI6HWIH4q3WL9dk+Cb6KRJUjkKSvnE0Uut9H852yMa3mznLNbwxzRhZ2rUypsfpIDmV9
         jcaxmVBVXYB+DXu2fLgNQ7HtPIech7siDJwOpLcging23g5I9R8pjyEGI/naxjG+q5uN
         RR2A==
X-Forwarded-Encrypted: i=1; AL+hErHxw9QnKM1zj8jk/qh4+mAoPkDOG/ijS2v4oA2kYInKZAEVne18CAmA8zr/KOBiJZPQ+jek1J2QbLY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEx5dwWkIKgscpTZ5TjpbqWBrpIubCv5+6VXZsy3T6Fe1YbGg9W
	SfzXoMqlP0CNve1YL2nJXhPblcjB/XiiW2P0MMCiESBBf1EfFsdKsguV
X-Gm-Gg: AZFdTZfuUrWqctG5CoRpEsWEzRHgwmZrNCp9tu3SKcIAvZ4My5AHzW/c6S0h0ZUrAFV
	d+L52AZpeuZLdVOmTfKZRPy/g8V02NTCnYsfz0x38KRZaM5pSSO8VLetWt3/bHNz4t/pS6g7NlU
	wjBrBUV4sW9YlST8pXT6YTtoBA3RdEfERfkLKGOXIV9B30hNh/sU8TxsV9mz6bzWtF119aq2R6t
	74kuj923+xu5NYd2JNrFsfSyCLqNowFjfnzEckYZJsqvmX9WK0i4QfwtmURvPapoJx01VCWXkBj
	V9mxNY6NSttj4YWH0fGEL0P0vdbl3cWB0g0ecj1TTi7k3Fidoemj/EGdnkn1NaZJiCv7DOJTSTw
	5If3lqt73yfSnsERRCscm6jTfBsV+Fv1rLBPVwfVA+utkRdpXmsqVHSpEuugFmtqk7loOATeD1E
	EFT6GuIwlyWQcW1lTkuE7QGjisqhR5/33/fD+kvFkgt4seJUR3hscVjNKvqr4ySKF/DhCmSlbY0
	QMaelLys2e5YMmMdqoyV3RJFIHSJr2vQtpAXjmDQmWaKzqXh2jGP3Ne6eIqrGuSx2EgQPtNN5bd
	KnLzA/Ca7NQ9gNPVal5zw5/yEQTtmszwDVGmVkLbKkDKP+DsRzvlEyn2vtTf32dehaos
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr30606052eec.30.1798462420675;
        Mon, 28 Dec 2026 04:53:40 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm59474900eec.1.2026.12.28.04.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:53:40 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Hans de Goede <hansg@kernel.org>
Subject: [PATCH wireless-next 1/2] wifi: brcmfmac: Add DMI nvram filename quirk for Mobile Demand Flex10A
Date: Mon, 28 Dec 2026 08:53:32 -0400
Message-ID: <20261228125333.2845252-1-mateusseiboth@gmail.com>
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

The Mobile Demand Flex10A is a rugged Cherry Trail (Atom x5-Z8350)
tablet with an Ampak AP6255 (BCM43455) SDIO Wi-Fi module. It has no
nvram in an EFI variable, and its DMI strings do not make a usable
board name, so brcmfmac finds no nvram file and the firmware load
fails with "HT Avail timeout".

The nvram file of the MINIX NEO Z83-4 mini PC, which uses the same
module and is already in linux-firmware, makes Wi-Fi work. The nvram
file used on the Flex10A is byte for byte identical to
brcmfmac43455-sdio.MINIX-NEO Z83-4.txt, so add a DMI quirk that points
the Flex10A at it.

The vendor was only seen in the DMI modalias, which drops spaces
("MobileDemand"), so match it on "Mobile", together with the exact
product and board names.

Closes: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/294
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---

Notes:
    Tested by the reporter on the Flex10A (Wi-Fi works) with a downstream
    7.2.15 based kernel that gives this board the same nvram content under
    a file name of its own. On linux-next itself the change was only compile
    checked.

 .../wireless/broadcom/brcm80211/brcmfmac/dmi.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
index 1eb69bd33..0169dd6fc 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
@@ -46,6 +46,14 @@ static const struct brcmf_dmi_data meegopad_t08_data = {
 	BRCM_CC_43340_CHIP_ID, 2, "meegopad-t08"
 };
 
+/* The Mobile Demand Flex10A uses the exact same nvram file as the
+ * MINIX NEO Z83-4 mini PC. Since the nvram for the MINIX NEO Z83-4 is
+ * already in linux-firmware we just point to that here.
+ */
+static const struct brcmf_dmi_data mobiledemand_flex10a_data = {
+	BRCM_CC_4345_CHIP_ID, 6, "MINIX-NEO Z83-4"
+};
+
 static const struct brcmf_dmi_data pov_tab_p1006w_data = {
 	BRCM_CC_43340_CHIP_ID, 2, "pov-tab-p1006w-data"
 };
@@ -162,6 +170,16 @@ static const struct dmi_system_id dmi_platform_data[] = {
 		},
 		.driver_data = (void *)&meegopad_t08_data,
 	},
+	{
+		/* Mobile Demand Flex10A rugged tablet */
+		.matches = {
+			/* Seen as "MobileDemand" in the modalias, which drops spaces */
+			DMI_MATCH(DMI_SYS_VENDOR, "Mobile"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Flex10A"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "02.PMA.EMH88111V03"),
+		},
+		.driver_data = (void *)&mobiledemand_flex10a_data,
+	},
 	{
 		/* Point of View TAB-P1006W-232 */
 		.matches = {
-- 
2.56.1

