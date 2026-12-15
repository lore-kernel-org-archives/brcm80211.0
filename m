Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345858;
	b=yTv0bdOZqO1pVpN8ln8+vF9t57FkeDsYcTqhqMaA0X0wPxwlFLI1tGjgh5cCzYIgChAr
	 nfGhedTvbw4VMPlC3VvgJv51Zv1ddnQxt9U4quBW2uG6W15WE6xP3jeCG7mhttJTOrvzj
	 P7Cpd8wE3eA+3aR11jzFpwJTHtFdh1RZBW6XHnf6+LzuTq4LBiNR50x1DAshFpGdV/IiC
	 48FlVqivZ3+mrnBfg2gDPKfkwN2Wrf63I6dLKctpaO59pJ2cUzAY0pO76nUqb0D1FjLEM
	 j/LjC7y9QnCCSzcf1uWzG3RLV8TLuoPD5hLqVhd7JO5qHB+6UUCEXEV6kwIewjrfssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z4ocblm/5wV2m8VEcsuWZc9oraKO6qoY5IQxgRPkxVg=;
	b=NQL290x9NXd9ak8wFq1/WUPtFsu6jwigy0dTzItkTYOszIrDINEYTFBEcBfh/51Uzywp
	 C4mGzNfjkbhJiVYgLUdd0JX1Xm1FJo2Fe9lAlTksQJmK2ESk/kaIIR4usoj2tpdm3LD8l
	 aUd7aAR4Ka1RrN+KtK6Ve83fX/q8K/Htw4O18nNjOly5kt4a8dDrWGsKxZes9wL8O71ff
	 i3FqzEm5ze3DtkUnPXBSn5oqDRrFwqnNIIsNwFmatUZfmbU2M+AR+1Dix9IN69a4kWiZ/
	 TpWlIqt6ATpvK72ZY1gxbJLpYj+eV0O0JYWR9TvAM2YtFgTzJY2fJcoDg+atC7ZCaSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXTDzvLA;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF397606A31F
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF397606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXTDzvLA
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso917952a12.1
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 06:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345856; x=1797950656; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z4ocblm/5wV2m8VEcsuWZc9oraKO6qoY5IQxgRPkxVg=;
        b=VXTDzvLAZAAxoCkVZHlC3422z9/rMg7hMM6VzZjClBwdGW49YXbZzsZV19omi2xkF+
         kK9BXBmmpXAF8/boS/vLxnqx74ENmMHGMawHZh4yzW1NbH/Q2/8/4EewvIP1rlyp3sc5
         q5+3GVkokpcCl2GVL/eBvvyQ2Tn59UJZh0qxJHwPwYsp4O6v3d9sXlU6lOt2K4KGaXzx
         AbM5mEFOuVJBAuY4hxlYNZrO6Yf3YL1cF1yChkYx5QZQgtyVWDQhXO04lg/GbnJfTNq/
         7iPtjVs7XL1f01o2fG0RpBIg0tnQyBJWf0vrreLvAT4f+uWzV4DiHFx1rU8Yj4VMP34S
         b5Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345856; x=1797950656;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4ocblm/5wV2m8VEcsuWZc9oraKO6qoY5IQxgRPkxVg=;
        b=0GyohTe/pXJEamxqr0IK7BpZLunykuvkPQaf2NgXl01VvyWgvPhgWZagbdAFYOiZPP
         1dMdBVtuJkhlb+Y6i/wcjHizb2GuoPFnYfP//qmeSUOs+f3+40rvNjRUo3NtWr1IcLfQ
         9+r0cVO7lgW//ue/761caK+P9bLRLyqwrS37PbiSLY7IsKWHI/BIolfuE1EqpDxiM3kx
         u6lrQJMGLnje5UMMrVeCg6p2mtbebvZ8iXgv6r3ZrdVr1GdS2U0I0nR/lWJK/ccF5ikt
         y0jp1kmDDvYVckmNf107GSE59Mlsdv0+4lsoqJ3i/vgZtr6/2el1yqb1Q0cxaDVjMtoe
         D0Dw==
X-Forwarded-Encrypted: i=1; AL+hErFXuB0NEDccVdBPgUa0NpgFG5Nz40v+LHXTtbfrE744fzTds8bSeKi/1oDAjviyl4VpfYFQ6Grj/PE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEOReU2WLqn48tcI9CzWTPrvu5G2+I6/P8b7r++0P77xCUaBq25
	DtBAB7GdhVSDIjL6JP6tEwHLgqnpAPMLMuQ0T+bP5FM1FMefwQ2UTjmj
X-Gm-Gg: AZFdTZdMij2fiQqszftS0HJoqzpWKvpcZ8pms5ld6V4DhQccOXKRQBFh1+1pD2Qno3p
	sdipiPVHVC3f0zTPcDduIdQ6ZCOtzh44bp2+A8e/FoOVqm4keJeiC2gSDlCnrzZJHaz6Eojliwn
	UvgmPpEMTpXKSVPZsY0j057OV6DienN9SLfuBnNIepp+DEfR0i0tEAYquusevb0LaFIPJ4jYcTF
	l3gxOgrbZswerO0eh9Yb1IlI/rdiQld3lTJMrsU/SCc6ov8TKbo0QPylcDvqC9HH2KJhWLaMY8t
	36ZiUwWw5AsRA3NwepeApkfdWwS0Vm0owgGcLb2i6lOaCCOsULQvdqcS/eaxFCBIDpV5783xqpY
	unw64F1sbxSVmubAi0quiXQSPlpP5oQZITVX5ROLzRvFzW+m2YIMUC9Ssw1KfJG3bvMbLhh+BDL
	N82FGQvE9vT97oTTW0FpBFrAmdKDVVXgbtue9kDkVEDCbSM522984jIshxqi8qqYs+z3a+2HQ+N
	VC9rxlOGjcW+unEES9t+S7ArMOLF7Zy7IT8Eha9mNSub6whMibsvDONw/Aqrqua0tIjexc1IhSW
	mGEr0rCDIcwzwWhfLyBpdmnQGO15ogOqrC/DUg/e+cxNIv+dYK1ZEas=
X-Received: by 2002:a05:6402:1f09:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6c3c649a45cmr5972045a12.21.1797345855838;
        Tue, 15 Dec 2026 06:44:15 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm782772a12.28.2026.12.15.06.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:44:15 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 0/2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Tue, 15 Dec 2026 15:44:10 +0100
Message-ID: <20261215144412.31778-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When an access point stops, brcmfmac deletes none of its flowrings, and
on a BCM43684 the firmware no longer read the broadcast ring that the
next start of the AP inherited. Patch 2, unchanged since v2 [1],
deletes all the rings of an AP when it stops and on its link-down
event.

Arend pointed out that brcmf_cfg80211_stop_ap() and the link-down event
can then delete the same ring at the same time: both can find it open
before either marks it RING_CLOSING, and both submit a delete for it.
Patch 1 adds a lock for the ring table. The callers that delete rings
find an open ring and claim it under it in one step, and rings are
added and taken away under it, so only one caller deletes a ring, and
no ring is freed while those callers look at it.

The TX path still looks a ring up and queues to it without the lock, so
a delete response can free the ring in between, as it can today when a
station leaves; with patch 2 that also goes for the broadcast ring when
an AP stops. My tree holds the lock there as well, after a crash in
which the ring was gone between the two; I can send that as a separate
patch.

v3:
- patch 1 is new (Arend)
- patch 2: no changes, rebased on wireless-next
- "wifi: brcmfmac: msgbuf: count tx status only for the current
  flowring", which the notes of v2 pointed to, is in wireless-next now
  (ae13aa2ec885)

As for v2, the mainline driver does not run my BCM43684 (it needs the
BCA host interface, about 60 patches that are not upstream), so the
series is compile-tested only (W=1, x86_64). The tree I tested v2 in
has a lock for the ring table, but there too the check and the mark
were two steps; the notes of v2 did not make that clear. There I now
check and claim the ring in one step, as patch 1 does, and stopped and
started a BCM43684 access point while 2000 broadcasts a second went to
it, with test-only parameters to sleep 200 ms between finding a ring
open and deleting it, and to leave out the claim:
- without the claim, as before, both the link-down event and the stop
  went on to delete the broadcast ring at each of 4 stops (the log
  showed one delete response per stop)
- with it, the stop looked about 30 ms after the link-down event had
  claimed the ring, while that one slept, and found nothing to delete,
  at each of 8 stops
- without the sleep, the stop looked while the delete of the link-down
  event was still waiting for tx status, at each of 4 stops, so the two
  overlap without the sleep as well (the ring was full, and that delete
  waited for tx status until it timed out); by then the ring was marked
  RING_CLOSING, which the old check also skips
- after every stop no ring of the AP was left, and the firmware read
  the new broadcast ring after every start
The kernel was built without lockdep.

[1] https://lore.kernel.org/all/20261116124935.685189-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  wifi: brcmfmac: let only one caller delete a flowring
  wifi: brcmfmac: delete the flowrings of an AP that stops or goes down

 .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 15 +++-
 .../broadcom/brcm80211/brcmfmac/flowring.c    | 80 ++++++++++++++-----
 .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
 3 files changed, 81 insertions(+), 19 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

