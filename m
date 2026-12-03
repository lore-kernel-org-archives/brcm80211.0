Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289309;
	b=pxag0wvnei12+ti6xFQTPga7HS+0ZORPDg++5miFu/TmjT3RXyssLGNq5WuzTCBxdVHG
	 tRTiJZwYtPQi5ey8REA1DrBaGJzI7NM7HGR1BlbKVV5vVO8jPve5Ftb5ccHBtMZEgFXVN
	 vENQcpD6KL69srhSSrxJF9x4GHWd3pDXj662D9n6A7vdGIgWJX3THueMkNcSrr3stsFQB
	 QWjS2xm7u+4ceL6Wq+ib370RlPLgfdgvOdK3w6ae/flox0FC1M+RiuGD0ZaolSKOxB6m2
	 Bo9IqBvHDBktKmgLx6MwyrAn+F1VHYpUK6snEyQDTsI6UG+r0lxvLQeVB5IVRmgic8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289309;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
	b=3a1XhvluLVNiUpIK6gNniqSt+p/P5y2lsbf4VLZRm7J6lEpMvER21Gaky07eiY27cOAf
	 Uzk9LGOBjSHin08kwpym0HeIl6NN7JFFosU/5Oe7nCRUIe7WLM/oyfgQO9u5eDOf/pXdy
	 G03CkkItkEWXRwKgT5cA/jCLQPrxjJpmhvHKYfoChsxHBTBhXcWcuk5cUcBu0y+z8qndx
	 9JMtk7F4n7yVsXOOnVLTx2iRfRAnXovYrV17BNj5v1V6I/JodLToqlqXV4puv0z0E9ZRz
	 6Vrsy/Fotv88QEmau6UaAfcIliE7DlmwMCdRdpwfShYBllxrIbFN1Ax1duhwCEEDzmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="DQky/9C+";
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5384A60A3823
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5384A60A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DQky/9C+
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7264929a12.0
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289306; x=1796894106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
        b=gZPoz5xjFOBEN7a9hiifoC8/k3PK73jMrLSLCU9GuQoKSSOcqx4tgZ/3n1mOHfxZLM
         rC9359RPD7Fk8Anp+a/qy7JCjBFrqD+WdYR7x7ZwN3qohjgHKanKl0AynVoO0b9UdO9w
         EjmO3gok8GCx1RnAZFSwah/7j3J+leJ1SyDjOIttA9QDHPd7qkM1tHY9sGjW2JZnPDeZ
         vPwEtwkSJ1V6akXi2BxTgdJhfgS698w39yLRy+GYrBY1Pn4GhMJocGNprXduF3lom6cY
         R18Uf7wHHJ26xwxQegQfRjoWvYJNlBazZJ0mVf7O9X3+kKJB7fB94Tr/L6DaMiUdOXMQ
         iSCQ==
X-Forwarded-Encrypted: i=1; AL+hErFWqNNBg9Vdkq5LSfT+RdiN5eIH9+Ya8Hq4WGEZcOodBkpFylK6gBRYpTlm1Nw05+T3rUhJ+ykZVCQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/K95SMax7LbtM9z97JJsIDOEmqg5SGTuDgSDzl5ACe2rYtwCuj
	9zglkFmxICO4fjl6pB45ePjyQ1F6QBF03SzixvNXjEHMNk9qJYAfAR3REa3Er++3Nctt19VjJtF
	AnKK/hDmapsstj6xPz32BmjEX8yKSCFzH2Z09lIGDHZllj5uwkl1TrVgakZifg+emACMe66mpcm
	0fn3QKpLVCICbc7QEUr/Wyk/ijQbTdotQh7CFGkpO0vNvhq8TYfXlVSo1B6InERTCajwCglNTKL
	8F/SuBKPyVvNjBhwq1WIA==
X-Gm-Gg: AZFdTZfevCgaMuEkQ6KTDgZoBhgAwp/8esEb1ZJ/Ik9HRPIp5L0cA7/YDmJl/yNrSIb
	R1f6VeDa8aJkjA2+yynnpYd7BK8/kp3NzbpOc9AAzsEfxicKYWk5otxGsHJlvP1FaJfwbl3r2WD
	T836JCNUqsuvJkuQaY3cZhF+dtG7HpBWwVYlUuE/yXgjLr4FLaPc7yZtVRB7JXbLdpJaDXtkoph
	Jukm04nZ0Rx37Vk7TXJr48f918npr5Wd86KLLRMyUw/uHXmew9pDD8sHUxIRcVcz3Ivum5VTVp/
	qeTl0pUsbZrcxLED/EIvKFpzyIax/j3NpNsLyABDIUFnc51MlU9ZD3ZnJ/OpOCj02UH/lk29Z8v
	57EhcJMDKjxvxVWN6guZq7gMhlksZ94W5UZGsQ0U1glREwDKJXTkIENA3dY+wYMD5KcAaew1Tg0
	Mj8ApvD2ZfFiLVSf4hyz3QxDdrJpXC1J/d6bUXbkR69w==
X-Received: by 2002:a17:90a:e705:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b41c9750e2mr41385906a91.51.1796289306208;
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c786ba4csm1381705a91.8.2026.12.03.01.15.05
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536778a8137so251410831cf.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289305; x=1796894105; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
        b=DQky/9C+kzXJvDmwqvs5qPROvwZ65hdRhiv4FCz1PQRsvGfO9uLBCFuAPvSt6sRCyA
         3JZTDTK9t1CqkEVA9PnjnCBxqtntgCv+U690mC0HI0ypJ2akSyOPKm6TrBM7SkuMGt/+
         V8WbJTcIavJr06wMO1vWFQUehweyuv8ILnHGg=
X-Forwarded-Encrypted: i=1; AL+hErGNxcGHDzERnV7953Ef5pDPUvQmeTwO7WhX4YtcQSXRbsBOdpqNyyw8ASxgnchS0eMZr3jU0OpKHSw=@lists.linux.dev
X-Received: by 2002:ac8:5f85:0:b0:55d:32ed:38bc with SMTP id d75a77b69052e-55d76aac74fmr809595141cf.76.1796289304948;
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
X-Received: by 2002:ac8:5f85:0:b0:55d:32ed:38bc with SMTP id d75a77b69052e-55d76aac74fmr809594891cf.76.1796289304544;
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 06/11] wifi: brcmsmac: pass the band to the PLCP and frame timing helpers
Date: Thu,  3 Dec 2026 10:14:41 +0100
Message-ID: <20261203091446.3360602-7-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-7-ragulbaby@gmail.com>
References: <20261127061147.506129-7-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:36 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The functions computing the PLCP headers, frame and response times,
> RTS/CTS durations, L-SIG lengths and PHY control words take the driver
> state, but only use the band type, PHY type and basic rate table of the
> current band from it.  Pass those instead and give the functions the
> brcmu_ prefix, so that they can move to brcmutil for other drivers of
> the d11 core.
>
> Their error messages lose the device name, and BRCMS_ISLCNPHY() and
> BRCMS_ISSSLPNPHY() become plain PHY type tests, which they are for the
> PHY types brcmsmac supports.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |  31 ++-
>  .../broadcom/brcm80211/brcmsmac/main.c        | 249 +++++++++---------
>  .../broadcom/brcm80211/brcmsmac/main.h        |  10 +-
>  3 files changed, 150 insertions(+), 140 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
