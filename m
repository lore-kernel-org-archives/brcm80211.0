Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741330;
	b=mtr++tFR7MnRIO6VNYCHSdS4wnkprBUcmKNQCSncQmv1jYiL1cMA0smLeYDGLVuLb+RO
	 BpHeJRFox450o5p4lXRDjmCulkjrGkzc71Evo+dWlNYl804BUZsdzX+QrleCGa8OM8o3T
	 lhXlmj1CzQVBP4gxtRuz0Cus4zFAUpE7ehMcVtWkJ8inFprMXu61g8BMvjzhne53oomtr
	 eeg3PR9hx+UeoD4VrEUlvM2CEgZ25ERmxaJPBOFCnvh+m8la9vg5pm3PTcssh/Va0dGDK
	 JZmfmi7xnCWfmrgn9Zt0HJK4k+R/FTR4tfRXGUR6cam2upHNdRZDx/eY2X6mQfsjpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741330;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=6FGfVuIjc5fipSSVSYll4jPi8h6kPeTYnEtXoTTzRh0=;
	b=pxA9ZdxOTFyWwDuNEu0C0NRS4hKN68I9mT7JC75OTaQGDVjikHHZSB+fuLpySaAsazxb
	 ZKctPLfgORlSBl7Sb+C3LH9ap0mh5JJ3srS0uFZm+HR9vQwgTWEISXHpjUVwMpL9SzebG
	 wHaPs42kn2E4D3zgWXIDhX4hr6byQe67BwXC2J/Jy/H331PMUyjtwZXSc3tp6X+ckfidX
	 O2QBtpJtM80DyEQBhG8QrU3jue1JC9su5ttQiWwnkcFLxOrMQnW+NtRuhztVpStnqoxAM
	 AIe/w/bPa81gPUQk6rjpWcuHmYT7Jj0pdqnTJRYip40lQPnoLfQAu1gc8x2a2C2iS8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=A9KnNNVx;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AA8606A684
	for <brcm80211@lists.linux.dev>; Tue,  8 Dec 2026 14:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AA8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=A9KnNNVx
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702cbe15d;
	Tue, 8 Dec 2026 22:48:45 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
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
Subject: [PATCH wireless] wifi: brcmfmac: attach P2P before wiphy_register()
Message-Id: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 22:48:34 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Arend van Spriel <arend.vanspriel@broadcom.com>,
 linux-wireless@vger.kernel.org,
 brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25620e10603a1kunm487d85c44c22
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSx9DVhpKGkgaHkIeSEMeGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZS1VLVUtVS1
	kG
DKIM-Signature: a=rsa-sha256;
	b=A9KnNNVxFKGXH2intifczBGTPizMaMqyDTZVSgE5Savvjn6kAZ39AUE5dgAh6g/9bDpLytummkyY6t1i4tJKjiuNFy4xBneWVnGJixD19tOhbBID0BNbBzzQGVferFIvciun8Ddm3sikWKubeh3O/Sc27ud4DYaJvn9e3L2lXCg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=6FGfVuIjc5fipSSVSYll4jPi8h6kPeTYnEtXoTTzRh0=;
	h=date:mime-version:subject:message-id:from;

brcmf_cfg80211_attach() registers the wiphy before it attaches P2P:
wiphy_register() is at :8613 and brcmf_p2p_attach() at :8643 of
drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c (master
292ac9b693fa), and the attach call is the only place that sets p2p->cfg
=3D cfg (drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c:2531).
wiphy_register() adds the wiphy device and lists the wiphy on
cfg80211_rdev_list (net/wireless/core.c:1229, :1237) and releases rtnl
before it returns, so nl80211 requests reach the driver's ops in
between.

Once wiphy_register() has returned, an NL80211_CMD_NEW_INTERFACE request
for NL80211_IFTYPE_P2P_DEVICE reaches brcmf_cfg80211_add_iface() (:978,
dispatched for P2P_DEVICE at :1010) with cfg->p2p still zeroed: the cfg
struct comes from kzalloc (:8546) and nothing writes p2p->cfg before the
attach call.  The window between the two calls contains the firmware
round trips of brcmf_setup_wiphybands() (:8619) and
brcmf_fweh_activate_events() (:8637), so it is milliseconds to seconds
wide.  The request then runs brcmf_p2p_add_vif()
(drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c:2282, dispatched
at :2309), and brcmf_p2p_create_p2pdev() reads p2p->cfg->pub
(drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c:2175) with
p2p->cfg =3D=3D NULL.

Trace from a v7.3 KASAN test kernel with an unmodified brcmfmac module.
The request was issued from a kernel thread in the test stub that takes
rtnl and the wiphy mutex like nl80211 does, while the attach thread was
held for 2 s on a firmware command right after wiphy_register() by the
stub's delayed firmware response:

 BUG: KASAN: null-ptr-deref in =
brcmf_p2p_create_p2pdev.constprop.0+0xdc/0x760 [brcmfmac]
 Read of size 8 at addr 00000000000004d8 by task b51trig/77
 CPU: 1 UID: 0 PID: 77 Comm: b51trig Tainted: G           O        7.3.0 =
#1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  brcmf_p2p_create_p2pdev.constprop.0+0xdc/0x760 [brcmfmac]
  brcmf_p2p_add_vif+0x23c/0x570 [brcmfmac]
  brcmf_cfg80211_add_iface+0x49a/0xec0 [brcmfmac]
  trigger_fn+0x196/0x1c0 [b51stub]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000004d8
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x4d8 is the offset of pub in struct brcmf_cfg80211_info: the read is
p2p->cfg->pub with p2p->cfg =3D=3D NULL.  On a kernel without KASAN the =
same
read faults in brcmf_p2p_create_p2pdev() and the calling task is killed
by the Oops.

Move brcmf_p2p_attach() in front of wiphy_register(), so that P2P is set
up before the driver's ops become reachable through nl80211.  Because
P2P is now attached at that point, the three failure paths after
wiphy_register() (wiphy_register() itself, brcmf_setup_wiphybands() and
brcmf_fweh_activate_events()) get a brcmf_p2p_detach() call, and a
failure of brcmf_p2p_attach() goes to priv_out, since the wiphy is not
registered yet.

Fixes: 9f440b7bc786 ("brcmfmac: add peer-to-peer group discovery =
support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/wireless/broadcom/...cmfmac/cfg80211.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
brcmfmac module built out of tree from an unmodified v7.3 source (the
test kernel has no CONFIG_BRCMFMAC) and a fake brcmf_bus test stub: an
nl80211-equivalent add_virtual_intf() request for a P2P_DEVICE, issued
while the attach thread was held for 2 s right after wiphy_register() by
the stub, produced the report above in 3/3 runs; with this patch
applied, no report in 1/1 run and the request completed normally with
brcmf_attach() returning 0; the negative-control module was built from
an earlier copy of this patch whose only difference is one explanatory
comment.  checkpatch --strict is clean.  The order in
brcmf_cfg80211_attach() is the same on master 292ac9b693fa, where the
patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c =
b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 872c48806d09..b0bd3829fe1f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -8412,15 +8412,23 @@ struct brcmf_cfg80211_info
 	if (brcmf_feat_is_enabled(ifp, BRCMF_FEAT_DUMP_OBSS))
 		ops->dump_survey =3D brcmf_cfg80211_dump_survey;
=20
+	err =3D brcmf_p2p_attach(cfg, p2pdev_forced);
+	if (err) {
+		bphy_err(drvr, "P2P initialisation failed (%d)\n", err);
+		goto priv_out;
+	}
+
 	err =3D wiphy_register(wiphy);
 	if (err < 0) {
 		bphy_err(drvr, "Could not register wiphy device (%d)\n", =
err);
+		brcmf_p2p_detach(&cfg->p2p);
 		goto priv_out;
 	}
=20
 	err =3D brcmf_setup_wiphybands(cfg);
 	if (err) {
 		bphy_err(drvr, "Setting wiphy bands failed (%d)\n", =
err);
+		brcmf_p2p_detach(&cfg->p2p);
 		goto wiphy_unreg_out;
 	}
=20
@@ -8439,14 +8447,10 @@ struct brcmf_cfg80211_info
 	err =3D brcmf_fweh_activate_events(ifp);
 	if (err) {
 		bphy_err(drvr, "FWEH activation failed (%d)\n", err);
+		brcmf_p2p_detach(&cfg->p2p);
 		goto wiphy_unreg_out;
 	}
=20
-	err =3D brcmf_p2p_attach(cfg, p2pdev_forced);
-	if (err) {
-		bphy_err(drvr, "P2P initialisation failed (%d)\n", err);
-		goto wiphy_unreg_out;
-	}
 	err =3D brcmf_btcoex_attach(cfg);
 	if (err) {
 		bphy_err(drvr, "BT-coex initialisation failed (%d)\n", =
err);

