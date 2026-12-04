Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401732;
	b=2UohWW7r/WWhvpXa0wqJvVhcNsHfCEPTDTshrjdPhBG4alM4BgyysNlQsmm4IFLKtER+
	 C6PTbxoqdTIDvV1ofmACjrDYcRLjDVKofRBdJwMPIhygWr9i7k7t6gelr53R875Dfptkd
	 yPPSlHcYIzm0x1HiSmkhaX6AYm2fhm/sFJRZLzqRFRpIw3cR1n3MjaojsCzJjjutlEnes
	 kyc1Goe39RgW5vsYx9okMVGnfOjKRnjOn55LBW0vgVqYTIqWlE3YYYnP4UDaS7L/g49Rq
	 wObWCq4ZeecbfYxT7+ACbLChmOzmyXa5LUv/XAGPnxIeL4hzI4sSfF56miY8eypAuDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
	b=FUkr3nsZoQ5c8uJJwK/4dcITWhnMlB16QDCOAu8IOZpn2bWuvAu0RtnZGdxBayP2jhB8
	 +T+lSuwONrtMt9xw0DqMcjYMXfQo6YMVFbx97PnSm54UXs9gFkZiLgAWL+TpfgViXV9y8
	 QLANloE9OEsTAhE73s+tlRHz345eAMIWWOs4u4W48+1uQLZtSErR2w8Pi9X7DnG8jBOgg
	 EQTcqzWhSvpcZkm8ICPPf2fjWYjHpiqrZ9kdt15P5EeifQPO9KzUCEhLJuxQULTpxcgTG
	 18uk2XLgERNT2AJ9ZEqDhWpIgFsxmHZZ/IN1Co2UV7Qs0wJ4XuvD6tPUVlGtKVJWbWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KX1FKRdg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6BE606A692
	for <brcm80211@lists.linux.dev>; Fri,  4 Dec 2026 16:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6BE606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KX1FKRdg
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1043811d50.0
        for <brcm80211@lists.linux.dev>; Fri, 04 Dec 2026 08:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401731; cv=none;
        d=google.com; s=arc-20260327;
        b=HYKlWTSxlhksjHgtT9L/41BuF9OPrhzxVxzKNX90bny3sZC1wMr73pAOV+WTu+D74h
         LA1MINBWrx3YiXkal79Fz4Wnz97N8GPJnXL0DaYBpPbhiHNmRKhd2GcABpJ9D5EnqNTg
         X4Gi2lgjqePKtKeNxJftV51hpYvpWEOsaXInLcnYn2Xms/gUqhuopkVtFpdZ+7IdtKz8
         3/BWcBg4ugMBo11NXMhTP62CKLZD9xnIAejdmQO34wOUBY13bqDyL5VOZr3xPkX+jdiE
         u3QDnDheqp6beVskTQOxQ8FNWn0aucYbPIC7pwIe9KfVnroHgZwVRFXDqqtgIGONKATK
         v7ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        fh=ToRdLlix/VMDGOYtXTxj9i1V/Al9/KhDwsvFCxZ00yQ=;
        b=coGs5+7dyIpmaj0jqWrRVI4qmAWwftZWwD8Imyf2UXUp82uxf5UymUCcWBsSSzv+yI
         5boTaAXL8i2LX/TXV+Q2WpS/S3E/10dvJX7tb4LwmygpgVfDvBiZu8vAgOUA5vgHYXXv
         UmPokZFLDzhJxEuNvd85LIw9aUJngDiRlO4Z1kd01OpDy2nNR+15ym/3xQyMe3MScgEp
         6wB1tXCVn7NTx5k6RSIK0i4UyozwxMOLE2kfsfE5ay2duJQLCOpPLqlq10LOG/F1jqxN
         OPSldXwSIi+ajXyA8lW/U+8usp1ckYR57lYx4SSqqKXc/BK+ljKb8LTWosIqN7TjjeZI
         Laig==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796401731; x=1797006531; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        b=KX1FKRdg4LHp2FSkQtXvKFmeB3rA0MFyOkIcxV5Xw48Lvqq7MygV6tgQgZ1WlwUBRI
         03gJpX5UkDMCi5jyuu+WOjv1DJvVpDRiDvP5qIp+yupQ1Efl2625OnqLqnDU9tb2PCNw
         wwxTHbCCbyJZsbhvtWAKTlKL9gevOir8E5OZE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401731; x=1797006531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        b=BfyMvCWqJOm2pEof/Wl4b7fQaUBkwhYsAEEXxHdndYPkwRtr+pKrjOxjlGuVgNiNkz
         ekj7cKNYgOICcbwtFKXKGLlsHJlsp88q/aP4yyIj493EqVpeJOMoBcQ/6xsgHPSbn3x9
         CsERl8K4rNxTEIWRooku1F7cdRu2PowRv6NoqpjaiuLvSq3xpuKxzeDx6NH+20Fb5oS4
         Nv0GjZPBRJy7rJQM3NFBZR2J3gIAVnh++3RyN2iG4MKJYi6HEYVTvVRYOmVyayze7GKU
         Hzdx4GQMA6RtiGQHcPca+JZ8X8Rx2f4I50BfN/hiKu1dILTVCvI18cCazZTi5POat7WX
         mx7A==
X-Forwarded-Encrypted: i=1; AL+hErEtL0oEL1FJ2s4JcJnlIz4+Eczp0jUcSw3GHbIT9RgKREvGji0NelPQLxQjK8iw+Lxh+bbImSiiKII=@lists.linux.dev
X-Gm-Message-State: AB4q+uFu6r7yfeZ3a0SFjcLRqIKQZhcMh5Usy1Nvbvdreuspu+S3MMGQ
	GwWCVs1voGIX1Xlw3Mspu0YS1Fk8IA/9pFSg23QwfbXVaK/ZzD1E5QjW9A9B3BjNUhPZEz7KeQb
	zjDwTB0P/N+5uIzKN852A2dNH3l2Qxjpqy+HtLG/7Ow==
X-Gm-Gg: AZFdTZcvjcUZZShD2zDhAaBah89plKMy9wcz2H5DCPR1OqzaXLgADyPRGvbUyHObJBe
	H5cyg6gDs//gEHpLO40KdfjYW+qik3X2nisruezY54xD0kB9rRJUcBw38Jcmv0UBTZo7qTlcr1M
	Mt9KGbxURh0VwgOsv3hBjAXxYs0FmbsSpbxef0tDhCsynzA+s6ikcDBhnP0MQozy6CmLYwJjVHc
	QDZOGMcHzfPEvM3gx/5NByWPbSV+Dzo0Sgfm+FWW4ZQtPd81w3guqInIi3de44z+2FhY49Rissj
	1AzG5SG4QxeS0nMrBUTZ/p/Wd3mp/TNf5+ZypuJ2NyI36D84FKDOP25iqvSRieWHX7rmwx1/WQX
	fMdwzVQuQ5+pVAcbjaNWl8F0FXTs2EaSh4+/2Dj8Fw6LYoziMzqfi0MhytEHUZFt/nI0=
X-Received: by 2002:a53:ea8e:0:b0:676:7f47:5e19 with SMTP id
 956f58d0204a3-67f724721a4mr1021898d50.93.1796401731150; Fri, 04 Dec 2026
 08:28:51 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120174231.2024897-1-dario.binacchi@amarulasolutions.com> <20261124201357.3497730-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261124201357.3497730-1-arend.vanspriel@broadcom.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:28:39 +0100
X-Gm-Features: Aa3M54oXtM4wuAprYPgrBsCBdXsJQ515gDqLYR104_T48XLGi9wSYILp15HepHM
Message-ID: <CABGWkvo09cN78YmeW7+LVuHEs0rzV3GiWZCyQwug8nrh2p0KFg@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: fix use-after-free of the
 watchdog task_struct
To: Johannes Berg <johannes@sipsolutions.net>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	stable@vger.kernel.org, Abdun Nihaal <nihaal@cse.iitm.ac.in>, 
	Benjamin Drung <benjamin.drung@canonical.com>, Fan Wu <fanwu01@zju.edu.cn>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Matthias Brugger <mbrugger@suse.com>, 
	Runyu Xiao <runyu.xiao@seu.edu.cn>, brcm80211-dev-list.pdl@broadcom.com, 
	brcm80211@lists.linux.dev, linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

On Tue, Nov 24, 2026 at 9:14=E2=80=AFPM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 20 Nov 2026 18:42:27 +0100, Dario Binacchi <dario.binacchi@amarul=
asolutions.com> wrote:
> > The watchdog thread exits as soon as it receives a SIGTERM, also from
> > userspace, e.g. when init kills all the processes at reboot. If the
> > driver is removed afterwards, the reference taken right before sending
> > the signal by commit c623b6358088 ("wifi: brcmfmac: Fix potential
> > use-after-free issue when stopping watchdog task") comes too late, and
> > kthread_stop() runs on a task_struct already freed.
>
> [...]
>
> > Take the reference before the thread is started and drop it with
> > kthread_stop_put() when it is stopped.
> >
> > Fixes: c623b6358088 ("wifi: brcmfmac: Fix potential use-after-free issu=
e when stopping watchdog task")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> > ---
> >
> >  .../net/wireless/broadcom/brcm80211/brcmfmac/sdio.c  | 12 +++++++-----
> >  1 file changed, 7 insertions(+), 5 deletions(-)
>
> Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Thanks Arend.

Could this fix be picked up for wireless?

Thanks and regards,
Dario

>
> Regards,
> Arend



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
