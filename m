Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223037;
	b=i95UtbDK17uMrE/EIFd7D5KVk1037Dc2a0vI8N2rPjLhdbTVx1p1YZJxjYW0Fg1NnzEr
	 GLqWepDPhlVF/NYjbDR1OG9A042pMN26QfjxYAL0vTuZ81gumPnlq70jCn6DOs+dq9CSv
	 1FI60bDY5non2GbB4CEqwYwTAoOdBdAhkDd8m5XC9A4C9H02wmkZRGpfBxSuK2IajLP8T
	 IAhxrC4l0Lwx7Gq7qO00anvUCSV73DcvUfnq13mrelx1tBWgwA6tpMlx0LEFexPUV8HJR
	 LXKzmlKKxpLn7mh/JuIAFGpGoY8dyVW7rP9w+mirX80wSTKaRm9vfLKdUjlTYOBsRjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223037;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CPMYgjr/80NBBJFAWwySV7pbXICkf1DPnlZt700ESaQ=;
	b=V9Z4e8rrbsvtVRJchz6YE2uMaUMQ1U3uNTV0KLvbUzlmKgzwRi1sGbTN5PgdSXAfYQ2x
	 0PUrrESYAinZ+rEamWcDjxCaVsIzoj2RC9HAjenhowrUX+FM86v3QZxVc1IOV3XWhrjQZ
	 xRoXCB80QOZU5J9ohkqP7WaGv4NcfxFCYFT+LRK2BII05+047xh98TdeC5QeOzMbrFJTt
	 Kqg76uguK00/rMKwCJbAJ5ECtpqD1b3/G9X1jJTZsukFTlNmblXh+zq1lw5yfxm3Ltye8
	 2o42BPWgRaWoIH6F+d6+BmCAoGONMF2vL16/68yvSSrY2RiEubfcBWiSbweCLmvkBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=MzjbPC6v;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526B7606A31A
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 18:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=MzjbPC6v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798223034; x=1798482234;
	bh=CPMYgjr/80NBBJFAWwySV7pbXICkf1DPnlZt700ESaQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=MzjbPC6vRscKAFqoOSWW8zpaa+H0dWv7aV9r2ks6LtE9VlY9LQuhVJa9SvsC4Uynf
	 QXr+OWb3Qqb2tHlF9r1iqqwPPm6ymQ/crut4UKvKxgGZak5GZSetUc019amzriD/EI
	 toa9VsEbUmk9bNHqQp2Ax6m4DhWf9UaeAnVv9LtI/1zcP56WhJHodRxpYjrSgFv61w
	 LJ+aMsTJUNUoO8gIVu+tLvJWo4//O/dNFwPqjmkZxGCPpalNzymQvQS2AH413KbLzk
	 9sit0kYhAF3GqGnLboxgxYAVlAFoMge95jseEcNHyHr06MegCddshIhAV5R+wHPZt1
	 GkpfsQlx8qKYw==
Date: Fri, 25 Dec 2026 18:23:50 +0000
To: linux-wireless@vger.kernel.org
From: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
Cc: arend.vanspriel@broadcom.com, brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, jc@kynesim.co.uk
Subject: Re: [PATCH] wifi: brcmfmac: reset dongle on repeated dcmd timeouts
Message-ID: <179822302707.87467.4656691703920747823.robin.cohenselmon@protonmail.com>
In-Reply-To: <20261225181825.86423-1-robin.cohenselmon@protonmail.com>
References: <20261225181825.86423-1-robin.cohenselmon@protonmail.com>
Feedback-ID: 36477489:user:proton
X-Pm-Message-ID: 77cb571f912299880c3bf632754da562c06640e0
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The 18:18 UTC message supersedes my earlier send (17:11 UTC), which
had whitespace-corrupted context lines and would not apply with "git am".
Please review the 18:18 UTC message:

https://lore.kernel.org/linux-wireless/20261225181825.86423-1-robin.cohense=
lmon@protonmail.com/

Apologies for the duplicate.

Robin Cohen-Selmon

