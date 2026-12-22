Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933885;
	b=0l3QGUGL0qFhL4XLoR4L3sTAPUw5GVRHo8wH0/IimSVxfT86rW/Zt58BS2b9rk3ivSO1
	 hQqO3JX0koLZnCLjwbWP4dhiNXCe+Mrf9w4hamln0qp+GsZsu9+NE8H02U3N8peKPDWi3
	 yJwVh6YiTeBPi7RRvzGbpI//WYIVh7c7m2Z6QTc0hyfmOWZA3hFpRI/pQvsc97TennjWX
	 NQMr+Ul7oz/mOqFqkQ2XYRd/T5J7tDC+QOyJRjkLFEHaDS2kGZQzeSRJboBnEkDSy2QmQ
	 J97w0yVe16OAKLeq6BMl8l2illWb+OoDHpp01gr0SpR/8OHqjBsx5vyUeFbpEnngu0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933885;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fP/KWy+LS6C72FdfdmfVnBe/uljDz9C8YigZ2QwERIY=;
	b=L4KiNLPzqCTwONdnoD/KXeZ0mCOuFj/QcMRC/1L2Kew3gXetX0eanILjxz1XsSUbJbDB
	 TzoZpbb2TqKynJs2lbP3+A49L8ZFzu38vXKKye9fjE0dGXmmRiptJMoTiIKsFI37H5cOy
	 4Z88wOUo5M/3z3jNT6yVFh0yStzd/QQLqBpsUoPVSXqPr9gOUXT8dGEelKvLn+xBusQWw
	 5P9j7OMAEnhVcDahLj7vFBIK+YTBWemTJFseGbc/jYIjDFOVzGKM3yERTbqKKuVf/Qk+Y
	 jknWo5Dxy6FAJHSYBm/5KXsGDwCwr0oc6veKC0VbpczlunOamFcgSnZEsNONgbkV+lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CryOwhMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2E0606A31A;
	Tue, 22 Dec 2026 10:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CryOwhMo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797933885;
	b=qGYttS/d6Fo1wf4zh5IqcxgeSsCnxKG8hSHrtvUoqJaGJdTAshAKFoSfNIIIYVZLZFDl
	 qFu7YD7a1+1V1AuQ/L8NOdZlAEZ5oREG7hAHfZyxC9u842xbLbaLBIOeXQSEnjc5Wcwfa
	 AezRfkDbiTkN+14CzS78ZdAA8Otp0OcxQ/R9P4/LuORZ9yMf0lWKVsyM18jrHJfmxHeWf
	 7R5WB9EBfltBteBNCUcL6u6Mbsq/hhV0pji0dXnGpk75WYPoiBQq/7N/YWIziQU/rP6wV
	 82ZNtB/qPJCSkOpQIEPbZVE9T7He6IAZ7nvJMPzF4CE6/iavtzxCdBVYewGxSj9OPJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797933885;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fP/KWy+LS6C72FdfdmfVnBe/uljDz9C8YigZ2QwERIY=;
	b=fQUWumJ96yxDwGdULLk1LA8wUUxrXmk+YnhsLX8qu3j+cza5OdBClLOq5p4AYCbM7EWa
	 N4LNnsQNrbVqWjt4w14P58fHXK6xbUTgGG9n5shiUdPBvA2FXBSvEQsHAMjyJylZ6K7ef
	 TR+bYqbFZH09tbuMYC6rKVSWzzJyGPbPYEuC9qr6SkGMYJ4SjIysYftHDp5g9/FnKZXQ6
	 ThsO0TIllUHvV3I3TIEZqI14BqnNb2jnfLZG0YfqLEQ7QUswb/eQ18Y0J11wZ5KE+wOc8
	 Oc40TB5B9NLRF0kcnizQR7ib7qKHTk6qoNkX27ABfWey7bgwLRjpCT22N/j26U5UyhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06C771F000D9;
	Tue, 22 Dec 2026 10:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933885;
	bh=fP/KWy+LS6C72FdfdmfVnBe/uljDz9C8YigZ2QwERIY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CryOwhMoT8MKErt9k+Jl7J6I8vabarBLmVdaLK6dBsqQlsU/KVbMsu/BzMOKprY07
	 7+YJbbBbKU/DIIxSQR2cVX5bwiqF6N/rwhXywarIPNUWfVQrWlWFRP+OodnbmfYfU2
	 nC6BOUw74hJ8jXR95luNqeadpKubub3alcHQCy5cthyrSasjxgdY9zxX5M5wj4oGOF
	 F9uh0RDMugmjxsC7ayacQdSxyDf23RlVb/6A4AHGdApi/wxTsyDZQfozf2bhqa7o1Z
	 ZzVJZY8w5b/jlkbemJjbuuDVmLwaC3F81Pis0JqQAKmGf6p1zaZaKgWapBEFAQxyUA
	 EfpHPtdwITIWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58C965671B;
	Tue, 22 Dec 2026 10:04:44 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 18:04:44 +0800
Subject: [PATCH wireless-next] wifi: brcmfmac: msgbuf: bound the ioctl
 response copy
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-brcmfmac-msgbuf-ioctl-resp-len-v1-1-cae05246aa55@gmail.com>
X-B4-Tracking: v=1; b=H4sIADtLKmsC/4WNWw6CMBBFt0Lm20lsE5G4FeNHW6YwphTSKUpC2
 LutLsD7d+48zg5CiUng1uyQ6MXCcyygTg240cSBkPvCoM+6VVprtMlNfjIOJxns6pFnlwMmkgU
 DRbx0SrXdVfUlUJ4siTxvX8Ed3pwokAhG2jI8fmNZ7ZNcrpJ6YI1QkZjoxlr90dVtOI4Ph7rPJ
 ccAAAA=
X-Change-ID: 20261222-brcmfmac-msgbuf-ioctl-resp-len-58116871dddd
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797933883; l=2063;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=h6zoQX7NMqlJI9izCgovj5fApiBjP6WrxFMb0x2wEPg=;
 b=R0ns7atm6DVVx2A+tiv2DdlvIBNNAP9Tz34kXfWOxrJiGpEmxDwW9WXP58X43gGcV53bynhFz
 LcXDVA6rC2UAdeOW0v4ZpjCgJRzfD21t34zgfpzftaBQ+0AbI+9VXB2
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

brcmf_msgbuf_query_dcmd() takes the packet id and the length of an ioctl
response from the device without checking the length against skb->len.
rx_pktids also holds the 2048-byte rx data buffers. If the device
returns the id of such a buffer with a longer response, a request of
more than 2048 bytes reads past the buffer. Vendor commands and long
multicast lists can be that large.

Return -EBADF if the copy would be longer than the buffer.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used Claude through Claude Code to help write and test this patch.
The prompts asked it to check the CodeQL report, write the fix and run it
in the harness.
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 79c1891db597..260c2b535de3 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -534,8 +534,14 @@ static int brcmf_msgbuf_query_dcmd(struct brcmf_pub *drvr, int ifidx,
 		if (!skb)
 			return -EBADF;
 
-		memcpy(buf, skb->data, (len < msgbuf->ioctl_resp_ret_len) ?
-				       len : msgbuf->ioctl_resp_ret_len);
+		len = min(len, msgbuf->ioctl_resp_ret_len);
+		if (len > skb->len) {
+			bphy_err(drvr, "invalid ioctl resp len %u (max %u)\n",
+				 msgbuf->ioctl_resp_ret_len, skb->len);
+			brcmu_pkt_buf_free_skb(skb);
+			return -EBADF;
+		}
+		memcpy(buf, skb->data, len);
 	}
 	brcmu_pkt_buf_free_skb(skb);
 

---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261222-brcmfmac-msgbuf-ioctl-resp-len-58116871dddd

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


