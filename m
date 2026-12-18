Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623657;
	b=n6WxUa6+DuBNnyO4Z0xWmXF9nqu5W51zrqzDjHa8Xm14RJ83sn10tCsic9MS3HoKcNh2
	 +1gDl7HbH0rOTIsHuHuYUQMTzmZGvVtjDhjB/yIyEIj5mXJSCydX2ZoleFAncDTQA1ktW
	 E6mEzMIThS8PiBjszv5GrXNpQwydBqHmgcg7zPaOUb9d+52ofLGwiP7nGI+CseIMgZYEE
	 jZWdUNbzvr3CF2y2blTYqJjw8Yv11Z/QS35oSjq5zMZM7OsaH/e0BdkdnnrDSz08/7TuO
	 nG85CrIt2NbEg0UKYR+yheRipk/Fbp1pAaZ8gt/2wb+SOIJp2b+OoZBQgIqtsFWZzVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623657;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
	b=ZQ5YLj/ESTe3OLD0cSxuOOio1G9BwTWL8CFr20EGQfSYfXN8NitdCPXXwBr+Ku4Szycr
	 YmOvDgXWm5+wjiF2y82xpSaxnGWggOkW4ukakZbCaYvxIxSYAECqR6dF6pudIjAcXlCAb
	 IWMIzwlR1XyakbFsZX/ZJmhalaFHDQPRk0P79enuV/YO7l63sGJLB6YUdR86w8Wgmzg4H
	 tRhR6tMOrxo0KWxn4cf+ut6SxDLIftA/Hh0Rzr4rZoRH3aeSbOOzpWD+VTjrXwNmcyoq5
	 zP48a9HmyrO1ep8LQEi7cmWmEyTbc6eGkYFMTVliymTlBexz7MB8Xaq2oe+F6Qb3q8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BbhQGxL8;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821F9606A32D
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 19:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BbhQGxL8
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b4d543b6b6so15881367b3.3
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 11:54:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623655; x=1798228455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
        b=ZuC+Rntyeds2M5ZJv9wk59F7fKbx7KAXeN1uNOQFXqnm8+m96vOQKUH7T/qUrd2iFk
         XgSS6Niwqof8uUlMN3kogx3AQYQ8ekeKrHFtraVM0zrUn7sTsNR5FF0VMJAX9teQuMJ+
         2ymI4E/ufaBsDrBHdYADH8JiBTNyXxiEWVX6ZAYdoIUODiAImAkTS2gcPgXfZmedMouf
         4KnQIakqIN3KvmLDxWlg/LicFOIrs5wVn2IlYQKlkPksutJR1mPWzw411Au4/yRgD/qC
         pQsKA/Yo0N/6TNLwf29VWK7Nq0AXYZtREena3iM9lyOveqGNgG6wZ/adRNkEutWm+orR
         +gYQ==
X-Forwarded-Encrypted: i=1; AL+hErFP65VGckuGCvIv3Vt+uVQXMwhCVfJkqJ5TFB83qJD9m+JR8MmOV6sWtJ+IewwK+u7paehxrsyXMY4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGOri5/Nu5TCVZhgwAvNDkcC3pMkg+xcL1uYaGC0VdkR0UaFoum
	7Qcr1zSSmcAClki0Np/ZbB7xTBIw5ykgSzcjBBesRJQPrJocd5ni96Ntx3A24GV0fJghbsjmZ2l
	Qs1U1GnYdVBIet63Mn2H8t1edXur/bm/syIb49dZkQumXx14Ks4O/7Iy5qKp8cnaszSR7Glau82
	/8kLz7rD1Mrkdl+4FbEcVkwyNpqUqeqP+KKz3UxnVxODA3mnwoNmk7zFHOIulpOa0fmw4J9YmTP
	HGtMuMSGqHlkz9umjAymQ==
X-Gm-Gg: AZFdTZf2agnN+tVSGDzs/0xfic/zjQ04KUS/TF/9WZXU+YYeostaJDCoJ6JF8bmiw6l
	Uy7bsz7ukiun+HuqmvtdM3/ERzujnBkPAVdr3aNRvfIKNoPgGYrQL+jMiNU5ZWPw9Lv1b4BtiYM
	eIyz22rA6YOg9PWPda1xik5vAeLsC+i1Dvxiw1uAseMG5zMyl6EwdzqRbIx2EfYUKOe4iHLnSpx
	gtm8dbVUgtiqs7adlVU9dTiZH18+6XJSZcYShAJNFOHQA8WXaaV3fqpOJIix3Oto+A3SNxi+MZ0
	BbXo4U8w5PqRWXS3gHV12+WsgyhMQTwLF4RKWm/2OxFMiqR1Y1n9J2TPDC90r85lfgXbbeOVQPw
	QWwtiSV0mClh6cT6n1YZ9k1p156GOFSytqIQegzL4ythiWf8KEtEhxvUfMfK1FswTjvv3VX0Lvt
	Qd62m8IzuDoq156IuyveHeYDWkWltzPbYh8SOEVzxT2FVEdzw=
X-Received: by 2002:a05:690c:e24b:20b0:8b7:f058:8fcf with SMTP id 00721157ae682-8b7f058923cmr10798107b3.89.1797623655296;
        Fri, 18 Dec 2026 11:54:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a8483b22sm2821787b3.53.2026.12.18.11.54.14
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:54:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2747668eec.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 11:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797623654; x=1798228454; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
        b=BbhQGxL8FX+CmCfumTKs45xiroe+SM6UZo33TmiVmzTXmhAihd9P42kZMrl7KRS1Rs
         D8Oy93gj6JuZrt6UstKDlYf3V4aBXcah3Jll6gWGA40bQWTH64fg6QCxXhk0t8t7wHy0
         38jY5zc2IPjaFAHJ1VFQtAb77WvU+G3/i1hmw=
X-Forwarded-Encrypted: i=1; AL+hErGj2eICuLFXUtoGh7AuNxsODjg+pSgG332gmMW98BEdZBrR1i2oeHWA7/sdha8uRFt3LpamkbNdj/M=@lists.linux.dev
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr9207602eec.9.1797623653889;
        Fri, 18 Dec 2026 11:54:13 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr9207571eec.9.1797623653270;
        Fri, 18 Dec 2026 11:54:13 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm30849909eec.12.2026.12.18.11.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:54:12 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: validate ie_offset and ie_length in BSS info
Date: Fri, 18 Dec 2026 20:54:07 +0100
Message-ID: <20261218195407.1967645-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130212432.85591-1-ertanuj96@gmail.com>
References: <20261130212432.85591-1-ertanuj96@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 01 Dec 2026 02:54:32 +0530, Tanuj Sharma wrote:
> Add validation ensuring ie_offset and ie_length fall within the
> BSS info buffer before using them.
>
> Fixes: e756af5b30b0 ("brcmfmac: add e-scan support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

This is a long-standing hardening issue rather than a current-cycle
regression or confirmed high-impact security issue, so it should go through
wireless-next.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
