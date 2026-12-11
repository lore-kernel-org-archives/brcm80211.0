Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992408;
	b=KfmIczp896Z+dDw1caAwZ5RIAkq3zh6yohTAHIs1WtGYrsn1vJrr2eV3sJiVGg4d28If
	 4cQMRjL8iNSwso/Ue8GuQGGYCPEAbsT4i1iFHXkPY4JCHioAIl6kRnsZlLIhsS9r/OGUT
	 IDzOIba9ldEDvfZDu0OdDaoArw4EL5DceqnSfWbgwTsWKIKTZmqIDZQ9EU51xBRN8FH9S
	 hBvU9maQub+hP9Tw4+lHQhrRtHxM3c39Z6A8nbruye/KPYM168ZlGF3acP8fe9hMo66OE
	 kBiPi/9Xx7Bsv2TVSSMrV9PXRUNckzHFpF45gaaMxV0n5icB1cpznMuBtaHECmT8k5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992408;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
	b=48g0XRM7Emmv50aQXcSX/YTtXVRDvHe95nR9WtidJPRb8HS1rUTBufTM20PcvXFZ8giU
	 AqZOaHnZfok/acmK+GNQ4SrCpOL+o/3Od7bcMgNz5yNeknmp1p501hBiuxRyUp+Y4wZgh
	 nrCrB1g+RGN7D/IlG/FEVk2kM5sEwAtfzplks41Tg+LqTVBN/HD076lKH1JZvvv0XOt0L
	 7ltgFWYxCL0boLaGU12uoSEZmEuI1K+fG+njh6/jC/gPApGa9yaMZiE3f+xbMrIr5nk6w
	 iyp/u56TgZ1iMSvrHOjaCQFvsfvw7d5Ql6w4qq0uCL6b+shZEZCzVlvy+DE9Uznqwcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IBxiqDXd;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B069606A33A
	for <brcm80211@lists.linux.dev>; Fri, 11 Dec 2026 12:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B069606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IBxiqDXd
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce14f644f55so405529a12.3
        for <brcm80211@lists.linux.dev>; Fri, 11 Dec 2026 04:33:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992407; x=1797597207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
        b=jhnA7PxdfXwujKl3i8LvI8eQGhMyIdaTBpNDr3Nh8l77HGGhHHAcMEdgF9T7GnGODD
         cvxqTKjr/hAgtRHF2dZ7i4AEIrbjmz4HezPvFi7oxpyV+JdHmJBfuNl8olo9Ddj6QSyz
         yyGC/TVaU7zD3bpRtR5vEreiZ8t+/lwXhq7xU3Ws8BeWqfL4nfePr4esiwdMi4i/gNAp
         rzEja3JL/9FHYpqO887z8X5KFMQfdFXZ87QbGKI/85nS+Kk4MVoDXh5Oec+j1rPt0UqA
         7LGM0griMwXevNlaSWzMUqXnbmvMiZjWH6V+6CFD8dSXafXJZfJd36h6dhE9d3p5pgbD
         5O0w==
X-Forwarded-Encrypted: i=1; AL+hErG2yft7grVRtEGCa/Lf791u/lV7JhxXP5AWLqa606BDg/nwbWvCyRKRNaPSLY7tN+ExU37RKRqj4gs=@lists.linux.dev
X-Gm-Message-State: AB4q+uE0QwJ+QeUueFVI/wIKEWh2Bo8Ew0RTPRc1G0qOSNwPjcVUU7fl
	uGte6BGBDCLWTZTrr0YgvgGrOPAkWWPizBuwdDowTe0Vx6jqMbaab/pJ2Oj/PrrHdbx/6zt8zs8
	gGOJ3jN9t0HZ2cNtLJd73W1mfOHSjxmfRcYqW+IMBG55imlt7d8FJem6rQAt0P6XWQN6qk2B0kg
	aNqIlju4Pk0zXuH73ps48eC536Qf2ZE7bGnqS8cmC/LRcGuPTfE++pFIDVgxAZUPMC5zM4z7rX+
	2c1c4tQWfO6HSSnvUc=
X-Gm-Gg: AZFdTZdTx5ZHuvgIcR/l696gSAZccG2PYTLFFe1VmG78dH0epsYrPX7+RzojjSqlNmT
	zNbBqx/DwREBjr0JLPEOkTV91pk66VoHT1pHf57lznWwUaxi9feacaIdk0t/de/DUEKfIsW/lRY
	RBfaC58AGAB4Gf5dMh9I7cwsdVFg7D5J1tFzU7JNv59P8R3ADOo8c3jwNCl6XsGccMlNHEhqS88
	9GXqTUQJwtonnGPShscO9eR71+1CXudWuXkwSFNruNk5/fjq+wMPYFgGBFamdcCw0t9KTn3bQNA
	YgNOJ6C1PXkV29H774h6TvNFL5GeZeYI2jdbyj5wA9M5PIh7V/9ceCLgensa0ILPSHmpCIytClB
	uzOX74XEZ5m9tA58OxApRSHy5SuwFUnJjlAuiarm0+hFHCyZo/fwxbUhINvc9He2kEzr1wjKX8r
	X9IaMs7e/YnF3IcTAZWW+nFeV/rXVF+jU1Jrt8ei2qiWUKFc55Lw==
X-Received: by 2002:a17:90b:1d43:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b8ba7dd8e0mr2105556a91.50.1796992407420;
        Fri, 11 Dec 2026 04:33:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf2c7106sm1022989a91.2.2026.12.11.04.33.26
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:33:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so906854eec.1
        for <brcm80211@lists.linux.dev>; Fri, 11 Dec 2026 04:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796992406; x=1797597206; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
        b=IBxiqDXddMRVhytd750w9HvgUPfdhDiKbHPzpDdVxvNN94V9cEs90l70ThNSMWKj/y
         zXbf27EQXxP5kuCGlNLiJ6r0MPXlFBw8rKLQHh9BPvGMejYPLJGjSwzeywvWydyoKCRg
         ra+dbjyXGAVtp0jsgcTm1VTQR3YDks7FHzIic=
X-Forwarded-Encrypted: i=1; AL+hErHdASAdUQzV/fBWmTWoJMsB9XHl3+OefIPL5gZkYGcMVwR4Kf+Opu/MrXPXmQgdwxjIlC11sU+AZYA=@lists.linux.dev
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389e34ca79bmr2670567eec.2.1796992405678;
        Fri, 11 Dec 2026 04:33:25 -0800 (PST)
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389e34ca79bmr2670529eec.2.1796992405010;
        Fri, 11 Dec 2026 04:33:25 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773db38sm5522551eec.6.2026.12.11.04.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:33:24 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Fri, 11 Dec 2026 13:33:19 +0100
Message-ID: <20261211123319.1705196-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116124935.685189-1-kudzo51@gmail.com>
References: <20261116124935.685189-1-kudzo51@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Mon, 16 Nov 2026 13:49:35 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Do the same, and delete them in brcmf_cfg80211_stop_ap() after
> BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
> every ring of the interface.
>
> Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

[...]

>  .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
>  2 files changed, 17 insertions(+), 3 deletions(-)

[...]

> @@ -5507,6 +5509,10 @@ static int brcmf_cfg80211_stop_ap(struct wiphy *wiphy, struct net_device *ndev,
>  		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
>  		if (err < 0)
>  			bphy_err(drvr, "BRCMF_C_DOWN error %d\n", err);
> +		/* the BSS goes away, and so do all of its rings: no station
> +		 * deletes the one for broadcast and multicast frames
> +		 */
> +		brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
>  		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_AP, 0);
>  		if (err < 0)
>  			bphy_err(drvr, "setting AP mode failed %d\n", err);

Keeping the cleanup in stop_ap() makes sense for firmware that may omit
the E_LINK down event. When firmware does report it, this cleanup can
overlap with the one in brcmf_notify_connect_status(). Both paths can
see the same ring in RING_OPEN before either marks it RING_CLOSING and
submit a delete request for it. If both requests complete successfully,
the second completion can free the DMA buffer again.

Please make flowring deletion safe when the two paths overlap. Only one
caller should submit a delete for a given ring, and the ring must remain
valid while either path inspects it.

Regards,
Arend
