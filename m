Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374423;
	b=vrIYd30b2yMVYu5vCxVeHZCwQ2VntZE6vR2PePPWkKt0J4QLszjySfVK2BqZOOQy8nfz
	 b5tuzbl0SFZ2T+eGxQ2qnrRTwmXjiAG0sI/B//6PiE9kOl5llPGfDIm2Y0NYBrolJRZgd
	 3Brk2JkjhOLeJHvNUcXHZC9huesq9v9p+L4QnKad4/xL49QnAG1woxvzGrVZWhBpS/TV9
	 UFLK2YPlCUt/c5oqo307igehuooFiRy/9GgWfHH2u4DPm6goqg0oy3StHpanhrTXjI7ZQ
	 kvnI1z+czySLB8YesqVRSNZfdZggV0wNC8IiaLyKiGCeW1btNjman6vYPShtyh1gkbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
	b=JPLzbxU0cdNkAx9P7s239fqj8V4iK2mrTK4Ob3ERVONbbfz7u9pxUenWB3jA54C7v5zM
	 NQhsVZx+wmXoa9p4ybkD2Isng7EjKWRHliEzxalMBLqu1ufHjKr8L3kMbPHkPoi3kIvtV
	 bjGMa9F8qrds7lDRnOzlkstMHL2iuuBBn/RVLzyGri4QFwM+CpEkNK7o9i0jD9P7nWGtC
	 ohdE/KBN0mjNPS/KhqnCWwSG+t6fiBiO/ptiSAabsCkFeGz/fQ1iWhkJ1RPjhk7KNemMQ
	 9wxJxshmlsnR8/IZjZFY4Oo6daZo0fDtgmhKSTIS9RD2W5375mXgTtcgqCdOYpgbMMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKqsVEDv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5920606A322
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5920606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKqsVEDv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13032325e9.1
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374421; x=1797979221; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
        b=pKqsVEDv4hrqHcUOnOzL76bDteF35ldOr24WmekDChwTDaaKmqjkDQJnT4L3NwEPjO
         mvAWgbBGPQ7B3UI7r4j1YZcaOErVyeZBpErvimqgt2dxVFh3i6ZCAmRyJ6OH+jnMxAJF
         d1ZZbhTDxpBZK9UdZJ8VN/FKi+fiyjTa8kN+GOi3+KJ6s7f37unWF0IA798CFKGIHfr0
         rcSw0LqmXpS6I0zaoCQ8wNlDEiv43/ntwLxGV2eCfFCUJvawxALXEYLIqD/u7Pq0of4R
         eaye1mt8ws0tgsjg5kVb3zyqqpgCnXHU3WFyBdvqeKNQNaS0OlbEt9jlzn2JT7sHAyVl
         dyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374421; x=1797979221;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S5fk+Oh9gy8QpttPy8MMvslMj1w6m4bY9UeivLvZOPw=;
        b=YLHG0iN3EnZDPTJFKz1KuIK99wp+RDkw8cGO0+diEzxQNJrpFlE6l7O/2zRqnTixg5
         L2GoAqLvdTyhMQWoipsPBCAvAtodhnw/Fv+i1WVedWFPTRr/36rpisL7Yy7WYwb3NlwG
         DSgoKePuv3bf7kmRoi6r0djPUgFcelZYU1xZu4E9tqmYveMLrca9+e5D34ByqQKU48JH
         WxXW78f/fCDrdM9fKSK3EsUCKKJwKBy8tX78ol6KKHSNwRUikpXyxAdSeymu7MY2mO8h
         MQi1r2QdeCIMyQ1SHJUU9c+a0GHCPdibvP0W1PFTNUbfJk3bO5TWmL9lC+KvB3FFNg+L
         +HvQ==
X-Forwarded-Encrypted: i=1; AL+hErFqZFxFdgR+R1NIDxR4AgwqBxN33fMCt6NAgy+xoCfl0tWCjWDU2/ELhHUqT1LOr1ezx57mI0pNRac=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWZjI2RJDe3hPmycJMKTBGD9VDhD6qeSXvZ0L6veVvaTzkU981
	NZT6JIwNLDTNVZpBiPuO+y7ATL2QgjIP5UMQo30arR6qVM+SgOi7zsaG5/t6EqC0
X-Gm-Gg: AZFdTZeMg/+tPCO5uyTR5WMvftWcLE2ij3UwoiKyOM2bvISSFQRuCiVoGa5+Ll5S1dh
	uDwoihn3FhGptoQc87WHnl6GcRYuPAcfIcJr6IAjqcXaFJjdsP27+S+NBJZCbI1PicVGZpV6r41
	tSE0Xkrgprq1e+vU4F9w4Ieu/FLJytIVyis6K6t7uKv0YW9rHC7ku/v3O8gMr1/kQZCaY2dvq+E
	PhWMjTIHbDx+02a1GYm28Kz5ApMSXMFdEsqy2viz3qEnFr5DL+HP7RAHeqsE3oUWZme1iOcNmwg
	V1e/lAnFtTQHdQujhmsNy3tRikbFjZzlvtQXnsXsx8llzXV9LacEluHHNHF0+RcG4+9wPDUUELO
	3OH9TTiLoOXHAdHEzTj1cM5H7G3exGwuQQpvGbzOnnkj/1+NngG/Mt2t2kCdancm2Loi2VLBm7L
	YHJ9Lnt9UWWJrzA1pUCfJkNYse65zUtNusFGsDs4EEV0FTcBUeyY8HstXcTrjRQCHB09yDxf+Ip
	2+Q2vbZhpZDK8zyJwX+h4J/DNHAlSNS03OE9om2bdIltFHhmo9+1xVpRfG6l+yx8iV4x4V5tBf2
	KqxTFxypBH9bqCPJQMHExXpTiB8=
X-Received: by 2002:a05:600c:a44:b0:4bc:549a:d61 with SMTP id 5b1f17b1804b1-4bd936b2679mr7460975e9.12.1797374421083;
        Tue, 15 Dec 2026 14:40:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm7877915e9.4.2026.12.15.14.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 18/25] wifi: brcmax: add PHY and 20704 radio init
Date: Tue, 15 Dec 2026 23:40:19 +0100
Message-ID: <20261215224019.182408-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266745@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-19-wafgo01@gmail.com> <sashiko-outbox-266745@kernel.org>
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

- A channel change that fails after the radio tune is remembered, and
  the next call does the full change, also for the same chanspec.
- The SMC section is limited to 0x10000 entries (16 bit table offset).
- brcmax_cs_freq() uses ieee80211_channel_to_frequency().

Wadim
