Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BD3C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vhbrQpOI
Received: by kanga.kvack.org (Postfix)
	id 861A76B05B5; Mon, 14 Dec 2026 10:21:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8123F6B05B6; Mon, 14 Dec 2026 10:21:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 701186B05B7; Mon, 14 Dec 2026 10:21:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 450D66B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:21:21 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D5B2080CA7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:21:20 +0000 (UTC)
X-FDA: 85542952320.13.BA3F3A2
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	by imf27.hostedemail.com (Postfix) with ESMTP id E9E3B40005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:21:18 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vhbrQpOI;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf27.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797261679;
	b=fo6DwDjZmmJJZWMapEBVUX9lFdrNgqZV7QY5LwGgnMXVNDjQe3LbpEyeSyPx4Ai6FocheX
	9M/FLtajXKevtQ2nrmHoVIMOe//xo+pz/J0MSgS7PCRBxJ+77j1xyatTObHhQls7J7UWFQ
	532W2PM0N7OxWRc59ueNlDje4EwdM3A=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797261679;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bp7o+shcPBc+mjfoUH3BBMCYbBI9N9tOIs4L2ntut+w=;
	b=ifnFPAvroQJZcuVUpYuFm5V7bTVUnnaaaoFcVAWMlLKPwOrZYLH4zecPyYDsjJZV/W4IBE
	5yMBEAsy17GZoayjzmLnLv5tiymHbXW3/I5JiR8cmAmGAcFwLtQSd+EImpfBkN6xelVakz
	tT1T08VbaI5CbQZtv7PORNbND524mA4=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vhbrQpOI;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf27.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=gserdar734@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso2403194e87.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:21:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261677; cv=none;
        d=google.com; s=arc-20260327;
        b=RZlZ0qO6lVHGbdXZg7Fn8LkmufLugzkDYMPMOTIVn+1fMO5pkHA6sTqtwVoarxfrrY
         FXzSJGfceNEuSYUK/AVfqE5FwbZ/JXe6xvOESpV3+levwKt9jWFjsiQFWnZZdIohnDO+
         Yd7iOU7uCSMMS4t0rwzuxA98kcr9yWbCdY+cjKhjjCQBoLfKPkm4phGEgEP5935TKn/H
         CB+PGszULf4HoNcyEVVbvch7ILUB51mo+S1M+7dPgEUmu7lg76ZssTm1Fk/2WIiFyv2a
         4tMpBq5BiUYJkNXfYDYPTkWU6OVMs+wUvjMBSGtwihEmAhXXjTGbWxGagf6Cjag66GZw
         yI7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bp7o+shcPBc+mjfoUH3BBMCYbBI9N9tOIs4L2ntut+w=;
        fh=ePaN0TBHeOaNTMz8b96Ujc7mp1D1+N96BAC+EJRD+Ac=;
        b=ho8weQig6gEchkDB0kUpO1lZeSAcps2Hztdw0/3R2viLviQoZjjY86hPm2+5YbFj3j
         nSi4PdY8ROLirI2MMTQ04ngH0wRGPMlJqp9fXJHYvJBSZtIMuyNna+U0A565L7toYaSt
         ar4z3CrEq5f3+zcMvJFkaIruVSuR1rO37Jo/pK/z/BTguQBpCWBTNGvcueZjCkFRG6Fs
         M8IZw7tHLM7j451cKFrR/ANCXGCi21dyVmvvSWIDllm3lA1uLy+3+NYjAhSnaKTBzH88
         i2vbKgj3/YXZ611+VSgrCMQHNwU5QPxAi0vTPnoPmWP9k1pzbus2BtBFfezzCWChquH6
         dBvA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261677; x=1797866477; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bp7o+shcPBc+mjfoUH3BBMCYbBI9N9tOIs4L2ntut+w=;
        b=vhbrQpOIpDzHEZhzo0pevlgEUoGWcDqzNti3rzKeqPTuvpUVCt0a02QNl0fjfUPfz5
         oxqEvU5950+GC/bMekqZJA0gGcYHKME/G/Sm8lMUrzql8NFXiwSNmCI3V/SH2kRa2SBU
         bEm1RFzwWKzzJsQZljOYnQ5VH1x2Vq187DrQIjm31SdeYUe+XLdDe4p542E5/zLxGaWr
         ZMOINTEOUZpudao0rajy55Dxb6b+70UHAsSkhJ1Dhoq5iMdWAJwvvzRdUB5zMaw6n6XN
         b7gT0UNo1m+dmNgPFJOb54ibxdbugcQ5JI923ddImRWW8O/mWIyHpx2/63HX6DiDmG2b
         diPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261677; x=1797866477;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bp7o+shcPBc+mjfoUH3BBMCYbBI9N9tOIs4L2ntut+w=;
        b=MuI6BumXxwQw/ZeVHJ9gD0hSuIaRH1/aVuXKoybWcL96GuuRkrDK3cKa1124LkpWmi
         KlS2nyb3771rq/wwWqOaZx7LS9fszoVi0MGURTaR8M/c+7xuYX1iqm90k5sL+8CPJO+W
         juxouf7NWeM7zDLvZny7Auy/2IAUUqnh2kbB+kwNJeFmEXH8I4e/JqkgoIvpRgfdMp5I
         xPF4FDQoPD7qgW0t7hnppOYIiTRxqJxHQ8w0Kep0MFUnygWpA9HMc3Cj6jka/f3Zvewc
         4x69pzyRV+mh0cHhmW23PHqd7szkCHtMMg0SLxCnN+N7eEUfk/AmPNbn+JucjO8LtgXP
         lhpA==
X-Gm-Message-State: AB4q+uEkdPgRpmm/vSScC76NgQAKzmS6DBVpt8Oktr/Sfx4sdppEiolp
	E3kwh6nu0mgFAxnTlM6Wj8Rejx8gv/AvL5cZMq0AsOqwSOgV8XBb20O7kT6a+8omQMjxSu24tYC
	zzuJWwTlkShsP539LuGHIxXj56CtMMtw=
X-Gm-Gg: AZFdTZc8oQXAuQ5OK99qhGvTuI1XJREGAlw0kq+JzVzrWu8+itiI/3s8z16AY2uFO6b
	YFPZ9ZgyAtsxUT0xE2RUgtz3PpiXxCwwaIg0hI2StRIa52t64iZ15EgcEryanf/7/GGYtxT0CKY
	9VO7JbZJq9VetvtshbJscmYUpdN1cIi2gnDB9xLrPoOz+tzCUCkAJDd5S/uvi27ZJvCKf7aAyw5
	vsk8ZEGebSeyYRRkSJwdFfZdYwsGx56nLYQ+uQG40ue9oxOC9kuSmGMbSJwUFHj0VcVt33piNKp
	HI2ElY5+44DOb8FFVBSGSSqF9/2U+eMdciYN/P+k0Xz+Ff5KqlddweX8tkxKPFbTEBw6cl/CmD9
	GVVD4eFaivSDMuU0aXxBVljJgGko8KMjTIDcZ9WiiHzu5oIUE8FCsvWdwCA491eLzCsAU
X-Received: by 2002:a05:6512:a87:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c51894fc5cmr1599481e87.32.1797261676691; Mon, 14 Dec 2026
 07:21:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214151843.292318-1-gserdar734@gmail.com>
In-Reply-To: <20261214151843.292318-1-gserdar734@gmail.com>
From: Serdar Gultekin <gserdar734@gmail.com>
Date: Mon, 14 Dec 2026 18:21:05 +0300
X-Gm-Features: Aa3M54qklmGlzNSmDzCz06RjJgTIe3GNDgp9DR5z2BFQVWSwb56_vI7RPt1t6hc
Message-ID: <CAE6xtyq69mg_uO+Q5e56VCLFbJSyu4nD+m6vKdGm+ZdAw969gA@mail.gmail.com>
Subject: Re: [RFC PATCH] mm/huge_memory: skip huge leaf check at unchanged VMA start
To: david@kernel.org, akpm@linux-foundation.org
Cc: linux-mm@kvack.org, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>
Content-Type: multipart/alternative; boundary="000000000000cec6bd0662999775"
X-Rspam-User:
X-Rspamd-Queue-Id: E9E3B40005
X-Rspamd-Server: rspam03
X-Stat-Signature: ck8nkzxtmcdayt5njp9ogbt1kbkqa7ny
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797261678-568231
X-HE-Meta: U2FsdGVkX1+J741XpToAWvHzsPFNQLWtgP4tsuR4dAe28U7Y5yLBvxL1uyh5/hbkiy/wVbsDONy2ywHWmjuB87dXm3X6gHrxRcunfXXfCtFkiwmm9dnwbySml+J9B31yPs26FHinZQGwHT7Es9+dovefslv1lBJxvRE2wLbcRDR0+uEkw3VJc8DU4yYmiheViTPs45XQli/kwF8K33omKzXAGjb5XVZK5TLu/R+Y3aKRM25Q/VF0XRW1RfycM6xTHanUTaTUzJrIfpmcWoxoHafBJ0ZJNxbR6CeFFbSS8Oae36TxVLaSwQsV71jaUhmaxsI/ogD+PU2atEzxVijCUCwktoEGIWZ+TldW7ADrN9xUcnVPgov0wUaYm/F+sMdadYx8qnrMBNIuSGEc1Q9tbu8o4rEID2eya9N+shN7gnAIO157fv0c22GLRgztOsLbDA+ADO4i+srox86TA9bT2v1GMf08yRXBFAYrpxyQkPN6sq73+kBUZbYtxEeIXyrbCR82oO2dqe3kUvsktqaCv3jjRNA6sMLeD/VLTulM9ZE20bmWsTpnyoI0UKAq+qCpc7fmkLOiy7UPKJktK89AyuWiUlUOulV3qQGrK/9zzxG06dMKJ+T52an2Tkq4kqBDaCVnKKOKFHn1WIe7YLsS71ngRvENK2V+zXJEsytk/D07wQ1UDxzS5w1NFOL7GSr5ta0nq//dkUUJ+RQ05kwmPGi8oxH3FQks4bQxGCZvSWCzRorh1GYZ50APa+TPfjYgSyQgp4iCDpUFPfv57NOmmLUFtywJ9PqPoC38TsyWnLXXkXXPUn4J9VAIbfLzHDELl3wMh2xuS0ubp79FlKbeFNcWys5YofwaW+BxA1+FAsbCyWFapQ3WbsFNJ/L7dmn49BW6filcmas1uWZIOYJkwr34OqZrNR9XpXQzGecqka/22SnNyAzTuoTbl0AasA8SPSGd0d/S5USjEWvtQTm
 NL5rwl1p
 +eVKwOu3JsMi02myl/pogl0Fb5XucGh8fGz15poXTP/Jz+ztwygOf3KcY8zt3TdWpiHiEgFQTfQ43xW6kVpZW7FFAxNQlnTwVCQ4L+1ZdV6fH/qUfJVv5uFyfewlXj5iR28He7N21zXgmaWjC5ra/+pkax1DwWiVJ6kA4PGRqPfowIuFisHjB5EQQGhT96KV/oDPJVYWCxf214f8/DDHecW4GIAbDZsVJPCPe7JNud1wEN8GFwm+/UjqDfpy5jlPyeOCbnj1LOfmVZ/hE5Cyigl9fx7hh96qmDGAC7KfuSoQwj6rHiq7Ahz0aaNUE68882MKJuTtIF9S5c7mb65/qYCWv6hoDx/RPn6lgvOWC+OTfjSU4DSy6XAZsk73h1wGFLK7KPKJcSZs70XgGAZzS7ThOdVXPkMd5Auxd1yWPnXmGtp68bAuJgIibVsBT6Myc7ksoyFsh2kWmOUeYHKsAoe7HOTDmdQ957IWRKG+4y6ToB63hgsgEUxoLKiwAc1yKmG/wFoRHqbF82GdIpHUmiDIfLsOtGECZUuR8P2jr/PJOaXBY1FcvGacMvCv64CHMxXTAreqfo+xNuMc4eRCZaTAPDvQvYc1BouQy4nnb7BsMrxkPqtJ1g6gx+KWAtknrkpc/chmgXp5wTeYXUb3PZrQ/d0+CuBGF/X63pjX23EnB1iyj8S3hu40S83H2GFf273esWhkiT5+xcw5encMAJGSWmtRAWF0RtO8BALVoSGSN1+iyumgdc1jDpEOv0kgUIwuZEzxyjmH4wVw9lal7Dvta+Ycq+LSajRMeQek3m1JOB5U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000cec6bd0662999775
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please consider this RFC withdrawn. The benchmark results don=E2=80=99t est=
ablish a
repeatable performance improvement. Thanks for your time.

Offihito <gserdar734@gmail.com>, 14 Ara 2026 Pzt, 18:19 tarihinde =C5=9Funu
yazd=C4=B1:

> vma_adjust_trans_huge() checks the start boundary even when the caller
> passes the original vm_start, as __split_vma() and vma_shrink() do.
>
> For a PMD or PUD leaf to need splitting, the boundary must be unaligned
> and the full aligned range containing it must fit in the old VMA. If
> the boundary is at or before vm_start, its aligned range would start
> below vm_start. Skip the call in this case. Keep the checks for the end
> boundary and for the next VMA.
>
> I tested an anonymous mmap/munmap loop on a Ryzen 5 7600 in QEMU/KVM
> with 1 GiB RAM and two vCPUs pinned to separate physical cores. Each
> iteration maps and unmaps two 64 KiB read-only ranges. The ranges are
> either separated by a guard gap or adjacent so that the first munmap
> splits a merged VMA. I used the same config and thp_anon=3D64K:never
> for both images, with boot order baseline/patched/patched/baseline.
>
> Median throughput over four runs per case, in iterations/s:
>
>   Case                  Baseline      Patched     Change
>   Whole VMA, 1 worker    340,976      337,343      -1.1%
>   Whole VMA, 2 workers   441,588      389,202     -11.9%
>   VMA split, 1 worker    240,459      248,703      +3.4%
>   VMA split, 2 workers   277,678      218,476     -21.3%
>
> The one-worker split case improved in both adjacent boot pairs
> (+2.7%, +4.7%). The two-worker split pairs moved in opposite
> directions (-47.6%, +20.8%). I cannot distinguish the effect of the
> patch from run-to-run variation under contention.
>
> Both kernels passed partial unmaps of the first, middle, and last
> base page of an anonymous mapping backed by a 2 MiB THP. The test
> checked that the hole was unmapped and the remaining data survived.
>
> Would this shortcut be useful as a cleanup, or would you prefer
> stronger performance evidence before considering the change?
>
> Signed-off-by: Offihito <gserdar734@gmail.com>
> ---
>  mm/huge_memory.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a9..cb3ba35fd 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3607,8 +3607,9 @@ void vma_adjust_trans_huge(struct vm_area_struct
> *vma,
>                            unsigned long end,
>                            struct vm_area_struct *next)
>  {
> -       /* Check if we need to split start first. */
> -       split_huge_leaf(vma, start);
> +       /* A huge leaf crossing start must begin within the old VMA. */
> +       if (start > vma->vm_start)
> +               split_huge_leaf(vma, start);
>
>         /* Check if we need to split end next. */
>         split_huge_leaf(vma, end);
>
> base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
>

--000000000000cec6bd0662999775
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Please consider this RFC withdrawn. The benchmark results =
don=E2=80=99t establish a repeatable performance improvement. Thanks for yo=
ur time.</div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">Offihito &lt;<a href=3D"mailto:gserdar734@gma=
il.com">gserdar734@gmail.com</a>&gt;, 14 Ara 2026 Pzt, 18:19 tarihinde =C5=
=9Funu yazd=C4=B1:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x">vma_adjust_trans_huge() checks the start boundary even when the caller<b=
r>
passes the original vm_start, as __split_vma() and vma_shrink() do.<br>
<br>
For a PMD or PUD leaf to need splitting, the boundary must be unaligned<br>
and the full aligned range containing it must fit in the old VMA. If<br>
the boundary is at or before vm_start, its aligned range would start<br>
below vm_start. Skip the call in this case. Keep the checks for the end<br>
boundary and for the next VMA.<br>
<br>
I tested an anonymous mmap/munmap loop on a Ryzen 5 7600 in QEMU/KVM<br>
with 1 GiB RAM and two vCPUs pinned to separate physical cores. Each<br>
iteration maps and unmaps two 64 KiB read-only ranges. The ranges are<br>
either separated by a guard gap or adjacent so that the first munmap<br>
splits a merged VMA. I used the same config and thp_anon=3D64K:never<br>
for both images, with boot order baseline/patched/patched/baseline.<br>
<br>
Median throughput over four runs per case, in iterations/s:<br>
<br>
=C2=A0 Case=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 B=
aseline=C2=A0 =C2=A0 =C2=A0 Patched=C2=A0 =C2=A0 =C2=A0Change<br>
=C2=A0 Whole VMA, 1 worker=C2=A0 =C2=A0 340,976=C2=A0 =C2=A0 =C2=A0 337,343=
=C2=A0 =C2=A0 =C2=A0 -1.1%<br>
=C2=A0 Whole VMA, 2 workers=C2=A0 =C2=A0441,588=C2=A0 =C2=A0 =C2=A0 389,202=
=C2=A0 =C2=A0 =C2=A0-11.9%<br>
=C2=A0 VMA split, 1 worker=C2=A0 =C2=A0 240,459=C2=A0 =C2=A0 =C2=A0 248,703=
=C2=A0 =C2=A0 =C2=A0 +3.4%<br>
=C2=A0 VMA split, 2 workers=C2=A0 =C2=A0277,678=C2=A0 =C2=A0 =C2=A0 218,476=
=C2=A0 =C2=A0 =C2=A0-21.3%<br>
<br>
The one-worker split case improved in both adjacent boot pairs<br>
(+2.7%, +4.7%). The two-worker split pairs moved in opposite<br>
directions (-47.6%, +20.8%). I cannot distinguish the effect of the<br>
patch from run-to-run variation under contention.<br>
<br>
Both kernels passed partial unmaps of the first, middle, and last<br>
base page of an anonymous mapping backed by a 2 MiB THP. The test<br>
checked that the hole was unmapped and the remaining data survived.<br>
<br>
Would this shortcut be useful as a cleanup, or would you prefer<br>
stronger performance evidence before considering the change?<br>
<br>
Signed-off-by: Offihito &lt;<a href=3D"mailto:gserdar734@gmail.com" target=
=3D"_blank">gserdar734@gmail.com</a>&gt;<br>
---<br>
=C2=A0mm/huge_memory.c | 5 +++--<br>
=C2=A01 file changed, 3 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/mm/huge_memory.c b/mm/huge_memory.c<br>
index d065b26a9..cb3ba35fd 100644<br>
--- a/mm/huge_memory.c<br>
+++ b/mm/huge_memory.c<br>
@@ -3607,8 +3607,9 @@ void vma_adjust_trans_huge(struct vm_area_struct *vma=
,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0unsigned long end,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0struct vm_area_struct *next)<br>
=C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Check if we need to split start first. */<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0split_huge_leaf(vma, start);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* A huge leaf crossing start must begin within=
 the old VMA. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (start &gt; vma-&gt;vm_start)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0split_huge_leaf(vma=
, start);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Check if we need to split end next. */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 split_huge_leaf(vma, end);<br>
<br>
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25<br>
</blockquote></div>

--000000000000cec6bd0662999775--

