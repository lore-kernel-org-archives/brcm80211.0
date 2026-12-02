Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255596;
	b=b9Fkow83+JWWbdB5ipG2GcFrZvDLAdXdcW79clUfIC+C2x0p6jR51FVJ4bGmiIoTpPWB
	 NT/zQ9z3+fhqflD0tw/WjUpp5gvbUjkcaeslIMTtFKYVPzkFh+1swN9isS4N5QQV+C17x
	 XUIXC8Wifv69VQH5CLgCXPnCXintM9ZF4uAnlnhLpzaNHv66oWsWh7G6J8AWjkBAYqsnX
	 po5D69+sgNA2Y3ry1FvEH5MSpXoFOYR3Jyicxn5qNo0JMLAoB/oBoqKfoHInFfEeaSYw6
	 g80HlVQN/1WoAgl82EzXHnQoXHqN3C3lNeRNwGDsyRI+3lf50luU9JAuIB8ED9UNwLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
	b=VXcWBZQxEl49zArDlxcZzKiyb6rB/afd6U9zPcdvlyS72p1fpE7ESQ4jbT97albss6dt
	 l1zvorFEpNeShrOs6pmHQkQ7KTu3GxKll8fqOzh9q7/Rgngz+8oGoVrzayNvqT4aZt25q
	 s4IOKb45/ZbMG6eLHEbnTtGU104+5Tk77I7w8jfjzyaB/cq6p+jspQ9YuGWRTueGfQSP2
	 42JPzXYImJiMN6EMdyw5TfONQ1xgyJ4PQu9+IlM/z46K/50XUed98mrWTmFjaXVUDWuBm
	 0hOvUi+Wzz6BQh59tXRfRfImbwq3gTKGv6R1kVhz/vDSPP7h2kTUdxNy+LNlbw+YaFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMOrLsFt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB1A606A32D
	for <brcm80211@lists.linux.dev>; Wed,  2 Dec 2026 23:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMOrLsFt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so140804855e9.3
        for <brcm80211@lists.linux.dev>; Wed, 02 Dec 2026 15:53:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255594; cv=none;
        d=google.com; s=arc-20260327;
        b=YTmVAhgKbQrChd6vx5M+ydMRBHvnHTCsRefT/ZgeeqN/nBMvQwhjmGX9aLkmsRt55P
         LaMjrVen0DToRoclQ3jt9Xikl9TjmYZS3VEXii2C+7AKUfP5qwPgwOGOtfJXAovQVIdJ
         o3HGNMiVdb7XnAeTYt+qmME2z9oHwOOvcly8dJ47QNc4r3qLFDe1g0YQTsPyFzGppixM
         pEMMwPVNcO3UW59OrAuDa6luvNnx1i+nZ1YZy9r0w5tR5lVFBIRHZW88ZotYrqK4+o+9
         2Dw/fRuVhKQd07GYdizh/GzOoME2SJRrDXKCBC8PbrrYFYjEnUupfkKyoCktDDYhtYCU
         Mlog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        fh=BkCpR/UZlfEV8Du2vK7vzkY0pJ9G6ZB0ouPdqRpGAAY=;
        b=NL9pPqfq/p8HdRK3NsFshIHvJmSCn7Nm+bYTUtOOyresbnLupFac+PnKe1Ra8cmBi/
         7lIZGi/bpbMxSwowptLgt4PF6TpN6moWQWcbqkmJ2uQ5Hp+kqyAsA4Wr3UobBEiB3+TA
         mgnKRJbpPSourPQW+ja0Gjay+Sdvmo7F1gPRL8vdpWuGNbesf5MlOGxiN1ZK3CNCQLq7
         FKUxKdSst0bJrZF+O5H6V1IeOlq86FifT9CqSuZhNGi9InHJYJvhzjX9Sha6p/kYbkJ2
         sQu0QC1DBg6bvuQZ4IUlxU7Zeq3eTMcOfuLvt/nvCi6NHOSsQZsPsMZv2ZdMQkVRzTlj
         Jneg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255594; x=1796860394; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        b=mMOrLsFtZ6fWCUDxcge+CIjWJPSDyVqVjoPW0uPypkRcTiEdNq62kFj3WACHC7w4Oq
         tOHJweEHUnt+miKZPArwSn3F2EOzBSuZrlscab/sknYb9ohOoy7YzjhjdiQrtfqnZH+I
         RvwOOHhp7JhXEYqw2kZ5thN9t1QhRJCdKSftKRXUVyN2hUzuP80ATQqGpL4iR36GM1q4
         QiufvfGHKqzDdbVcND+XzWpkCla1vmMGgjTSkMTQ12hIbBJwOwPkdSe1aoBtA65Nr+Dw
         p1BtzzbrJw7pY//uJi7tZABdgrDeb1myNoxKdYYQtUb1EL+OM8HUc+NoM3A/0j+ew8Aa
         1Hfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255594; x=1796860394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        b=JgQ2wFaqsmOoEPzLgtMTKAdjg0TvlAr/GDWWk11nEHgUZckdxYIwtVOcV/mYgSIT0L
         yE/YR8tlj8hTJRLjvrWQ47833Ix29dMkjFpj5Yi0ddDr2gLnocUJYnd8qLCOqXT4qqmM
         f9Bm7YHpjz68iuWSnOfHYQJWLnzqUTxj0Achg+kdffqRWdlrTZwd5apCQmlZ2npOgN1Z
         Nf4xqbeRvZ9DLgM0NENisnF9r1P3Chw0reaepHy8415BZJtgXGV8yNEBhkt8sKfFVW8I
         Sl8zqcxBGiHqYVrPBQLyyRIPPqUVQarxe/rnZb53Uj0D+hAVWiB/neh9u9dyTsAujDFp
         Pf/A==
X-Forwarded-Encrypted: i=1; AL+hErE2aHuSfwli8Mby/v068LGeLeS0jYo4ve5pbItauRudYfQ9RhUXyrGh9BuAiQNK11GxV3LdWHSfbN4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+QHFoRtHAQBH1leQmu0lQEeiV7YZXKObBgXYklSN1KZf7eMme9
	3ACvKT7Duuj11aZHEoR1chUQIhIvo0nxEpvjKBrKaxitJ4xeyvsvypQjl7MNbxZXifWQiIa21dl
	tGLjLiV0hu/EAonAyz01px1s6oOky9c8=
X-Gm-Gg: AZFdTZcLxVQn+yoDU1MQDme++ZrT4qpWvNjIMDei0+N9zwb5Q6j6hDsbf9fX4SjUTop
	sWGb4bIIzg+ogTrSX/Pyq2TrkO8vpcd2iL7BJk87nutRgkoKrdh+8C3QeIXLMPncO+3tSvIL7X3
	mNQDluggOjUNCtTpPlyVkO5Cpv2NaC7RlHEmbwT+xnfPn9Tb8srBen/q8a3gV3AoS5HjCuA1yCs
	bsmx6pE/uMo6EZ3m+NOdxZZfoRWAqygG3+faFfHLuRr5Hw6tpuLHAdrP4PKODYov4uIMYEUj8sk
	GJ4k4O0Msz9v8fxOjRAZKbKqAtMX6rxOl+IEI0BhGyhwC63SJMEvS1eJAZ9ezNxrMXi5OPTJLtk
	0ug0fKrB+EAhJCZWvftitpY/foy1JFAH1iWE13eXcNVQ/73Um36ESCf578csDz6ZALYjXXgE=
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bb88826c1fmr804706945e9.32.1796255593900; Wed, 02 Dec 2026
 15:53:13 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261014005553.71803-1-nikitash.mariiaw@gmail.com> <20261117133150.817227-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261117133150.817227-1-arend.vanspriel@broadcom.com>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 2 Dec 2026 15:53:02 -0800
X-Gm-Features: Aa3M54qU-kSut8QIKHqmiKqzO6LooqyVmecYG3WG_F2vrkmqmzu7G_PDT71MWww
Message-ID: <CAPDEY+XFAJMNRp6fK-ED1w8E826QyhWBrscbG95xbikiPU20oQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org, 
	morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	codemender-patching+linux@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arend,

Thanks for the feedback!

On Tue, Nov 17, 2026 at 5:31=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Tue, 13 Oct 2026 17:55:52 -0700, Mariia Nikitash <nikitash.mariiaw@gma=
il.com> wrote:
> > From: Bill Wendling <morbo@google.com>
> >
> > brcmf_fw_alloc_request() constructs firmware file paths by chaining
> > strscpy() and multiple strlcat() calls for the module parameter path,
> > separator, base name, and extension.
> >
> > In preparation for removing the deprecated strlcat() API[1], format the
> > complete firmware path in a single snprintf() call.
> >
> > Link: https://github.com/KSPP/linux/issues/370 [1]
> > Cc: codemender-patching+linux@google.com
> > Assisted-by: LLM
>
> Is this Cc: line necessary? Can you clarify its purpose? No need to clari=
fy
> in the commit message. Just an email response will do.

I'm shepherding this patch from Bill's larger strlcat() removal series
[1], and the Cc tag was inherited from his original submission. I'll
drop it in v2.

>
> The Assisted-by: tag shows this change was produced with an LLM. Please
> follow the guidelines in Documentation/process/generated-content.rst so
> it is clear what was tool generated and what tool and/or LLM was used.

The initial implementation was developed with the assistance of
Google's CodeMender agent. I added Assisted-by tag in accordance with
the guidelines at the time of submission. I'll drop the obsolete tag
and clarify the tooling assistance in the v2 changelog.

>
> [...]
>
> >       for (j =3D 0; j < n_fwnames; j++) {
> > -             fwreq->items[j].path =3D fwnames[j].path;
> > -             fwnames[j].path[0] =3D '\0';
> >               /* check if firmware path is provided by module parameter=
 */
> >               if (brcmf_mp_global.firmware_path[0] !=3D '\0') {
> > -                     strscpy(fwnames[j].path, mp_path,
> > -                             BRCMF_FW_NAME_LEN);
> > -
> > -                     if (end !=3D '/') {
> > -                             strlcat(fwnames[j].path, "/",
> > -                                     BRCMF_FW_NAME_LEN);
> > -                     }
> > +                     snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%=
s%s%s",
> > +                              mp_path, (end =3D=3D '/') ? "" : "/",
> > +                              mapping_table[i].fw_base,
> > +                              fwnames[j].extension);
> > +             } else {
> > +                     snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%=
s",
> > +                              mapping_table[i].fw_base,
> > +                              fwnames[j].extension);
> >               }
> > -             strlcat(fwnames[j].path, mapping_table[i].fw_base,
> > -                     BRCMF_FW_NAME_LEN);
> > -             strlcat(fwnames[j].path, fwnames[j].extension,
> > -                     BRCMF_FW_NAME_LEN);
> >               fwreq->items[j].path =3D fwnames[j].path;
> >       }
>
> Please address Kees' comment and collapse this into a single snprintf().
> Note mp_path points to the firmware_path array so it can never be NULL; a=
n
> empty mp_path simply prints nothing, so something like the following woul=
d do:
>
>         snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", mp_path,
>                  (mp_path_len && end !=3D '/') ? "/" : "",
>                  mapping_table[i].fw_base, fwnames[j].extension);


Thanks, Kees and Arend! I'll consolidate the two snprintf() as
suggested while preserving the empty firmware path behavior.


>
> Regards,
> Arend


Best,
Mariia
[1] https://lore.kernel.org/all/20260915081910.4142719-1-morbo@google.com/
