Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955704;
	b=LzlBnK6lF5RyzWkPKy6Y7O46bRFqoNWskffHYowCHk7hkYexfTDr3LEX2tNhvzRmRrHI
	 xbvTBZrDDG+tXT7bNWjxwqXz/BL9yrzxP2hfgZaFlAg6flTQaaSAk4sxCdFAYdmG5twHZ
	 7Zqe7ucCRJ89UrxTwNhFQQaI3NrtwheVIqSJaUVfxHGakxqr/HI47th1boch4ORYRbS9a
	 iikqO//NBSNapUVZsUS1W8PaEyJKHxXp98r9MSp70loTqW9LVF9lFI9t+jK7rkX5g3AOF
	 5tipXAWcwREyIftP/6nuGLfY7Zsyz1JD1dx7WgVpJnhSI8Jd0h2QMfYl5/ZCjFf9BvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d44tKESvuoqenokVVy53y4oAwwirYPfR/3CJ3+j/evc=;
	b=g2lwEPQALAN9rY1tZuG/uq2SLw6kA27yc7oMm0j6ySjoKFeMDtMh4fibFwNdWYAo4ipa
	 iGCBEJ6ZaKHnO6qQcmKhYmzCL3xV4PNSxTOAliu8C1X9GJv2Cf69QGgKW9NCNidaTHfYz
	 B81rqrwUSHxgnHayChaOxOubJqqPdGMenp0CFFKBgZjx2dT9fWbKCyDV9Uj4Ax6xPIsc1
	 WsIbRTwW6f1pJbjl9B6zqZ7Yyk+JonjYz3YDJePI71PMHN0DJo48cVKx6wyBmPSiEQ4FU
	 vLc6ydTqy5HFa37/HtCtZ3ZDueL8NpMEvSzorKru96gKvuIXLXvO7HcDaNFATU2WwVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7Eugbgq;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148F3606A333
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148F3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7Eugbgq
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1145426a12.2
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955702; x=1798560502; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d44tKESvuoqenokVVy53y4oAwwirYPfR/3CJ3+j/evc=;
        b=F7EugbgqBa1KbYNtC+xrvqDSic7BfHEJluu4aObo+0KVsIAC6JYscyxCIUWfCN+nJ7
         tJhali+GTR9liDsawKHm/O/ImFPUzq/HKc8nRbukjWzA+AmttV5+7mUTWmi5P+UvZSt6
         8LO+6G0RV0LjFca0rA7XNmZ3RDBGhwxm9DrAc+5lRGlb/EbkTAi2FkgFXA2gVxfVVkjQ
         BNChqI0rzi/2KGbWRkfFwS+nVPw31piZFu52mIs8C2AXoUCX8XrPi3vIE0EoqCaIWBGV
         nG0hRkzO8osffyejZSEUoBhPGAHoi43IUiD32J/BgfAO8lGsAm7R5WvwdK4WuN/uFWkJ
         weqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955702; x=1798560502;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d44tKESvuoqenokVVy53y4oAwwirYPfR/3CJ3+j/evc=;
        b=1cdXqGmhJ0nF8cDekEXYyl7R3xVXYQsQm7c4t2mgEjEVmTrvQfuXr5eKfim4r488MC
         MHgylMBkMrYwlWPQPiG1KwDdeUJtrfLBrbhbmG05Ms7k+EN3Aj4kwd9WUnLw20VvmoWa
         RFRGOjIMznF5ZQ2qxBTwURLq147hp6doWcqSlaJdDG5ZBNUTdRrKdQ2UDmtVjK/7q/kI
         N26HaOZ+G7MK68d71cuEixVw4MS/PFGvmF0DWAoLGqP2Cxevv258EJYfmeC0oTrW6n8g
         Xc0fKRS8kI/yP/9jgo5Quf77buApUULnCXhy+KZKHdrqle6om1FoxfK0ksnr4hbK/EeP
         jRyQ==
X-Forwarded-Encrypted: i=1; AL+hErEMI4CpePICSiiOdfpNw87TZXcJsjNyjU9UdPTP5ftoLF5r/s10MUXKolWHHaC9TFVjwsjFVYc292M=@lists.linux.dev
X-Gm-Message-State: AB4q+uF1wG6FJuYfToaLAkehXGuEcBbfMuCgrfm3X1TyveBruZ4KNSyP
	ProxFEeTQPCPo+8wMNO2fEm1Fu1PKz5PAsbu/NZuq0GlkT3aOUp/JsC9
X-Gm-Gg: AZFdTZdr5tKLFFa6fl8O7JBj/vtKkKmSw5FWtzQKrPzan9qmLq2GqsYYnotLmweyJtr
	5hzxegp/tFLGMHoM8SQ24Fwv4biZtuRjDLey2Q4x6SgikmLABCeWM1LvPuR2VeqHPfke3oxr6tq
	1MwLjx9lBd0qKQGyns47uHSxLS2sft55Ao94zpybWueBfejvWwKBRcrTh7q9uVMp2NVEXnD3W24
	2F8Fc9R9+nzpR9AQa6aca5XDRKUzxQDMfN5D0lNQSFJ1G1RT6l0Bz0jIKVShT/xUZJ4Np/n7HGY
	kldv/G2VAglPft+n8k0kPb4bhpu80RycEZmvnFZ763D3+zPI9XBHbAA9zBMuDveEkcQoEnQi2TL
	dteVwUdA2rSOJpCHURBTkjWnBkXuWot+j9rMV/Pfxx8zRTGJK5wEcfDZPyVyxQK1aqo50VLlI9v
	nTi91yyrHbmIFfB41NR8f/a1Af2fZDGFxkaf9VlH/1DCqGQEOU3jIUbtqW7Aq28LndWOsJQr1Pw
	IIln/O8R25SjB34LuOVa3bMeXC4gDZwhN/YCppC6MJxSckXSupssG/davUA1BWeT7c8N+0U5h52
	H+47c2DBoPmGR0VenbwihG8FHgiyGdimNWskKFqgc2hAnnA/d/bC5Bb0BHSGA+x+uS+NwgfWKwI
	s
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id 4fb4d7f45d1cf-6d30e9bfb5cmr1387374a12.40.1797955702197;
        Tue, 22 Dec 2026 08:08:22 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:21 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 00/13] wifi: brcmfmac: add the BCM43684
Date: Tue, 22 Dec 2026 17:08:03 +0100
Message-ID: <20261222160816.946121-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds the BCM43684, Broadcom's 4x4 802.11ax chip for routers,
to brcmfmac.

This is meant as a first look. wireless-next is closed, and the results
below are for 2.4 GHz only. I have only had a short look at 5 GHz so far.
After the holidays I will send a version with results for it, and with the
changes that come out of this one. Until then I would like to know whether
the approach is right.

The chip needs little support itself, but its firmware has a newer host
interface that Broadcom calls PCIe-IPC, and that is what most of the
series is about:

- patch 1 is a small fix for all chips that the data path builds on
- patch 2 adds the chip itself
- patches 3 to 6 set up the shared memory, the rings, the host memory
  that the firmware asks for, and the doorbells
- patches 7 to 10 are the data path
- patch 11 handles the events that stop and start the receive ring
- patch 12 adds the scan parameters of this firmware
- patch 13 adds the device id

Almost everything depends on a flag that is only set for this kind of
firmware. Apart from patch 1, other chips see these changes: the limit for
the RAM size is higher (patch 2), the request to create a flowring is
cleared before it is filled in (patch 7), and the receive ring is processed
under a mutex (patch 11). I could not test another chip that uses msgbuf, so
for those I have only checked the changes by reading.

I kept the series to what one access point per radio needs, with WPA2 and
on channels without radar. WPA3, several networks on a radio, 160 MHz,
radar detection and setting the country also work here, in an OpenWrt
tree, and can follow later. Where others already have patches on the list,
such as the ones for HE capabilities, I would rather add to those.

Tested on a TP-Link Archer AX6000 v1 (BCM4908 with two BCM43684) with
firmware 17.10.188.75. Mainline has no PCIe node for the BCM4908 yet, so I
ran the driver of wireless-next with this series as modules on a 6.18
kernel from OpenWrt, with wrappers for the cfg80211 operations that have
changed since. My other brcmfmac patches were applied as well, see below.
On wireless-next itself the series is compile-tested, each patch with W=1
on arm64 and x86, and all of it with sparse.

- Both radios are ready 0.3 s after the module is loaded.
- An access point on 2.4 GHz (20 MHz, WPA2-PSK) with an AX200 station:
  213 Mbit/s TCP to the station and 151 Mbit/s from it, with 7 to 11 %
  load over the four CPU cores. 60 Mbit/s UDP without loss. TCP with eight
  different DSCP values, which end up in five TIDs, all at about the same
  speed. The station reconnected five times in a row.
- The station left six times while the router was sending it more UDP than
  the link can carry, and came back each time. Without the fix for queued
  frames that is mentioned below, the kernel crashed in this test.
- Scans while the access point is up.
- Unloading and loading the modules, also with an access point under
  traffic.
- Three bus resets through debugfs, under traffic. They need one more fix
  for all chips, which I will send separately: without it, the driver
  registers the wiphy again with the old bands, which it has freed.

Not tested yet: suspend and resume, station mode with traffic, and other
boards.

Things to know:

- The firmware raises an MSI for its completions, and the interrupt handler
  that is in wireless-next now copes with it as it is. On the BCM4908,
  MSIs only reach the CPU with a change to pcie-brcmstb that I am going to
  send to linux-pci.
- The series applies without my other brcmfmac patches. Those fix problems
  of all chips, but this chip needs two of them in practice. Without [1],
  the firmware does not read the broadcast flowring any more after an access
  point has been restarted, and its queue fills up. The other one is the fix
  for the crash when a station leaves while frames are queued for it. It
  follows after [1], and so does one that adds barriers between the ring
  items and the indices in host memory. [2] is for the case that all
  flowrings are in use.
- When a station leaves under traffic, the log shows "timed out waiting for
  txstatus" and then many times "Flowring creation failed, code 1". Frames
  that still come for the station ask for a new flowring, and the firmware
  does not know the station any more.

Questions:

1. There is no firmware for this chip in linux-firmware. I use the one from
   a Netgear RAXE500 image, which I cannot submit. Arend, is there a chance
   that Broadcom publishes one? I can test any version.

2. The driver only accepts revision 0x85 of the interface. The images of
   other routers have firmware with 0x81 to 0x83, which differs in the
   host memory and in the scan parameters. Is it fine to leave that out?

3. Is pcie.c the right place for the PCIe-IPC code, or should it have a file
   of its own?

[1] https://lore.kernel.org/all/20261215144412.31778-1-kudzo51@gmail.com/
[2] https://lore.kernel.org/all/20261218154100.558614-1-kudzo51@gmail.com/

Kordian Chmielewski (13):
  wifi: brcmfmac: msgbuf: forget the memory of a deleted flowring
  wifi: brcmfmac: chip: add the BCM43684
  wifi: brcmfmac: pcie: recognize PCIe-IPC firmware
  wifi: brcmfmac: pcie: set up the common rings of PCIe-IPC firmware
  wifi: brcmfmac: pcie: provide host memory to PCIe-IPC firmware
  wifi: brcmfmac: pcie: ring the doorbells of PCIe-IPC firmware
  wifi: brcmfmac: msgbuf: use compact work items with PCIe-IPC firmware
  wifi: brcmfmac: msgbuf: build the LLC/SNAP header for PCIe-IPC
    firmware
  wifi: brcmfmac: flowring: use one flowring per TID with PCIe-IPC
    firmware
  wifi: brcmfmac: msgbuf: do not free flowring memory with PCIe-IPC
    firmware
  wifi: brcmfmac: handle the RxPost ring events of PCIe-IPC firmware
  wifi: brcmfmac: add the version 2 scan parameters of PCIe-IPC firmware
  wifi: brcmfmac: pcie: add the BCM43684

 .../broadcom/brcm80211/brcmfmac/bca/core.c    |  10 +
 .../broadcom/brcm80211/brcmfmac/bus.h         |   7 +
 .../broadcom/brcm80211/brcmfmac/chip.c        |  11 +-
 .../broadcom/brcm80211/brcmfmac/commonring.c  |  13 +
 .../broadcom/brcm80211/brcmfmac/commonring.h  |   1 +
 .../broadcom/brcm80211/brcmfmac/flowring.c    |   4 +-
 .../broadcom/brcm80211/brcmfmac/flowring.h    |   1 +
 .../broadcom/brcm80211/brcmfmac/fweh.h        |   9 +-
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  |  24 +
 .../broadcom/brcm80211/brcmfmac/msgbuf.c      | 455 +++++++++++++---
 .../broadcom/brcm80211/brcmfmac/msgbuf.h      |  13 +
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 499 +++++++++++++++++-
 .../broadcom/brcm80211/brcmfmac/pcie_ipc.h    | 187 +++++++
 .../broadcom/brcm80211/brcmfmac/scan_param.c  |  76 +++
 .../broadcom/brcm80211/include/brcm_hw_ids.h  |   2 +
 .../wireless/broadcom/brcm80211/include/soc.h |   1 +
 16 files changed, 1220 insertions(+), 93 deletions(-)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.56.1

