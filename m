Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=d5TyQ94ErE08wICBJfdpY5NOT0TSL11QQZBan7RDkS8wXDorQJAyl+shA9jVG/vAFVcr
	 6n4PdGSIosnp8A7dnoQI3kVDYLquWnSH8iLwcs1ja3tw6X83cwjgIazA0w8611FqKr1/t
	 mkT4xVsC7alhh3wR6oeg53qTnslL1KH3Ba/pBv5zE+nvolJJVWk+I7p7H/Y9ZW2yNFdvw
	 O9gF0Ln2XPDPycg6a98g56Ui9oXgg3qx/SWhSqgOwvOuKI8FXRop81+xmNmwabixIBQzi
	 rT8xYHP8AqEQ/2uuxuANPdqwK0lGpCCK9k6ZmoAdMlOHUFg41OckHCxD7v2T/PXD0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
	b=h/Q9Fkt6SErFmy1dOGcqrjnr7sfbWqRVFIZ3FLKXsFkxrKPsi0jHYOahF9os0Fnk/KP4
	 q1EjIhkiYpv0W3QkMHdxFdBsh8Lu7RQVmpb2bRZabsMPQMjALcOisXKCHYMknRLH6JdV0
	 Sdn5uFi7MhK/OTMiVBbB761mKZOofNUZ/kCeNue1EmmXZvu1HpWQh9/GsmjHdH969tdDT
	 StBjL8yME8F36ObbU8DO0cv2RkNClYBfgSKTzVjB9OCGdRb8OsIzz/LW54XKZ6gnjtAZX
	 KC9ZkqLfqroh6fTfA3GOmJZsJIeKxDsXMG3guX8T3n/7pK0R3ftbvSBoOCigmdtm3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4v9Ld7K;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1C1606A322
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4v9Ld7K
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2096635e9.0
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374438; x=1797979238; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
        b=i4v9Ld7KyJmA4TYjdM88DoBhlnXcQYzTkLmjlI/nf5qbUrrYhcc31SfZ02DK7tsDxd
         ZMxiP6xzsHHM2j85fI7kR8gm1PjzmYbwsQoJSwHpr6p7SxiAklCqecibo5lm3RqiRVRg
         E6In+Zsx9c+KHUe+Mym3TSbcpKY/t34epfFRcUvK8IWYDRhm6QiebPwa5nSp3zAivt8/
         22/nJi1VQP3xzEldnN6w/ETT0mJfp+hKip0R8XcjhHT+5U4yIHzx6QD4FvbhU8VNBXlL
         GatyArRiUePJKaEiAWPdWsWQ12/SjoNkIqbOPnUVRucvzLiOUJO8r2USum93Q5MIq66J
         b4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374438; x=1797979238;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7HIAUcsedmKhBgOIA15hCTnPn0hnjABD5T9asTIJm4U=;
        b=XOYVy1lQ1AAww7cYzoUp/7SPKMWTSsQAEiW7qd19fQZXIYut+ALxrhYhCv9ps5LYdh
         adzVC04mAANnJIQ4968YOnNJNUNt2IboZuVP7PbMwZnCnOGzs/TpRqfhOg2HI+pY+gAa
         17qE6gReXQFxTQr+ckVbn9Om3Fo0yoDLtMSVVgR0VQ3k493ACu5YmG9i9HjA3uRbZQiz
         KGm60//S/KuugL4nRZVBJNSv7ptSMxBz6I542q32UBoncwarwmnWVq3CpjXy3sYNwQ4J
         XCdUUuV0nh+th5zO/rRieKoVYa/eAZUew4DGWh0zlwbHTF/bTBqOJuDVg17XbBagcHT9
         CvNA==
X-Forwarded-Encrypted: i=1; AL+hErHpIX5PdaXd2UK/uFT0IK8hlN34zKD2XQQUtYvOWN6nhvhwlo5iyrHLhkzvF/KyHjyEE7bX8aHG0/U=@lists.linux.dev
X-Gm-Message-State: AB4q+uFazblcjgWzhbtzp4xj6ka6hGu0Mmlrz11sp7OzJQMG1FoyOQdU
	VySJD4M6ndmdBWaaxCmzGD47rZv73gwBRLm4AzublDY6lBHCHOMOdaPJEX9kyF67
X-Gm-Gg: AZFdTZfW4Q5QSxogqbu7OkaIartPHRqaFWoFPYfbXJW7Rum0/CZuU6F8v/RR92WLlFV
	PW9GP0QWE+p4bnu2zTWS+cBo1dnHPGYX7wPcyavemxgGWiUdUSzO64k8ERrGs6dkSew1myJtN1k
	MBwpGHzimw45in7q6ZFFHA/40v11qvsURywpT3ocIznjoheLD4GYBEC9E+x4c8Yb+fxACMFWnwE
	rXGtCoMX+Uxe8kCFlmpwvQlMy1kd3yHeCqMIujYmi8lazFaU9tX+mXmhp9fX1amkkIJHt3aP/17
	JsfuA81hBUw81r8yQ+KEL+TZPzPCVdteuXH36o6W8FpJHPeZxSVMQOhQtj93F7vRPOtrGAMDIRC
	tRZ4+xP3qTFS6AOxvNYej/3ici52uFS28KbPmWqXtKS4dANcIaxPg3E7crTmOVeEXrZD4R+wcho
	QOHxkVIbEOk5fnNUd0VFChmm4Mf9o8WomeZC1BRLBkQiM40FToZSy4rkuM0H5d7T0/3zTw7paBs
	StTi1YbWkAtmuTAn0cCpJKbxA6Cf37YBIYudIhfLWxma2ZA4WGs6OvZfG723pz38FFUaRee1P+Y
	5tA2BZFAYMp76ATTZ3Xy+DfDMZ+cV/lZDALSrwBqllVzZVt6mjJFkz7Yuzv4IKmLeyc68haidw=
	=
X-Received: by 2002:a05:600c:4e8a:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd92e49a1fmr13166715e9.31.1797374438335;
        Tue, 15 Dec 2026 14:40:38 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm273030695e9.4.2026.12.15.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 22/25] wifi: brcmax: add MAC control, beacons and keys
Date: Tue, 15 Dec 2026 23:40:34 +0100
Message-ID: <20261215224034.182571-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266751@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-23-wafgo01@gmail.com> <sashiko-outbox-266751@kernel.org>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- The beacon comes from ieee80211_beacon_get_template().
- MBSS: brcmax_bcn_stop() clears the SSID length and BCMC FID of its
  BSS, the first start clears all slots.
- brcmax_bcn_start(): a failed beacon write does not arm the TSF timers
  and does not set bcn_on, and if the MAC enable fails the BSS is
  stopped again.
- brcmax_set_key(): if the link update for a new pairwise key fails,
  the key table entry and the SKL slot are cleared again.
- After a MAC suspend timeout EN_MAC is set again, so the shadow
  matches and the next caller tries the suspend again.
- MCTL_TBTTHOLD around the TSF writes in brcmax_bcn_stop().
- (u32)attr << 16 in brcmax_amt_write().
- IOCTL is read back after the write in brcmax_cflags().

Not changed:

- 3 bit LE_KEY_STA: the vendor driver writes the same 3 bit field
  (((hw_idx - 4) << 13) & 0xe000). The full index is in SKL_HWIDX.
- DTIM work behind bx->lock: design point for later (own lock for the
  SHM access, or the BCMC FID write in the IRQ like the vendor driver).
- Plain read of bx->intmask: as in patch 19.

Wadim
