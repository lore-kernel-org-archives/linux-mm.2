Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58B32606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxUJbFpH
Received: by kanga.kvack.org (Postfix)
	id 51EF26B05B8; Mon, 21 Dec 2026 05:52:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A8A86B05BD; Mon, 21 Dec 2026 05:52:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 397C86B05BE; Mon, 21 Dec 2026 05:52:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A10426B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:52:45 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D0D581414E1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:52:43 +0000 (UTC)
X-FDA: 85567677006.06.52A1F65
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	by imf04.hostedemail.com (Postfix) with ESMTP id E3B3A4000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:52:41 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rxUJbFpH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797850362;
	b=pxvNQVmWG9DzeEE4urbPH1SykoLTqnN4yG1Gc2pcz4A/+6RpiSOA/X8mbrBa9Q7E4856RS
	/S7R/59Hqf9X5Jt0r6u2M+LKvCTBhqBUlueS0OnwJ/DJ3zEwHnKq8z33wqfglAaNjeQItl
	jkQwgXsQ0HBwr3Vx59FkcTDY2fi5GmQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797850362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dxKv/3x9yd8XY9q50T25b7prMeufLvCNon4ONh3Zt7o=;
	b=zfKsfbfEdadXfEqYiMzzd4TROAnb/8GbwFvdZb+j1mXW0DCSXvwSIe1A3xFftctlYZcEvA
	qFx98wlISxjOqmuIUm9h+qGpaeH6eVrUVX3QGLm9O+KWEpvMA7aiWWSMM3H9hr4tCavT7g
	NHNx8f1IwGB+xcDVViFMYQ6Yob/MW3g=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rxUJbFpH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4860047a12.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:52:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797850360; cv=none;
        d=google.com; s=arc-20260327;
        b=Nw637ENZlRAoTkrTUiimLOWJTAG/Ys8CC6Rmm99AY6AzDAdhdB2KT7pGWrwMfL8DP0
         n4XmQqB/Eh2Qx/lYEPeJz8uvG9VQShcH81Lad+ebnREj3OPfXbzufE3M3tKkUz3GYKZ1
         ZaQxNkOVtQOgszx0q6avNGgDb0qoQwIdFCPWwiba4FwVXGhSmy0W+/tY2peMC9SYoX/t
         cr0U2YI7dXhvjL5C4Z4XmZ6gX7XJhVhGEaFybKmSfzOXkhKazEyGdVZP3ODcw0lwDTQj
         uvgwvLfcvfvfK5svmPAZ9UgBvE7Dy14sKJB/MElYRtvSoc0c9/twlLDrGHYC7Xc5fCKJ
         44Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dxKv/3x9yd8XY9q50T25b7prMeufLvCNon4ONh3Zt7o=;
        fh=FzpK4MUXqNT1VVoDcLTZsHj9dFhRxjNPgNPkItlar/Q=;
        b=IoDhumb19T7bv5AN6rqJDUADPk9b5Ytt+uPYL0A95mFGOuyLm4KpILng2D1jD9J8sT
         o+pv3KmpgZW9AJKC90BWiU40J148lDIT6gldm89CY1aD9yDcGwN72T0z1X6aHcrFzwKD
         Kfl1RIS60zwXmJrPUhHxKkR5MSveq7gfXfOzJZGYvPd4J8X1mr8FVavxmqqNca11mq1X
         RIfJ89pU9Xjb9PJuK0B/RG+zFjDInX7VSKH+yh/Skp6CingQenN9x9hhkOwCkam9V7UU
         QLPfstYx3YgD6ekdvCzeGZpatEL4HBUwGbgz2ZCtV1BObRfnjY4HmK76X/HmdLSTxVro
         erZQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850360; x=1798455160; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dxKv/3x9yd8XY9q50T25b7prMeufLvCNon4ONh3Zt7o=;
        b=rxUJbFpHqRNR8PoVA0UdM00GnGYl1AIcV5Ldvt7iBhXpWaEhpYUVFiQU2Ql9VwW8qS
         b8BIASLailIrii33bqK+m0tGbQEf+xuaQ7L+C3uHiciZ+2HoKNDYpymLvkCcc/c0IlrJ
         q2nKUM1Ba1/f4N070BKSEeinActDKMNgUIQSUfmD4k8rRtpmeq7Q7C9DkuhCWIjtQutJ
         r/apDarEVMnVmH/X7zA6XtC183Q1q3zcqB+p0DtyOc58vzffdGBtyfTOGjCY5zzUDPFI
         chkLHbzsvjojZZzReMzobBDAVUMJ5ww3Gv5cmUEmzi8O0xxsliu+KQBZqelz77zPND5K
         xqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850360; x=1798455160;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dxKv/3x9yd8XY9q50T25b7prMeufLvCNon4ONh3Zt7o=;
        b=yarWAEdfBLG3q0aTwFENJUQuBxZW0kMxK2Vx5FCN9eASuyamZVqu46g8eV1D3+vWap
         wIbhpl6RHL5MDCzdcyx+tY7+9jkUyLo1w0HQ6gWVr8XBHP34SssvxbyfL4CXdWoDj8Di
         2BaRi/Rr8nv4QXaTASZlS2aMPkrTJn6t5iZCCJJelkgVn3XcrMkJk/wy+TF3hJaTpNwA
         UdZ/53bml23C6kChQvKiZ7LzhXsM/RJIQ/d2pibTDlwauWMYhtYli7U9ZQ9PIPSDtf5H
         6gWJmlaHoE9SsC+oLPGuClcfL0efem7omkVI1Wd6YCWpjiO8MKA7huqCrhTZGGNATeEx
         PMoQ==
X-Forwarded-Encrypted: i=1; AL+hErGhYraSVSOv0Nb7ygglV1DOaDfsTpxbu62tAiRQ7wbnp40HL1TeX6I7uOk+CGdcX937KLjJG32Z+A==@kvack.org
X-Gm-Message-State: AB4q+uEhpeBROZOIUiz7UALoMW1t0h96Fir7//Bk0W3wOprzdc7Ax8dS
	vwiuv1VY7jg6pwO8g+b/8zcMKTjbJLlErQnWsPQpM0kWtQtrDPzZ3ny7DuShYRm/nq+AJD48ze0
	pe/J0cCxRdZSarXUrXyB8q6TnHbcp/CA=
X-Gm-Gg: AZFdTZfIqCSn/cR0ZrNY8MbApprM/apmqy09nY3mEMunakGPmm9I/D+Iy+YgXBWKTpu
	cGV3/4d8ftW+DSMqcePRfbmDo1QTnfzzjb10BFE0Tc7rIzd38ymlcGcDvU4pkdkNxPWv6+Otxyo
	5emYSAps61xgoE/96flWdoBtvklxrUGBDdq2d8nh6gkvUwZx9L1ukc41mbxIpTmLMWYmrQf3btr
	gnUeINrM2/zc8y6k2Cps3AFIU/oqqfj74JxA/WAiDIbnnV/+SEmYm/qRtFRO11bRZvree9eRfGN
	rbTzPIeHvv8vgkALL9H6aDa3QtZ5MxlDdkOOGI03rrNKuJJCpDqBBPiAR8jml+gEkwt7q9JkhfJ
	B5TQfwZ7kTzicZVrrEwg/lHHh3ljAlSPmcH5zkfCxOnhRJu7ldfvf/IjwY4EcLn6rM4k2Z+aSO2
	yhuiieuCiAKNE2r9T/cTtCeHVMO81bqbO/3JTirbnKpvYY5ZD0Y5FiDtnSzQuR
X-Received: by 2002:a17:907:9d19:b0:c54:9fc0:dfc9 with SMTP id
 a640c23a62f3a-c599c693aa9mr404284366b.13.1797850359920; Mon, 21 Dec 2026
 02:52:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215121904.3777003-1-xavier.qyxia@gmail.com> <20b823df-7a3e-44a8-b88d-39b67a56a766@arm.com>
In-Reply-To: <20b823df-7a3e-44a8-b88d-39b67a56a766@arm.com>
From: Xavier Xia <xavier.qyxia@gmail.com>
Date: Mon, 21 Dec 2026 18:52:28 +0800
X-Gm-Features: Aa3M54pXISKY4AOJKh27L4QtPTllTlnh7MzLv10QuYx9wlPGjOlEmizCW-eTU5s
Message-ID: <CAEmg6AUTyi-K470dNkDp=HUrjOvz+pKXULjPSi6ZyiffJYBUsw@mail.gmail.com>
Subject: Re: [PATCH] mm/page_alloc: make decay_pcp_high() always make progress
To: Dev Jain <dev.jain@arm.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, linux-mm@kvack.org, 
	surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, ziy@nvidia.com, 
	Andrew Morton <akpm@linux-foundation.org>, huang.ying.caritas@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E3B3A4000F
X-Rspamd-Server: rspam03
X-Stat-Signature: fj1ki6uahx3h1mu1opz6hiy8woaagrdz
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797850361-187498
X-HE-Meta: U2FsdGVkX1/ii4/ELGI0jMJhK82+ZKjjlX4UO4qKE4VrXJKDxTqRYehw89M/LzoHVJF0UGxViqDJcSTN2qZbo0a1So4xrXnXsVGtA1iZnImL7sU5oHITnogcAlLwQGuY1OHBMk1ZBOGgzxBsLNMoJw4S4BOw2qNgx1ZDj5xEnbHmz9x2d7bs5n3FTEvZTJn9w4shFu4hBqJ+xrMWRZhOqsS7dXXafRWCSa0tSXAA2XiJwT9gH6xT8bke22r6eLCJ91GdDAWiojLzwINKR/s+KVmqtI6hig0PxNA6eG5rkivL+7TY1aGjUV/hO6z8WiWflGPbsNSNA0Yo9vJ1PWIQj4jXTVGM5NOsHTpP7WQ+zgjkt2iIPmxQGFMOEsJLXI6MPDHXiysUxAn7AdbJFwQ60zqTPjA8DmUSV2Nms57fsaDaIcRWmcrd4KpF/DHGtIKTmWfLOlnsbGf2XjNX/D6bD0zjhYNba8PIrTILzQPkId+SA1/reazOzGXDcOUuJJJZW/4iNDKVxhcL4xJdbZiBWK646epoPDcV1FGbgo6DA3CIu0XRwdXBJOxTUegj+jwjGmxZjJs53uLMcrMWTl8vLLn2MhuE2DuFy+HdqTxM0CLVHvL07KmXqvdMbZAyWorX/t5RqE9rd30KbdSRxNo05EyOekekXonzyW+/Cyn0MRo/zqvqEHf2wlyAXsbE11YUd02UljqXQ9z5HtluYahcbsJp59PYPYodJqL0RimnzBq6BMaL6K+BDGOtI9XC2yFIYVImftAbCZMsdELjsngHWUJKuvSubgbwtagzSuQ/pi6Mi+6KG8TpYOWKEPpD8pn064Z7fiJHaOZ8gySno5c8y1Xc7OiB4j3qcwCtx6uEvJUK/dNWcRlp/rCP4Mc2/0Auz37uFB6++3GmmJee7OzM7e3qlL4JM12tjq6LeG+CptM64Mt0ApTit3SyZVU0wP8XRd64J9JkTfKxI/DJRnu
 lrT+si9j
 /PniUtzDIal0EJHPBUPFb+S9riosh+mXT2/I3rD+kPHcZsvSu6NeUAwcd3HtEH2rge8YjqqB0ShfzeZorZjBL7hqUTPWz4dZXlG3a4KeTHs+/Fl0LMxZHIr6dBrrR4AJxf1Vpwa+oc3C2iOq5VPzCjM/L4JcfLpOBbRivieg0Tld47dfneRI4dPGcFSi4xPEBmv93Vi4Fc5xjG4DoWtKc1dy5MGif3oMjXdWhOmePlJJdOe9+Yq9h4bhnNjS1x2a7J5ER5uW5rqJepgf65EvgGbM0bvZxsQGCpc+w7B7+7kAkTdK14YlVpI/xK7bv4foL5BR6aQGpQUf7UCNQ9/ihcXAK6nUmgahVlil272zXrNMf+jJfkC3cUTt+x67vPmwhyUkWrjB3aS00+JIXiuGotFiw/3W1s5tawYpbHpj+xkjlGIH5UMd35MEm6JE6h5xBKHmQLN1HLwKfKWUCnIDEpQUNU5tmYuLdLJ0Qy7ROurd/GfcVx7W7A7l1kb/hPDzVwvQ9cdPKyuxcCrvBFFLKdY87ewOIJwSmSoRBj+nxkGzGwDvukEGGZX3vKIkHYLMz9GMaAJ064SbAQ8Zn7iQ1EE7kNlvmkiCXssVPFOsH/+Va72nbdgZTLMETdnRciJZOCsQhhRv1JPE+WedShvyLZiDuZ7Q1xg5Kok36rA2+L/Fb7e9ibhv84rVFfUmXPjy09pt3p04pxleUT7kGfjO4Y0J1PkprmoBErFIzcKmQuG2nGg72deapnVN8yZTdMnj5Y/TFfEwLN1siQx3R2Ubt+5fCU8DrOxax/MWfdukLLo76kl9gYWLaLdsA1UolwCPydKzg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dev,

Thanks for pointing this out.

Indeed, FPI_NOLOCK allows pcp->count to temporarily exceed pcp->high.
However, in that case we still make progress by draining pages from
the PCP.

For example, with batch =3D 1, CONFIG_PCP_BATCH_SCALE_MAX =3D 5,
pcp->high =3D 16 and pcp->count =3D 80, the current code sets pcp->high
to 48, limiting the drain target to 32 pages. Forcing pcp->high down
to 15 would increase the drain target to 65 pages, defeating the
existing cap intended to control latency.

In the case addressed by v1, pcp->high can remain at 7 indefinitely
even with an empty PCP, so no progress is made at all.

I'd therefore prefer to keep the change confined to the second term
and preserve the existing drain limit.

What do you think?

--

Thanks,
Xavier


On Mon, Dec 21, 2026 at 2:58=E2=80=AFPM Dev Jain <dev.jain@arm.com> wrote:
>
>
>
> On 15/12/26 5:49 pm, Xavier Xia wrote:
> > decay_pcp_high() lowers pcp->high towards high_min.  One of the terms
> > it takes the maximum of is pcp->high minus an eighth of pcp->high, and
> > with integer division that step is zero once pcp->high is below 8.  The
> > limit then stays above high_min, for example at 7 with high_min 4, and
> > decay_pcp_high() reports work left to do on every call.  The vmstat
> > worker keeps re-arming itself once per stat interval instead of
> > stopping while the CPU is idle.
> >
> > Make the step at least one page.
> >
> > This needs high_min below 7, which requires batch 1, so it is limited
> > to zones with less than 48 MiB of managed pages.  In a guest with a
> > 40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
> > vmstat worker kept running once a second for the rest of a 40 s idle
> > window on an unmodified kernel.  With this change pcp->high reaches 6
> > and the worker stops (6 boots each).  On a zone with batch 63 the
> > sequence of pcp->high values is the same with and without the change.
> >
> > Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
> > Assisted-by: Codex:GPT-6.3 Astra
> > Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
> >
> > ---
>
> The idea makes sense to me.
>
> But you could also have a case in which pcp->count - (batch << ...)
> is >=3D pcp->high: pcp->count can be greater pcp->high for
> FPI_NOLOCK so maybe this is possible.
>
> So what we want to check is that after this tuning, did pcp->high
> decrease, if not, decrement by 1.
>
> So something like
>
> new_high =3D max3(....)
> if (new_high >=3D pcp->high)
>         pcp->high--;
> else
>    pcp->high =3D new_high;
>
>
>
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index 2fef4092c913..06c79da5536c 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -2596,7 +2596,7 @@ bool decay_pcp_high(struct zone *zone, struct per=
_cpu_pages *pcp)
> >        */
> >       if (pcp->high > high_min) {
> >               pcp->high =3D max3(pcp->count - (batch << CONFIG_PCP_BATC=
H_SCALE_MAX),
> > -                              pcp->high - (pcp->high >> 3), high_min);
> > +                              pcp->high - max(pcp->high >> 3, 1), high=
_min);
> >               if (pcp->high > high_min)
> >                       todo =3D true;
> >       }
>

