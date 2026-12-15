Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342014;
	b=ahziYMDkHztjGifMr8sSD5naE8Yn8APs7nNAAlfsaQBy2ATEk0XekUh7nI7Hhx8gY5aK
	 chBs+0ZCbYRpHe8Xvd+K7+rczRxSMm9YpfazUHimk2qF3P1ry0W7LC/in2fJDo4nhL9P+
	 tFmlxJ9HVKOzY31xYOTHcSRfoB7nRE2+5Y6kdl18dfNyUbWr2Sp87w9gjNoPthRQwbJzt
	 LihcUDLqr5p02KE6VUWoWXybX2a6fBswbTY1U60iJs6r8ie/t+cpeRFI8i6t8WRWODK2U
	 HggN1RzTM8FTdH490d0uGA1ERaQGWYx2OdiqdcKuEHugyX0LKD9p4x9WttPoiV6oWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
	 Message-Id:Date:Cc:To:X-Mailer;
	bh=56j3b6dLWzrgHAgFE9Yy6dieRPdza9HEGBxQ+tRtNAw=;
	b=kidG6mShegv2/+/TEZYLI1r60bPsjypsM6zKoZwVj3ELdZBF6J2vUHEtcOz+NS0hglOp
	 Kf5mxVA9EPfIWi0teRWcrGZczE+txDcTDzTk6oQlSH2YvdZ0glgT68hdzR32lJOZz+fBr
	 SX5z8AfkrmMfZUxxq9HuOejnh7v6K0Lk+mlfiDnuMHdWVI5W2xOT4ysDYcdzq73Edvo6X
	 5YmTqNnSyJ9bHclOs2id34oK7P3w8hWAG728nzT1evoPs4YW47s9zDRXBFJ5WoFLTO3Qw
	 qU+nmOhgbP+ZhLBqpRBqjoE2YSeRxVrxS9m7xplWBtkL0qa9IWNmDQnSugi0W917dJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Quunob2D;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F48606A32C
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F48606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Quunob2D
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56030093250so10467491cf.2
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342013; x=1797946813; darn=lists.linux.dev;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=56j3b6dLWzrgHAgFE9Yy6dieRPdza9HEGBxQ+tRtNAw=;
        b=Quunob2D5DU2+gf/Dcs1dLb8d3GmGEs0SbBkwAF3aIdoFmd+W4h0lcruoHXOs2FbQc
         hCSk2h+aTftnlPCPId6RvRRxvDLs9yGZWs/GuNz5M2bGK16YidyIQ+//akcfYi1FBrot
         6wAx2s4G+Ersgtqj1vvIm1fpDQMCbl987CRZL9Xf/7gBmU0sOwE4QPZOKLJ43hR1LbUi
         RvKOMaH5hqglvf+H5MaYO3wNqc5t73CmVNiMkehAUENsqPrbIbmsqdYrZtgyNEmSw2gb
         zBNxSi2H7IaE2PcKi/NjtAKcYTybnNBiob0MngHHn0ATFV47Amtb3pLf2ZlHKsdPuNk5
         tIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342013; x=1797946813;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56j3b6dLWzrgHAgFE9Yy6dieRPdza9HEGBxQ+tRtNAw=;
        b=Yi9eJpfMsPbdN4zwWXE0309JhY6F569IHd+FqbU86xzwsN+suki+qbYcaoxNbjcF1a
         ydNriFrin3/NCJk9pVNmy5BQms/yuNWbGKb5RPPpAiFKOveutPX2Bvznq4Reip8b09oW
         NltYv+bjVDObI/XskqnEfjaR7RwbZW5D9whZaYEa2LevFqi1D5icSN5JxB2Md/0zcklf
         jzBcdNvw5cX9j7zBqQ9Mu1nupsBh26pCL0FyTbc1/QPiQZa1MvSf3tVISkblGvGxM+dM
         N+dsUZAc9Vr0Mv1QG8whA1qUpM79sj2+T5BcX1fvrz0eEXOlz7Tx6+Y30ixJE290hcKM
         RaPg==
X-Forwarded-Encrypted: i=1; AL+hErGhkzIZM1rbxDEQncgnRuLgj3oIN0+64VGW4kldnQgx+2HAYgIx4PJ6COy3uPQAKsb2IkZKzTjTqPU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHzLmMXbgyKwYXfnVezpAaJn85F+ZY7wCaIH8JQCN/7afSLvbjH
	VHybxFxc72WaNjntQ7AlLfENkhNdPC7Sj29NfMHFvOXF/bONqOsXzXuC+q/zjq+H
X-Gm-Gg: AZFdTZc/eiKi6IyPFVwNZL/3W4krNyB8x+/nLjykYnfaGOjBuctAp8YDUoGTIJbhX9G
	1TvQCE+JZ1cdVfbajA7FheOQWCcaeOFNhPJoOFUEzjfqZER74lI0ts5xCpULf17nSbAHEMzdZJc
	eKRkBIcUf6V6EzoAPGNsjaIHYDwH40Yyc8WuW/TrnqEEcpmiyrT3gTm07GIXBF0L/WTE7N53OSj
	y8OwYHQmrS/JE7YepVvz1xY7wd06xPwFMvucBXIA0m2WxD2RxU5RqOXM7c5tAYA12zwBLL9RVbS
	ILQyfUsYfv3EOYZhy1o36zGdEswlSAj9Rz1lk70XUGsuhyQazpebyUUP2xpt8piZNI6unJFULkm
	Pqw5CVNEycKGaZ/DpowgCps3QwnMVzsdKQ1hwTGdOHMjiwd1KAQTaqxaUHvTcnlT6a3eDWQ94Gi
	oIMRkPFLhZ3ZMbtAhJXmIq6aYX9zd+AtskO1jl4t1zYqVwr1ELtAHkR0idyLffIK4GltAyHkxUo
	4Hp1D1dxbUIB6XM2eqB0rW+U2TXBaCmu8MJt7mmeEsy3mtBrCheBvnGqe9T5tFCOieKubCuddii
	AGAg7dTWUwcPHvB9nTzEq5xiDRDxUrT4Z3tjSZ1jgHtzzJIrdXjRyN3NRfHlEGNCJ0Uhc6feCxV
	MNxK8itGIuZt/JITQqmypHTBt0fs3B20S38HBvyXUe52MGWSIW0ERiEftocvBl6515AkI1parwH
	J7nYGVcZv0SbWRvC1NfneYQPNUkHIu88qxPw==
X-Received: by 2002:a05:622a:3cd:b0:560:2144:8d69 with SMTP id d75a77b69052e-5602fbe8566mr44177841cf.8.1797342012949;
        Tue, 15 Dec 2026 05:40:12 -0800 (PST)
Received: from smtpclient.apple (99-131-54-34.lightspeed.rlghnc.sbcglobal.net. [99.131.54.34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603317a504sm11897231cf.16.2026.12.15.05.40.12
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:40:12 -0800 (PST)
From: Dorian Garcia <dorian.garcia@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: cfg80211: station stuck in -EALREADY after a failed connect
 (brcmfmac)
Message-Id: <E29A6224-50AD-4554-8EC9-85D2DE813269@gmail.com>
Date: Tue, 15 Dec 2026 08:40:01 -0500
Cc: linux-wireless@vger.kernel.org,
 arend.vanspriel@broadcom.com,
 brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com
To: johannes@sipsolutions.net
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hello,

(Resent as plain text: the first copy, sent a few minutes earlier, went
out as HTML, which the lists reject. Sorry for the duplicate.)

A station on a full-MAC driver that is connected, is asked to move to
another access point of the same network, and whose driver reports that
connect as failed, can no longer connect to anything: every later
NL80211_CMD_CONNECT returns -EALREADY, and NL80211_CMD_DISCONNECT is
not passed to the driver. Only taking the interface down and up, or a
reboot, ends it. I see it with brcmfmac on a Raspberry Pi 5, and I
believe the cause is in cfg80211 since 6.0. Three small changes each
end it here, two in cfg80211 and one in brcmfmac; I would like to know
which direction you prefer before sending a patch.

How this was produced
---------------------

As Documentation/process/generated-content.rst asks: the fault first
showed on December 14, when the device was asked to move to another
access point and stayed cut off until its power was cut. What follows
was then produced with an AI coding assistant (Claude Code, from
Anthropic), working on my hardware and at my direction: a first
diagnosis and change A in one session, on the Claude Opus 5.5 model;
the analysis below, changes B and C, the test scripts and the first
version of this mail in a second session, asked for an independent
opinion, on the Claude Fable 5.2 model. My instructions were, in
short: find why the station was cut off, prove it from the source,
reproduce it, and measure what each candidate fix does. The tool
traced the fault in the source, reproduced it, built each change into
the kernel and ran the tests reported under "What each did"; the
numbers there come from the event logs of those runs, which I can
provide. Change C has had no review other than the tool's own. I have
read the analysis against the source myself and I answer for what is
written here.

Setup
-----

Raspberry Pi 5, BCM4345/6, firmware 7.45.265 (28bca26 CY) FWID
01-b677b91b, brcmfmac with roamoff=3D1 (Raspberry Pi's default), so
wpa_supplicant does the roaming. Kernel: Raspberry Pi's 6.18.33, in
which net/wireless/sme.c is identical to v6.18.33. wpa_supplicant 2.11.
The network is three access points with one SSID on the same 5 GHz
channel: NEAR at about -30 dBm, FAR1 and FAR2 at -67 to -72 dBm.

How to reproduce
----------------

Connected to NEAR, ask for a move, a few times if needed:

    wpa_cli -i wlan0 roam <BSSID of FAR1 or FAR2>

On this network few of these moves succeed. About two in three (96 of
the 145 I asked for in the tests below) end with the firmware's
SET_SSID event carrying status 3 ("no networks"), and on an unchanged
kernel each of those locks the station. Abridged, wpa_supplicant at
debug level and brcmfmac's debug at 0x8400:

    wpa: CTRL_IFACE ROAM FAR2
    wpa: nl80211: Connect request send successfully
    brcmfmac: event SET_SSID ... addr NEAR
    brcmfmac: brcmf_is_nonetwork Processing connecting & no network =
found
    brcmfmac: brcmf_bss_connect_done Report connect result - connection =
failed
    wpa: CTRL-EVENT-ASSOC-REJECT bssid=3DNEAR status_code=3D16
    wpa: nl80211: MLME connect failed: ret=3D-114 (Operation already in =
progress)
    wpa: nl80211: Explicitly disconnecting before reassociation attempt
    wpa: nl80211: MLME connect failed: ret=3D-114 (Operation already in =
progress)
    wpa: Association request to the driver failed
    (the last four lines repeat at every attempt, until ifdown/ifup)

Why
---

References are to wireless/main; 6.18 is the same in these places.

1. The move is NL80211_CMD_CONNECT with a previous BSSID.
   cfg80211_connect() accepts it because prev_bssid matches, and
   brcmfmac starts a join while its CONNECTED bit is still set.

2. The firmware reports the failure. brcmf_notify_connect_status()
   takes the brcmf_is_nonetwork() branch, which only calls
   brcmf_bss_connect_done(..., false): a connect result with
   WLAN_STATUS_AUTH_TIMEOUT and the old BSSID. No disconnection is
   reported, and the firmware in fact keeps its association with the
   old access point: its LINK down for it only comes once something
   makes the driver disassociate.

3. __cfg80211_connect_result() calls cfg80211_wdev_release_bsses(),
   then, in its failure branch, zeroes wdev->u.client.ssid_len and
   returns. wdev->connected stays true.

4. The next connect has no previous BSSID, so cfg80211_connect()
   returns -EALREADY ("if (wdev->connected) { if (!prev_bssid) ...").
   wpa_supplicant answers -EALREADY with a disconnect and a retry, but
   cfg80211_disconnect() only calls rdev_disconnect() when ssid_len is
   non-zero, so the driver never hears of it, nothing clears
   wdev->connected, and the retry fails the same way.

Before 7b0a0e3c3a88 ("wifi: cfg80211: do some rework towards MLO link
APIs") the test in cfg80211_connect() was "if (wdev->current_bss)",
and __cfg80211_connect_result() had already set current_bss to NULL
before its failure branch, so the same sequence ended the connection
and the next connect was accepted. That commit introduced
wdev->connected without clearing it there. As of December 14 I found
no fix for this in mainline, wireless, wireless-next or the stable
trees.

Three changes that end it
-------------------------

A. Pass the disconnect on while the station counts as connected:

    --- a/net/wireless/sme.c
    +++ b/net/wireless/sme.c
    @@ -1582,7 +1582,7 @@ int cfg80211_disconnect(struct =
cfg80211_registered_dev
     		err =3D cfg80211_sme_disconnect(wdev, reason);
     	else if (!rdev->ops->disconnect)
     		cfg80211_mlme_down(rdev, dev);
    -	else if (wdev->u.client.ssid_len)
    +	else if (wdev->u.client.ssid_len || wdev->connected)
     		err =3D rdev_disconnect(rdev, dev, reason);

     	/*

B. End the connection where the failed result is processed, as before
   6.0:

    --- a/net/wireless/sme.c
    +++ b/net/wireless/sme.c
    @@ -837,6 +837,9 @@ void __cfg80211_connect_result(struct net_device =
*dev,
     		wdev->connect_keys =3D NULL;
     		wdev->u.client.ssid_len =3D 0;
     		wdev->conn_owner_nlportid =3D 0;
    +		/* its BSSes were released above: that connection is =
over */
    +		wdev->connected =3D false;
    +		wdev->valid_links =3D 0;
     		cfg80211_connect_result_release_bsses(wdev, cr);
     		cfg80211_sme_free(wdev);
     		return;

C. In brcmfmac, when a join fails that way while connected, leave the
   old link too and report the disconnection:

    --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
    +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
    @@ -6834,11 +6834,29 @@ brcmf_notify_connect_status(struct brcmf_if =
*ifp,
     			brcmf_net_setcarrier(ifp, false);
     		}
     	} else if (brcmf_is_nonetwork(cfg, e)) {
    -		if (brcmf_is_ibssmode(ifp->vif))
    +		if (brcmf_is_ibssmode(ifp->vif)) {
     			clear_bit(BRCMF_VIF_STATUS_CONNECTING,
     				  &ifp->vif->sme_state);
    -		else
    +		} else {
    +			/* a join that failed while we were connected */
    +			bool was_connected =3D
    +				test_bit(BRCMF_VIF_STATUS_CONNECTING,
    +					 &ifp->vif->sme_state) &&
    +				test_bit(BRCMF_VIF_STATUS_CONNECTED,
    +					 &ifp->vif->sme_state);
    +
     			brcmf_bss_connect_done(cfg, ndev, e, false);
    +			if (was_connected) {
    +				/*
    +				 * cfg80211 takes the failed result as =
the end
    +				 * of the connection: leave the old link =
too,
    +				 * and say so.
    +				 */
    +				brcmf_link_down(ifp->vif, 0, true);
    +				brcmf_init_prof(ndev_to_prof(ndev));
    +				brcmf_net_setcarrier(ifp, false);
    +			}
    +		}
     	}

     	return err;

What each did on this hardware
------------------------------

Each was built into 6.18.33 and run on the same Pi, the same morning,
with a script that asks for the move above 30 times, returns to NEAR
in between, and takes the interface down and up when the station is
still not connected after 75 s (120 s on the changed kernels). "Fault"
counts the moves in which the firmware answered the join with SET_SSID
status 3 while connected; times are from that event to
CTRL-EVENT-CONNECTED.

                    moves  fault  locked  back by itself
    unchanged         25     16     16     0
    A                 30     18      0    18  0.3 to 24 s, median 4 s
    B                 30     19      0    19  9 to 79 s, median 17 s
    C                 30     20      0    20  0.3 to 24 s, median 3 s
    B and C           30     23      0    23  0.3 to 22 s, median 3 s

- Unchanged: in each of the 16, ten connects were refused with
  -EALREADY in the 75 s, and the firmware's LINK down for the old
  access point came only when the interface was taken down. Down and
  up restored the connection every time.
- A: one connect refused each time; the disconnect that follows then
  reaches brcmfmac, the firmware leaves the old link, and the next
  connect goes through. 13 of 18 within 4.3 s.
- B: no connect refused, but each further join fails the same way
  (SET_SSID, status 3) for as long as the firmware holds the old link,
  which it drops 6 to 10 s later (34 s three times); wpa_supplicant's
  back-off after repeated failures adds the rest.
- C, and B with C: the failed connect result is followed at once by
  the disconnection, the firmware's LINK down comes within 20 ms,
  and wpa_supplicant scans and reconnects: 16 of 20, and 20 of 23,
  within 8.4 s.

The other 49 moves (deauthenticated by the access point, an
authentication timeout, or a move that worked) ended the same way on
all five kernels, connected again within 36 s. No warning from the
kernel in any run. A, B and C also build against wireless/main
(08d0d57c8b4e, arm64 defconfig, W=3D1) without a warning; I have not
run them there.

So C alone is enough here and leaves cfg80211 as it is. A works but
leaves cfg80211's own state wrong (connected, no SSID, no current BSS)
until user space asks for a disconnect. B makes cfg80211 consistent
but, alone, leaves the firmware out of step for seconds.

Questions
---------

- Is a full-MAC driver allowed to report a failed connect result
  while it was connected, without a disconnection? If not, C (or a
  better form of it) is the fix, and cfg80211 could warn, or defend
  itself with B.
- If it is allowed, should cfg80211 treat the old connection as over
  and tell the driver so (B plus a disconnect), or pass a later
  disconnect on (A)?
- For brcmfmac: is it expected that the firmware answers a join to
  another BSS of the same SSID with "no networks" this often while
  associated? I cannot explain that part.

I can send whichever of these as a proper patch, test other variants
on this hardware, and provide the event logs of every run.

Thanks,
Dorian Garcia
