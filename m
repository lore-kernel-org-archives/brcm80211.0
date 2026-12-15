Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374443;
	b=1pnZ82nE3RlAd/g3oJTiYLsvHTSSQORCB+dmOSx6IB609Gxa7lKGXrEHsYmmGiK7PywM
	 3QvPuWDUhzHRhSMDJKxeHGZlw7AYiftswnyql1uAjOpfcBQyijLXXUU2NOQu2d1lEv2N1
	 1gh3gLwRyrQMg969MB1plQA03z8c4AmrZSfGBsicIk2OXn/EYKLPH3n1qZIAX5yLZ+SNE
	 YlYuwo5eYlHulx6abKfXDG7o6sk8tfUX5jrU3faQmVxx1vVL5xA8cFawfkx8SucKezgqR
	 PhOVRUew5087BaCj4OpdqAgMs4LWTJVYjAyVZYXJqrUw4Ug1PtdxE6I9MQ9Z06RZ0Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
	b=LyQt7g1q9noypTHEdSSkNdtjwOODDYsO5iaj8Rwq9cRvk5umQIpy+UvvDZu1LIkQuHAR
	 3lciihCzr4QDYYhTshN+rreL10NZET18lL6xK+Qny9fBBfS48dGjM53RT8UzCOGKJYiHB
	 HR0q3E6k92I2xSbR8JkAwfnlAEYnU+wON/H5RwTxrAxzywU6NEseUbzrQo2PoYqkkZLol
	 nGSAfL+dwvEVBI+GkgSnL7SaqJenf1RfdUVUwj/RJ43ZFtqPP0YP2XvHVcJFtBUjOJNps
	 h1ZObL3f99SzQnDhWESUXmUWtlEbjJ/Yr/ieDzzfYc5X8IpiPPMlQII8RHBLFP+mWaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6wwi00e;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2963F606A329
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2963F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6wwi00e
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so8020475e9.3
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374441; x=1797979241; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
        b=T6wwi00e/1+RcFD8vTbpLIR/bcLvHY7jrA908jgo/G0DlLzbVCJf2v8FlGASFMZs4S
         JFMcF5KONi+a7nO9cOSxRGkqg9prQjMllNHVpigMpAjYUaF7kPcDUJHpgA+1mzOmxWf5
         I6G0Vf45TCiCAHtan+KVDimtfklmsLQmmgBlTgQO9EB3U7w8/qikrp4gejS0qH5LrFwF
         9I5TpX9Mt6/f26zrZWS7qsGevAAbdsDTBvbt7PBpdN9FSfFqK2DiQS/AK3Aul7QPDqbD
         Iqe4wk/YUCZZKnp2yTnF5DwVpdMKfwhCTTPLszOQkk8NOMnUhhn4BbTyKL1y2DgEHVbj
         rKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374441; x=1797979241;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
        b=yMdJAhoVmLkYbeSM4b+N9xVQ1JgQeuSmxjoDSW59V0jYCVHkOA+kb/vm9M0a8oC39W
         nYv0JvM9BZL6AsZlRsiTuyZR7Zbqc8hX9243XHRHCCWl6mdGrbrHI9n4w4Glw3hma2Vf
         aE37Zv5jXJdeiJ4Q7ilSJiYdWx/9fa0bRzCqZZH3qPGJuFdMoIt5qgcBoW/Dh/iML0aN
         ElW14SRy4z2Z97aUx0/oyVKD1YgiSeCdEUSp22nPwvno5kYklRMoS5kEf+7BmhAXcKe8
         42LAA3d2WlVOQxAYPKu92wvG0ttc6odTZ7UswWhU2eAcWaIcim1H7U6EnivSTltnouay
         BPlQ==
X-Forwarded-Encrypted: i=1; AL+hErGGI2Y4h4E2HPog2USU8w4wdU8nuExEt3mXdUUpk19EQ/AvoLv1De6xf1p/WZ3kTPoc2ksCef4du9Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uFkG2bK8bPSUXnBEENcxUed5Q1H79gLU8ZZbCPIeinLkjjE3eD0
	4ybKxAmp4+Ru7GjLKLd+1ud97pDy4ybdrXdILryozyHC6xbuhvvCJURD
X-Gm-Gg: AZFdTZffym/y2ISBKZ9USnK5akJeBcItZ4B31VI+KWWI+77VFEGJvBesvb06SchcW94
	pMJKd2fxMdNCEWjW7EF4ntUxZmYNmu+X67PNwsha3i2q7WsnaQ9xwpD9PLHfjF94SrkQQrbTPCn
	aSFYx+IrTOWVarUK8AK4vvfMY7A3rCb5j8kBjH8ysWcyUs+uDAOpGlU1igK5gftfCyT86fPi26b
	bGWWDk3cE0fHpycY3tOZzHmHW7Rvxc2nb3dHNszdfOGuKs0OVMpROWY4BJwMJvfWL6X341FQcqG
	Hsvcy34Ym1GVZpwvcZ3mkphym5l0PKeZ7U4CSADEkzIUnVvNioofqn+UtF4VWVKOnGnRL9DgoMo
	H9cbC8ayd6F9aXikOR3MtRIMdN0lrDNstGDuuOs2Lvj29bixDdwFjcA4UELCXFs/5qEvpGtN5vQ
	nlYbKTLxP2VWdmKzx4ifLr80XLNul4945rx/FasCPS/1yUrBNBU//kORbToFokpXNQaljxsB4Va
	rkBFcvmHdjmULi3cr9CGH65u+W9SFvhIWuuAlBawA2NWHU+1UeTdePiNb6FvtHFs2bntP/bC89F
	oM0YKu5oNO/Rk6O1eFL6xrN6UKEhgnTGmgUkoQz4cXBuLRwD
X-Received: by 2002:a05:600d:b:b0:4bd:88c7:f604 with SMTP id 5b1f17b1804b1-4bd936cc60emr5768405e9.24.1797374441553;
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm12244825e9.1.2026.12.15.14.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 23/25] wifi: brcmax: add TX path and rate entries
Date: Tue, 15 Dec 2026 23:40:40 +0100
Message-ID: <20261215224040.182788-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266749@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-24-wafgo01@gmail.com> <sashiko-outbox-266749@kernel.org>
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

Thanks, fixed in v2:

- TX status: the poll runs again while statuses may be left. A status
  for a later frame gives back the frames before it as not acked, so a
  lost status does not wedge the fifo. Queue stop and wake are under
  tx->lock, and only queues stopped by the driver are woken.
- Control frames from 10 bytes on are accepted (BAR).
- The TX header is pulled before ieee80211_free_txskb() when the ring
  is full or the DMA mapping fails.
- Rate entries: a BME error is handled (fixed entry for this frame,
  write again with the next one), no empty entry is written, the
  compare uses the requested rates. The change counter is per index in
  bx->tx. Entries are written again after a channel or HE color change.
- BME: no new copy while BME_GO is set; on teardown the channel is
  stopped before the buffer is freed.
- No TXH_FIXRATE for frames with station rates, like the vendor driver.
- Fixed rate status has the rate flags cleared; a suppressed frame or
  A-MPDU is reported with no attempt.
- The A-MPDU epoch key uses the full rate index.
- brcmax_sta_link(): after a failed MAC request the AMT entry is
  cleared and an empty link entry is written; brcmax_sta_link_upd()
  writes nothing then.
- brcmax_tx_alloc() frees the BME buffer when ioremap() fails.
- GID 63 is only used in AP mode (since station mode was added).
- NO_ACK frames get IEEE80211_TX_STAT_NOACK_TRANSMITTED.
- Frames longer than the AQM length field are dropped.
- If the DMA mapping fails, the next frame starts a new aggregate
  (last_ampdu = false), so the epoch state stays right.

Not changed:

- Link 63 key without MAC request: the vendor driver does the same
  (suspend, write, SHMX flag, enable; no MAC request for 63).
- Plain access to bx->chanspec and bs->he: the channel change runs
  with the MAC suspended, worst case is one frame with the old value.
- txdrop without lock: debug counter only.
- BME copy under tx->lock and the unmaps under the lock: later, perf.

Wadim
