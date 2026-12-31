Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689435;
	b=ufpQPi4ObcJbQVIs6JbedZmSy/fRTKpYz04Nb9P2zJ/TG/FXTZxYagPC1/u5PzkZfSDq
	 sG5ElOBy4oyI8E3pZYMg2qKc0v9VfOz3MzulysFr29bCZzlYu2U1aND8O/rqSFeuEv38O
	 kXf1xtzxGYvHeM3jTx2+UR0hdo+CPvfy8rkp5S6IWs3AWG2WGHwGQ+YiGv1mc7zSOTJnG
	 Kr11p0TscdF2Yp/xwErp0dqBjLm+KHGk8vCZEP198WQfJXg5cAt8mXhh1SIZilqZkHM/O
	 jA+3G182Ao7Ol9QRbs3eQBPfEAXbrV7K3TpcbcyfXSuJgl7yvXruMf18KfQ0zsZYHlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
	b=GiJCi/EVl2bzdDdHNtD52Btyx34eecUYfobc/x7qyN1BcMFpkn4gZzkViogwqUoGXHTF
	 NPQdm33w1h/WMYrXpBK0nmn7W4o8KlGdzZIHRvzhApgDYqey6kcbLBURIL1njZebEJHZY
	 E0nQZsQ9b4D2978pnHbhokTKLs1G3Ue5brO3RARY7RN44T1l3LAPlmq7bk7RO5LbCtCvv
	 joMK5SRWAtrTT4JFX4QOv2PiXVjg08P7rIMndG92wKCocLlcMTl+BtU977X8GbX+DfZrd
	 f+zQdISyg79gcdCBKI5bDau0tpZiRLHMKSwXhQ+nf+gewNpwNDjEe9B5UerJZ0dxwcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzDgyZ9E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC0B606A31F
	for <brcm80211@lists.linux.dev>; Thu, 31 Dec 2026 03:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzDgyZ9E
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso26756755e9.3
        for <brcm80211@lists.linux.dev>; Wed, 30 Dec 2026 19:57:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798689434; cv=none;
        d=google.com; s=arc-20260327;
        b=kDCJWRepoc2x08+9tvV3zZJ+Sc66DEChx+m8joIVy3YJbEEGcjCPUN1xHU8BfGzMcP
         xyqs/L9iHqCFXBo85oxCruXJ2tmRdmloL2nqZhPdnrev3376FHeCdCGVn3T3oVK9Zx9n
         iSbrvAAgouKYjWR0TjnoXM+kse+CgYHN5/EO+9bUeryFEQTv2LHeUoTB5/bZlCMOI/Cb
         nV4GJXIpVjhWlSYxZiq0MFa5a5IjyuFauo/70WKC39BJcYZqFFKfwQsNH7oZWw/ZO4z4
         NpTJOuwdAXbby9Jnt25dDqMNnGWkLKK+l2VOedG+3OCDFEqrBlHtbFCzKskJzFS+HGDB
         i3CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        fh=f/xNSXLzoawmvSnnJ4JwJ+MbtCpSHvxsRF+z/axyfdU=;
        b=VqIQjYpk5JGy3DIDK7PEzDKVG/44g7RdTljAqht3WmDC5x8y61hzzi5AuZwlkraBMM
         Kgi9Gh+WvbUlOAc9MHqLEwmmRPlWeeDJXLuY9q6sdXjjn8IvOEvrPy+DHS0Z/tBguVJe
         ulG49/y5LGhjD9xTIO8bBr33GHObRSJVpHEx+GKvpa3K92V3fjABpuoe+dhP03r1k1Z/
         S3d9gXsp6yRxRssAFZnmA5dqyXA0GrGPnVSNi/dtY2Gz69oMseSkdc0jaJmQM3IVN22y
         WKTJS4tLZhlpp+PBchh+MEAvuIv2TQ82SyMFtonpnx89KKKoJm57cDugqCIVP7KeV16i
         HUuw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798689434; x=1799294234; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        b=OzDgyZ9E8zxBgMuTTj32ueaMWfqkuvzrF0VeeMpm3cbBDSbzSyHmBfvNhxJA0UxOSR
         d8BrNRlM59sY4ox/E8O47tHe17N7R41NAz85/S6yPEWHvmn9sVtj81umVMePdMiQBQuX
         kvvo2q2r7d0/0I97Jzzqi6C25W4XqDAztbIplZceKV+8TpWok8SE4BBxA9txQLCwmPLr
         HLnT1NE4xHjik6FJlfNohTHooFisvWY0x3QjOfdqhP9K1I9gqlbf0n221p2GpWoadoCa
         sigKAv2q+Om26eeWo33unh7F3ztqMf+WBAjWtDf66zw8wBHrYyEqEw0oEaov8hZ2fyhc
         7Kjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798689434; x=1799294234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        b=cdvac2/OY6LIhyJoKhCMTDAvLL6WHcswL1oIaiLdk/WlB0lUxeQuOH4sKs5M1gyubV
         ySgUsnfFlDrkfYoywpfqTIRMGpvqR5koxgMmQkWGnFIdAIZGRhiMo2Qg9xUZM9IvcPwR
         oNxFUY/L1bHjJyOcCW34t0h3brLuxCGoSUvsqtpZTFU6V8wzdyEPKJuiJtoybPh1EYV6
         lpQaD/RpAB+BayHuGYL3wTn2hWXBHf/W8wfyKQX3cYAgoOWPtz7tr+0nu2ByK9MXARim
         LgwwXSGNZfIP1AQrjtQ05838o17ViETVrMPiCQwyr1xvXizcDvYsOO0pJOg0Hs/06N0d
         G4CA==
X-Forwarded-Encrypted: i=1; AL+hErHBBlKQ9XJ1uvx3SnCEs+j8ZHUu91jZTMagu0DpKb+XFCrhixVxoQbzTobbOy+EVdYe3vRJYJXS6tU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUUdUaa/GVvgcFsABVcyLp3/wTWDe49OldA5nvHG5WGS5b2yer
	ybCp+vbxE+TojDVDXO4SPbWbSdRM7NMFRHFE6AprLwgpLnaBfEuNQSlOMpqxo5/yQfxBQzXL8zA
	sY014GfFCoDSxCFTWJujAF7jyiFVD9Ys=
X-Gm-Gg: AZFdTZeZ/ApKuqyS4vQsZAyQ5MGO78sOiFUpndB8utV/69Ob2Z5yGPoREFwPsxV0il6
	2P70lzsGsddRSGSBbkg2JXty4JYj+Qk7FRe/LJHflS7N+wGnzUsj4YZf8PGqLyERC8iGsfeG8gQ
	9IdygGc/eJg+3oXLo+GDgj00Zb6k6rFA3PyQvoK9oME7MVt8OkX0kIdb0S4jeeLE3/LbDKuJyLI
	vA0ATd9YWxdwm2wwy3Nk/B4Vad7H5OHMJuldoaaZWvpv0jyTv+kbzaQ9QVayQQmbbZ608Ylyew+
	j5OWFkqW3NpuYvoGnEb0SAjqTzA/3DY6bcRUPgV/yI3oJ5gvMUJ6+dBZk01Ft7yGBm60OeazDpm
	gaOaqUs13GewDjy9xW/2XYanIYRyLLjXmPSrF5ZXNdUd/sU8cj+wccALGeVFcpC97UEqjufUszY
	CRquMnVbaRLblktzio
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id
 5b1f17b1804b1-4bdcf891513mr276722445e9.7.1798689433539; Wed, 30 Dec 2026
 19:57:13 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224080315.16715-1-nikitash.mariiaw@gmail.com> <ay0T78UUXkb-ddjF@devuan>
In-Reply-To: <ay0T78UUXkb-ddjF@devuan>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 30 Dec 2026 19:57:02 -0800
X-Gm-Features: Aa3M54qpXruJDnoAZ1S22-81x7S-eIutV9n8PpbFx9JNr5vGgXj2aXtuAkQLNRM
Message-ID: <CAPDEY+XNe=XxfFEJ=jx+_+Q0N-+ZUc+2omtTyZanF7H6EPvcQA@mail.gmail.com>
Subject: Re: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, 
	justinstitt@google.com, pkshih@realtek.com, alx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alejandro,

On Thu, Dec 24, 2026 at 4:47=E2=80=AFAM Alejandro Colomar
<alx+linux-hardening@kernel.org> wrote:
>
> Hi Mariia,
>
> > Date: 2026-12-24 00:03:14-0800
> > From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
> >
> > From: Bill Wendling <morbo@google.com>
> >
> [...]
> > -                     if (end !=3D '/') {
> > -                             strlcat(fwnames[j].path, "/",
> > -                                     BRCMF_FW_NAME_LEN);
> > -                     }
> > -             }
> > -             strlcat(fwnames[j].path, mapping_table[i].fw_base,
> > -                     BRCMF_FW_NAME_LEN);
> > -             strlcat(fwnames[j].path, fwnames[j].extension,
> > -                     BRCMF_FW_NAME_LEN);
> > +             snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", =
mp_path,
> > +                      (mp_path_len && end !=3D '/') ? "/" : "",
>
> I find positive logic slightly easier to follow on average than negative,
> and I think in this case it'd improve the code.  How about this?
>
>                         (mp_path_len && end =3D=3D '/') ? "" : "/",
>

Thanks for the suggestion! I think it would change the behavior when
mp_path_len is zero, as it would insert a leading '/' even when no
alternative firmware path is provided.
An equivalent alternative would be:

                          (!mp_path_len || end =3D=3D '/') ? "" : "/"

However, since Arend confirmed in the v2 review that the
implementation is equivalent to the original code, I think we could
keep the current expression.

> Sorry for not having seen this in v2!
>
>
> Have a lovely day!
> Alex


Happy holidays!

Best,
Mariia

>
> > +                      mapping_table[i].fw_base, fwnames[j].extension);
> >               fwreq->items[j].path =3D fwnames[j].path;
> >       }
> >
> >
> > base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
> > --
> > 2.43.0
> >
> >
>
> --
> <https://www.alejandro-colomar.es>
