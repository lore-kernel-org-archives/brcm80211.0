Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623430;
	b=dUPIqJa/OXRUWibIaQW9CQcKGjOw4r4oyvSvpBalBeI6Kipcebmx5YdHbDMltTA7LwNT
	 zJfRvWKgb6qVARsWk+k9n95uq1ClKynMlf7J1NmySS9XqOqTrGLSGUZ/X/RMhgLu0k/V1
	 c6GQPJ+4HqVMfm/7SUVjU/rvp8J4KvBND81ct/9Enn8tnH7VC2CnjepAyA/pxm8P91OET
	 qRuKqXhXf8VhA9vAfwyZLTpzrNAZZU6KV8bqOEXTVcnDs17qJQPGNg3QYKnaTzJNezNpp
	 +Cqs6ka9FM/+okxHJG1hFR0OEM9xpNh36ENabkSWMI3dLGqNkBQ7ybAXdr8gn+XwS3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623430;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
	b=aXt4pNDWXghCyCHS4YaPtZwZ5IlmIIkK7UTei/+Xbjua8Y9Wo6HZhHawPtxrfyOc+U2R
	 fCrbCEQK5vhB2knAFSuB3PtdtN988ujXVaeCqaCn0e0eBhtGHaK5xJ6xvBLCY4uzEUKLf
	 FMTpuxaJg9sqt0To6lP/f2rld2Ys8SkloRqQaKODxM1eV4BuXd0bu0JLdmBpTo+QJi0L0
	 0iN3fHWlgy8sm69wwwpfdGYJrf3ymb7dkUlNdhYQk7+pkwEFhTn4ghhTF7ke0BvfdKc7B
	 XL49oGQdp1LhSwL693P3+vVZP8teriJcfnhsLH/zj33ppkw1pNG+9LXpFxpyIN8dIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XY+lMATk;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56FA606A32D
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XY+lMATk
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso990937a91.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 11:50:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623429; x=1798228229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
        b=a7CTOo74miSHxT8akQrISXS3W6l2aV7X9rvGpIcoG3oHqZ4MxsZK/hpnIYKLRb715a
         ARGjYdmg1G8mlJCe1gctjDeIw7VVzR7YAtWoI07EGKPSrrPN7+W73z5fGJ/X9c8tYHPU
         23voBKUCow7fF/RRMS28FyOQ5+hbe5p4L5ajtKu72DExmKWubgCd4v9BwM0dEVHkZtns
         Zto78TcwRDn33iDchsXu67ccGFjUO5y+AcQxmKOHS2spnw2yCgV1Q1zBUNn7kNEb8ZMs
         QmSIX1vFXCqR54x6+C9Da8MGwhSQYNwz+U3kPHKQh1jJQ0jUiKdv087gDOPzYTn06z7O
         E6vA==
X-Forwarded-Encrypted: i=1; AL+hErH7cp7qBXlXW18M++oiAt8Bgsa18bXJxlsev/hQKSYMvY58Iq8McV8Xbxh0cnpmaAy/dAZN9ZhDHqc=@lists.linux.dev
X-Gm-Message-State: AB4q+uF3z4J2M6rQEbyevQBUCTESSI4nwPfPnzzu7R1TDvxZp4bsyW9B
	gjF6vTDwaovPTrqYAdK5F47LsjI9yQMsh+FhCzsx7fQv6mifAp4TKvfHVBTGEQo7EoP1dmrFKj/
	w81Us2/d5RNu6PaTiRsR/Z8uNCVGOp0euosyZx176xHYakaX8XHrac8EeHkFuXVa0dPcLSh58Qv
	wHJ+WUakMbzB14MZ59ooiOtB5Z5EaicJRKV5f/8LAKiarNSS+U0rm46n/gfX8qEoRg8SKEZxuGZ
	iQU7fxP9S6eNHmYQmb+FQ==
X-Gm-Gg: AZFdTZf693OZyl8vl6IxWjKAEtUkeqLaNL/pplBs2lcSkqqu2INa+lYa+l1rclbJzal
	nII638ettnQIowZJvmPb08gugQC+dBMWqvaDp/YKGxZLEIt2z5RmXbWXnOzVXqxNB/nSxafUf/8
	OLaSS636VVdz0+78Oi6T8xIjLPyPEYDheSMQ4hxqVSG/Z3Q0lp4GLaOGbv/TRrxUHHZqHKo0IGu
	WnEt87sguiveSLIw+lQ+p+gRUnTwUB6UAskTbQ6pzjjjBGlOo8vncPTg0oGOTreSsa1JQMoaNj/
	Ex4XNu4hEL5Lw+uVk3iB7geo2atsoysANjHWXh5Rnfuq5UQ3Z4anXjFFuzRDuQIBH1wST2OW/wp
	PzTe4zjoHgwVHnv5HqutOPL8acPNYOGPPlZkgoV87iFA6ndfZMGDXCApT0IrSOQl3X25z94DGft
	cGBppXyhihhiSzUdCCTHj1EPtEK42s+M6WcfYBrYboq0N3VUKIpw==
X-Received: by 2002:a17:90b:2685:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b9701f3965mr5027351a91.62.1797623428951;
        Fri, 18 Dec 2026 11:50:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9893d9f25sm888061a91.2.2026.12.18.11.50.28
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:50:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so1553546c88.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 11:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797623427; x=1798228227; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
        b=XY+lMATkv+BnEYnh8GLFgjgvQuiuvNW2CMI4VEqjI5Yb0sCyVdiCHrqisP+8J1Llm1
         elf8U1g8Mz+LF7Z8CjUOHP3VgAzibMn1iEeOnitP2sBvID9CdbSjUT5BumRgpC/xL1MU
         aRotBOSCJ0U9RtlrczzttWXSgaMa0Fj2P4UNY=
X-Forwarded-Encrypted: i=1; AL+hErHjxmuzi1zyz6kP6YQP+H7RLlqKJaVytAJIK5qDp4x6LZDDc/ty55gS4eXVpsuTfCq/meqvauue2sc=@lists.linux.dev
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1bc0b0ae653mr5696762c88.22.1797623427002;
        Fri, 18 Dec 2026 11:50:27 -0800 (PST)
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1bc0b0ae653mr5696710c88.22.1797623426142;
        Fri, 18 Dec 2026 11:50:26 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm29342670c88.7.2026.12.18.11.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:50:25 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Yogesh Gaur <yogeshgaur.83@gmail.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
Date: Fri, 18 Dec 2026 20:50:20 +0100
Message-ID: <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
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

On Tue, 08 Dec 2026 18:29:30 +0530, Yogesh Gaur wrote:
> Decrement msb first and read the second bit only when there is one. The
> dB result is unchanged.
>
> Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")
> Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538
> Assisted-by: LLM
> Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

The code change is correct. The Assisted-by tag is no longer part of the
kernel submission process. It would still be appreciated if you identify the
tool, briefly describe how it was used, and state how the fix was tested in a
reply or cover letter; this does not need to be part of the commit message.

This long-standing issue should target wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
