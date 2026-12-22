Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.52.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930054;
	b=nPkEMcdQESat9qwUeqhnGqB3zzbb2zpP/djL2w3vUgnRJlVXk/ibYqIu2uSCGws8jRrl
	 wVmxI5sPDSxvUQb6kVkKGlHELVfotvE8qeZ50WDxpW4em4GRVeVzJYhRj1Y7xIgctGG7A
	 u6lPGvl5FlhCxQQI4F6YhNt0LewlDF8M4FLNZndGZmDgZ8hhl9Lzc0DM/5+LfZ5ayc1+T
	 sD49JwCLVV+431MCDeo8cVsy5C3ic4A+3zLrQHCuMR0iqkFqCf3A7XPgizVECKKmiWk0M
	 zQ18xBoWalfbiBfUbDMlUQXfo/v5ZqSXl+U/0ASyFpu24CSk39WHmPG0jPxdRQACIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930054;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Originating-IP:X-ClientProxiedBy;
	bh=nEik80oesVMd4G3hJ75mvsyPP1us6QwXhggba/kKKwU=;
	b=2q8rFiWfv7No5Uy8sleNOY9zuHfzn8y5zSl/TmwRFZ3M9e6ejfO429RjpeT+4oXQyCDa
	 UBUIwQJvmpC3UVu6ji5hQUOhtfEr8JGVCO2NoFLPNnNRH9KVKR4njVddiJawtdLONF8a/
	 5sgLP0kcbXDknH5Iak7AjtsJFrQaeHs0IATmY4pF2OQp9ci49yn/FItD7RDKPPaxm+8QY
	 FsEZ1gtNx7vA9ONCiW2CesLnI+OlUFUouAkNkCz0KFWEvopUB3caCD8BfjSN5Y/1g+jJw
	 s6jmFN1y9LG/6HInkxI838e2IoLzwnWgb0FOrLqYhLCwhV0Tw2oo/bBEOtxpyth1HXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=plvb1I6Y;
	arc=none smtp.remote-ip=217.10.52.204
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7511606A333
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 09:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7511606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=plvb1I6Y
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797930048; x=1829466048;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=nxvktDtccB87iAXs6Mz2oOId0o37drMmUzsWfeuwxFo=;
  b=plvb1I6Y8HgGQ2AFXgqalImr8pbs0Z61rSFjOsQu0ecMb0rkZrtfUYNj
   xMVfawlZDi0ulIQzQPHD5zDwJKOnzxKP4bup9lsDMMsgvuvhuB7n4S9h0
   WPuPBOERPZNjvfsy1xsYwvl0h3ROz7vthnBtd4GajO/hxEVpj3uGswbV8
   A=;
X-CSE-ConnectionGUID: OH0FcKMhRiySv7CzFb9yGw==
X-CSE-MsgGUID: tXx6DqwaT0+L77HmhcBZRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="123351312"
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="123351312"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE822.infineon.com) ([172.23.29.53])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 10:00:40 +0100
Received: from MUCSE809.infineon.com (172.23.29.35) by MUCSE822.infineon.com
 (172.23.29.53) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 10:00:39 +0100
Received: from ISCN5CG5251XQT.infineon.com (10.161.6.196) by
 MUCSE809.infineon.com (172.23.29.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:00:38 +0100
Date: Tue, 22 Dec 2026 17:00:31 +0800
From: HungTsung Huang <Jason.Huang2@infineon.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
CC: Johannes Berg <johannes@sipsolutions.net>,
	<linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>,
	<wlan-kernel-dev-list@infineon.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add CYW54591 SDIO support
Message-ID: <20261222090031.GA1506998@ISCN5CG5251XQT.infineon.com>
References: <20261209071033.3750004-1-Jason.Huang2@infineon.com>
 <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-ClientProxiedBy: MUCSE802.infineon.com (172.23.29.28) To
 MUCSE809.infineon.com (172.23.29.35)

On Wed, Dec 16, 2026 at 11:59:06AM +0100, Arend van Spriel wrote:
> Caution: This e-mail originated outside Infineon Technologies. Please be cautious when sharing information or opening attachments especially from unknown senders. Refer to our intranet guide<https://intranet-content.infineon.com/explore/aboutinfineon/rules/informationsecurity/ug/SocialEngineering/Pages/SocialEngineeringElements_en.aspx> to help you identify Phishing email.
> 
Hi Arend,
> 
> 
> The change renames the existing 89359 identifier to 89459; please
> explain that correction in the commit message.

I checked with the team, but we could not establish the reason for the original rename.
We will retain the existing  89359  identifier in v2, as the rename is not required to
add CYW54590/CYW54591/CYW54594 SDIO support.

> Checkpatch also reports that Ting-Ying Li's in-body From address uses
> cypress.com while the Signed-off-by uses infineon.com. Please make those
> consistent on a resend.

Will also make Ting-Ying Li's From and Signed-off-by addresses consistent in v2.
Thanks for the review.

Regards,
Jason
