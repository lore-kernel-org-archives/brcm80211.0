Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624745;
	b=UAlcdQx/6PY8Q8B5pJl27pgYTyMiQTdaW7BY7jOZmQgFOa51BVDiuFDbYsz/WLILcRF1
	 obVnjrx3au031WIPlm+m4Vw0ogd76gA9WtsRrE17vWyTXHrV7SmL++zaL0SFaAcnu0uAg
	 eHEXCycai63vwgmj+OLRVTOm1Ei3mkZ0vFi+dQk9Qpa9bCsRF2YUaqRHUN47n/jvun+pO
	 iaby3/nvhAvNEJ+Hn2giwWUaG63dBpkgTVGDNKIgetxHIeqKcZaI0NuskkrvRyAVxgFXn
	 itjFJSjaBL3jGWzzwuPOIWyMbrZInelbVe3z+yFW2qdc7xi2osiZHvgpfGOYga9Mcbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624745;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ICmaJFdLp3l9jZgWf+pXY8oyU5q0XcXmXnhdOfL3r3U=;
	b=pftD6Qgj32wRBM/kmhHoJxLf2sCdw9gUqagyeiY3WA0KHHEZP5WYnV+WVL7+eH0AtMae
	 79RvzbMtVjtbmqXET5QHsWy6WECO3Hy00oiosvcR7hXoeuPHva8t0ESf96y6sntFquub0
	 GLib0uqcEOD0+42N3mg4Bg/P2A2+zggXGG7gG2Edz3gb3zwPK2AmpCtWOFk/RXooGLKsg
	 XQNVXcrHg7CVn6H7VbBj1NzVRYLHYOoJGLYp6md6q9bhpAjfk372ldntfEyGOsI384YuX
	 JPTisdLK416zFFHzo891IdS1d+ke4Q9H616znE8KzMjGkJDVI5ii6gEWTUP67VMy6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bAC7Hg0L;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6193606A334
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 20:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6193606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bAC7Hg0L
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1234489a91.2
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624744; x=1798229544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICmaJFdLp3l9jZgWf+pXY8oyU5q0XcXmXnhdOfL3r3U=;
        b=cy3kZxtfeuHQmbWHXhW8AxKR8lY2wbmLGECeb52wuFIPm3i4qWaLenYg/Js+rDkmy/
         tjHGE9p9kTxk99fuflt+KKJtOpCeuNw7Q5sxQITQtkZr/tXIGdybBzK5eYfMbeNObhIL
         KV6kM8cKvO4dHMXNmEKUbQFnUPTIHSH3Qh/mVyGqFGBldxs+veEGI/6x+YmftFcguh2B
         cgLmg9g1s+j0lrCTXcZD6eC9ZQ6cS5POaI9j53+jaZUW253KVTQwFwVUdn3VQvfyxrlG
         56aU89NEPeye3BPUj86CIZpdZ1PG6Y1116v+sT5yvWGwWY2eUznHTrPQvY0otXkfaD/U
         aYjA==
X-Forwarded-Encrypted: i=1; AL+hErFKh6kz1J1Z3YlyVboBEIfGyJupvIaGqm5FNHa2sn7euk+e+iMijMuOlUfyijYya3yOvdqPHxbaw2U=@lists.linux.dev
X-Gm-Message-State: AB4q+uGBWYy63dVaO3STMdh/YuuAZhvtttRFQtmSFJeS9I5pfEPng6ss
	CwlHLkl7eWusAiJl7iI+aiYOserdd76s0xSRUTKXYgbvKPwCWm2IzeY7SAh5Aba4ElkKDZGLm4f
	767MvnKKuyRQfEKMWvwBf5aMJjqohvj7qaEj7VKDJDbJJ2dxtpX7bwnr00jtfvGnmog1VuAjsxx
	drsWBWGe42fnE0AVDcVhWijiXNDj+F+lLWVOW35GmonE2ZTqmYFepMeAIy+584OU+nJc45985qt
	UqHgsudhe/9r5C2471QQw==
X-Gm-Gg: AZFdTZe+koR0w4ziHF0q3Ox7R0hFOkMkwFl44jtpy9RghpOL9mC9usN2+5638pE4/PI
	crtYf6HIkLWk5+1Wt0DA78KbXgL/5d1knreTRNiCQXykPYz0xK3AoRAxneIMnPlL513zpNCqkpj
	u+Eh3KHk6cz7GZ2jvDb6phcFx9dBITverSggpomS+HhXVV4rdsuu3FTcqK4/fWT8/VuMuBO+PAu
	TmNfX7OZ5kFEPmslkdwsOpjwWuR6RvPWcokka3EYSEBvgx0+ahx4OfpFHigLkKIgpWPriMGE6FV
	3N04iKATcyxItVioACXdJQP5FWMUARXrKyIlzK+j1E+jne8l5lV/cGm0JnNtl+Pfy2pcQSlyrya
	E1So4gjwwa8gWGbf2Lh9ECj/pI3RHC3OzXGtQSpJ++2EGQh2AAjqQflt2yjYaLa0Uk+vAbxHSR4
	e1PzuqwgZHF6it2OYKGubLSP9uyH56RQ+2Tmc6PgngQ6TbYsM=
X-Received: by 2002:a17:90b:52c8:b0:3ac:ea3b:f28b with SMTP id 98e67ed59e1d1-3b98f68ec81mr2498148a91.24.1797624744102;
        Fri, 18 Dec 2026 12:12:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6af1372sm314952a91.3.2026.12.18.12.12.23
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602bc25cd4so31845191cf.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624743; x=1798229543; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICmaJFdLp3l9jZgWf+pXY8oyU5q0XcXmXnhdOfL3r3U=;
        b=bAC7Hg0LBnX1jFEXY4/V82eV6FVFgHJDDFff//w5mk1CCD16dtvx/AuJcercr+tcIG
         W8mb6Wm8YM0f+UB5eSyzkwwZkg6dIc8L57M2ciSvYZvUJFj/W+YIZ5xQjyofjYmXHjP6
         DM16Y067lioXM7p/dQLtMAK4eLVV1s9Tcy7mg=
X-Forwarded-Encrypted: i=1; AL+hErHu068VC0DgUy4buJ+v1+l0C8+X7VIrd3G4Vr6cunr7mff6RWK7KJcPPT+gxLcxS+HxGlkfRRazIcs=@lists.linux.dev
X-Received: by 2002:ac8:5d16:0:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5605d0646femr61216711cf.77.1797624742902;
        Fri, 18 Dec 2026 12:12:22 -0800 (PST)
X-Received: by 2002:ac8:5d16:0:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5605d0646femr61216191cf.77.1797624742384;
        Fri, 18 Dec 2026 12:12:22 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm78082721cf.8.2026.12.18.12.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:21 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless 2/2] wifi: brcmfmac: msgbuf: reject an out-of-range D2H ring write index
Date: Fri, 18 Dec 2026 21:12:19 +0100
Message-ID: <20261218201219.2236728-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201091215.3661018-3-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-3-maoyixie.tju@gmail.com>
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

On Tue, 01 Dec 2026 17:12:15 +0800, Maoyi Xie wrote:
> Reject an index at or above the depth and report no new items.
>
> Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/commonring.c | 8 ++++++++
>  1 file changed, 8 insertions(+)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
