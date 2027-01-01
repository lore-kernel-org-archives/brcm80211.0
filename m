Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798829517;
	b=nd8L5HXVdXIFZK1J9o217sd0SZ/zB+yNxcltJLp1GLYw8vEvH1kVPHJvTMwqLJnhdSli
	 /lwV1U5hlWVC07Z7c1MS4eam6wyYmaJaDCx1cXu+S8Ill25hGOunM/P2IJeeuNcC+TSwu
	 uOfm/zYcHELQl9I8Iw41I8IAW7mWid8OdVX5KMqac5gPclMhpvbolYpgGjBzsRfkzvKow
	 24ZQklMznr0NHCu1AOXi9u/sR5jAH0kg8KOIykZA79KH8SrEeD8NltkGsP0fJ11cg70VZ
	 ptkJFAx4c/xVh5CcQx0nbvT+x4vhi6/pWN5yqDEmV6ba28m1720yjxXqgRxKkLmM2/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
	b=WE6tz7LxTvi9HUhWB+Y7tKgxLekZ7BX+fmwu91YMEnDL9B/VyANrgSKtugbSOSWgYw/n
	 x9LEkXBwYphIz4kX4DU5cLAEKm2hmZKTqK7+UyxD2seiayfLZ+zHN9APNijurlUBSK84h
	 ycBPU+Kn4blob/XEpFTLPdQAvIYWnApj3HIn1wo5xWegxbLqh74GroE9V9eUS9GGsKxBt
	 TURXWpcCQuztRsi6K/jPYp/Y0Qj8o0IARNA2cYWP/c2hcjloOAwfrk0gY2dnMoVE0pnb3
	 MZ+gBcL/u71TLrrPtO5Iku2uzbObJY4+lBqmavXtk90wySSqKcyGcwKJPdGJ3Ltn92g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ea25IFUx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E59606A31F
	for <brcm80211@lists.linux.dev>; Fri,  1 Jan 2027 18:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ea25IFUx
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95284f2cf2aso914435185a.1
        for <brcm80211@lists.linux.dev>; Fri, 01 Jan 2027 10:51:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798829516; cv=none;
        d=google.com; s=arc-20260327;
        b=U6K0mVs6mhymyGr4x3sV9Beo2LjRaaTJRuj5S3exZDt4CsaDBWot3Zvrx9yp+zvwSN
         pmT7B+P2T+k+Lqkr4it4cXWxWVd4GRDnAh2pUrkqmxflA7cCquVpTYKt/jE6OIukLIWe
         c1N72HlOl6Kfaz7X3EpgsPqgyNzxrDUjVlKpJVoYcbGt7pZFXGeNq/7my+y7NZu3eJc9
         1uC9PuzKAnMu3HBNKetT+T06DJ8DZR1csVWq6lhHjSO99KiWFpPhWOcVA6eb41FXnxIC
         zS05hgHBNBl9eTqzZIu8sdsVh6ttezti3IExEZzjF1ajX0N37oG4Q61e7wMwQj3AFNqA
         EAPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
        fh=hICPjVdffMK06qi2D++U9LPmH+tcHd9Q6f+NSox1VmI=;
        b=lC+1vg050I25wotkQVJaEdOQaqiR+KDNgC94VYE5EeE2Wi0V6Jq+ePzQrKQCp/dapU
         WWyE6hn5/A7ZqCBDcNhOhAwYR4QxxBdcAPGMNDx424QJXYu96abbrGleJrdow3A28ekY
         UE1VvkwaB50VW/sqkCu5Yy/14HNUvZdhQD4wauNW6tbv0bru2A5N8hEJsA5gWI8KztWt
         WSO40M7uVF0YmbXjq3cxTV5hYtZbsClwlNhnx4g8TN7RcR89l5B4hPiEGBvEvSxFbjaY
         D0KR964ugW+zkLG70Feb7dqEDlwIorwd2s9fYuQGzHPz2u2VIuLyGFSaBC7ShXbRB6N2
         H8zA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829516; x=1799434316; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
        b=Ea25IFUxmSjqbfikzssqFh416wJ1iuOwiUzIcy55dMsceQnBHHduhdeoHkG5Ac/sGA
         CEppHcqhHONlkml1GnCUBXpBVmVj4vwR0duWY2KEsUS/4RFvD6HtZX4v1hrOn9Lyn/p3
         FGkD6PSl3oyhCFGUFn90wg7+P5vOEBuKBxtZOeyvu7NdQHfhqfdHOYE7ZePTi4emvB76
         oHTO9GM7tcuzGDi+YafxKMGdxCpalEg0I+tHvqKs60tXArjZJhju7mtWgrJmlc+br+in
         dnz/h0RSN/8V2ggcACmfJzfgnBWxp7VhOk++/oQncNy4gokDtHil3fDMH+lu6wc1XWvy
         /qhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829516; x=1799434316;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
        b=zEemfeMvYnYmVdzu51HRbmYi8own8AaIp87cLeKI7r/Hndmjhh4tj1rEwSD7P71+4d
         +8UlfbnrkYqwFzud52Y4w/prehqXqA1at8RKLBv5vJEpBVdQAI8SnQDWbOI66rpwDnHb
         YIlj3fWL/cZeJ1c16f6/Y9Hn/kZ+OTPKKkFuCki/gJmkE+NeVK7QdTCC2ubhj3nnnAZ4
         aSp+BnDk8iMKiN8CEI5d3hwyvTrkq87J7gCgkuCH6yQRLBZpsgCiz+seIgBjISxrsgGo
         JDHNDmfOPA2x+WMpcc86RwGjy51ns4oatTWUDRGLZOPj0n26/bga+uTtdsdiQvpKyDcc
         6FcQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Vv4cT73CwaNnpzpqbMHF2hai27Jo1VOqmQdrAgWAAfKpJo4Z+5Ytx6agylTrR0RQHJ7qL8Fo2iE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHOoW9shBRmdKt1VaxlARZn6mMGFO72QPYUOM5dYkX4LbQdXqxI
	MK0l1ZQ1nICIS3Q/Y5qknyCPYC+Slajye4gP5ogeNdULsCVbjLe8HVhh1p9vtz9JOVjaK5kI5nj
	8JQEJQklQtk4rkkS5Fqle1wA4qAKchC4vMd4bqOQ=
X-Gm-Gg: AZFdTZdm9wf9PtAjKuMFvk6YdwV301F75S8p4+Pv7cUlwdA/zMpuPtk5I/n+kEUsEoN
	nscGmo44BmHzIPqehuokqbEeDQDANgRz19rcFciyMwOWHZ34HS5n1UPqwlYFPFSCASdPjVZ1Yl4
	90KGZ0oD6gRUFJ96VA9HLwvGuQRPMUCeWHuU19xukzAxB3/30T6W/s8H3G/7gx+vDkYq7MV9I6R
	VJotASBir68x/lQ7wjCkldcoVhdvmtqktYVCdemnEnxaeLu6fbuOeikD2PxmxWETsXk6GBPeeR7
	eYeWRC1Mu0rBh9Fzsk+S9s2T/INm0ZmQhTHKevzaHkWCPCe3oRTut3gy44uIFYA3bbwwIrPrRCw
	BNyi4X6h2OLdoa5OnSIEQDh6+6xRO91PIY6YQdxV9qTyEeoxwKQ+WRWJm/Qtr1nr/PpR37xOiG+
	xJGVXbW+qpML4eEQMtNxbIDMFGVQtNEQBTO/ZXTIdcz814t3e6E/Lso5Mk5m7MmgNDwQuFq9RBF
	MpuCwPzY5iu+uLP9/pBG4KClM0QRIvHYrI=
X-Received: by 2002:a05:620a:4623:b0:94a:4944:dbfd with SMTP id
 af79cd13be357-9562c5d205emr6674945785a.43.1798829515797; Fri, 01 Jan 2027
 10:51:55 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Damian <lempickid@gmail.com>
Date: Fri, 1 Jan 2027 19:51:44 +0100
X-Gm-Features: Aa3M54pCbbNsdMoMI7czWGP3b5yu6A4yPVNVB0_MSgZ6MlDN2Txt1K7AuP2NeVE
Message-ID: <CAE=1M64NfFKe1MvaTiW8+16B9D48fsr43GV+mkSuyxvPneU1tw@mail.gmail.com>
Subject: [BUG] wifi: brcmfmac: interface teardown UAFs in fweh, msgbuf IRQ,
 and brcmf_add_if
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"

Hi brcmfmac maintainers,

I am reporting three interface-lifetime bugs (use-after-free and NULL
pointer dereference) in drivers/net/wireless/broadcom/brcm80211/brcmfmac
found during AI-assisted code review and verified against live mainline
source. Per Documentation/process/security-bugs.rst, this is reported
publicly with no embargo.

Affected commit:
  torvalds/linux master 4282ca8931bb8199f569bb2bb46752b22b6b31f4

Affected locations (drivers/net/wireless/broadcom/brcm80211/brcmfmac/):
  1. fweh.c:183-193, 261-320; p2p.c:2438-2455; core.c:962-993, 1541-1547
  2. pcie.c:1112, 1154-1155; msgbuf.c:957, 968, 1200-1210, 1250, 1262;
     cfg80211.c:967-979; core.c:962-993
  3. core.c:881-906

Triggering conditions:
  Active brcmfmac device (PCIe msgbuf for issue 2; any transport for
  issues 1 and 3) with concurrent nl80211/P2P interface teardown and
  firmware events (unsolicited BRCMF_E_IF_DEL, duplicate BRCMF_E_IF_ADD,
  or normal TX/RX/event IRQ completions during VIF removal). Under
  Documentation/process/threat-model.rst, firmware-triggered cases are
  regular driver bugs, while concurrent P2P/VIF teardown vs IRQ/event
  worker races can occur during normal operation.

1. fweh event worker ifp UAF and P2P double-unregister UAF
----------------------------------------------------------
Root cause:
  brcmf_fweh_event_worker() (fweh.c:261) runs on a preemptible workqueue
  without holding RTNL or wiphy_lock.
  - In brcmf_fweh_handle_if_event() (fweh.c:186-192), upstream performs
    no drvr->iflist[bsscfgidx] == ifp validation at all: after
    brcmf_fweh_call_event_handler() returns, it checks
    armed = brcmf_cfg80211_vif_event_armed(drvr->config) and, if !armed,
    calls brcmf_remove_interface(ifp, false) -> unregister_netdev(),
    which blocks on rtnl_lock(). Concurrently, brcmf_p2p_del_vif()
    (p2p.c:2438-2445, holding RTNL) can time out waiting for
    BRCMF_E_IF_DEL and call brcmf_remove_interface(vif->ifp, true). Once
    RTNL is released, netdev_run_todo() frees ndev/ifp, and the waking
    fweh worker runs unregister_netdev() on freed memory.
  - Independently, fweh.c:314-319 reads drvr->iflist[emsg.bsscfgidx]
    without locking or refcounting and passes ifp to sleepable event
    handlers while concurrent VIF deletion frees ifp/ndev.

Suggested fix direction:
  - In fweh.c IF_DEL handling, take rtnl_lock() and
    wiphy_lock(drvr->wiphy), re-read drvr->iflist[bsscfgidx], and if it
    still matches ifp, call brcmf_remove_interface(ifp, true) (matching
    core.c:1541-1547; calling with locked = false under RTNL deadlocks
    in unregister_netdev()). Handle or refuse IF_DEL for bsscfgidx == 0
    (or guard rtnl_lock() in brcmf_del_if() with if (!locked)), because
    core.c:965 takes rtnl_lock() unconditionally for bsscfgidx == 0.
  - Reference-count ifp across brcmf_fweh_call_event_handler() so
    teardown does not flush the fweh worker while holding RTNL (which
    would deadlock against IF_DEL handling).

2. PCIe threaded IRQ iflist[]/mon_if UAF and mon_if ordering bug
----------------------------------------------------------------
Root cause:
  - brcmf_pcie_isr_thread() (pcie.c:1112) is registered via
    request_threaded_irq() (pcie.c:1154-1155), so it executes with BH
    enabled and preemption allowed. It reads brcmf_get_ifp() and
    msgbuf->drvr->mon_if (msgbuf.c:957, 968, 1200, 1250, 1262) without
    rcu_read_lock() and without teardown calling synchronize_irq().
  - In brcmf_del_if() (core.c:962-993), drvr->iflist[bsscfgidx] and
    drvr->if2bss[ifidx] are cleared at core.c:990-992 only AFTER
    brcmf_net_detach() / kfree(ifp), so adding rcu_read_lock() to
    readers alone would still leave the UAF open.
  - Similarly, brcmf_mon_del_vif() (cfg80211.c:974-976) calls
    brcmf_net_detach(ndev, true) (running synchronize_net()) BEFORE
    clearing cfg->pub->mon_if = NULL at line 976.

Suggested fix direction:
  - In brcmf_del_if() (core.c:962-993), clear drvr->iflist[bsscfgidx]
    (via rcu_assign_pointer()) and drvr->if2bss[ifidx] FIRST, wait for
    an RCU grace period (synchronize_rcu()/synchronize_net() or
    synchronize_irq()), and only then detach/free ifp/ndev.
  - In brcmf_mon_del_vif() (cfg80211.c:974-976), clear
    cfg->pub->mon_if = NULL before calling brcmf_net_detach(ndev, true).
  - Protect msgbuf.c iflist[]/mon_if lookups with rcu_read_lock() and
    rcu_dereference(); in brcmf_msgbuf_process_event() (msgbuf.c:1209),
    end rcu_read_lock() before calling brcmf_fweh_process_skb(...,
    GFP_KERNEL) (passing msgbuf->drvr) or switch to GFP_ATOMIC so a
    sleepable allocation never runs inside RCU.

3. Duplicate IF_ADD skips cleanup and NULL-derefs P2P_DEVICE
------------------------------------------------------------
Root cause:
  When drvr->iflist[bsscfgidx] is already populated, brcmf_add_if()
  (core.c:894-906) logs ifp->ndev->name without checking ifp->ndev !=
  NULL in both the ifidx != 0 branch (core.c:897) and the ifidx == 0
  branch (core.c:903), causing a NULL pointer dereference if the slot
  holds a non-netdev P2P_DEVICE. In the ifidx != 0 branch, calling bare
  brcmf_net_detach(ifp->ndev, false) (core.c:899) instead of
  brcmf_remove_interface() also frees ifp->vif while skipping protocol
  and p2p/btcoex VIF cleanup.

Suggested fix direction:
  Guard ifp->ndev == NULL before logging ifp->ndev->name in both
  branches (core.c:897 and core.c:903), and replace core.c:898-900 with
  brcmf_remove_interface(ifp, false).

Reproducer and patch status:
  Identified by static code analysis; not yet reproduced on hardware and
  no compiled/tested patch or Fixes: tag is attached yet. Trigger
  outlines can be shared privately with the maintainers on request.

Best regards,
Damian (kaczordodgers)
