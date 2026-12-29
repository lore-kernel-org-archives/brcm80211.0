Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572111;
	b=rPYam8R5KGw9y86OCGg5XlfKCDIJOjCtBOxz4f5qrzYqthcv2lXhHfQ5D0ffoEfjuC/B
	 easnpoYdG8TwilVKOfP0Bi0MkcClgnxEWnOJLbb+e5QnqGxVjnuma5yhKEvKplNj2IqtI
	 8mlDAs1KLVC5QBOAtYNTEZyu0XUuXPHXyhA74dRPEM20QiokuyRpL36Uq2W83VPvtNuZa
	 BfoKxpbtxHHrtX1S5KsFrbuuyh6KdVNz/03h3FEIzutWPUS26wij1dI9kl8V6ke/T15YN
	 jrx2B5vTfidFy92+MIZ55tZh/FI2SkjCilihhbDSm6FhTzkM9rP+NACZDdW/QUd1qzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gpTlLUNkEQCDbpvImNGjq/1m0CjEL1I3eFsCQxApZU=;
	b=iQr6ijVxd/TEdGXMdltvhZFSkBWUeIhc/Yj/L75B56EiqQ2te5Hb9SWpAw9YxUE+xloi
	 sedmw2IU4VzUh5a1SdGt439wnDv+YvUjxlLQyeOMaB23MvZhrVL7gJmuZbteCP3rq1f4q
	 NbFswqwGj3YWhZ6gPU/TfFcdo2YF6OU32K+Tlhq6kcrfmIVplQTDXliC4n9UT7XR4Azbl
	 ZvsAIRdmjlhF2uoujnt3TjhUqJ6w3JzjPHlkemeafJJHkTPytJ6vhKa1mdBdinD19jeTv
	 oy1UFTeT+QKYhh/n75kGVSSXHghc1Js4u+ommxetVQnd+AMtdBhfBUqq+oawDNuH6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcHbGVFn;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638E7606A335
	for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 19:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638E7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcHbGVFn
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso64226166b.0
        for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 11:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572110; x=1799176910; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gpTlLUNkEQCDbpvImNGjq/1m0CjEL1I3eFsCQxApZU=;
        b=HcHbGVFnFl1ahzixIJ12V/WEpBbQwbrkQr0o9YeEjrN9XMMAWH8eJDXv1ydR5XTYad
         xPhoCk8rQAEThRqdQm9epbs6CdOv22Yn4iZTtQY52bSdDgrSDg53Uia1WYfHGj3UX/3l
         VxTOxgEQiXybvvlRqMtSPm91U/UfrPKu9XNbWlkJZ0Lxww4BA5y62UKUlU3AKoEsvc3t
         SXP4Qt4oUWuK9G1OBkOzXJU1JXnP+TZLYtj6UqfDvF5J8WP+Pr015OF4oGa0G4KF7uQy
         MUzKBbTZNvpfmNRy/EIjdphq1MGKDYgKIF0DabJLmw+Xt02i3FadXqtazMskL+0Ij6I3
         Z+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572110; x=1799176910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gpTlLUNkEQCDbpvImNGjq/1m0CjEL1I3eFsCQxApZU=;
        b=gK++eRhh0pQMBvL3MTLeZ0W9dkkdLKxiOaYPPNYgGNGoZS9y8o86Et/imHAyaet3MM
         HFQ85dwPfOcV9ry9Ygsh5SMkl5Os0+3ALriws8zR1LaGjSisdUKYWlHHgXOoKwKYUCZW
         5RMDduPhI5zLEx1PFZ9wytHKIZNQFzKbqSXjyt/WGxiiU3vwP5I61HBPCCQ0hDCwGhnH
         KXPoHEdpd7Jxg20XViQSCFiGv7J0b9QboOgc9KncatXERgZj3jqc/qQYQo/nOL2nau+q
         hUA9zcarqRbZ/WGWyxuFo2G7uCV3wIxHRW80szSSlloY4XXLWlU39rBbzH0HoZwXNXQ/
         QgAw==
X-Forwarded-Encrypted: i=1; AL+hErFL8SON2BSVvy13yHgwgVPTXSv8IlVZOsz7SMZDWUxDP4JgQa1yR/arKZSxe75DW9UDTfAjlZaTJH0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGu70f0wPLnE9tM/AkzOx+1ZfxZDAhDFrKswUT5pmEL8zSZVPAQ
	7oOjI+1ieILckKSoXY89sj2hv+vQdhMrfCj/mMis3B5vqTuSiRqVGe6R
X-Gm-Gg: AZFdTZeM/6mcorDzxJawsQUzguqG4kdU4IX1H3XFb1BX2qRAoYxdl4Trsy8qLyJbQQ6
	YrfWNNpqHs1CgyCVOFga5W83VK0ZF3AdnGR/6jfjPtuRvjKhxSvoNhoPrYZwoPIhxf+15uyLpYu
	0FndHww9RYrl5ttI9fClJZ0Bi9e+KHYhEb90yiFjj1fTo+MVlWJUwCw+dsg8O3EobdMJSJ0TbhL
	nDD5cO2g8aTI6zMCC9GNmlXBS9k17T+IP4mRfh9dAxzya+tpSaD3g34+p0qwd2fNh7apZsSn5mC
	uaXhKKCFCQ5wQRiWiQIMFg1W5tULoRgwOpWM0v/irDk9ObQeF+MPjJ8sbhFcgZSYabPmi3TBUwj
	vnpKQ2sbwX8ecCYOK+hhePgH8Mt5BZ0v+CKQGm0INAhYh34vO/igvQfkyh6ZwhwxhCynwv05cD+
	tbpf7Qn0Vd9mpnNNT9pnLrZpds5xy88aFkE+qqKjSBX3pE4X6sl36BCfxrpx0PbS0HQx6554jk/
	visb9oYyP30GXGiSM9iN17zLJyeO70cxPXqlo2NVJxtqO7eYS4oJ36j0Ft10cr5lSAZnwVSWPXY
	SAnXnhETeJq8TSqva0uIe4+z4U9ZxGhQi/C1hX3MQbu8vDG+TsdT0x8qgRAF3zNa22D3U8o20Lb
	4
X-Received: by 2002:a17:907:96aa:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c59ea5fea03mr1470292066b.4.1798572109540;
        Tue, 29 Dec 2026 11:21:49 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a59f87ed8sm235123866b.32.2026.12.29.11.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:21:49 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	trijalsaha2012@gmail.com,
	marcus@means.no,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>
Subject: Re: [PATCH wireless-next 1/6] wifi: brcmfmac: clear the pointers of the wiphy when it is cleaned up
Date: Tue, 29 Dec 2026 20:21:46 +0100
Message-ID: <20261229192146.853299-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225051449.432140-2-luka.gejak@linux.dev>
References: <20261225051449.432140-2-luka.gejak@linux.dev>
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

> A reset of the firmware detaches the driver and attaches it again with
> the same wiphy. The bands are freed in between, but the wiphy still
> points to them.

I ran into the same bug on a BCM43684 last week. My fix would have
been nearly the same, so I tested yours instead.

Without the patch, the first reset through debugfs ends in a panic:

  WARNING: CPU: 2 PID: 378 at net/wireless/core.c:972 wiphy_register+0x510/0x8bc
  ieee80211 phy0: brcmf_cfg80211_attach: Could not register wiphy device (-22)
  Internal error: Oops: 0000000096000005 [#1]  SMP
  pc : kfree+0x38/0x23c
  lr : brcmf_free_wiphy+0x90/0xc8 [brcmfmac]

With it, six resets in a row worked, three on each of the two radios,
without a warning.

This was on a TP-Link Archer AX6000 v1 (arm64) with no network running.
The driver was the one from wireless-next with my RFC patches for the
BCM43684, built for the 6.18.67 kernel of OpenWrt.

Tested-by: Kordian Chmielewski <kudzo51@gmail.com>
