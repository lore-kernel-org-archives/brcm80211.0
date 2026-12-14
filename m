Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276585;
	b=CumphbJEqpUePv/uKpkPPdh+Eb8kL+Fo6y0H1wx8022gw2a0t7bZOIKBNwOMCzrHjXkc
	 afeNNQkCHZeGc20GxnyYnaXkv+touLCRUHo68+G/rn2vm1x05FnNvjC2dKKbnJQf2DoYD
	 aXLZQKXZmEjMEWytw63CnS/nNQxEaEZsyStO8os7Ox/v7fw1qPEDfQxRxorZ3fPo65hiM
	 7vLmJUtik0LIc5tPncuA2fxx6UvYHD3k9aS9exR3TP/511ytPs3VOayO/UEnaGQ8qHVMx
	 LYjiiKF8O1FG34+iTEnd9NEWn2BJtNor7dEy4PTcZdqqsdOwHW5tw01ANrphb5J+D/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
	b=Pm9mbmYWDTWNfwfzvYrBkhOf+Q7LSeZpimweCmZqrhRaaZh2IdtBQpXmVy59vDGy4him
	 E5uUjnMUzKm7E24C7YARemXnO+nSDIKH8CMsMqqSm1SuUO+hkBgAAFNLVGdS5pbCmI7Ye
	 koK85m04WNtt4KktFsaIkfy8o43IunFk2lw+PSAcNLkLVbLf2lCgHjNWTk6/Fpm9F8N5p
	 ysrdTwjhbUWp12Sg+DnmAd0NZs161TG7rQeUHaLqL8cv4LuKbTyp/cfOUUuxO1lH8ygFk
	 K3pTyYJwcsbTTv+6fxqqG/hTV4L2Ue5OMOAHcIlJh08oJDgxmk7tVPyD2RSNlOImnag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U/jk7Qn9";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C381606A31F
	for <brcm80211@lists.linux.dev>; Mon, 14 Dec 2026 19:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C381606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/jk7Qn9
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso686568a12.1
        for <brcm80211@lists.linux.dev>; Mon, 14 Dec 2026 11:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276583; x=1797881383; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=U/jk7Qn9EW6Vuzx/cs5PZjFcvu4s+o12skuaeuTwgE6YMQU0CL38WR0GsUh7x0EoTo
         Eu5r8y8IyvtqHPd3TkA5k6xfef58uWKlCDZsEsPl6GJR/HTt9mBrLexU5OfdLrXLBis3
         MRwXBZz0rvGc4QwwfR7doWHnMht4REb0zOAkkQHrud1Q6UhIUzT7RtPuwgZRN8aIKTwh
         fUnIfUYKDPj+OFtfvGdcKJHLRm6DodINjwVVTBgPX5x7CPAPt6zBOaCXUsHFjt8EvGkl
         EFAFhVPRSlFmAAAbGVNUzLQkOewT+gEFTDj2tAYvmREZYQLqW9UtFXiou7xt3ui3IZJm
         4LrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276583; x=1797881383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=1UoHx83e3UcbcV1rewUzIbqYQ2r/1lPkNQT608FhIReUNLlDSuek4gdmg7V1DrDOUB
         JlNq5Ip7xqrv+x8dheJlP7MGqtbZ0QCBrTO2vj8YnOcjCVI6/OJUrbYFDQbrN1zvluqo
         4WJv5XIx7XaPFyT6YGODAivqmTkQ4gCuMZ6nCvUdY8T+/5/zZGEcsCDU6yUv3+hXtaiX
         GeCAf3+o/fv8FhAnvHs/9P0SURkrSyS6XRzd8vrSEvzKuTgaUEWb9QPOeerktaBDTqII
         WRxMUaC0hl/IpKU9brSCCs0Lz3+Iw8DUA37XBSjSdenn0GpFcJvRtZR0t0qpfyMGgCDf
         Li0Q==
X-Forwarded-Encrypted: i=1; AL+hErH1Z9tzns29S2Wv7Ro8ZvsWlx5ROVPgchL6lRdaWFL23PM+WeOZcnQp5yV22dHAwX3cmLKkbkW6zTw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFw3Z42/FAx94D9nMoDrzFZF/W7gfLrENNbW98Cf3JOH1taDCKF
	SVKShXXxhM5sEFbzawY/mLB5jjkhJtVb2/u9gISZL17dtkYzy9HAkKh+
X-Gm-Gg: AZFdTZe/6g6c+hgLKpz0Fp/H/iFgnb0xvDr63KcqYq+a3Y3mqHmf+q5ZUGbRR0+Qgv+
	2PK65HzJyiVWNlj53LzlAEJ8zgUS9+AzneLDZvPDgOTMdg06vLBnH3ocAwXbDpf/mEzUBS+qYTZ
	z36E6ejINI6jwg3OvyGqMji+riFIYZVQoNlD/6ibOTQ1tRafex0zyv5U85wGFkRLl3RY/HU01UQ
	B6nFncj+7ICG77gieEI/Fc+fIqhkmZqEtg5eT6LMz1a8ymXcoZmzykxUHs0bwUVNTCWRPKE8zNW
	CGNvDTpWvOElfjYQ15X0v1iWWsfcck6LabbVn4YDXBT0qrGbrHI1CN5udJIGaVk8iXgMB76pP0a
	eS7zAgj5P6fKzDcWP1Qqv6jx/2o3MoB5DDfZAWLsWWQjpwQYoiw/g7RhUC19KOSCpxLPUWGQdON
	pbnjoPLq4+ME41NJduHASS/CiFODn5VsSc2TUHHJSjBXM3XKhi0bYa4AUYszulzI2bd+isVPw6M
	YURSFf7KI7BYtDDSJiReE5wkTaWoXDu9+woJo13yoSMiBQ8DSmHiKXdasHd9Pr5d5a0uHlb7v9w
	n+jg3HLG8t6q7VedMt+Q/9+kzMk=
X-Received: by 2002:aa7:cf88:0:b0:6bd:2fdd:4d32 with SMTP id 4fb4d7f45d1cf-6c7c5afdbe9mr37530a12.1.1797276583383;
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2399264a12.5.2026.12.14.11.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Grigory Morozov <negrusti@gmail.com>,
	Jie Feng <hjf3108@gmail.com>,
	Alessio Ferri <alessio.ferri@mythread.it>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 20:29:35 +0100
Message-ID: <20261214192936.3524787-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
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

Hi Florian,

On Mon, 14 Dec 2026 10:23:16 -0800, Florian Fainelli wrote:
> Whether we go with brcmax or another driver is beyond the scope at this
> point, let's focus on getting the bcma patches, pmdomain, dt-bindings,
> DTS patches into their respective trees. Meanwhile let's continue on the
> side with whether a new Wi-Fi driver is required/desired.

Ok, makes sense. Jie asked for the same split. I will send them as
separate series:

- pmdomain: bcm-pmb WLAN domains (3 patches, on pmdomain/next)
- bcma: embedded WLAN bus and d11 rev 130, together with the
  brcm,bus-axi schema (on wireless-next)
- DTS: WLAN nodes, after the BCM47622 / RT-AX56U board series is in

The cover letters will point to this RFC as the user, so it is clear
what the bus support is for.

Thanks,
Wadim
