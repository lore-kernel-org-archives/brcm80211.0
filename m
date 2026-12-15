Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374419;
	b=XiohDs1VEEnw0lq53p1SYMGuRHkoUqWbaXOgAYMX3aJe5j7gMrpfnetFtdzydQ5VJAMR
	 eEljDhh/Opxs6oebFngmpSato1ACM8Cx6W/+iJagfty9wQXML4ArpEavxCqdKwKDP15PK
	 mDy//wiCLxYNMgXZEHIaldX8+pvf15KduQCPuAkk90vspNXXNNNlTkYO9IyvU1ASG5pS4
	 vtq6ePQN4E0NHCY3ZsAnJVAX1Xgc82Z9ITcsvJLqG6MDEQcthXnn1iaJ22ifLYmgOT0Dd
	 nnzbHeJhvPjR9n+hf92BR7aR3MXS5kUFWjvkl6MWUAKwNTogITJdYcZ0i8X0rvj7p3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
	b=srZdEhrc5qAyFX6Kr/CN+tLhmp6qEe6fbe5JqRPOSIzkmr5CaDyYNEE2HrGGxRz959+I
	 Haml+0YThmD2gObfacfi4BUraT3/V7mnPhC2tesxE0niLXNMxBKj1v+4olYKbfAzFGd6N
	 MexD7XVFViP49HgK5Q/zLF66bdcnLdPwu6QSk+PZ2a2YLY1+EvKUagTEGKWuvDFhw/uIn
	 Ogq7hSqEifUU+JN8YXJIMm+VJZlhVuD71gdsNB8Cak2+GWwftRDCFwlxTT3o8c/7PB6mP
	 mGIMzZ47pYlw4JvJp1Z5d+5aS78OjMPGJbvBqHnw44GYlGLE3MJAbNwFc9Xa1LnAyHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMcTPfX3;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CC9606A31F
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMcTPfX3
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10553575e9.2
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374417; x=1797979217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
        b=NMcTPfX3mn6eMq9MHVpsxdaxjw7SF1nTxFIeyqkDXNy4srbB18uptGyoHtb4gsbD5q
         +MMtchhj/ikSldfO790NGdfxY+UCKkw1X8pAPSk/6HC8usBHjZIWSo3qT6vo4WK4Pl4+
         d+wbt6lD1KUkZawiHYeU3mDts1sTa6XjlEsBqjW1s8yYTqtmZAzC8kVv5PxYCACUTR2A
         xD3b5/r2mwEco5qiMyCSHeTyrDxBePoSX6w8o6XA4SIkkyig/J3kDc9B6Z8ajxoCHLeU
         qX367muVOGkCho9Om4TNQ85yGwgfZOFKEe8799rAlOCiNRv2E9wS5PWkrsayvwW43iHZ
         dA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374417; x=1797979217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
        b=f1mhk7Cabh/fMUKjd1n8+6st+lNBPwrAw/dUsnpNQSvKxwV+Mut/gdA8OgODWqHsIh
         kwPNYdbrQsmQq1a23cP8zKrOB7AgUBdNt9n4/oqVA8YiFR3DjqEA9O7cvLfHMbdTLbTT
         HS8CMFapEziY3MzPT+I8YYHrASezUnQBUo5qEcjLCjq1JNRrGp4d8AZxmyU9JDqOz8lD
         tDfThUN0ftVfVDCCh6k/leSJViE4vvmCBXWpQeJLgMZWyzp79hImV/tmwT8RyTkma6XR
         fG14oJ9K5I5Z2raRDiP0ICCd+/bfVX7WGnzBdp+5MLMYXHhT0u5PcVzrR0IbpVIxpPxZ
         QE8w==
X-Forwarded-Encrypted: i=1; AL+hErH6cuKSVq7OrGhxepdLg03v6Q5QXM7Hp63C6X4BSkBUCYRlRhQNnlq8kRlK+vcQ5xE8NGzWD8AoU30=@lists.linux.dev
X-Gm-Message-State: AB4q+uGu61EpNuW/YffocURvSnVkMOIFiFxQZOo2LOzMpjACKlSk8QWl
	/+OcCnodDHILcVSGEhabNFl+ZOzjLHjos4PLE+KSWq1e0cMoCkN1StDT
X-Gm-Gg: AZFdTZepGqTHmFHcDvmDaJ9mMnJHg6I7xfm5tg7eqVidzOm0ZnvqmZrgVljUjIrdozZ
	ddO0oyVQmi9r6NlN0uMj9Zo216bZrG9eoqsHjcFdEFOmMX+na/akTbVdW6yaMyMb8pgae0S10gk
	/+IDDVZVrc7eXFHzA8tf2RfX6scoX+RrtDrELLmuFw0/tcsvzpvYk3+wktPGv8wtqkeAYE3QHAt
	2D0DKh5Fe86eoOFrnrsGjFh80hIB3hwHa/y5cXzCJkR6PUz/JHtczSrN8Ih5WE3L0jocMMaeoYN
	oyk3cFwyJ1Ppj2+P2px5ZC2utH60ydT99O55A3hhD6Sky6yfgcZAidMR4Y+hj/BfJPApBurcPhV
	bBfbkCcHYd6HSYglc2pFjcOAbtjs/iZV/BzCwXU26a+ByVGWz6YH8mfNF2rBe8wqJY6L0GgTDo9
	DwBKBriDbGJY+Tvh7aWq1sYP3YYXXGUBn/g5pAn+Jy+Gc12THF7EnoaZRMruSrQ3zqv8GcwvuiV
	OIQ0gS2yO4TTsKzoDrUn6L/50hXsqPgF2KEbwom5Z0YSpUdkNEy4DsR3rNIXvXBqeVh5cKYX6WQ
	hP/Ydu85g2TOz4ZLxw3ErhAlC9I=
X-Received: by 2002:a05:600c:64c7:b0:4bd:8c7e:736d with SMTP id 5b1f17b1804b1-4bd92e519b8mr13174745e9.28.1797374417137;
        Tue, 15 Dec 2026 14:40:17 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm96934595e9.15.2026.12.15.14.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 17/25] wifi: brcmax: add core, firmware and microcode loading
Date: Tue, 15 Dec 2026 23:40:16 +0100
Message-ID: <20261215224016.182380-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266746@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-18-wafgo01@gmail.com> <sashiko-outbox-266746@kernel.org>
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

Thanks, all fixed in v2:

- NAPI mask: the IRQ mask is built in one place under irq_lock, the
  poll unmasks only if NAPI is not scheduled again, and the GP0 path
  keeps the NAPI mask.
- stop() disables NAPI, stops the TX DMA and drops the pending statuses
  and frames, so no TX status reaches mac80211 after stop() or during
  ieee80211_unregister_hw().
- The commit message does not name the SMC download any more, it is in
  patch 18.
- MACINTSTATUS is read back after the ack in brcmax_isr(), and
  MACINTMASK after the write in brcmax_irq_off().
- brcmax_inits_check() checks addr & ~3 against 0x0, 0x4 and 0xc.

Wadim
