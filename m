Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233243;
	b=HInSjDd5FGqoaPb+ZvDipVY6w3RpYbX6+CWdbd6MNOEO1MeqJuZh17L5Y7uQ7LpCe/4v
	 PHSFhlTejrdsqXcpcYcaNiYnfBCAlDHdE6DeSX1ZFmN7GnjCicIJ5h/nNsaN/t0WOjpFY
	 Lvt9Pa8lbBuNxZ1hphKC94Q8F8ZsKIo7NXTwhyP8dHvaJwfjsVnO9cUISTXe6plw7ZCLO
	 0RrwlvKtVOxhm/iKyC/mtmNUh8lW1mk1jpyq9AW1uBMSLlnJ+Yt8f2am01/F4bACM5BWU
	 zllWRYGI/rdD12+rfF3zUAI1KCOGxsolxpIgGo3ZHzkUEfOlek5i8uKUyl1+ShRmKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
	b=MbZyHageehfVVvnfUzpyMO1d9ogWBc00rioOUtyp20UOZLcH7uZ2UKA6YGQyrwTDmBZ3
	 wlX3MqgNb+ND/IKd8l1+fMfg/PHPcbzHzL3hy2biTMh8WbkWXSIau6/Eaf2JcJraFbAlp
	 lqdDlh1pxOWLsT4MKGy2SYyy6So20vHgFT1LuG2F3ne26ngrZ5f06t2kgO5bYhEfYKLnn
	 oisX+sImc0LwqjZMoaBHio6lae2pwuGmIcUu/Q8/akJLoJKkjTq0BnBa33TFrkI1Bc/Ea
	 pRVKkoKR7jVltBD7Xjig65r+PMOqaj+5IinmSZTYEkG1yM0gveNNVDl4j8X8Ursds1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebf0OSCK;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2439A606A6AA
	for <brcm80211@lists.linux.dev>; Mon, 14 Dec 2026 07:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2439A606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebf0OSCK
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ae474103so433476166b.3
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 23:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233241; x=1797838041; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=ebf0OSCKi5m3zuzUTHF04AwCTfM0zw3ZnP1bN+ZenszszNx1vqYatVyykTsVzMUuS8
         u2iu05rr50Ly8pDLuL7Sv6y6f1Npy74Hj0jabD/6qVqMP35+sSqvr+lEvikGOQDvC8cs
         teYDb3YumQGGO0hkSdXP6F0vTOAMk04fRcqqW/IAsGz8PBObfY/KhwXfmIwRs9e8crF/
         yMZMi+6OFVYLrjZnfzowEARUsIx72P858hAmCW0O97LFjeog2rZ9SS8H6+QH/FIICusa
         TVRp6K+INIKf03kzXWCvdPzIrHYLKwbsQGKj6QriWQCPbFDvTvCnlNYLSpN5AoPsGOAG
         cgEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233241; x=1797838041;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=sW3jL8lDWbpN61BjXyI7WQhaCOJwt4yaRFkUFPIMtL/6PcLweB2oClM8SEkIvNs2Ec
         HLvuwOCKwPLO5brqPB8OBw5CopXGAGN2WTBNHFYhga/HVNbo3N/hS4V6vPdZMJ/P0gX8
         TDEnm3IcV5FD9/Dhri0B4Z39A8NZRGtnbGCrWW2VA3ceF5dK8FsR0bJc0TomribXISpv
         2E1Pb0yDKKg+Si++kHH7TEfC30vaL/35cMCip7iVvKoPUtRm99UY5gMzgvDyy/TEk5Oh
         w8vfcTk66mlDZf22e9V760UN78ykUt3IJWCmlGiAAWrkUnTqR3d9jfyJem6ECsAecrfT
         fAdQ==
X-Forwarded-Encrypted: i=1; AL+hErEx2qmGUKjgm/+E3Vmjtrrv4FlkCtg9HpC39WylTleW2jQ7MOYAl6TkB1pXvhfKJMqRQIEyUbs18kI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGwYxH0Fl/ICuPVmyK8XyKjA3W+qr8r8/Tgp9gCaLf1WwnM2MVd
	CjjkYyPCH51Mp+dA8soJ8MpDaf3KgjbDZF8vBjH+sUPUj6EXFm0clOS1cNYuvSfq
X-Gm-Gg: AZFdTZchRBP9XA5rjabuiUBQyGFQVtjtLwzQucGX3RI5gJ51CcA214iP5UHZ9CxMEPf
	LKpny+x9xRjJzulTQeykn96BtTG6lSLB6H/d8ZZgJ1pMU+Ng0yqQVqGbiRWOFCak2NTRGdCAf3k
	JgdNFe++7IOpHx/Y/ZrBaqx6C3qyXxjZhd+/7cdHNo6xTnnkJ4Nr8oashOVAICYx5TjxJ4TsglX
	eJbP0oYqrtA8fhitFyS6iCxHA26EEPhX95XToR9SjrclUUsPeWzQy5uOSHzVyGH4Wes+uOreYWg
	1/8jB8vGomsEVQbDAPCopZVsG2gfXhHTmYDCjj/NyBuLxpsD5f9wH6NpfzQOC3wXCQWlocyZcRP
	Qf0mMHhb2FWviiS1ng8va8KuTppVo5aUSkj7W1VR7nqe86vJTA/dAfu9goirzC87ZlCwqAi4T/D
	sYgpjvIDojSRsHcwkPjvULNpC9tblPWf4OSFJgus0C3JGXoOulOaFo9u4KVRQdP0YprAzvgu2Hf
	ebb3UsQoVVnXIpB/7CR4lbo+FwQ2o5N5mn1iOHIHx+uJ93e07rCOMVZPb5AiJIXuq7mgFPobZ7T
	yiBWiDyMcayeqK0zdX9ZjLfPSXU=
X-Received: by 2002:a17:907:96ab:b0:c49:b393:f1ab with SMTP id a640c23a62f3a-c55f3869a74mr301052866b.30.1797233241238;
        Sun, 13 Dec 2026 23:27:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601807377sm142505466b.78.2026.12.13.23.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:16 +0100
Message-ID: <20261214072718.2754386-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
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

Hi Jie,

On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> I have something similar, but completely clean room, not sure if
> disassembly is going to be a problem.

It is not a two-team clean room. I read the disassembly of wl.ko and
compared with register dumps of the running vendor driver. I did not
use vendor source code. If this is a problem for upstream, I want to
know it early, so maintainers please say so.

> Very big patch, recommend splitting it into:
>
> 1. pmb support
> 2. bcma support
> 3. small wifi driver.

Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
binding), and the driver as RFC with the DT nodes.

> - I have set of patches in
> https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869

I looked at them. We fix the same three things (revision >= 128, slave
port at 0, window translation), only the code is different. Mine also
resets the second master wrapper and pulses FGC for d11 rev 128-132,
the 802.11 core needs both here. Two bcma series for the same fix make
no sense. Do you plan to send yours to wireless-next soon? Then I can
rebase on yours and send only the wrapper and FGC parts on top.
Otherwise I send mine and Cc you. Which way do you prefer?

For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
so I keep the mainline one unless the pmdomain people want something
else.

> Naming wise, it doesn't use brcmutil and the structure looks very
> b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> change the name to b67 like b43?

Fine with me, I have no strong opinion. I keep brcmax for v2 and
rename/move it when Arend or Johannes say where it should go.

Thanks,
Wadim
