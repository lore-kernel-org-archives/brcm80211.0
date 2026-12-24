Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798090906;
	b=PRwb2LlVnoi3s2CXo3LWVqGpaIDyHJ5ac15zqz3+rgf7AsyreemAPvcQuEX6pUyD1Lv4
	 WYPtRz8CWIfKU1hBe8ync65205HkI2bqT8B6MlHFNtw7TONk0gfmnCyc/QK49jUilIdwT
	 BJRr2WhT/fPDG1UzLjD/ROLXhkl1UoZtwvp1ESzTS9EXuDmrxDfHMQAeiPW3wuLigeTw4
	 enjhlgLuWj2XIFAp7sfv4QT4r4ifdBi3hHaln4MavS9wxryAYCkV9lXAv4cMdtxJ65/2E
	 Au6F9EeEPtSUW+j6lElZ9WvXxlm+OglkHzW4pN46bPA0p8djIBcUIIhMXTEPnRkDO0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
	b=noZuFkKcjPfszkVCWlTTUqDWMacyGCMs79H3XuJEniZuik7L7qUk68THwXpR1CNVxZxz
	 7ltcRH048Kkb/S23XvWVgsPcr4Gcn8x3YHNBdA0dU2mh21yY44HTYEx/X2WWvpkL9vJn5
	 Ly8TTXlh5LO7bmZ4wOWlRIp8ZKoUPihK3S/q0ue573sbfKonWOEyqjLR3noXt0YDpr95m
	 OivS+0TYUQRraKMYLi14DFOQHYHJQEvLSWVRtiwIuzQxA5vSIK6Zz6BrS3yyRwyTwMx7z
	 onl/GzravO3NwMAZMSTEsgyqX9uvjF2F+wjaJRI6sJtY8uaDGx2qhCDkaHZF6Nemmzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9FzvNjU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE7E606A31F
	for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 05:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9FzvNjU
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1932333f8f.0
        for <brcm80211@lists.linux.dev>; Wed, 23 Dec 2026 21:41:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798090904; cv=none;
        d=google.com; s=arc-20260327;
        b=nsXpd1dIvsbtj8vh1LRSNHWqNBPNvGHMxnxw8OSiJ9fS8Fy4v+M6zaupK2YpUq4ATG
         6IRS1Z0FPZhfeXn8clFSbhIQ/mZtaLWusbUa4iTu9BIIoDqlUYaq/bcVa7Y5DFJzPYWR
         6Czeb+FaBuTbFJwp0qL14/plOmRt+uRIaFUOqnqnVgtGfakeJWZldsjWV2dbj+R0rfG1
         B7Henvz4GRp/zdg8PAX2yX761HVdgS+nxpejBJ6sx7gSvRPDZL56hbRvNdcjIWDWALo+
         kk75YSiBdfy2VlGtEupy7lOgxMFwEWjyxFNs7IjUKMEPlp52FVf8jYZMLbIWSzHAGhot
         +OsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        fh=ZRP8poJY9h6Uoku3VTHaFuu6HpyASJJyIkTOaE9qOGY=;
        b=NuGaXGHq+wfloE0k2IulIZPwNypl4cBEhbJQSGISMu4Kuvp2rIEM9BtLxx4ukRo9Kd
         F1lzzKjSc8bBFNsXaJdCPLaIJTMPL/NMwmQEaQGT9XoPQmGh+qfGfnOfg2VIL+L3XXyz
         X8oi8ecAFFrVMug1dADfzDBaPyWz1gU/3YaQ08N+jJJOrPbxcd5F25lZLa2hiaG0puVY
         I7npluReu8k47BrN1S5xHxWrlTeQ3FI6a8gcNoTbQF7KojNfDWCmwFzj6vqfES1vUwu8
         YC5KsRuuKNLiWYSEwi6HTTh7/8fmNEvi9H0x5IZ9g4kkzhCVXkCQgugCPQUIO27Cxa+W
         B/bw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090904; x=1798695704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        b=y9FzvNjUchW/kIpOqs+lf8EaSwyYbL82naotHNdm1xRJd6XhqHFlklwTsPn059YFa8
         //c1c56/LIskwf5R2t+PxXknpNnc19JWA2U8ReD031C+jkaUd2ifddj+z/0qJchihuXn
         M0FPVSl8tVyF6AyYk4aLUEYl2yWa0XPDn13XHfJgjm9wPoa+g0WGwtX/3+j8zot0BgdE
         9R9JC8zoWRcpsbOc5DhpL/W5d4DiW28uXIlqZwUAR0Ljo/Ltb/rKRWPrFm8W5xQmbDmX
         ZbAmSrQSdamjiaRTAqzBiTZ4KE669c5S/KD2ODrj98yNZle1gDvwyiXjQz13gu/izWY6
         P6SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090904; x=1798695704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        b=RBsEPDdSthTdapXXs68Czu3pU9144HRE9fF5Z4MwNbfmGO2Zbyg+fXPGBPPTCFlIll
         CBdX+0bM2PqIgz2oQrtv+J66wXLInYizFcJ/k2kTyWkW8RTIk6oQTBpDV1DphJVeuHPB
         EopSPBpKhjkz+rvPZimrf7LJ3aFTwTxNvuGP55x1CVhuj05lwtBH3ZggAthuhuoo15U2
         de1chbAz2k1PGJHOqtr+3lp6pl6f86MMjWPxNHbvD1SEjMft3PXSfDe5tVvKjrtt6Rlt
         5z/HPseIDTiyQiM/LmP4CphuWvoBphh6irI0Y1etgK9ySlUKmSFWgYdOX62Y4G4b3TDR
         JETA==
X-Forwarded-Encrypted: i=1; AL+hErE0u3KVrSM0sSZ0xisJfIE6vkjKan9tH+5sdf+XHLIR2rx7ipyrm3ar2BdzIfVI2LbPzLRCCux0BQY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGd4LJY7bP/Hhki+lupM+G7UDSKEelJczWyjNur0Dakyinh4YsP
	zpoPjROx30anag+2gNacsT14cdZpZ+1UBLWLtrIKNjJA4fEhLInv+lbcio2t0SFZGXTFeLqpMyr
	cIAsFRwHhTQ1j17EFpQpZ0lhFEwUuKoY=
X-Gm-Gg: AZFdTZcVUP7dC0fEz3CpmgFiYTYMT9hPdxv233yw53/V6Pp/BD/w2+tcWHVtK1EgnNn
	QAbmx2ZmTj0DQc7s4Sfft+Sxwi/jxwKDj3Y7R383CMb60COlQ3Pbyp+Ry5+E64n5Xf02RE5VXKu
	mcKH/AdJwQ4GmXhdnS5ZGlj4P09ifOTb7PcZ7EB4G8Io8CaHb1wYUDLrNaAtWFUB6q0uf5O+Oa1
	aivvuv8b1sWEHryL6Ibc5SVXEHOUFVeTifLdsuXzlHejgnefdQObQuLVXtYMOYP7TXytBc9B9Jo
	rpJT0DYE56REVVPDi/xRMFs7sNGph/+wws648F3dwO+PNZ8ikICODSo69COi5Fa+mOjcOB2RV2C
	+YJHF/njIc7er2jjq12LSZv5jFIhvDUaj4vnDU0vse2jquYDv+idNFGXZ/w2yW34HmXsc3/PNfV
	mRlJoelcesjkFkgeap
X-Received: by 2002:a05:6000:2381:b0:4ed:fd2c:fe06 with SMTP id
 ffacd0b85a97d-4effb7a6177mr13693252f8f.6.1798090904296; Wed, 23 Dec 2026
 21:41:44 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com> <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 23 Dec 2026 21:41:33 -0800
X-Gm-Features: Aa3M54pl5HNmpWlgL8isSIItDK9nR3MTg3NfARI_cTyQikIcKpCydg4J8In17tA
Message-ID: <CAPDEY+Vt6E_2TO=uufnt557_yFZViaJUPKQApAQMbrXgMVQG8Q@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-hardening@vger.kernel.org, 
	Bill Wendling <morbo@google.com>, Kees Cook <kees@kernel.org>, 
	Justin Stitt <justinstitt@google.com>, Ping-Ke Shih <pkshih@realtek.com>, 
	Alejandro Colomar <alx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:43=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 11 Dec 2026 23:19:10 -0800, Mariia Nikitash wrote:
> > In preparation for removing the deprecated strlcat() API[1], format the
> > complete firmware path in a single snprintf() call.
>
> The v1 code concern is addressed and the implementation is equivalent. I
> agree with Alejandro's comment that the commit message should explain the
> removed conditional: an empty mp_path emits no prefix, while mp_path_len
> controls whether the separator is inserted. Please add that explanation.
>
> The generated-content note identifies CodeMender and the part it produced=
,
> but it should also summarize the prompt and state how the result was test=
ed.
>



Hi!

Thanks for the feedback! I'll update the commit message. And in the v3
changelog I'll summarize CodeMender's task and tooling based on the
original submission and add the testing I did.

Best,
Mariia


> Regards,
> Arend
