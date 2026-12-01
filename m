Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110715;
	b=hMNbh/8ISML397bDUIEuxzhZb0J/9v55DuRFB8GJGivrN7FEE/uHzYLbo33TFpwy3dXG
	 tkA1ATn2o/v89If/2LNjOSpXHi6qV+jEOBhbbPbdlzZNkOLTFf8BpEXR5uTzEZHNXKBVK
	 kpi8bEksm0whloERbYl73/jl63q6o65/JwtBJaio/fmR2RPMCoBJL9UnAhzm6fbqrRNy5
	 mqxZtg11Si9rtHi/qyBl5KfwpbAbHuaUf3ZJuHx0lGtVvhkEXWp8jDZB5Q5X0i+W+BapA
	 6cm/Lap1URTFyHwQD1uKrVxFWML9NXPIzDuyecqEACYhZVeypH2oMVaIisM9Zn/PaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110715;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=32VdYGfIOWk0GcWpPsmVZUjAlZd+TdaQenBABB7smoE=;
	b=kxRuxrrUvXU4vB2cfm7GYx/hM30gqJVwc+yWz3nx+2SazHQSYkITrlF1y1EL8qFkFvkR
	 d8YnUQvlOt838IVpCKzBG8furPLhRehuWnPtvIefkeVlca3ULGyilXzAYRveSqznTbeZE
	 1uGKMEGtGaxGaLISUEj+U5mzTycJLdu1Y3IJ9mhffjOdcrrT0tZ1M7mbhY1VZQ1NBf9RS
	 mKs5rbY7MkhvgfatQYcJE2Cd7fNc2Ukzg2GtIVgK7J1Xol899NIBFiREJu/N2lTOaryvD
	 sNVaakWySBhr23lD2g0MIYr5t7fnheBcxeywiTPotnCfbQ0nCYDiqwRnpnixDvj09Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGLyG7eX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59333606A327
	for <brcm80211@lists.linux.dev>; Tue,  1 Dec 2026 07:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGLyG7eX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADFBC1F0089A
	for <brcm80211@lists.linux.dev>; Tue,  1 Dec 2026 07:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110714;
	bh=32VdYGfIOWk0GcWpPsmVZUjAlZd+TdaQenBABB7smoE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KGLyG7eXb42VGBITTFFc7zU+G0nkHm9itVeSWi44mXEqo+tlj4AgfnyzVNC+769CN
	 9yngdXr15iT+A0vEkJCn6rveDyeIS2li5FckKGFuQ9a/X732CYX3gumhEA5EPp/ebD
	 +ar6yxcGp2G5nkHoLga5NdRJ0Q8vM6HDPMXcq00M0g8seAlsCOKSzcG8bELHAYJIBi
	 4ZnSyDtHovuD20PGlotZiz+769tLRqoCDTkhg2+tNFlQYZG68DRH11FCefGOSbfxYv
	 TLV3MhUCqC5rozG1JvvTw93mGAXo+bOXfuGhoXv9IsHG3o5PpTTSscJ/NnlPL9FzFw
	 nug9tLQ8sufVw==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso7025019e87.3
        for <brcm80211@lists.linux.dev>; Mon, 30 Nov 2026 23:38:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGAsHY84oBUK5MCPplfak2Imam4K20YEgW0e9hsDtKWaBVH+ITDyZSbVbFoCPDR8lM+0u+prjNcmR0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8imfu/LCmKOvPe2R4TEdThkWL/06y1R0Y+gOiL/iByi/ZZDfua
	A5E8FyPkoyvkYG6YE7XKj40UKRkJZPY+YnK4HNj6i+3rU00Z3nHFA9guN7Hhg/I7Tw2VQ/QeOas
	GudcdADHztyaGRiM0zk4mfTyesdlFum4=
X-Received: by 2002:a05:6512:6d0:b0:5c1:5bcc:befc with SMTP id
 2adb3069b0e04-5c1bc7fb293mr10185441e87.38.1796110713459; Mon, 30 Nov 2026
 23:38:33 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 08:38:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=mnvWW-r4i9HSCuxQ-KvXXvLL9cbekiup5MtxG44mzMQ@mail.gmail.com>
X-Gm-Features: Aa3M54qa-AWtLDGEa4QPAed8cOSMM2SgLMAczszMs8OaKpNRLNixPHNclOyYa5A
Message-ID: <CAD++jL=mnvWW-r4i9HSCuxQ-KvXXvLL9cbekiup5MtxG44mzMQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: pcie: Do not leak Apple
 board type strings
To: arina.kharlamova@mbzuai.ac.ae
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>, Hector Martin <marcan@marcan.st>, 
	=?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, Kalle Valo <kvalo@kernel.org>, 
	linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:56=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> brcmf_pcie_prepare_fw_request() builds the Apple board type strings with
> devm_kasprintf() on the PCI device. The function runs at probe, on every
> bus reset (firmware crash recovery or a write to the debugfs "reset"
> file) and on every resume that has to re-probe the chip.
> Each call adds up to five more strings to the devres list of the PCI
> device, and they are only freed when the driver is unbound.
>
> The strings only depend on the board settings, which come from DT,
> ACPI or DMI, and on the OTP data, so build them once with kasprintf(),
> keep them in brcmf_pciedev_info, and free them together with it.
>
> Fixes: 6bad3eeab6d3 ("wifi: brcmfmac: pcie: Perform firmware selection fo=
r Apple platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The patch looks good, makes the kernel a better place so:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
