Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932156;
	b=QeCjR9sRrFkD6kIcZuaAUVVl7yjeNl/bHsW/CnKkJeK1AmQbsljmXOvwbe0ZdBEBoNMH
	 o6WD5rOj0S3D/cMrRIR1EGRGf0tK2y+DTY0lk+MDKKcFgT4h9wEouaSPtawZMOqjRMe7Y
	 BYHcDd3onOr/5Swz5m20oxM7Hcws4/7EJNktRBWPfI++1PI8TBZYkg095cct1Wz/T6s9l
	 x5WUCVfvXD1rnK8K+snqsk4d5wbURJVSKcvfS1mhbV0Nbyj2+nFAyQLu1D0GEngnKQPUv
	 UPO/QR/PJ4nUi7kXctl4yKHaa5dALuFoPoduT9vv8jvLYm8GNHC/XVZjK3wRAHObTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932156;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
	b=gjfBRvLK5LPvZnFg5Ob2zCKMa+KoOtpKwBgpSLVOVz0Ny6l8Wy1rE4kXLRqfTIM7I+VT
	 MHSRnZk/wj1zLoMUYsgzmO14o5ewyQnkabc5mC6wt/XP/jh9EPgMQTASa31OU3eLmUD6D
	 c7nn1bDr0I135mOzqXUu77yvaKHzFE+s1/afajmYwiSRjGRyAJwlzxUVrsK8AAuhsmxQu
	 BKPnJDQFfjkc7Jw0WVC8ShDy67xeAwvfwec4EVuiX4Xp/C6TyzlctWExCuTD9+Jvg818M
	 yFBzvZvEOx7Y1RKMhcLYC5ZSxXyHSaVg+CTXsjgwt1bjQWuGIgaujq91dfSK7QjnawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M6EuXxq2;
	arc=none smtp.remote-ip=209.85.160.227
Received: from mail-qt1-f227.google.com (mail-qt1-f227.google.com [209.85.160.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAA1606A333
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 09:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAA1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M6EuXxq2
Received: by mail-qt1-f227.google.com with SMTP id d75a77b69052e-5608e3fb9f5so7133011cf.1
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 01:35:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932155; x=1798536955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
        b=ajyaQPkP+AOvCGaGj3dW4zehP6CUHhrRVuxSuqNBPp1CgGOQxSNgImTEk1upRiB5ag
         VJ01Ihn6BDuwxKq2iMsOlW5w3B8vZUizmqcSPwL+mmWmyRRD4bHy8jvYoA/jOLIDuMfC
         Ct/5aHrTQP4eNWsbmc7eZ9cy1Jejwpa9/CBfwEhQ5kaoI+IHv0DFbSuysS5sFWiGp0O3
         fhpc6rWloVNM2xEXrQ1/C8PbJgZv1skq3krVeIDoeBVskqo5W1AujrovJ7cEwwCpVQfc
         bZIAuZbaMlaN1+Itz3W1sum9JbVTfBLIaSpQu+9WCVL3jYQ3Y3L3L/lQdfZzDB7wOeQz
         5Njw==
X-Forwarded-Encrypted: i=1; AL+hErFiFI0i8teGszr/8OsUED/P1V91+5z4K8/Oj5cg0+Ngf336KqhwDm1TnB5yciS36K8m9QPwMikMOg8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFRRpTi0TSv4Gghvb9jrUUsFWTdgBdkM6+ISTxMNLrK/TC0FQj9
	Omk2e1kZa+9n56dvsxI+XMep7hNNPqJZdIv1Nj0XN/+Z39tp2/9WX7qtARg1fBiJW4qE5rC8lda
	TloJyHNa/EpTw4kH3HZe3lEnmVKOm9TlBLCs7Fhzk1dBAavee/RQcOocSzKYB3exH45ki2GcJsp
	A+n1F6tjBJF7I0o5WKlhrvHChOXVI3GXZD/8i3y1x3r3Zh2w+nHUecNgmiZIlu+qM2DLZY4Gu+b
	qEQB+lLG3PXR0xFUz9fHg==
X-Gm-Gg: AZFdTZef/pqvSikk8t9yKQ0RM3woI1QD21Ww7X1oApE/bEn7JiLibOBHV8fsNM5fa0h
	v4qcqOzbDmzFr6UpEcQbeVv0Epf95eizrXur52kUrpifbG4OMRsgoOzyiUBMr6P8jKTjXV6dCBl
	rEtEC5jJb3Y7shZL8xKJtQ0TnO2UpkoA9NGe+MP3WiPR6VUCYc80M+E4vhfvn64g+q/OgpBcBab
	qE+A+1eNNSexKn9Zo6jAXeaVeUQmdYXPZgBLuJ+dLOp/1NtZsgPtTULyrRoAG34t/MhUoA+qLp5
	GfAIbxf3MgiOLsVfpH8N/ar4gH1bNykAw7uU79t4nSw8uV72aZLzyYqiHrdclCMtWglOhLOcVJK
	7x5OKas3S2gh4hFK47z6EpTlsFNNivZ+V7HsTCc44g7QaUTxo7c5i6AEAY+w1DyKuMq3E3AFtrN
	Y+ROcLCgxEOpaIZRIAIbKDWChWR8lSNjol5GLK9QQnShSfm2neMnwY
X-Received: by 2002:a05:622a:a882:b0:560:7560:e0e7 with SMTP id d75a77b69052e-5608f48817amr25935301cf.63.1797932154931;
        Tue, 22 Dec 2026 01:35:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5606a67006dsm1917091cf.26.2026.12.22.01.35.53
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:35:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560811986c2so7683621cf.1
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 01:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797932153; x=1798536953; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+cI04Gqn7BbUjnvFOxPy0CTf1pJSFTVSruKZuYVZho=;
        b=M6EuXxq21b3PbOHOuVMYvL68zCsIH2Kw2+vIaP5LFKEOfffWFzasS5Wty7wlgzjBGi
         IIIyW5K1PzGjnsEfPCiJBB/lPPVha0f218jy3DVwa0GyZVBPx/CyNi9uFFOiLtK4acz7
         LOODqs5Sr0zUJY4vgpkfm6Ju/RUxFy8T/Hn4Q=
X-Forwarded-Encrypted: i=1; AL+hErFEr/J6vYm8elTjyttx6sUKOdZmAz9zRr/EUFllLutRJ8+oB7eNt0RpJkW7CquIA5dHBwc9OOn8Zdw=@lists.linux.dev
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr27171721cf.7.1797932153468;
        Tue, 22 Dec 2026 01:35:53 -0800 (PST)
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr27171461cf.7.1797932153107;
        Tue, 22 Dec 2026 01:35:53 -0800 (PST)
Received: from [10.176.2.139] ([192.19.176.250])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm70747041cf.22.2026.12.22.01.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:35:51 -0800 (PST)
Message-ID: <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
Date: Tue, 22 Dec 2026 10:35:48 +0100
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on
 Apple T2 Macs
To: =?UTF-8?Q?Ignacio_Gallegos_S=C3=A1nchez?= <igallaecus@gmail.com>,
 Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org,
 Sasha Finkelstein <k@chaosmail.tech>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Aditya Garg <aditya.garg@linux.dev>,
 Dawid Wrobel <me@dawidwrobel.com>
References: <20261208122902.176043-1-dev@deq.rocks>
 <20261221171725.165203-1-igallaecus@gmail.com>
Content-Language: en-US
From: Arend van Spriel <arend.vanspriel@broadcom.com>
In-Reply-To: <20261221171725.165203-1-igallaecus@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 21/12/2026 18:17, Ignacio Gallegos Sánchez wrote:
> 1. "AWDL awdl_opmode failed: -52" shows up in the kernel log a lot.
>     Per 400 s run I counted 207, 120, 106, 0, 7, 9 and 39. t2-drop logs
>     the same as "AWDL sync: Invalid exchange" and tries again until it
>     is accepted. The transfers completed regardless, with a third Apple
>     device nearby as the AWDL master as well. Is the rejection expected?
>     If it is, could the message be a debug print, or rate limited?

Any iovar sent to the dongle which returns an error will show -52 error 
message. If you built with CONFIG_BRCMDBG you can set debug module 
parameter to 0x1000. It will show the BCME error value received from the 
dongle. That may give a clue what is going on. If retrying works it 
likely is some busy indication.

Regards,
Arend
