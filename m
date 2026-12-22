Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.52.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931654;
	b=u3CCokMRnMive4mfHcc4+FvQQj2rlpK3sCLZT8rTX5pfoyutUNtlJuPC0QWKdlH1KmRu
	 TIuyM/o6cw29PLpaba2VfJaLfaoq4x8t3aT6AIQLlUDAD6/Zw2WNNw6T6PvfbLomxj4+i
	 fLFNVSbpqiS5Kl3312a6Ag+FwJm04Y+jVQH/F8i5rkLSR7iqLqzKCOu6Yetk4B41/zGqx
	 NSy8L84+TlcLNJgE8P6MGYpBTcV59ryva+q4SZeuXhWgo4BZz8TNs3KsZf9N4f1WhLMNy
	 Wn1kwuML/lg3Vv8iSGS9FutmH54HD/BV0uU5x13YJS95yOdaQTe4OJ9nCIJxKM7rB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931654;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=fBAZYce22ft41St+cxqer2A3zQriHLlvXkMLMe4np1M=;
	b=dzUwZBZQX/Y3hlO7w0v6laEMDITqooTv92SN3OTGndtvBPWsIeEKTFTkFauR73xpgfpl
	 +RH821H5GbKDuZ/VC8/twf3KPHVuVpVGbeqOjww/2sQCsc5pCdjWNaMhyPquJXZ9lR/T0
	 LKDmSKslTKY3zIY7uOzFlp9iAZEoG5hm99RVjede30kyxwTpzze5nPI3QSqmvi+ZiBK64
	 MDFVNv2hikSqQX3GctSe5gxCRjZpnEasSpRDqgdtfbw/0ZeX28+GrA+qntm6pfvhgJtys
	 m4a5YlHSD6ShUoEpDgjGchbos5guvZgm3n44Rp0qYqDu8ojwZNyxLQXwrAmQhEMca8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Mkts6JLX;
	arc=none smtp.remote-ip=217.10.52.204
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9B5606A333
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 09:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Mkts6JLX
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797931654; x=1829467654;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fBAZYce22ft41St+cxqer2A3zQriHLlvXkMLMe4np1M=;
  b=Mkts6JLXPXhx5KpeLdV16ct+SQT7hgLx4YR3nSWtFIGFadIs1DAQOmgK
   H96Kl/oDo9uv4JgI8FisuWtW0WbfKEb/q/t/LXtIr+T/JOuh8zPyUvFh1
   1QCaqEgISxyo9wdjQ9BWrXBqo4FpiSKb33zFQl5GE6vrTiqkSqTxWzOl3
   A=;
X-CSE-ConnectionGUID: 5vv5q2TySUyDI59Mdlw3aA==
X-CSE-MsgGUID: ltpCaPw7QfazXI+yhFJApQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="123355503"
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="123355503"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 10:27:32 +0100
Received: from MUCSE809.infineon.com (172.23.29.35) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 10:27:31 +0100
Received: from ISCN5CG5251XQT.infineon.com (10.161.6.196) by
 MUCSE809.infineon.com (172.23.29.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:27:29 +0100
Date: Tue, 22 Dec 2026 17:27:20 +0800
From: HungTsung Huang <Jason.Huang2@infineon.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
CC: Johannes Berg <johannes@sipsolutions.net>,
	<linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>,
	<wlan-kernel-dev-list@infineon.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add CYW54591 SDIO support
Message-ID: <20261222092648.GA1507945@ISCN5CG5251XQT.infineon.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-ClientProxiedBy: MUCSE815.infineon.com (172.23.29.41) To
 MUCSE809.infineon.com (172.23.29.35)

On Wed, Dec 16, 2026 at 11:59:06AM +0100, Arend van Spriel wrote:
> Caution: This e-mail originated outside Infineon Technologies. Please be cautious when sharing information or opening attachments especially from unknown senders. Refer to our intranet guide<https://intranet-content.infineon.com/explore/aboutinfineon/rules/informationsecurity/ug/SocialEngineering/Pages/SocialEngineeringElements_en.aspx> to help you identify Phishing email.
Hi Arend,

A clarification to my previous reply: the team has since explained that
89459 corresponds to the CYW5459x commercial family, while 89359
corresponds to CYW4359. The intent is to use the commercial product names
in brcmfmac rather than the 89xxx names.

Therefore, my earlier statement that v2 would retain the 89359 identifier
was premature. We will revise v2 to remove both 89xxx names, while
preserving the numeric device IDs and keeping distinct IDs separate.

Sorry for the confusion, and thanks for the review.

Regards,
Jason
