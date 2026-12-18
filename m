Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624728;
	b=JcVS8EJZLhyTz7Zh1flIZxoi3Wlm6N1i1iYUcovwJ8gcFCyx3O3mgfD/s15yvVjRsZbW
	 vyW4d/5JoWrsPuxVBX13UcnFh9b5m5Wg63O47IyA6pF8pfG/hPw4gJN5PxN3hydCmAV+y
	 6KzLEzIlmxpZIzPOF8AxNx6QblhojZyW06eOL9unkv+T/gkq8nR7SVGun64nzLDsUpYbp
	 bYiLBdSuw+kNPejn95xH1CYq7xD8OvG2XgIlR3C9bFT/cNL3cW/WUKRjueSsCcmI6mx5k
	 o+UO5Trve41/EE2zklr6GbrCH/wdlKAe9RvS9e8JeJOHPELoOn7gWssEzU3e/frEMKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624728;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=sswc/pCuvRU5nkgmlgfM+3CDw0J2AD7xocBle2nfSaI=;
	b=YIRNsbY07yubamr/zdBgD8eFfWnanDxMXnQqvtH7Mr0FXqZiQ+PMqWHtG1HmNZV2pbPX
	 BGCvpLD/OU0LlhZ+15Rdv0nYbjx8UYZQNOEIQgCZvC1RUm+VrsSRG9KcRuODZa578NnS1
	 ApAFK+OcfSQepqVKr5XvGtH4hC+n19WDAAhh9qEzAcD9SukbOWuTOxN84XqMxGWFJgNv5
	 kaKXyC+ppMhIMUk9GUlLsr5SyxKVOv4VoH7ZtrTH6zdnrwI5mktHSkoqjphKu8ilrsiEM
	 zypyRpEJe1yHiWEh+Bb0QeZxd3fGa6qm5ExCtPTrfH4sKbVaJ+efa6u3NUBz9Ygr0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="V/mvXjwh";
	arc=none smtp.remote-ip=209.85.160.98
Received: from mail-oa1-f98.google.com (mail-oa1-f98.google.com [209.85.160.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BFC606A32E
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 20:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BFC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=V/mvXjwh
Received: by mail-oa1-f98.google.com with SMTP id 586e51a60fabf-49429181ce9so1417801fac.0
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624727; x=1798229527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sswc/pCuvRU5nkgmlgfM+3CDw0J2AD7xocBle2nfSaI=;
        b=baRWi2mAjibcE7tSNdS+kLbtmVWITI2J8wvJlQWM16GXV4Ru/GkMESiGnp9RybfE31
         BguelmalSR1fzgry+66fYVGfVdpV16fwHZNshXrLTsfwf/tjC97Ne0bwixTUcbxcfOvC
         nK53RTbhYKGJZkLALh8qLpvm7qPWpnUQApX8B/xpa7tERYQcSQko/iKWGYgF80UiBrp8
         8MKat5O/6hB0BRv5NSgfRBpC7WOSB4CXykV3gsWRF6t5tk/UelSPt5bVrx+V/j90lRUY
         /1ctPTks76m2E4THpMkQsoNv/M0R5FMB3OldLEhnwi7pGiagi4Sz9ogQ4ZQ2RvplMtox
         3jZA==
X-Forwarded-Encrypted: i=1; AL+hErEiXRSN9TsAsbJdjCSvCXTRyv+N1tV0OfO7S5xSo+vdUHnHnguTdrI6KEqZ6nVmTetYzM/CLNd7GZ4=@lists.linux.dev
X-Gm-Message-State: AB4q+uF+yBxv8/dqet6eDnVEsxu13Ly0jvMGDDi6H2hfy1LTAUnGZpEX
	45gl7sNfCSJwkdNAS2taIo5bg4NmCcm8h2JdwRBCreCmbQo0M5yIpxeyo7U4+q/h4K4btM8dZAM
	QcRx6gm4H9UaCPiz8DqXOkBA/VgFhLBYM7qXqH9zpOjC3W2sJAyXAe0PjPTmptbe4QO6sn6N8V6
	n2BNB6M1NjR4iuXAD/Oq1dybHWDM2y+9ku1f431xKiqkYYkjQTAJdTN8Qul7KrMo/mGg6QznflQ
	v2VCvV6h44zMx+mjTvdCA==
X-Gm-Gg: AZFdTZfmX++khB7x+Fm8hzthJijh8FszLC2keAtb0sN5sKg/jk2dO8vicZtXyiDcfcI
	nChDVoCXALgW88JuDHt6y9lIoRmXYIcKWRvkf/rojchDSz6P8fvxgVUzwwwsSAwTTzb9IwL+ele
	oN3z2GITugXvE/OEDc8XFfoJZbS3bpo7/bRQGnvqVTstM05xozrBrpFZ9kX4duoa4SMne+TW+df
	GDOe/9SqOOaGRZUwj/KtmJR7/PFUKLmZLtLFCWpzJoPBpWJUGs+Jljq0Gr4u6J0tzZwCVNKQzuB
	2PIYuqbHIWM2zHIJ5K23PT0A4ex8a4Hup8g4jmv2kU7Ct5Xg8N8ER2uM9aLeeXlBlcFv2lBoMt6
	EvCA2t+DsvAdVoD6RVA6kVb6HpDFNgKn5exsHpvT6TRKWWuFcnQEVNP1OCw8bSWc7MEKvnhef3v
	BSgPhCGkFdB16P7hrdq78pn9qQpp8Sx3ETa+Awha8EQLB+V8Z0LIUY
X-Received: by 2002:a05:6870:aa8c:b0:48f:e25f:f6b7 with SMTP id 586e51a60fabf-50c8e9f80c9mr4228553fac.50.1797624727162;
        Fri, 18 Dec 2026 12:12:07 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-50fd08c5ccbsm37907fac.32.2026.12.18.12.12.06
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:07 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso416299785a.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624726; x=1798229526; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sswc/pCuvRU5nkgmlgfM+3CDw0J2AD7xocBle2nfSaI=;
        b=V/mvXjwhrqq2S16VEsWar3GZfM+G7lfeFOHOPwc+3282utA5oHYpV9eAVslbBKlcNs
         KrPFKp7SaEcMpgipxxCaq8BgAmo+/DMtYFw6Z6AZkx4ib8qrYeLzImEOi5yKtZncaSXM
         fTDYOzgq90RljzneYSGa/9jcLfdir3rTleSAs=
X-Forwarded-Encrypted: i=1; AL+hErF8SGGyqHXL9I1OFGclCik0f1KyKelORopEOzBvNubP55vXPDfJ3l2/p5cYJax0jgdvIMWjDnQr95w=@lists.linux.dev
X-Received: by 2002:a05:620a:40ce:b0:94d:6c7c:f9a0 with SMTP id af79cd13be357-94f0e97a880mr1218128685a.12.1797624725914;
        Fri, 18 Dec 2026 12:12:05 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:94d:6c7c:f9a0 with SMTP id af79cd13be357-94f0e97a880mr1218122785a.12.1797624725352;
        Fri, 18 Dec 2026 12:12:05 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm723681885a.4.2026.12.18.12.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:04 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Collin Rose <collinr@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [PATCH wireless] wifi: brcmfmac: use legacy MBSS when interface_create is unsupported
Date: Fri, 18 Dec 2026 21:12:01 +0100
Message-ID: <20261218201201.2230582-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
References: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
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

On Fri, 27 Nov 2026 10:31:34 -0500, Collin Rose wrote:
> Treat a failed version query like an unsupported version. Set the
> version to 0 so the switch default reports interface_create as
> unsupported, which is what already selects the bsscfg:ssid path.

The intended change looks correct and the hardware regression test is useful.
Unfortunately the posted diff has line-wrapped `diff --git` and function
context lines, so it cannot be applied. Please resend it using git send-email.

Please also spell the historical reference as `commit 1562bdef9251 (...)` as
requested by checkpatch.

Regards,
Arend
