Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1330606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fk0rUKwF
Received: by kanga.kvack.org (Postfix)
	id 21DBD6B05B2; Wed,  2 Dec 2026 12:09:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F5CF6B0643; Wed,  2 Dec 2026 12:09:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10A406B05BB; Wed,  2 Dec 2026 12:09:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CE8056B0643
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:09:29 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 602AF1C375A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:09:29 +0000 (UTC)
X-FDA: 85499679258.12.DF58DB9
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf18.hostedemail.com (Postfix) with ESMTP id 648791C0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:09:27 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Fk0rUKwF;
	spf=pass (imf18.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.169 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796231367;
	b=tAIYw7BgFrCY7sGi8KWoQjYU9gdFWUbnwtUWZXfgUXozk2PBzWpCW0u+o/2B/IOdRUK6Zy
	3SIE7tLcAH9rpwgeKTFDmv1Kz4KkEHFyBeCRqbRLdu5V1ISTXldSEEbBA2OhX3DWiDO8ON
	U7V1n7KyaSaUFF4ZY5qj7jcYNwEMQ+o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796231367;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
	b=oyn8Jcftm0FgN7kQegzFBLzLxMEcDry79HHNd+98FiEg6Lsr9AA1jKEHuJXFMkj16HrFtO
	qtkrIsERggelhvQbTMxAaOFYNvj+I+b6IznZtCVSkc6/eupbJR7VgVUHmqbhH7IZJ2sjMl
	jC+igjJm4ioq2aPbssJeRzDisR0efto=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Fk0rUKwF;
	spf=pass (imf18.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.169 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d543b6b6so81953967b3.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:09:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796231366; cv=none;
        d=google.com; s=arc-20260327;
        b=VBTPAOrLJydYLpYlz5eTbeLaNN7cAbhPgoiqHqF6+ElhybKMI/yi28RMldiDY837y5
         Vx/NZf19U+bnXxzZxQJLDRojRebHntj2k29jQkjG/723nRO2nSpoJX5PQr2VscmGUDN4
         7D75QihUPThgsaNHi2fgjNP/hSCgBcaP0DfANHVCLnuUnBbjhaa2NYfguHIn56HgejaW
         9xqpJFVPc/7vL6bkWrAb3At9P/00Rg4iSpthWBiJRD6hXiA+H14mFCqNYvx3EyfL9PwF
         HvVn0K7m3CvdYOmBAZzULGWvR3jtZrkIRc8LjpIcTdUg9sWTTsjtoJ2Z8X7t+L54T7by
         8PDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
        fh=HY6ERUiKdUynl0/p1CvAtAOrW5xqOJFaGe1uOMJ6IDE=;
        b=bNvexYS6zJjBJIhDRP7G8CgLRKeOEty3WkJAzgjmjqTy/PNe21mjYJzDYfgXYOtQzX
         /kdTqqM8trVuJlz+3XFSk6hI7yx1ZxV4e6zH773XGjg5OnzGNwd105txAmA8cqpw0ocx
         bwKUlbA5h7ihPyn9tvks2K3CY4WNwdrme+K60tkrwM4g+q3ajDurrJcHqSLHEvbAuPIc
         dnxbb8SlyI5H0cwSFPqeB1Ws2S82HMd9iP8LX+ITEcaE3/2vyY7graOaNi55ycFIvMrC
         djNPbX6KYSvuHzfJ9Hd98mBoFEdpMwzJXuTyVaKIHHVwDC1p1ZCLwquoNzIFlwjGr/g8
         h6hg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231366; x=1796836166; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
        b=Fk0rUKwFaOJ87FKgnj37a9OBlyk6iwiymm3/E6enpN2qakohDmkWtHY1H3so8WnlFy
         xNuNW/FzJKrLVBXAZxeJMtJmS+qSf/llKSI1S6eKphcCHWFZj85NVDjvOLj4m3TaepN4
         KsPoWm30nrA3svn+FlAd2meZfiBuihhUmNyaSt/yAzXSRieFarMRIO8LMz9hZnQVfsED
         c5RAzlT9K0yf3sgdo5E7+k3G7IvOxUTx4v3dSsfdGj1FEOce/qRqG0v7LDc2NgmaZj/c
         4aH0EAceyNLpSF0EJTjxZpf/66bvFJia9QTxivHN3xF5fY+i0HIPmF/+EnpPCvc4bn7D
         HL6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231366; x=1796836166;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iiQM1mqjs0AsfKxNtVCw+E+UYngjY2BGyASaGNmsqYo=;
        b=NiB8VPq99S7bLkHVsaelZc6UWZT/cMlxYIOhBoHLt6OngSPNI/26VUMeMzHRs/p7X+
         kEZ3t8wUkupMzR565H/sFknRt1mbOAh8g9w22kseTF0h9WI8P7mhjA6835DeO7g66/n9
         9yPKbQ73V9HMgdEm7/nGW5Baf/+QUmL39jEOWFdo6t/fqktmlza2PEBUlkv/Y+gymxWn
         nJfYyKSGWLFcWtbUHi2u76LmPzGkeE7clOCIoGsYOeAUzwrCVk+yPgl2EBXttogIA7b8
         hA3HtaS7+oRd4dZCjePS+O1LCm5JjGFa+O9NXL+qArxKLDdnk9PDOEQk8Y8SOjffP3Lf
         t9Ig==
X-Forwarded-Encrypted: i=1; AL+hErH5A6htVN7t5+VwBpRl3o/p/eE3WXlYwfJ2eGorHzOS279ZKpi7Hxs/PEpygLFnRlVmjXl9vh4oug==@kvack.org
X-Gm-Message-State: APuU4Z9jGqsX3zvpXMVM4h2PIJgZ6v2+yim7Jf4TqrAP17oXxR0965vV
	0RCfVfM4uo5lUt5z7MFkS/hFOOPsTHUcmvpXeXCsT1cnTmSHzpBWqufO1mpfphhiyjK2NCWiy0Z
	uSnF955F6COaSnRInBCkVEadUh4rC0Cw=
X-Gm-Gg: AZFdTZctRqLwvygQvlWdkw74pkTNXrWEdDW8zoAL56nYiMzZ6cHzgLm9fLtT6mWjgKy
	7AMfqegombnZn3WUaENbh6EskyB1TXOeNEle43gjFhzrWWNRKkpaCg/UXq6vVNztKVPH3MBO8e9
	AGIvRkGud/q9SYY4sgqFOSNLAPeR0UTH43OCnTgCFOBZpg7kvhF5gRxmzzfVXUrihr+6SnROrBz
	4gKuFncm/noF4A52E/tprEM4Flksy+oQLYulYqxUGtAlnIU2LBnJsgcXoXJrxj7J9PMilxzjVoN
	vUGiqH+0dYCDyu7mk0E/RuRIiTR4XpMu5K7V9WiAh39qrZZZdXBmYny6svUo4aULrQ0nrbnD4J2
	gjnv6ZmAeq2V9wArWt0Ha6v9pnu/c/K2tfvGEuu6gHPhcTT6QouJW7he1d4UMz/k8XGU=
X-Received: by 2002:a05:690c:9a09:b0:8b4:f1a7:4190 with SMTP id
 00721157ae682-8b520514f38mr166484217b3.104.1796231366281; Wed, 02 Dec 2026
 09:09:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com> <axAtX70XNAKQOaMK@thinkstation>
 <CABFDxMHC0f-9dnB53dfqyeeUOb+yCzq=Bkk5ggERF2UEzY69Pw@mail.gmail.com> <axBC-fTA2GHXbauj@thinkstation>
In-Reply-To: <axBC-fTA2GHXbauj@thinkstation>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 3 Dec 2026 02:09:15 +0900
X-Gm-Features: Aa3M54rbEwR_peOVLSNJltPiXNVoqRnyiD8bDm-MgxvCQpalFjMBLCE9KwR4B6Q
Message-ID: <CABFDxMFNzQJzHaFys5N=LE2JihFY+mCMhMvGN=H7zES6gE0VzQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 648791C0009
X-Stat-Signature: nwz7uhx9c7jyccru1t7byuqz1me1b3eb
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796231367-60955
X-HE-Meta: U2FsdGVkX18NXkioyYJeuhOV42dSURmXiTVIXUo/hpYVwG78rgXkgineXTXgbDGbcOLXtOJ1lfGgv3AWnoBVqfyBNyj6bc4Q7Da6rQtAD5E/Jv675aFJgTBOaVLTsATPD7ZrwW5Ijm7nZBZkj1Q1ykOPgry21FWfkyTDE/Xd6C7xPnTclbcbYKZWv4vwtd1pRjHOvkhgGPNRiutytxHGVm1nwrbb2EsBQSm6fMo7yugNN+fv6Ua46RPt2zDpuV+DEU/YvO5rxJVfwggO87omPKdpFuiLOygZ0eoKrpS03JKIOaESH71wjb8Ij1iGmjD8hL2Ln8jOjkRq+dxaOqKqXA7gXHanaJmCQ8wan1LJuXQtDMHJMIU21d2aLsl8cH7lJT9Ene4f2an3ZbemrDC56RwTY04EV4RWBByIIruUq9KiAzQ3T3RKsZl4aZhPYVRb+nYgVqGjUDXws6Z1TjULqDlBvHzZU7eKM7QwQ38PzoZzjkkwQDNJS4AaSYgexGOJvto+Bl03x/bIgJZ1DQnFDxmh8QcuLwGr/DM0BtwypUorcPpdV8pXl2yCQKiTzm7CJ8YVHR4ZoMY4jifGXWGw8op7cV9ehwkp581z0mU0Bh2TYYEWOf+ljRReHQI87V+ZMWDNhFT1ARbgzMJ9vGhEltl9V3gqCoN/4x213QWlyuCBwMuZQi/NsoGv9yPfqaUx9VYE4xMgcWDjOfLlqGZeWK2yqD8tejyfWGD/I2Dju22QbbAo9s9NEDWJNzSHGBxVShprDJgg9MoJvmWTtoo0Bkgxgomic9u4NqPFou9VjSrD+STFhprgtOf+ZrIMl26ycRr6uAP7zqpzxmqSrxndA3SERW2ntTHrthypV3PKLNCvfr8WExYcoQQehtlQkpEki/Pd1Qejhm7xiXjIWHlxExjfOxMCL3QaFQwkD6MRTufSzOWL1ZgaO/xmSr2PTcDI2gL8QQ3MHfdGSajJ51o
 tR4wQBs+
 FDgR2tKQD4JxdBHhhNZi2RPljc0uvdx6X6j9YrNmGWiNlQHs+IGo+m+IqBunEBYqi4Y86sCQOpGHzij++OqrhwJRvFxQfs8DCkiwR4jMhKKqtykUs6hbjHwbu4CG2ctJQOXFxmCgcJudBT6JttyvQ7Gtam2tBRirc+p1bRHvfsqjXVZ+PJxHD7KWfgfcZp5EYPwYhlRVvmzees9d4y0U6Nk6gTs7IeuWqdznpyJrgXE05dKEbPw+qPEePRRvvJ0yZxcfTyQJXhhu/pxQkwavtxNEHlQbC1L3In+r6D/c04fD6/m4H4Ye1Q6havT7j2FI6BV4cshqChisbXX++ryFDyI7wT7THBUW5odX4tUmFOSQDFdnnp2d6fhJbZsfie3zUmv37kx0mL/WP5GkMxLeTYUu5CeHitCfYq+6IPY2LOLELeMBhWuWZF2s0v5VJ+pxpaFlL07uF1xCNWF3l7G7PwDUiWvdMEdJiGW/BRB+xrlPjzgt3CgYRssWoRnDVz6bdPRL5vlIakij5LH8/tGIk6jhLSZ3AsuFKLNJYeBxjTPz98Dysmim6ZmNHWmvhtO9Omv/4AONJexr/xkikrZkHPFjgg8M3TBa3alXiZ+uQ+oB5ifUwKY0W3jU4yGqcDnJHwekaaDdvmH0TAx4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 3=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 1:26, H=
arry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Thu, Dec 03, 2026 at 01:04:56AM +0900, Sang-Heon Jeon wrote:
> > 2026=EB=85=84 12=EC=9B=94 2=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 11:=
51, Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> > > > diff --git a/mm/slub.c b/mm/slub.c
> > > > index 8e6e900fc39b..9742c2825a06 100644
> > > > --- a/mm/slub.c
> > > > +++ b/mm/slub.c
> > > > @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const voi=
d *p, DECL_TOKEN_PARAMS(size, token),
> > > >               if (!n)
> > > >                       return NULL;
> > > >
> > > > -             if (p) {
> > > > +             if (!ZERO_OR_NULL_PTR(p)) {
> > > > +                     struct slab *slab =3D virt_to_slab(p);
> > > > +                     size_t old_size;
> > > > +
> > > > +                     if (!slab)
> > > > +                             old_size =3D ksize(p);
> > > > +                     else
> > > > +                             old_size =3D get_orig_size(slab->slab=
_cache, (void *)p);
> > > > +
> > > >                       /* We already know that `p` is not a vmalloc =
address. */
> > > >                       kasan_disable_current();
> > > > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize=
(p)));
> > > > +                     memcpy(n, kasan_reset_tag(p), min(size, old_s=
ize));
> > >
> > > Do we really need this when kvrealloc() frees a slab object and
> > > allocates a vmalloc object(), why?
> >
> > The case that i identified is below, SLAB_STORE_USER enabled:
> >
> > 1. process A allocates with kzalloc(80). write something to it and free=
.
> > 2. process B allocates with kzalloc(70). get the same object from A
> > allocated. still 70-80 bytes have data from process A
> > 3. process B calls kvrealloc() with __GFP_ZERO and allocates a vmalloc =
object.
> > 4. then copy ksize(p) =3D 96 bytes which might include non-zero and did
> > not originate from B.
>
> Oh, I see. I overlooked that.
>
> > So, if you feel the existing logic is not harmful to production, I'm
> > okay with that too. In that case, feel free to drop this patch.
>
> A bug is a bug, it should be fixed anyway...
>
> 1. Could you please try to extract this to a helper and deduplicate
>    this? __do_krealloc() has the same logic and this patch
>    doesn't handle kfence objects.

Sure, I'll do it in v2.

> 2. Please make sure that this issue could be reproduced before this
>    patch and this patch resolves the issue.

Yes, I checked it and will attach results in v2 as well.

> Thanks!
>
> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon

