Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689218;
	b=JiE5QwM+zYGYvR6seDWaSMFQAbp38K+FXw/8m5c7IFMp8H12tKnH1aT3uEk4MD5Dmjcn
	 Ebo6xm0jOE08q5aBMGfCyaefH9fDl2FYDGVVN9n2CyguUeduFZLWVcN8xNgeTSMoVL4Da
	 O0TPnbSrZ4kaQV8gZNhsYEaF79tJ/lQyeM+twv/9WQPb8qozv6alAPtl6Hc6MwTxfvRT4
	 JHMw9+9v2D6BhuTD1Q3dTUjJfWgPiRxUrZ/GUHMMA8sA8FUhWTvW195xd+rqztAg0BHqU
	 zZzxwRYb8FeA/lOMDkaOn0x1Y6qYymTxKr57GRsbzI6MJ/4gCA6HvFfX2niNmrqK1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689218;
	h=DMARC-Filter:Received:DKIM-Signature:From:Message-ID:Subject:To:Cc:
	 Date:MIME-Version:Content-Type:X-MBO-RS-META:X-MBO-RS-ID;
	bh=a3hj1LvFlCyIqeDHTQi+WDlePQZmN2R44DCRDlD0R8M=;
	b=xe3MD7QKpMELsf31jIAKIseEgdlUk4mYUV6+f0uCa6HFm4IK611GcOQJcPHuaOMujWsb
	 pDdmy15U7aTuyRUifqkgoWqWak5Q3icNzukJir102rnReSyjS753scXzjAF2ObSfw1whf
	 h375KAdJD1T2TxKv57jxr4OwERdCm0oIfwu7jWuJhSbHDRByjXukgcYO1kwSAIZfln9aU
	 X7gZkNhWVXebw/0+mzQlpoLJpvgwTeptFgp9O9FJ4obfoZNDsUB9pD9zXDx8RKgOzafy8
	 ZVm9cL/Z0hY7jxfIX6uHFcMlgpgWEdZnDLLhohE2iz8ogAN/6jh9DIhYf/4+saJUkfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=tOoJB3Ly;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC31606A32F
	for <brcm80211@lists.linux.dev>; Sat, 19 Dec 2026 14:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=tOoJB3Ly
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4js5tK2wXdzKqS8;
	Sat, 19 Dec 2026 15:06:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797689209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=a3hj1LvFlCyIqeDHTQi+WDlePQZmN2R44DCRDlD0R8M=;
	b=tOoJB3Ly9aFy7HCRSoRCmQX3jp/G5V1XpPFGpSNZQ2t4jjfgiBV3GD3d7wbhsHNQFfKr1b
	MZf7vdGXbnG2PKMUwE0GUP5sg68m9oFlNIHHafyG79Z/5HfNVx5HSfflcS1xBUxlLLWU94
	h5oVGt2SzZRsmcNwTEQ6tUSITwSbBGBe3DdjAlUk40vbBCyEf+ZAaMvorTRfuScsAAb/KD
	kCmGzypOU2nTkIkSiIgopKoFr3g8GlsRJjg2iIUm+Ewv2yGlQL0kIg1+zOWEelP3RUbsLc
	CAEWzCDJPS8zOVnQ7oF974aK+XtNGF9ipxnOogc+Xkq0E5HYm8awwM7Bw5rN+Q==
From: "Occam" <occam@mailbox.org>
Message-ID: <e169fd87-261c-4474-94fb-b1147195f5c7@mailbox.org>
Subject: =?us-ascii?Q?Re:_[PATCH_wireless-next_v3]_wifi:_brcmfmac:_pcie:?=
	=?us-ascii?Q?_restore_FEM_control_pin_mode_on_Apple_BCM43602?=
To: <dolph-in@yandex.ru>
Cc: <arend.vanspriel@broadcom.com>, <linux-wireless@vger.kernel.org>, 
	<brcm80211@lists.linux.dev>, <brcm80211-dev-list.pdl@broadcom.com>, 
	<angellindo@gmail.com>
Date: Sat, 19 Dec 2026 14:04:26 +0000
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="61e2f2de-4c20-43bb-8ff6-9f73ea2845cf"
X-MBO-RS-META: r3aaiegbbt4eocka5eia1xigjwzjxg5g
X-MBO-RS-ID: a52dd2c1bad0954a4e2

--61e2f2de-4c20-43bb-8ff6-9f73ea2845cf
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Sergey,

Thanks for the FEM fix. I backported the upstream change unchanged
(dab5da625c6c) to Fedora 45's 7.3.9-300.fc45.x86_64 on a
MacBookPro14,3 with BCM43602/2, PCI 14e4:43ba, Apple 106b:0173.

In 11 evaluable battery-powered Deep S3 cycles, the machine
reassociated to the same 5 GHz AP at 5580 MHz and reached its IPv4
gateway 4.90=E2=80=9311.81 s after the kernel's suspend-exit marker
(median 6.36 s). One additional cycle had no timely monitor
sample. In the one comparable historical unpatched run, the
machine fell back to 2.4 GHz, reached the gateway after about
205 s and did not return to that 5 GHz AP/channel within 10 min.

There is a separate awake-mode transport issue. The longer
pre-patch archive yielded 40 sustained multi-target IPv4 stalls
with association retained in 199.59 monitored hours with the
complete probe set (0.200/h). The short post-patch window had
three in 9.67 comparable hours (0.310/h), lasting at least
193, 206 and 331 s, corroborated by unanswered gateway probes
in the client capture. Before the patch, the disruptive cases
I noticed needed a module reload. After the patch I did not
notice these incidents. Two recovered without a logged
intervention and one ended with a NetworkManager activation
request, with no module reload logged for any of the three.
The awake issue remains unresolved. The short and unmatched
observation windows do not establish an effect of the FEM fix
on either the rate of stalls or how they clear.

Thanks again for the patch.

--61e2f2de-4c20-43bb-8ff6-9f73ea2845cf
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS7Iq0kiPIWsgkyLJJeVVR0Hme20gUCayaO6wAKCRBeVVR0Hme2
0jnaAQDl6tRfEKQGdKcJAKIYa1eP55vC9X1S98LAS2aM0/G+wwD/R9xrTo8KWMTb
5wO/r8Z1axroaSpPGGmxa3RIksbu1AU=
=g1et
-----END PGP SIGNATURE-----

--61e2f2de-4c20-43bb-8ff6-9f73ea2845cf--
