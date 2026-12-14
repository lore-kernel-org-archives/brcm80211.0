Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244911;
	b=4PIkBK9gQ1YfseYWf/Pb4R2gGKQ/iHv+iop9AThtem+C1yAJncrXNE8GN4BGE/zUamxF
	 AU13B505LBb0S1CUr7NyOM3zcmhOP0+9g+ZrjT8fgtbdXLcVdR5SCD6mAhdxWcI+2wmP5
	 Zlvwglx9SaZL8dojbntRHPJynQHX605bazuxXrMSKlmjI1F+xmLVocras3WHGZ5A0DqD8
	 k7HQNcjIbr+w6J3HZhAnOn8vxbosT1a4M/AU4T0BHf6rkKRHjNO2wuKqv7yffoJCnySEc
	 gTVbD/ni3CTz9X2JFniuVcfL3fkA4XJqbdlGvRQJWJ+QPDXeWtskJRFME50aBh6zEjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
	b=5fVWP2BO/LDKwIt7AySxLdIguPu+reY4JHRDBVOdeX5NldjrZ1PYSh1gpelv7JHUKjnQ
	 LGC/6JCLtHCbOsg14N15QIx9YX8tbChRiKg4gR+sQl2L3SnDZguhG0tRcpCUD3hi7SVmL
	 OBn2zRKUuOhtg6bsstL4lWwdpwihIwO5t/Myks2NsNM60GUewSyMQMVau5kbt/0EK0lCt
	 hFdbq3hKRDCTYNQ32eGDcuSJtJlQc5AQjRdJODNf1ze0ILnw2TCQjnK3Iy04DXSU1axPb
	 0uugRFMUt40YIbru8rNS+QgQYR6i1exzuK9w39dhkgErJKJlfhZPcroBdTNmjmHPXkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfoD8O6Y;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A226606A336
	for <brcm80211@lists.linux.dev>; Mon, 14 Dec 2026 10:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A226606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfoD8O6Y
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so1916256a12.2
        for <brcm80211@lists.linux.dev>; Mon, 14 Dec 2026 02:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244910; x=1797849710; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=PfoD8O6YpZHAZLPNZeFSamoDeK0tQxlhS3c1eZ0pVszCnHtXqtW+NAp4Ksu5ifAu13
         irtyrlZl3L5xOWT4qP3fvQAiB/BkbOFJM8ET8lr8+yDz0yGcA1+Y4+TfiC4jXIebBOKL
         n+e1wZ5LaHF0uHtT9vfzI35JK0zEzW0kBeHh+VrsEDByA6GtScgU/fB3dvhyVeZ1npyX
         VGqkxLNIMQzNXWaT5fejcKSwz/ttxeWcke75Y5C4yDLxRnO9QQQLVPWSIJj8mvb4r0Qi
         1Z67jnHO3hvRmcjLWJf9jDt5MHcib4oBrFvAOI3RDGN+E/CFg++muTxLp1ePPFVRTfNA
         81dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244910; x=1797849710;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=R3ZAf04GvHyu0iEa+KYEv58TopzgUaqNScG8aHpn7S+4ovjMGRHW1X1XZeHjjbASiq
         aPxr470BhElP92+lPNKoIu87TMwvFPJX4esxH+hcDDW2a3Kg4HSpByIi21e7vZaH5kAw
         iEwJmaLZSeE5vIOHd/Zac9MxX9RIfpoLWDTMyr6Sjd1IuGQNZ9Y8OfzAW57E8VeQq8GW
         CMSgg6ot5FpYjRTDXkI0DJXQ819JqYD2qspeGv6e8zl7rLl6cl/ZKenOZwv/XaM6jm6k
         qCRZyxeGm2TmjMwAZQbWaHZaIEvUwtDsEwqz5bX4xYkTDHf4+rHAKaqwhdmugXFLy+Zr
         uXFg==
X-Forwarded-Encrypted: i=1; AL+hErHlB1z/eTlqMjJZMf+9tqbzp6TfEITGRjvMFBTcU7x2UVP99fMXJJ41IXr7WfBe4JmjuTCSd/5RMGo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEFgz+k8lzD5OAloSJ9kazeVoVJ2V1bW0RZQAm5dhBaknxnsoQW
	U7vqlQeq61nLtFqzJ15XAfUOD9i43eqJ5bJvMFZ95+0w/OD08y1OohHt
X-Gm-Gg: AZFdTZdsDXtMzd7Ar5Pvu+Na41MJDeOzOfA5LvopdJs/WSHPRkpavS2WlgeCKOLS0qg
	o/RO+/4J5H9//kq6KS7Qp7Jtq8zCzGCuL3gdiVdd8xCRYyrfsRhLhjgm+oONfJPiHvgKAAjb4Vd
	CvQTw8gO8KJ/CUI6xwwZOgeilpnKJ2UKwzBS5yAXGwaiwVVRcHYqfqNodQYnPSEWFEFG8yTM1LX
	ttVNL8pyuhkRSRVb/LO0vZoGYd6ZYv8s/De/ufoM/6Q7MRP9ffB+GEDA5nfwBovxgnQv8Gi/vp5
	V4fjaU2v1vO0gTGuCZJpOcfy2Dl1kuDovXWouZwIlo5qyPdFuU1rytIQmums9xBlGCkZAJ+T4mX
	+Hn+xUunO6MhJ7zti7br+nSobYbDyWoE9eV3Wbdz8hHBMahirmxHHuDKfmv9pOdfx2gSeJBfCfp
	55ED46N1+4+Q/gUnJvv0mBBATkSdqNa9jkKv5nPZV5crH7bLkRPUc77XaVX1ixj6jbxLAaZmFj7
	kT20Iv/RAKz/rzw2mmtY61Xjy665vn5eI/kGiM5pYcom9ASbP7Hs4L1X5wc0ftQRiJXMxZYr9xk
	rmMfqa0rgCwe4fXTqC/WpJGUkR4T0rb4BqNNUczTjXHVAhfIKQ==
X-Received: by 2002:a05:6402:d0b:b0:6b7:9ced:824 with SMTP id 4fb4d7f45d1cf-6c3c5ed295fmr2814000a12.26.1797244909291;
        Mon, 14 Dec 2026 02:41:49 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c71ce25a8fsm87805a12.37.2026.12.14.02.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:48 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: Jie Feng <hjf3108@gmail.com>,
	anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 11:41:48 +0100
Message-ID: <20261214104148.2958113-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora> <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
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

Hi Alessio,

(Cc Jie, see the b67 question at the end.)

On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> From insmod wl to wl up with bss out, some rounds of perical, and wl
> down.

Ok.

> https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
>
> Probably need some adapting for kernel 4.1, because I did it for kernel
> 4.4, but I can help you.

Thanks, I will try the ARM build. What I see in the vendor 4.1 config
for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
through /dev/mem, but the module can read it from the kernel itself
and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
A32 emulator should fit. The d11 cores are not behind PCI, both slices
sit on an embedded backplane, so I will use win_phys= with the two
slice windows. I will report back when the self-test passes.

> Not enough, I need to recreate a virtual chip that wl can drive.

Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
ucode). Would you model the SoC like your bcm4708 machine, or put the
cores behind a fake PCI device? And does the PSM interpreter already
handle the rev 130 ucode?

> Which kind of secrets your nvram contains? I plant all values on the
> fake router board for wl to read them.

MAC addresses, the WPS PIN, the admin password and the old SSIDs with
passphrases. I will replace these with dummy values and send you the
rest as it is, off-list.

> Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> initial AX support, using some of the tools I described.

I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
similar" you wrote about? On which board did you test it, and how does
it work today?

Upstream will not take two drivers for the same core, and I do not
want to compete with you. I would prefer to work on one driver
together. I can test b67 on my RT-AX56U and compare with brcmax, if
you tell me where the b67-bcma tree is. Then we can see what to keep
from each.

Thanks,
Wadim
