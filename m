Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626862;
	b=lI491od27/mbxKCW7ZkZgoVwhbinmyyg5+UIKdOSJyHTeVAqE5EootK7LOSy5B6gUyvf
	 nZQoopeelJ6U9S12BBPHrd52YgaYyLRVkdhsG2GnNFuB+SQcAe/b1ep9dXZcUR9qJpP3H
	 FaaZD38Ay9//kor+5YKqzH/J54bMJZzYHJkw1Nbrd+PsnHtXe16hJci3roodHraetRWCf
	 miIL34nC7aowxWEUmCX3/Cw/ZUQsTxmT7kwAw4/a67x3WP7v+YxmO6jFelu8YNEt/ZLmk
	 g9PWbJWitUQh0TgEjUMlGETvI4NgUIF3Mh1Adszu70oeEuCiRkuR7ZCIJFCdgMij/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626862;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=vP4LWVfDUVdHQJmHQWDPsYWChmH9cHJ1srQVoW8c23k=;
	b=2ujElgwuKVL53fCRI/YxP5TVl/Lkj9BiCxC9GnoC7SPSqVK+y+L5FIT5R+Jq5uUXVxmB
	 5SXMXHq7mUW+NjYxB9en2LrB7DYZlrLICynedlHkEXQ7f8rFVR5IrVS7FeaOgrDDaMIRW
	 unSessjdL3bzcnbyEpuksOmbFkA49LpXmDkJzpaJLU2RzBiGFrnVhpAyFLZZcudu1a9E8
	 f8vVEtDJabyvwzFCCgzhVBnT5yd1TAtqHvQyhMlXsHyIGuADXt/M8s4OmR5KldYr462RM
	 Qzy3dTJsEPmTZvEKH8kX02jz/wq71zDSPgT33GvsS6BTO4jcd81Uf5pPYpuvgjOQDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q2KnltIK;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D6F606A32F
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 20:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q2KnltIK
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1483526a91.0
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:47:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626861; x=1798231661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vP4LWVfDUVdHQJmHQWDPsYWChmH9cHJ1srQVoW8c23k=;
        b=g0Z/2x5iLkr5ZyHTRHYsR78Xf6A0q78vscszxeeue3FjWp8kYJ7FYm0Ei6DNpJwNCs
         qgj+eVL1EtT2t4cnwQUA2sS6MRjabCpJzne4+PQW+K7ZxpaArW5ZuoGTXo24usOEgJYk
         Di9acUNOyAF7Y98oJxwinumzgcx0l9AKVvoFYAPfg3P1i9F4nMKQ+nV320XHWbnuytz9
         Dh3w0iYuhw7NKQLDhYxzYdr60JwPfoD+jIQVSPV9juQ8NA/VAiu6kEGZHn0VW0TkobUc
         gNeoRBYybkHBJG3kE9fEwWHPAlV/ARBMTqUM5kluLrzq0XQ+0wsux0MhoIW5cMY3XIXc
         Pn5Q==
X-Forwarded-Encrypted: i=1; AL+hErGSxiLOogu2pNW9XVAGP9oi0B2e1XOfsGClYzgBMqRakMsQv+0fSzVellRr2bPleiY0eUS6+HtTvr0=@lists.linux.dev
X-Gm-Message-State: AB4q+uH1gu0GNs8RmZDG1jYYt+7zZffj98anEpUUnCOH2OfE6cqckLSV
	N0/naFkw3vsDbny8zxBWHu6hHt0FzOitaqC9uuHFwVRNg/C2SOVIBvvuJwBBbQ2ZeVqO/y0BNEB
	wmCYYK2KSXO3ic8vypzNptMoYG+Equ/Yc+eRSsoNjTcXJ+95XdN0vfIu6OV0RBU9kYMXHHiFXf7
	F1DJuRwDimrzm370v8A3C6x6Wp3Hth+3qF1iOjuDIezoRT8XvIva+g94Lo9QITn8ZVUfXavEqIl
	a1ZJCQgv3hQylYRSSHVNw==
X-Gm-Gg: AZFdTZdH5mPSKOhw3/zZcbPPJGY/0pLyu8VGMDGZaYTQV3CLZCderLTaVd4zzrzUTed
	2UoFcMrvOpllJEg+Z3q2zwW86KDs9Ve+oOfbN+HmspO8RL+eCSShV4jmpf3gwVV4joAvO4nwf++
	ueDFMHq5+g9N6zyueBRsyZZRmD5n3DaW6WXC0zETl+NWELpygItErf8zoMAtDdmM6yUFhXJ9r+/
	jY7n78V/ajfNCVQYMgOePgNklwgqFkw3O7OzQKkZ6wS3RTzdgxzzIbFuCn/8TZkMFEhJVmDYYTJ
	s1HIlxlJfaAAAH6h3qvEgQ0PzcglrfE9aAZ6/kysub/5JFk+COFNPMdFS4tjYwpPqoFCyzstput
	cXXDM5UlxJJg2I6zxQBBpdD3UFYtXoTMHN3C13o8swXCrhb/q2i5JRKzMrTc+/7KYL/jZ5jn7DX
	NsOhUEuddtjKSRlMDa1DodXk5XHJxzTeugEjHKziXphDU6HiQ=
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b97029eb05mr5989377a91.49.1797626861246;
        Fri, 18 Dec 2026 12:47:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98db5fc4fsm702848a91.4.2026.12.18.12.47.40
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:47:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d44e2cebso32261706d6.2
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626860; x=1798231660; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vP4LWVfDUVdHQJmHQWDPsYWChmH9cHJ1srQVoW8c23k=;
        b=Q2KnltIKM74py/Zwq1i2We4qOKy1zATwKCZv0l0X27t/Y9yHFE1xDKGnx9iu8BkruY
         2lVFreJV2AkDu+cV78cJodKuL8SuwOychTjL/zxkCLq1AaF+K93+iAC35Nxl6E7YdbB6
         tKEoxJgbBAuly9y3cDGgg1lpeRc/CZEB3YyjU=
X-Forwarded-Encrypted: i=1; AL+hErERBSPNa3u+HI2sG/o3fHb0AljozS8EpsCAK2kFopDAZxTFzmRJiSVlwarATBoPHsHmWB+l0XiSN+o=@lists.linux.dev
X-Received: by 2002:a05:622a:ea0d:10b0:55d:13c7:c232 with SMTP id d75a77b69052e-56050af011bmr87428161cf.51.1797626859715;
        Fri, 18 Dec 2026 12:47:39 -0800 (PST)
X-Received: by 2002:a05:622a:ea0d:10b0:55d:13c7:c232 with SMTP id d75a77b69052e-56050af011bmr87427811cf.51.1797626859087;
        Fri, 18 Dec 2026 12:47:39 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8060sm78603681cf.3.2026.12.18.12.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:47:38 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Serhii Danyliuk <daniluk.devel@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH] wifi: brcmfmac: use country revision 1 for UA on BCM43602
Date: Fri, 18 Dec 2026 21:47:35 +0100
Message-ID: <20261218204735.2747480-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CADGqs8FbNM73Q8uMxLuWU_kfi6g17ahaOhkXoEkR8kKvrixnuA@mail.gmail.com>
References: <CADGqs8FbNM73Q8uMxLuWU_kfi6g17ahaOhkXoEkR8kKvrixnuA@mail.gmail.com>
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

On Thu, 10 Dec 2026 16:50:53 +0200, Serhii Danyliuk wrote:
> When the platform supplies no country mapping, request UA/1 on this
> chip.

The posted diff has been line-wrapped, including its `diff --git` header and
function context, so it cannot be applied. Please consider using git
send-email for future submissions to make life easier for you ;-)

Country revisions are normally selected for a specific board based on the
radio front-end used by that board. The fact that UA/1 appears to work on the
tested Apple subsystem does not establish that its transmit-power limits are
correct, even for that subsystem, and certainly not for every BCM43602 board.

Before proposing this as a formal patch rather than an RFC, please establish
the correct board-specific revision from authoritative radio-front-end/regulatory
data and verify that the resulting output power remains within the applicable
limits. I cannot acknowledge a chip-wide mapping based only on successful
pings.

Regards,
Arend
