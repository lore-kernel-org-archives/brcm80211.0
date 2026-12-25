Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218672;
	b=0yhK98Xq2g+xZnf0qa7ZqZw1KdXWQx3H+5zAQxWUPH4DpVdKDC8UIHAFM1m2g0VnxdJa
	 QSi3bRXxTzVgSNBM3+NZp3RYL1Z6UmZLmWZnI5U+rok8GcsvosyUwpZC3E80Tcwenu9Dq
	 JFmpQDoTF5Y+Pj2o3yxOcYhM5zC52iSjzoNog2tVpfR3Sdp702r/JL08z92/xxdZmtwS4
	 v9cEBdv3ryvKaDnsKYu6G0G6Jy8h1K77v44KthfE7dkkSuaTx+ti8YPMvOJgqrGhxIfOK
	 tQvR1TKYFoD0Uu6qxdfLEOo4BvN4EfM9ecg7Gn7O6Dv80WegUXYdf7VkAY0ZpzdiMBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218672;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V4VdstrMDeJbUIEUnghGcDg33qmRuzpUf1Hg6uwXunY=;
	b=gclYBt4T8sIg2XUGyBsTxOUJCYhTY8t9JlDcQA/GK3vzs9tBSYgdmriHG6cp3NFjBTrp
	 9S2v30AuDLCp60wB7n0ijFcAwQN5ooIEXUq3sm0iDLRnWdrQnf8L8H7eFyEePTF2f2Uhs
	 /Si79K8SqWL5XyDkIkG2+4zbh9DsTEzvHfynZFdWNs5JZT0MZbu5oQLzSq2b878EgU+la
	 8dhM0vZWNk6Ee70tJfvj9y5b9Sh+4uUnj8O13lnKtFYJu25lK/ehEofi4ayoWKAs5W2/F
	 lUBl5E0XICXa6zPhYxl1l4sLYLE+6YpmMhKw3cUhMkKnvKh1yzUdoCpg+eJHRqRnVJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=aoogm457;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40859606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 17:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40859606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=aoogm457
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798218669; x=1798477869;
	bh=V4VdstrMDeJbUIEUnghGcDg33qmRuzpUf1Hg6uwXunY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=aoogm457+vpK9prgBy4upp+YZZd/tUD5Xv5J/aF3tzbikJNMkOdbyGYvAifzxmzxL
	 ++5sCInordY4tVTiA77SLJtHV5sCAXjk2hM3sbv1wJ27e+x0ZsvcJzhyFGmeKV2AHm
	 +cU8vu3Yz5jkgZuYzDhWIwi34WdcKqHcvubdMlwv4nFzhVFyt2GcnRCMb1Nf5TCcOU
	 YXXe79wosalQVQtzcKIZHLzZBivULIjdc5SUBNsYXIi0iwdFgjGyNXnV19CN89dZbw
	 sA2se1orB/Fz2qmDGk/ertveABSLHt4JuJycrQkkYnuNAWn0b1vkjT3S7RSsU7+0qc
	 8Amhrvf7gn8Gw==
Date: Fri, 25 Dec 2026 17:11:04 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>, "brcm80211@lists.linux.dev" <brcm80211@lists.linux.dev>, "brcm80211-dev-list.pdl@broadcom.com" <brcm80211-dev-list.pdl@broadcom.com>, John Cox <jc@kynesim.co.uk>
Subject: [PATCH] wifi: brcmfmac: reset dongle on repeated dcmd timeouts
Message-ID: <ST234Tpy2x9kDj8ldUEZSjW03IYbHCh6UcPB4egmoJA95qw2XojKHbH0GiK2gfDVL9M7Fn3fiHg5gc171MEddIU-X_KN_yVRnkU_HLJZWY4=@protonmail.com>
Feedback-ID: 36477489:user:proton
X-Pm-Message-ID: b3e5ad383f4aadf708db7b1883aa16ee7b8cdde2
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

The SDIO mailbox crash detection only fires when the firmware sets
HMB_DATA_FWHALT. A firmware that hangs without setting that bit (e.g.
deadlocked command processor) makes every dcmd time out with -ETIMEDOUT
while the driver keeps waiting forever: no reset is ever scheduled and
the interface stays dead until a reboot.

Count consecutive dcmd response timeouts in brcmf_sdio_bus_rxctl() and
escalate to brcmf_fw_crashed() after DCMD_TIMEOUT_RESET_LIMIT (3)
consecutive timeouts, reusing the existing bus reset recovery path.
The counter is cleared on any successful control response.

Build- and load-tested on Raspberry Pi 5 (CYW43455, SDIO, kernel
6.18.65+rpt-rpi-2712): the AP comes up at 80 MHz with the patched
module. The escalation path itself still needs to be exercised against
a real firmware hang.

Signed-off-by: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
---
 .../broadcom/brcm80211/brcmfmac/sdio.c        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/driv=
ers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index 80bcbb4..7bab7e9 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -39,6 +39,14 @@
 #include "fwil.h"
=20
 #define DCMD_RESP_TIMEOUT=09msecs_to_jiffies(2500)
+
+/* Consecutive dcmd response timeouts before declaring the dongle dead and
+ * triggering a bus reset. A hung firmware may never set HMB_DATA_FWHALT,
+ * in which case the mailbox-based crash detection never fires and the
+ * driver would keep timing out forever without recovering.
+ */
+#define DCMD_TIMEOUT_RESET_LIMIT=093
+
 #define CTL_DONE_TIMEOUT=09msecs_to_jiffies(2500)
 #define ULP_HUDI_PROC_DONE_TIME=09msecs_to_jiffies(2500)
=20
@@ -484,6 +492,7 @@ struct brcmf_sdio {
    u8 *rxctl_orig;=09=09/* pointer for freeing rxctl */
    uint rxlen;=09=09/* Length of valid data in buffer */
    spinlock_t rxctl_lock;=09/* protection lock for ctrl frame resources */
+=09atomic_t dcmd_timeouts;=09/* Consecutive dcmd response timeouts */
=20
    u8 sdpcm_ver;=09/* Bus protocol reported by dongle */
=20
@@ -3468,9 +3477,21 @@ brcmf_sdio_bus_rxctl(struct device *dev, unsigned ch=
ar *msg, uint msglen)
    if (rxlen) {
        brcmf_dbg(CTL, "resumed on rxctl frame, got %d expected %d\n",
              rxlen, msglen);
+=09=09atomic_set(&bus->dcmd_timeouts, 0);
    } else if (timeleft =3D=3D 0) {
        brcmf_err("resumed on timeout\n");
        brcmf_sdio_checkdied(bus);
+=09=09/* A hung firmware may not set HMB_DATA_FWHALT, so the mailbox
+=09=09 * crash detection never fires. Escalate repeated dcmd timeouts
+=09=09 * to the firmware crash recovery path to reset the dongle.
+=09=09 */
+=09=09if (atomic_inc_return(&bus->dcmd_timeouts) >=3D
+=09=09    DCMD_TIMEOUT_RESET_LIMIT) {
+=09=09=09brcmf_err("dongle unresponsive after %d dcmd timeouts, resetting\=
n",
+=09=09=09=09  DCMD_TIMEOUT_RESET_LIMIT);
+=09=09=09atomic_set(&bus->dcmd_timeouts, 0);
+=09=09=09brcmf_fw_crashed(&sdiodev->func1->dev);
+=09=09}
    } else if (pending) {
        brcmf_dbg(CTL, "cancelled\n");
        return -ERESTARTSYS;
