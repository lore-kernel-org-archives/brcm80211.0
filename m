Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462425;
	b=Ym2EHrrQkep/sBtEmVrcE2D55gESymMayDMRglgVx5IcDWwdRmco2UV6E0u2xKNU2id9
	 Q137LflAyo18ryjSt5+VY578GlBo5z/Oc4oolAmLzIl8sHyE26XoKg5N4h49eToN9jIIV
	 AavFui60fTWueBvRGSyRPeIebt8po7rjoecuXilDogYERzAgK9y6AYWYE84NAk7pan3jW
	 A4bK9CbGn8ZUB+yXXCcR6up0wRxlhgH5g8s55AwKAjwvPE9j3hB9Ne6dfLUN0JoShB3Ly
	 Vo6gCVvvj550hyl1UP7kLoZyjHQinlDW09qdSMCbmkhwpfPFS6xS85+j6/+6APT2bpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fJW3vQRzY0N/ofI+l+wMIdPtDncsYSi16+wJ+L7Ux4=;
	b=EwTuozSnB4XxnZeAXBCrxq15pFxbwugCNvP55936UguMUiaAOENFS7OJozBCk2NduV0/
	 7LcHWNCtbZzjMjoRUqyWMGdZ9mifqNzGtY4Q0oDbm+l/Wvy2nyRTCEPm6pWkev9+KvGt+
	 cS3x6GMEvmKPvuDKNbXibgCS6Gea/H91AYQ1C/rW3NiDE4GjsevJ5JcB2jZF0Ugm8Nx4L
	 SlXu+DMEbFKJkCEJgliKztro0pUVtsr/s27CfgpOgW1YR4ACGTT0gzB60Khqhmuv6YSSe
	 HYY+BbgD9RrRPwRjdWV1xnk0aJ6ItgXsJRFpI05cIKUzCb82+Hwjhy+hiEmEnV/wFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZtiLBPg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB43606A698
	for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 12:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB43606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZtiLBPg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9257151eec.0
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 04:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462424; x=1799067224; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fJW3vQRzY0N/ofI+l+wMIdPtDncsYSi16+wJ+L7Ux4=;
        b=dZtiLBPg3P333ixBtPFPjpPAE9CP4iQepm/xtU0O7Iklv2KgyVwfnE/vGazZdsJsVz
         OfQAB5RjgP2NH7ZmzDl2oJryFqhRrsT6yPvALx++36FsS2wQWEe9jZLBBvyGll1lfoNt
         eevA1pgiyDBSG25v96Djkth/XqWwony3D76qlROPTBzsSIYWpx52j103Ght4zuBv4eUM
         M80OFWx+Mg+Fm3de6sudpd4n07ydoU8aeVRDnnXY1ApoVHwNxI3EPnHqHwlQyWyNICrP
         iPQ1jkVIO6rO22W0cNH50CRRU12R2V8oLF1nZoz2+AcM6SpF9gPwCu6bIyNwRqIJy1SH
         4lTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462424; x=1799067224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fJW3vQRzY0N/ofI+l+wMIdPtDncsYSi16+wJ+L7Ux4=;
        b=yKM5MwM+p6fi5HkgfnqYjcJOD4n2N7qzLc9NNSuR4s9MJgJtk6maBETsezwBXlSNyI
         BRxwW+Ni8WrPJiYG+vDDFfeKOFfTLIr09XRz2/IpfRQE3JsZfn14+sDVkflMoYEPJ+9A
         opo2KJtMH+9+nQur/EJWt+0GtJchfnPre3cs2A6phE7nsjCkJtNyKb9i0IyxX+neGAlC
         gF8wu3IDDOdXv4NET3Fz6neUxxIRpWfFjWN8Ucj+DNGRI/xyiGRTC33Nu+wGfFvtgXJr
         N6F86fXfmQwYJ2q1LdiRbkiPivPj4dooMQ4CsKuWQYg55LPFg+ZsrZrcliMltWKpZyYR
         +Ksg==
X-Forwarded-Encrypted: i=1; AL+hErED73TOm7ZF2u3kWYDuxkLoW2iGkTdK6j3n3i+KXWJh1uIHkaQ2rDwTDjlJ4vS8LIA6vjT+WuXL92U=@lists.linux.dev
X-Gm-Message-State: AB4q+uHKHNneeKSDp4tcHSqTyIfcLSyrvxeSlkyocb4gloWZuWDVFMm+
	C7zwiTE3JJFYgx2dI9U87+Xpa4VIpOGOsCprF3UYXTF29STgc2ZE6lMK
X-Gm-Gg: AZFdTZfWQ8+p6VIftCN1rBfkQkisrbNhZ5J/p4n5I4jTMW3skOSCD/NqMjrxWMl/6oO
	WOUfmCgxs/Q++vVCVpySh+xaOlsObjM4t/aymZ4gqabWwioVnK0c4FW1N/4h1Qw3Xm46eb+aHxr
	vKuI3KKekDk9mMC68qt1eyfVvzOwZSDakYjO86FhZiSXddDLuuM5GWl2yRFr9rjLV43QzZX1Nfn
	lI/q+g/az4Yk0VXwDeUvfU3w5l+bq6sKp9dQ95jYdBL7m1T07TRpaFgFdIZ9TwL+0VFHULKBl8I
	WKrSG9E5sOiQqsO5+Xyt/hWbb8GD3rL5xfV+fS+1rEJdiofow6RtFSwHKVI94lQbdxyLYrQlhTD
	mfVW+3hq3EtQzwMERE+qJMEHMPKdEUfFaQsENj5Qe9kVI0A4ezvOyj+M6cUNoOlBmGaz+yTjbX7
	EVI2V5f4QXv4xMgxgC6yjVqPQjO+gsJMkjFNL0W94L36tpZfv/K3+Nf1ubpsfSCUilKiUjHF4Vk
	OsYfMu7pgpkJm83N7XIwDN38OQIQtScjqDk0kDFSGjFuILiBDRLhndHoBW44DuVoPd7UjgbkyFw
	rAFk2gy/E9xIzfDc7fCXKuZAxM2gYgMJ79QdFn+vJxF1FIYNtTsVnfz2logmzFZ5ghEA
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr31810899eec.11.1798462424154;
        Mon, 28 Dec 2026 04:53:44 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm59474900eec.1.2026.12.28.04.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:53:43 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Hans de Goede <hansg@kernel.org>
Subject: [PATCH wireless-next 2/2] wifi: brcmfmac: Add DMI nvram filename quirk for Mobile Demand Flex10
Date: Mon, 28 Dec 2026 08:53:33 -0400
Message-ID: <20261228125333.2845252-2-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228125333.2845252-1-mateusseiboth@gmail.com>
References: <20261228125333.2845252-1-mateusseiboth@gmail.com>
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

The first Mobile Demand Flex10 is a rugged Bay Trail tablet with a
BCM43241B4 SDIO Wi-Fi chip. It has no nvram in an EFI variable and its
DMI strings are all "To be filled by O.E.M." / "Aptio CRB", so
brcmfmac finds no nvram file and the firmware load fails with
"HT Avail timeout".

The Advantech MICA-071 rugged tablet has the same chip with the same
37.4 MHz crystal, and its nvram is already in linux-firmware. With
that nvram, Wi-Fi on the Flex10 is detected and connects. Add a DMI
quirk that points the Flex10 at it. The sys_vendor and board_name
strings are generic, so also match on the BIOS version and date; the
entry is only used for a BCM43241 rev 5, as brcmfmac also checks the
chip id and revision.

Closes: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/407
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---

Notes:
    Tested by the reporter on the Flex10 (Wi-Fi is detected and works) with
    a downstream 7.2.15 based kernel that carries this change. On linux-next
    itself the change was only compile checked.

 .../broadcom/brcm80211/brcmfmac/dmi.c         | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
index 0169dd6fc..a35c08a00 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
@@ -46,6 +46,14 @@ static const struct brcmf_dmi_data meegopad_t08_data = {
 	BRCM_CC_43340_CHIP_ID, 2, "meegopad-t08"
 };
 
+/* The first Mobile Demand Flex10 has a BCM43241B4 with a 37.4 MHz crystal,
+ * like the Advantech MICA-071 rugged tablet, whose nvram is already in
+ * linux-firmware, so use that.
+ */
+static const struct brcmf_dmi_data mobiledemand_flex10_data = {
+	BRCM_CC_43241_CHIP_ID, 5, "Advantech-MICA-071"
+};
+
 /* The Mobile Demand Flex10A uses the exact same nvram file as the
  * MINIX NEO Z83-4 mini PC. Since the nvram for the MINIX NEO Z83-4 is
  * already in linux-firmware we just point to that here.
@@ -170,6 +178,17 @@ static const struct dmi_system_id dmi_platform_data[] = {
 		},
 		.driver_data = (void *)&meegopad_t08_data,
 	},
+	{
+		/* Mobile Demand Flex10 rugged tablet, first (Bay Trail) model */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "To be filled by O.E.M."),
+			DMI_MATCH(DMI_BOARD_NAME, "Aptio CRB"),
+			/* Above strings are too generic, also match on BIOS version and date */
+			DMI_MATCH(DMI_BIOS_VERSION, "5.6.5"),
+			DMI_MATCH(DMI_BIOS_DATE, "03/28/2014"),
+		},
+		.driver_data = (void *)&mobiledemand_flex10_data,
+	},
 	{
 		/* Mobile Demand Flex10A rugged tablet */
 		.matches = {
-- 
2.56.1

