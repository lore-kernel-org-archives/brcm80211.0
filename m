Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848222;
	b=hu5x0dMKhIV4HTbOPwtTkbMT3Bq6n0k7nSW+UILvxjiILifr3E6PD5y4A14MWF/0w+uD
	 pVaeKOZYpsmWFYh05gb0QfxnChd27RkPKxUawAnt4cQMgAjo4H9KGFWvc3gzyeP3ORdUs
	 u6CKr0vXDIpTNm5sw7wPtpq4BPgylS91vocRFeGEG86dDjbGIoVkn/AUYDcPYPWHPinlc
	 j4ji0Gsi3yEQmuSiB/m5tW2jcmOYiWJYidQOjS/QKPvhXbPp6HAOP0oy4IcUczG6HKK9K
	 wgKc2+LdxPoeoBmAaFBcfv74tdNiMFo9JrRiZkDVXtqKiWMSa4J8LJb5RlwaaI++ojQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pyh4A/jMgNivLfZFxJEzq6ire6rT2EfPe7bIVy7RuxQ=;
	b=HnEq1XGrqO5eBXULsjjxCv8sAQ078AxB7P0gOlbWhJsLG9TKg3cZa5yJjJDclZSKARsx
	 VyOPbuTrNMvgPvA5K2440EAL43SKKqeaPQn/IYsaOl07ontcALHEUro9aYO6khJo0G8Cs
	 PB7FBkGKfLW24BRujpLj5Q6OW0SBIbiVd+uupB0OsOv+kxe3+tTjUtRb+1/VrW3F4RGqc
	 UbSFfnM0qQfAJ0x5QGAOfET9+i2dDBgZw+NU1xpcFgxVQu6kAroN/ePBdwDrYYWI9JDo5
	 0oBagttlHiwCnQRHBpJDH2fMeaLgqvfs93ejSsKV3qgsQDSpS56YhGU2zv/GGE0CuZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aI+0tW2/";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C38F606A334
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 10:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C38F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aI+0tW2/
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so24247775e9.3
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 02:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848220; x=1798453020; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pyh4A/jMgNivLfZFxJEzq6ire6rT2EfPe7bIVy7RuxQ=;
        b=aI+0tW2/5v9uKVakEhacJKFgeuYz55QiTiEPdgbHUt7n6U5MpYYJEejPqXHxFVRtXj
         /IajpzcB/Hh9puSrE2pU2P22KwQXhWNV6+kNz+s5r13+abwSEN7zf+xrEsCz6H394Qqd
         7KBmiB5aVyGW32H/nbEgsy+opowclHTRLjMjelCz3Yg9EGoS7kNvuOuEiXfSBrXu6lMR
         MQbKx2BvViKiX2SZUyZNV01y8eE3xnW27sCN0Ec/2bWNS4Ex7Ft+m+gDaQhTg344dfW5
         +Q9qopM53cJQ6welCp0pS+th40ysd0QqPED9svyJfp+gFoHF2v1Hs6xGngZ/hCS2u0ZQ
         FrOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848220; x=1798453020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pyh4A/jMgNivLfZFxJEzq6ire6rT2EfPe7bIVy7RuxQ=;
        b=wuXZcooZzTXQ/wTGoCdT+HKjQa2U9cnwW49q+BxLvF4eym46sw4UUPwGjXnmgh+Cib
         8hmiMGcoQ2/Apw/Bd4m5x068J78TjZKhCVi9k5TVREVrcNHs8tKCjMdrGo74exLQZLBu
         J4czQADxpH8R53OBztMhYXsq0kQfPLJH88RbCYD05jS/kAyeP0+e40rC8+fOBF+6ZNos
         1w99e/E3mekLuow3Ng/3T3x2lAq8RuGCX96u0ZAHVaA1MCPry+0HLhfIj3owWuQpx0ID
         +HTTbwtqnDODR0Vc9NtddkIILMAdvknWGyHW5OuUMS2CyX9MbrJzNncH6ZHXzu+7TKcm
         Qbrw==
X-Forwarded-Encrypted: i=1; AL+hErHbOzJ2hBcPJ5uCJAZx3YiDzr/MQwtwbcR6TrmbPuJXK9h7I12Pp4lj9spHZE/KgX+5bZNa3lS8wnI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGh1cb0t8YjnTMcT71oeynaypb6afnnQcRV+V2AVtZ83gtkaPuI
	ye+UlTA3UgmOlK5uRxywMitUxlGrU3x1F9J5lZoPRiG8sWYg/nqDWHm8
X-Gm-Gg: AZFdTZe4jVG3m3SkEvSfitV+TzS2o0zacxHOjbRLfPZfYZWAUqkuAT8DG3QO1uqbUKG
	F69YW1GSvYC+htIw5CLc4hqqqoHLD3Ktiu4saWxnr/VL49NtofV5zUvj6v0jt/Jr2EwGMfpgbWx
	vF7IwQ47dm6mifJBIbFHxgipPy59W0Geq/2rmNfkK7K57leshCk3sMZgYZ3fzZB+TNAoeHtlkNN
	+czl4BQYpvwF8q05CoFQwdxSuzgY8iQMwvYRK/F4q1H+YvGxTFQnznHwFqauQOfH1/ngVnM+hH0
	CF8pnXwA9/U5RAIuVNh6umiJAhcsqNqgacC2u25NNrGoJCVjO2N4dB/PzcvesvlGuZaWPJvi1K6
	z9Jg2NtHvwYGq0WUAgKXBtD0ghgst3uBeZYHDPfrF5k1QCaXdr8+0WZF1gEQKim4KWTdE5WKVmz
	iUN42gG/kDFLnlBcrVM5yxfon+QTUJyV7JlTyUYL1Ez4J0HjQIaaTE0nvLw2ILXNhWVdLpe8AoG
	JBHz8s4hxCA64Ov09hd54U2axzTxz0EMKRwbWOdgpIP+nm8CI4J2D1XRDE/TMjmw+/8q/uQijeb
	xh/W0tsUIm8o7qUPcUjE1y1bwEEHMnMz4Wu+9yq7EQ==
X-Received: by 2002:a05:600c:1d01:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdb9c90922mr63288355e9.23.1797848220302;
        Mon, 21 Dec 2026 02:17:00 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm183285915e9.2.2026.12.21.02.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:16:59 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 5/5] wifi: brcmfmac: pcie: support inband device wake and deep sleep
Date: Mon, 21 Dec 2026 11:15:45 +0100
Message-ID: <20261221101623.284097-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-6-dev@deq.rocks>
References: <20261127173549.29335-6-dev@deq.rocks>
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

Hi Andre,

I've been testing 5/5 on the same MacBookPro16,1 (BCM4364 B3, firmware
9.30.514.0.32.5.94) and with the same out-of-tree build as in my reply
to 2/5.

Deep sleep seems to work fine here and the package now reaches C8.

With the 7.3.6 driver the root port LTR stayed at 0x883c883c (61 us)
and the package never got past C7 (150 s with power save on). With
your patch I can see the LTR go up to 0x90039003 (3.1 ms) and the
package enter C8.

The firmware has three LTR values (61 us active, 102 us and 3.1 ms
sleep) and only reports the last one while in deep sleep. Turns out
ltr_show and package_cstate_show in /sys/kernel/debug/pmc_core are
quite handy for checking this without enabling driver debug.

I didn't see any "no deep sleep exit" or "deep sleep request in state"
messages in any of the runs. The 20 MB download completed in all the
runs where I tried it, and the module unloads fine too.

I also tried S3 once with deep sleep active, leaving the machine
suspended for about 3 minutes. The driver asserted device wake and got
the D3 ACK 6 ms later. On resume it reloaded the firmware (3/5) and
reassociated in 4 s, this time on 5 GHz. Deep sleep was still working
afterwards (13 requests, 13 exits in 60 s).

I haven't tried repeated or longer suspends, long uptimes or throughput
tests.


Deep sleep and traffic
----------------------

At first I was getting wildly different numbers of DS requests between
runs on the same AP. Looking at the traffic seems to explain most of
that.

These are from the PCIE debug log, 150 s per run on a 2.4 GHz BSS with
power save on. I wasn't controlling the traffic at this point. Most of
it in the busier runs was probably an interactive SSH session, going by
a packet capture I took later.

  tx pkt/s  rx pkt/s  DS req / exit  time in DS  median DS
     2.8       3.5      135 / 134       77 %       611 ms
     3.7       3.0      193 / 192       56 %       243 ms
     4.2       3.9      271 / 271       39 %       157 ms
      23        23       28 / 28        0.2 %        9 ms
      59        31        9 / 9         0.1 %       10 ms

I'm counting the time between a DS request and the next exit note as
time in deep sleep.

With power save off I didn't get a single DS request while associated
(two runs of 150 s), although both runs were with the heavier traffic
so that probably doesn't tell us much. I do get about 10 requests
between probe and association.


Device wake timeout
-------------------

I wondered how much of this was down to the 200 ms we wait before
deasserting device wake, so I made it a module parameter for testing.

I ran a few 45 s tests on a 5 GHz BSS, first with just the background
traffic and then pinging the gateway at different rates.

  idle time   no ping (4-6 pkt/s)   5 pkt/s   10 pkt/s   20 pkt/s
   200 ms      44 % in DS             0 %       0 %        0 %
   100 ms      47 %                   0 %       0 %        0 %
    50 ms      38 %                   0 %       0 %        0 %
    20 ms      51 %                   0 %       0 %        0 %

Even with the timeout down to 20 ms, one ping every 200 ms was enough
to keep the firmware from requesting deep sleep at all. Device wake
was already deasserted during those windows.

The interesting bit is that the median time from the last H2D write
to the DS request was 209-216 ms with the timeout set to 200, 100
and 50 ms.

I suspect we're hitting the firmware's own power save timer here
(pm2_sleep_ret, 200 ms by default in this tree), though I haven't
tried changing it to confirm that.

I'd leave the 200 ms as is. I couldn't see any benefit from shortening
it. Average ping RTT was much the same throughout (2.3-2.5 ms, no
loss).


A couple of observations from macOS
------------------------------------

I also had a look at how the macOS driver handles this on the 4364.

It seems to decide whether to use inband device wake based on the
shared flags alone. If the firmware sets inband DS (bit 30) it sets
DS_NO_OOB_DW | DS_INBAND_DW in host_cap. This firmware reports
0x78010007.

That's the same flag you already test (BRCMF_PCIE_SHARED_INBAND_DS),
with the chip ID checks on top. I wonder if we could eventually drop
those once a few more chips have been tested. I only have the 4364
here.

The other thing I noticed is that it holds device wake around every
access to the dongle, whereas here we do it around H2D ring writes
and on suspend. If a DS request comes in while an access is in
progress it also defers the ack until the access is done.

Is there anything else that might access TCM while the firmware is
asleep? The only thing I could find was the firmware console read
from the timer in DEBUG builds. I haven't actually seen that fail.


For 5/5:

Tested-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com> # BCM4364 B3, one S3 cycle

Thanks,
Ignacio
