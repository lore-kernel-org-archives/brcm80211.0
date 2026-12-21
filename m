Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852835;
	b=TbiAMInyzZZifqsnmXEb+hGnzrwmqX8fVnKdp/7pxw/Zve+n204io5zV28YYPaf5NMXW
	 hYKDwptqQxBtH622cUEkK1bqdp77uxG1TkRrdjbZkGp6EAnpKqiVoWtQwjmDdF+B78n+M
	 ktqwjWHZqfOuhGYLhUXVR56U4ahgoTMrC9kNQvQpGg/pO/VjbzGi+U8t50QdtEoHFxCQV
	 vQUmLLEH/SN3aY+HiHSgjBznYRC7RnUa76kFzbAGSEBkt/GXnPbuP+/vo4kePMZ9L//Lx
	 aCyI1Ri2ap6lMUHkGJY+V6jpQxLPM/HmYS0eUiQdsV9GiGZiQ90HoMfpbhyTqSlglmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852835;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
	b=ABOpvOOk1VHrCwAg7hDxGLvvcFjTOpdPn9S+yRuF1ucUse8/xIdhQbARrm7WoZQ/EHO/
	 EwJyJaC0kPRl1XR6O/aq3Y4YqagWm8ZLOvzqjG99hnI8M9CL838DySuGbfRAYm70CdCFS
	 Hcp3b0ED9HawO+5YPYo04ewthm0srIclrvm85Zr2tS/nucEpZIDr20FnnuUzx7ds2dWCd
	 yKqSlBqLMd2AgR+q26/0Sn1YZaPmYis7ycGYHze+YkAg4xZ5WpxmJUfLNZJgPMVIL1nuC
	 Ah3kzzEk143odkQbDSJF6vVLgoCRExXclE6rSrxOFZwnApy/dWg4ncvd3/yLLnW5MhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K9yjadRB;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B60A606A688
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B60A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K9yjadRB
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b931543721so2471937a91.3
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:33:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852834; x=1798457634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=EAIfLVvRPEbQdMPcMNwmMeBuoznr4Esg6s1XTXQTiNm7VvwiXJmM8UNYcUvJg0tsLC
         IjnAUwLGN/biq3a1Ujmdn3czmlwJdP9LjT+pxSOCD9+1BA5E4IYMigEZQmF5LouLcIAe
         5dEVqnKkB6mMUkdtIT0GzjK6MEIeEgb6EyHMqz0UsCS/ea9dBW1YUTSKPH5LgB9awmkX
         YZ9bes68xd72IbKQZIYIhLa1CyIhqL04DnB74tAhlC/GTE5KNNrvrM01kb+L1xQ3HhAT
         5AvLc5VRTnE6WaFRnjywdcJ3OSOtkWVwFqdmEJMhTgI7SEOmiUkQBRgyKq/0b5CPbfBP
         QMYw==
X-Forwarded-Encrypted: i=1; AL+hErGMosMHvnMQ/ZTn1aBy7ezzC81yJ85+10nK1l02JrxwGJVrtradd/zKt9NRRRn0I7Uv42bNCTgjMrs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGpKK0gif94CGGEz3oEadH/DkeoNYbWOetkpqSoVJDMFCj4AIAj
	LaM4x4q71wbdnftwEuvLAT2AKFl5hI050CjDIZTb1EBGiRvp3ICNpv1C247ZIoz26FOA2wnAQQ/
	tj3OORMXujtvELTcRpw6Odmz1T0mAl8ACkiSAR0c0jhrd8U9s9g/20mJRBW7uF09lmH4WyqXl6P
	sfAM07bkv+rsEDd/rlXneY+u/E0PORnUyS6R1Jj3I1GI1i9x08XRKGnkKkYFFJsI9LElImg1PcR
	6wqoV0MfIpeIDM8F0Q=
X-Gm-Gg: AZFdTZdM4LS1EePkm+ykuIjNgqdM0b5XQNiz60vsHiIqx2A9SVJMWWGupHeHziOGa/U
	So+WIzlzu+448nuym5N77PolJRCMotwke77TefAkPVPl7rzrAFFLkSW5/X1Ifj5BQUp4dMroGgZ
	NHshp6xSJ22ePZyRPB5YnAV4iTWIDjgTUnUUoHhz9JAN5G9A+dXa0yR544bEoLGHk/uKxXvxWDD
	/chK8bGOIq18T21XyImk1Ds/LYS2U+EhHx+T4RPySOnzReIl2Xh+GjvKsEsTfIrmhGG8GqpLgU6
	7+GViWrCpaTG4SB6eFRL9tsThgZSpmjLiS3Z/nVxYZbsXviAqQzls9n44JTEgkRav+RirNyaqh3
	gowj00ynsz/9th2vJu/oe1Y6pQLfWEjKdGi1Kw8fWS6MRDxVq+r6Z9AXPsMUEWCykciZcIZismX
	m/Z+RzageRj84ARI+ZT6sPQ7gFhszlt49hnrfO0+8hK1tAbgCcsAGE
X-Received: by 2002:a17:90b:3c87:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3b9b34b7c29mr5384335a91.1.1797852834372;
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c9340f6bsm3781622a91.3.2026.12.21.03.33.53
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so876910885a.2
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852833; x=1798457633; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=K9yjadRBvPhuolHQybx8pqMowNQAVPpO3fMut+DTWBcWnBkPQgjteBw3xzABh4KRVd
         oCUScoslq1bAkJ/31Ym09PhziGaTAV+qXCVBw7PrWNhXY3qNFa6Q+20e6oBwo/PbtVUC
         T2BLitvOBPwnPpUFIRJfky0xFe/eGNgXXjK6U=
X-Forwarded-Encrypted: i=1; AL+hErFlZxdKRelt3Tyog0taXt298ZKPVgG7n9HzI0dj7ghHlnj7cpixkH32qNhFqhy1V4Ek+lW5gc7nPTI=@lists.linux.dev
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871591185a.61.1797852833214;
        Mon, 21 Dec 2026 03:33:53 -0800 (PST)
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871588285a.61.1797852832805;
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 3/5] wifi: brcmfmac: pcie: probe again after a resume through firmware
Date: Mon, 21 Dec 2026 12:33:43 +0100
Message-ID: <20261221113346.3527575-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-4-dev@deq.rocks>
References: <20261127173549.29335-4-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:47 +0100, Andre Eikmeyer wrote:
> On these chips, when the platform firmware handled the resume and WoWL
> is off, go straight to the existing remove and re-probe path. Other
> chips keep the hot resume path.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/pcie.c  | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
