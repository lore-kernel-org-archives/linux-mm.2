Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE9F3606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4t3TNEd
Received: by kanga.kvack.org (Postfix)
	id 194D16B05B5; Tue,  1 Dec 2026 01:32:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16C536B05C2; Tue,  1 Dec 2026 01:32:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 082936B05C3; Tue,  1 Dec 2026 01:32:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D92026B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:32:25 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 739521A0C58
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:32:25 +0000 (UTC)
X-FDA: 85494445050.21.86A19B7
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7F40CC0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:32:23 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w4t3TNEd;
	spf=pass (imf22.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796106743;
	b=PGpGIjJEEn7jaxp8UZPM0zc9OzLZWtAtHV4UxQUqg+3i6ln7oJPEa4aA4JDjIe48QQUST5
	Sf7Wyuetp/vYRRC5Wfpazo02PdBaAnTh4AIelzLzMwr8+OHFODn1oK7IzthAoo4RYQPOxc
	VuE85F5wHyw1XhXfw9IFiVQK3TidYZ0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796106743;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
	b=ZaV0XGW7JGRnzGLpRb6uN/u/H4vhC9VhFYAqQNw8uJaU+tutvbNFjtGLdQmTPV/PlXj4IX
	rXJd8WetSbtUTL0ykh+pi9F/f4s4/hOCxpQwtkIVDXYxg7GhB04xvpeJcKZGSTFajBmBcY
	kkPv6vsuBQk6cSLHNbXV8JwWJI6NmLc=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w4t3TNEd;
	spf=pass (imf22.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso105074761fa.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:32:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796106742; cv=none;
        d=google.com; s=arc-20260327;
        b=QK8FTXKmjQniPkBv08U6ie+/nv+1L1YpGsEOvmFMpZlbG6luIqzG/WX8GATz0pksn/
         cDkveCAswZR91fYEjjrKGhRTpa3nbIRXE9paR3sBOB/Z7zJmhxnfq9aCpU7guun8TvM7
         C4jb4zQ/BpQQcoVIb/rWME8IvNXNIQhBlJdRgjeqv8QModm3eFJhR8Wmzwy6XZs0fl80
         lh5RbVbpp6sfIgw5KGDs1G2zFvCWcEDR1j7HYRq2BL6OIRZGEUTHae3qWbLPs4dzZC9K
         74h440GrNFILCFKlUhGFJ8HcfVbaxFUo2w9BvT0w5NFkq2eWfTJyzWui6bIsEcWViXi/
         8pNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        fh=BJrEkssAxqCrQB+rbHgx4DBJCHfeVOWAl0s868CxB6A=;
        b=iFQSVmrmts5OHLXrU7CrBuH/sQ2y/c4kKo6g7rGsEKQ3dBsyycuFJUtkAVTYMj0s0r
         zJg5gREUKOkHWxXFcP4382TfrmrXPPPbTUZMqFkREui6WfViZ2uY15XF4ttNIhkr5cPJ
         BEbZbWe4A+A13+D622v8qsXW2eMCvK+z4K/gJN5d2UXcOxEaKJ7B3VV5ygTcrrmdYQd0
         d3kVSGiMchj4UqNwdMD4m9PefCXW9fJ8Isq5RTutao6rMPymyns79jPpOfS63N9nmjhQ
         fweHxo2j26t2eYEd4rjleAhrUQrf9FTv8b6BZCZ0HWCLKrWVAVfq5E5TVnYaMV/hd/Cr
         NgHQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106742; x=1796711542; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        b=w4t3TNEdHfErygYNYXadEWecsnpIzTW8U3p4APibTylV0nK2aDndzAKPxf9fwHUeeA
         lUwspdQyz1ybIxDcQUHKw3iuQZBw++0H4hfs30qNs2XFVwV3xNpMl6ZH2sTDR/ZRq5ym
         L9a8maFaNoGscKS2RZ9Jmmm1zuAHy2k7tl/rCwWy/Ey/Hm+3oxW+mBPFdJkjnwtnMi8A
         ecC80jfHZk687yn/NDVKG8Rtr4KaD9QEgHTuu7yteBIc2sS4ixtPg6+KZrZp+QuBUIkI
         lbKI0izEnnesjS2opSisv2Gl/ggS41v0xHvL6dFbgpCm1chwev7xA27LzXPpHvfY2j3q
         Rolw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106742; x=1796711542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        b=GvXGGO04eyT2yoNKmani/RBbRCfhTgFtpVx1dxLSj0tbONfci/fyOWN4UiPeq/Z9Se
         7XESffD7Grlwa9rr/PVGwPPipB2ro2kH6ZWmVDd7ICWyWnPslGXCbezJQtRnfPF0Rq2m
         9YLhLM6N2Mv6K0c7ilYuGxg+fpL2KhnK+Dxp6WlOiOMDiX2Wst7FaznV8n4035z9G1Hw
         NuNplLKjLqyZLX2u/ZSegs1+gHd//TTEhD4aSuCbkaekd6nSh8Rguj6g2hUcZFXFylnN
         D/1dy7yhiSiZkzHq4SNPW/fYVDwTZc71TRxPSyz8MvO6lw8Ng2ukoWD6t8L7nExrJL94
         u/Rw==
X-Forwarded-Encrypted: i=1; AL+hErE9cMgl9NBkvk1HfwGz4yc5BTARpN1dRlCP5Etadjhlb2hV5gYZX9xaueXhib56I2AKheePEuKXxQ==@kvack.org
X-Gm-Message-State: APuU4Z8w/2+aTT3pdPlx1KgowsnqP3xuPlsZLJwtyutKD3irqF0Rrqpo
	23fz6QDvV1CfPS+FtZK2P3/QwcsOMvWf7d9QIAtEI+/Gf9Sa2E2GT6AcoFGzoNAgU8kdEmPV+n3
	P5yEcEuicSVV2mL0thom7v4MVaNgxdqo=
X-Gm-Gg: AZFdTZdntAKVtUjm0uh9bI4K9PvfQbgZR/GI8tF7v09Mvl2k3xrNTpt9z9UCBk8sziy
	MkMal5XH1XVfB1wjEtM+NSF28mPko0nUbKEZrugZL0N63JL5i6NXDhnSl0wf9ntJbE6W94S2X+A
	o3v2p9yUUR1WQzFDY856rdU/HTgepTaSOmsYGXQxy49olAl4YclyBaIzKfUt3eLl/t2tfFzDRX6
	u9vggSud4ZShA1r8yiKqw6S7UXJ0e6xlA8FpzNRyTx+Rf5cUxEKH8D8l9g07lyCyxD5SYPsOIKw
	AQr+JigypS/bCygwZxQaH0TfhLYOddROJcx5DE16fdZAhtLEDYQf8SCUc6OntuTqV3d5VTgFJ6T
	/AiOCMBHZWpgAJkttJlh0q7YdTXFR0mij+GKM
X-Received: by 2002:a05:6512:8391:b0:5c3:17b7:62cb with SMTP id
 2adb3069b0e04-5c317b76356mr4248833e87.34.1796106741330; Mon, 30 Nov 2026
 22:32:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com>
 <20261120041906.5785-6-kanchanapsridhar2026@gmail.com> <CAKEwX=P7To+AV9X3cXLCcuw5yoigdB8w5Ns9c9mDxJf+u5k8xA@mail.gmail.com>
In-Reply-To: <CAKEwX=P7To+AV9X3cXLCcuw5yoigdB8w5Ns9c9mDxJf+u5k8xA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 30 Nov 2026 22:32:09 -0800
X-Gm-Features: Aa3M54rQr-UD_7m2qutLdnRiJuII_LJH-vvUSnHTBlSN56T2L09wy1E9z6_5V7Q
Message-ID: <CACpmpodEWvubD4PtqN+Jn0VDAeMqHM4s1zLWYUN6_Txzxs6uEQ@mail.gmail.com>
Subject: Re: [PATCH v4 5/8] mm: zswap: Store the folio's node id in the zswap_entry.
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 7F40CC0003
X-Stat-Signature: 4nyuhtc1iiyn434rhq8gtnzfupy7pdb7
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796106743-124990
X-HE-Meta: U2FsdGVkX1/Dj20ls8rK0a8DrWj1Rv+1dg6dgGzgk7M4/92Eipfk1DXFX2+G+dMdNZbHKFwcudV0UvLjTY0BIwLDPVFC8lJkJr9ymHMmB7cT3quqpDl5DcSBnMAemnwTmoc5SsRD6bnoMuHumWtZQUpgFNEcA20IxDlHq/seJ0+3NuxvDyI0pQnN4EiofRBHZxlw6hESntCZ02Fywot+LSZ9/9nobdB/LuL7HTOZMY3tcal48Hr01XHxvDQlP2acpi2gURM8bldwW3CiSXY5uRtREq3y+a/qYWaTgQMhoYnaXKcYdofUpSfGlP508KXwasL3GbTtsU34r2k+sRX3Z2N3GK6Czdi1q+dYjgIe040LgvtrX33SWfu7DaAUBEeBhiI+DShZPx15ZXIaRF3t04ex0qMHA0hyTYnNB0dgJ4uuqecSQ5uMvzRjclEzmWKlJDcSb2qJoTmEalBpPPcxuGZpyEahlWReBXwh0iz+hyiPzGHReHA0hxNBvG7f5g1GeDmsSNuGQBIrio/3RxZVJ1RvodtDCv0YkVVXmmyxUy5M3c9q5XEEAdxZKUB4hw6xKxnQ2s6nqDglm43hCDS7LKqCYeWMu42juoLRRMNJaEo7oI1Qf7UUztlSxfaBxv+4Z06PrF0yCLCnVi3QR3sCtwczQpeh56n64ayWVhuTC0qVggzowWZ9i/+/YgRypOwxP3OFdYFalzDPGKhG9g71tpccUVZ2owvCHUWrKQsvNzEhYDeGt0gOernU+TInQPW1QdelQY2VNiQkidMf3TCyeryRnaPWwz4s35kgOCzYGkhfby24TpNUVagmirB6mKcjnTyt9XmQH0Ik/0lRIkSDIxDyo+3rdMEaWkEXh2pi9w95+uIILy4Vis88aMCTSfvWSQ3TSvP0otq3C0jvI4S6Swl9QpYLIcuatgmBjuLuH8nrtZTdyj2B6oz2rTrsckX0Nxd3ioNuhwn5D4F71+O
 vFPDP/l8
 HFpYcbLQZat23qkLpNpEpuqiC/fwn5Ib07bdP0v2Qg9tE7Pj8e5tdWhrCU4Bcy6ed6jGLckkKK3bL0u25WWNxARu6vUHERHEg/3WJLdM2AvGWblQ36QXklGT6AJe1SnViXm3hq54JcJRo3x36kADJp2jOb8qtVQz84R4PdmQhWFVFV94//BBZ9I1qHyB3E9TDebGWeJlJIFuF/Ob5i3Pdz4jdiQP3DwHjnxUlSxjfykBB66vVqconq0MeWgrsdS3u1EPbZfO2dBeNNMefLZNmpp2aSMc2A05jGcd3mJstA3DXxaIQznHEj0QLK9Vgz/IbDNaqCazPxFtcO1zwqtBQkc6m7wJxbLzfrzgOIC0WrbhuhnllVt4Y7x5kCCyDG5Lk9gBYM8oFgsb/KtAYtC49xG3xW9tLZjZRwSzS1VliZ8y9/bwyrgSxSrnPsraDd0W9nQUQ5uGybN1gPfWYPN2V4BbxwPRXWiYEeSz3piFwK4nMWTtlecKBrNhNMz9gfV3UEr9Lh7wr9wmxIIIunr1zDsw64S4tAspgsdv1eV73nisxEm4MuKKZvygc2AEUOxXILbZZbEaofxSUiU83FzElfx3TzZZO3sSdKMAiDmgfb9Xp2PBJALYX5sGogZmj72M/FZCN5r0hOynDTiRK5joxE6nEb97Ry9i+O68VUf+AFC/TfY5HX8ynMLo4NZctNYuqqMDwFGlwujjnikd0qEGTtbGrhQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 2:46=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Thu, Nov 19, 2026 at 8:19=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > When storing a folio in zswap, save the folio's node id in the zswap
> > entry instead of relying on the zswap_entry being allocated on the same
> > node. This enables optimizations such as batch allocation of zswap
> > entries for large folios using kmem_cache_alloc_bulk() that does not
> > support specifying a node id.
> >
> > Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() t=
o
> > be node-agnostic.
> >
> > The size of the zswap_entry remains unchanged as 'referenced' is lumped
> > in with the 'length' (as it doesn't need a full unsigned int anyway).
> > A build time assertion checks for the zswap_entry's 'length' bitfield
> > being large enough to represent PAGE_SIZE, which can be 256KB on some
> > architectures.
> >
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> > Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> LGTM for the most part:
>
> Acked-by: Nhat Pham <nphamcs@gmail.com>

Hi Nhat,

I forgot to carry forward this Ack in the v5 I just posted. My
apologies! I would appreciate it if you can add the Ack for patch 5/9
in v5.

Thanks,
Kanchana

>
> > ---
> > + * nid - NUMA node id of the page for which this is the zswap entry.
>
> Maybe "NUMA node id of the original page of this zswap entry"?
>
> >   * handle - zsmalloc allocation handle that stores the compressed page=
 data
> >   * objcg - the obj_cgroup that the compressed memory is charged to
> >   * lru - handle to the pool's lru used to evict pages.
> >   */
> >  struct zswap_entry {
> >         swp_entry_t swpentry;
> > -       unsigned int length;
> > -       bool referenced;
> > -       u8 pool_idx;
> > +       struct {
> > +               unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
>
> I could have sworn we agreed to just inline this macro.
>
> (btw how many bits do we still have here? )

