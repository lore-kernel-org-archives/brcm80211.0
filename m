Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233252;
	b=uLR8GLK+FPbFl2uao10Wyf2pblzmn8DFAKRuEGTc1rIWD9Mc5pnIH/V8dwXJstyLfZAk
	 TT3dFZeWjMw0D2vbl7bRPD9gIZPcmqKbIZUX7QO/PS/zlvLvvF8r7rZmbs+DiQNG1SK1I
	 uh5T2x4AjrxE57c2O691weCXgqJel8w3qlQuTRlbm8XDQvptAZbOXnCuDqYwmXWG9hz30
	 RRNWUahnFExdH6I2UAtDQIXkN8gpHB06EkXJZOkkOE7bYD+JeT2e00xoPGm/Fe93L//6C
	 ZadEK2vjDXnagPLnkQwGU+AFJNgWOqVt9lKEKJy3gXtB66cuvfm0uVYUuQkqXYBs6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
	b=DEtIO/7XIajTwWUdF8dYsQnBMPczPDXfa4kXYztc07linQe/Kr149CEPRYxGjrSHPDxO
	 A6a93vY+Nr0SFAw51M3eVQoPR29kZnUnuI5gq/HzquJWWs2zW799oM4KCW8TnXPpTPoHH
	 fKdCvjhiLDZxYfyTRxlfgFNo4C7kWW/RencqaUg381etIgVbEw5ch2Sgofu/vjqTObDub
	 DLn2Nxvg/DAM7iaA48ZgVFAlKUK9rFSLNK2NgY6O/GmNIQuckK/5fG3zGT36sWIoNliyW
	 9FgZrffNZCktgHlUzSGGO12XCWerBMQWegIxWNnFmUiHZ5QbyoWX58n0k8FsbBo+jzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYnGLKTm;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09E9606A693
	for <brcm80211@lists.linux.dev>; Mon, 14 Dec 2026 07:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D09E9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYnGLKTm
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so432099566b.0
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233250; x=1797838050; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=jYnGLKTm00c3Sa/V4sK1JwDPPKP+nWTl7N4IOm5cQDsb2ihJ3CGi+2vpCjWSFAzUgP
         VNTlucJ/Yo6URXX4JgEDQrWg+V+uGCuoqKTdLDqH1N6C6CUriGodCwKpkqxmQKy2d8WQ
         6FYhbtji/4GFKOsW6ZAfsupYu6vsl2gkeYTlQ9DTrwTnrQOwKhpRhXjGPRGO6TP4g1hP
         r8VLXYU9+gULCTaIsLO6haYS3XrGTvtkqPP1IT9emUCvbSbQfCXHPdKIYVk4WHZ9K+UY
         THWcJp6rERvtjT+d9sGCky5qKdTRlRssuJzWjkpUyq/zW0ZOTSmCNe9RFMjpLe5FDOZD
         veMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233250; x=1797838050;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=fCxkQYBZNYEA9vAmx520y8zuu5V2mPn5y1QlFp7YHrBdmHwZXnhRlFt/2JmHtnDqZE
         1eI/Jn/zSUkebFS3/Ep3MbUQOOHMIhaGeZXEvMyxIJLjQPU5np3sCaWhMzIZZaOLDwRk
         RjLxKfeScI8EaoUArfZliI9nq0RREfxPjXRS62zAcRhtMoOgl8G/xXYaaALE5z6L1SnM
         ZBVm4I8XXxvoELSGAHN50sFP5S2qahUxBp13UFlUMgN0HS1nmQSQdGue8nD2/UejqN12
         2mWQXYW87I4uwQmHB0zZZV9N4iowuY1elYWN3PlHlbmPZykYEodGmYwmbYa1jtz0LboH
         0ntg==
X-Forwarded-Encrypted: i=1; AL+hErHk/mDiET1K/jrbbrTD10N5xIhnPz65Hu+Q/uJJL/hSj9Qb8EqUMogbZ3TjJNLNktYeennlsLljFPA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHScWzB0QJIXEDJS49t2BNCxd+yN2FQ79+DyqpA/sI2mZ5Hi3mo
	U6oJKnDxRXd7W4oPdDW0xszvrHFyLCUNREHQLPVu0cIrqdHgrUqf4Ft7
X-Gm-Gg: AZFdTZf0OkRRAvjJ0+ix9FpQeFoveiaGL5VJr1p91va2cik2hFp1JqgyVIgkmoozLSA
	PkZf4Aw56UhpKmuKSj/QCHBmVOqxIiDtUA92QZiFK2HqGbQkeZl6F3MOgi4xS2+tqjCPFUcqou2
	B9pCgKB0FWCaAT//H+Fim9Vl+YW1xUYuld415tZRyPUxsxUl+bzG/kotOj6pIHmsA8BTZDAHREB
	RglHyd4rUGp05yx55EWh0ewEqpThwdiTGTBXw3PpJ2A+bQ2TLDZjaGTcLSFQoCtf7HFKnGhRbJG
	q648nrDVGXHMV/tH79a8qXkXxMsSPYDX57x78iLZWx7UAqMXlNqj3JLunVZ/UGszuxl+O8ZsXOA
	kDFSSaKBrscOi+dVp9C2dIw9gGh4zrLX99IYD2So2v8I2g85Ewkun7u5c5DJU7XeGUeRNpKzQK1
	eEN7Mwp0RSmPcuOo+0OZyhLPfxmGQQz2+lCEG6Taxwzcrfe+znNodM+WEUiuhm9C5YjBFcW5nCk
	IaeBFMAJxfuuv2CebF7IESNmoFgN4nZ8L0Txs9r5UT1UxStiyJhlgSZHI/TneTiXnay9omNaseG
	yKZIDFwaPxbTq0zrKaObmvEn+g==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr365688666b.48.1797233249609;
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe359sm145637666b.75.2026.12.13.23.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: anand.gore@broadcom.com,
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
Date: Mon, 14 Dec 2026 08:27:21 +0100
Message-ID: <20261214072724.2754410-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165920.492db17b@fedora>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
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

On Sun, 13 Dec 2026 16:59:20 +0100, Alessio Ferri wrote:
> if you share a mmio trace (or a mmio-like trace) from the proprietary
> wl with me plus your nvram, I can try to generate the proper
> calibration code, so it will actually works on other devices.

Thanks, this sounds very useful. Before I collect data, some questions:

- What exactly do you need in the trace? Every register write in order
  (addr, value, read or write) from wl load up to "radio up", and again
  for one channel change? Or also the PHY table and radio accesses
  (they go through indirect address/data registers)?
- How did you trace on bcm4352/4360? I guess mmiotrace on x86 with
  PCIe. Here the d11 cores are inside an ARM SoC and wl.ko is a closed
  module for a 4.1 kernel, so there is no mmiotrace. I would need to
  hook the vendor register accessors myself. If you have a tool for
  this, please tell me.
- Today I have register, PHY table and radio dumps of the running
  vendor driver after init and per channel, not a write trace. Is this
  already enough for a first step?
- Which NVRAM values do you use? I can send the WLAN related part
  (pa*, rxgains, tssi, etc.) off-list, without secrets.

And where is your code for bcm4352/4360, so I can see how you turn
the trace into calibration code?

Thanks,
Wadim
