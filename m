Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77ADF606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onVgYyRm
Received: by kanga.kvack.org (Postfix)
	id 4FD316B00EF; Tue,  8 Dec 2026 12:29:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AE256B05B0; Tue,  8 Dec 2026 12:29:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 378A56B05B1; Tue,  8 Dec 2026 12:29:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0CB196B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:29:15 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 86DD080162
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:29:14 +0000 (UTC)
X-FDA: 85521501828.28.B52B799
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8796918000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:29:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=onVgYyRm;
	spf=pass (imf06.hostedemail.com: domain of ndesaulniers@google.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=ndesaulniers@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796750952;
	b=lgM0bW55f3Cz9/VWOflFtijYRj9bunDMrMEJNXVIxMgzYfgWcAn4IllYkkWpemRW13k3Lq
	7aLlwujmn6kt/KXPA6s+k5rK/1JAzaM/kQV7Z4svo58DTtY7R+Ge8AnyGZLtNgheHrWHRM
	DvXexGB/FZyWyYT9VIUgDAgYgifsF3Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796750952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
	b=Z/h7vF69oz4vGf4Ov4Kw3WAjncwKcl363+Lq36wG3/VcDdcYuKJrWGWvPs9vk6BCs4G0Gw
	EAF732wZYoCJxEYcj65tFcwFH6N6rorOwez3pp5Aik66Xxo1xyGhRmfQaZAsrZ3IUESCrs
	X8tqHQVVwClcSw7UxrLg7gTsZs1cvLU=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=onVgYyRm;
	spf=pass (imf06.hostedemail.com: domain of ndesaulniers@google.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=ndesaulniers@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso115691f8f.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:29:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750951; cv=none;
        d=google.com; s=arc-20260327;
        b=Ef1UjM4FVB+dfRQ01rbyuVvKOvCUQK6AKIva/v7ph4udal5xLWh1EUmYngvpCoRhRz
         ZR2aCqdKgYXdaoBX8hjeOolUi2EEmbbNDbFxpU7RvoNlv7UxNvwISqQSlv4XybyJO+pV
         Y2kuRiREgntrCwVRGqK9YDVihZANgItjUbD4aeXptVV7n+poX5wVSUWrz8r7CywT1SMN
         cfZkEbcYZATMTJ46KlMcVva/tGSvRtibZn6wCHcKlUWUwvSdYMhk9D25R7T9zy88nu5w
         C2ylJOxz4xoG6VeDvmr3smA2B9fy2JUkpQ5mAtlkOqfh7Inw/ZwEXxTYQlTKKTzqJCMs
         Pthg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        fh=F4LnZIXRrV9y1ebNSLhYpRQlXPITVguoqOQXWHdDlPQ=;
        b=c9/IjaGrXSz6/P7zQT6PIFZuh08SUyz+lJxKaNtvU/sEBHRpb97Xkoq9ODugpJLf3l
         2ZmIh8kwg4pafYMFTFSLiDs108BvIc2+rc6iwL255G8LZRYj/ORK0DU9GaWV/sjqhZhJ
         6j4+pUE5GEYXkOeuPzX2F9H7f5ozR26NMjRr7OmdvHI8NYgMmT06lZ7QUd/UgQt1Z5Fd
         +cF6lIMyQvKZp+Of2BKYkdc+2XkAajRA6HzhDHgJYWEWMg5QchqCy7deekbUTPfb2r1k
         zr04XGwJ01OPBpZtHLeQP5bfLoTyXsDzXP+PuXJQYLvt3PQq5gIur7PVz5o9nPA6et0j
         6g3A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796750951; x=1797355751; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        b=onVgYyRm2CEgr9lmDS+TQvnVK/ji7PPNq/vNlTMFxEH23BXyaoNHcai/Gyh2u8eC8/
         CerF/2o4xhYeknPHqYpZsiSk26kekC2U7AQftUhmd7aBwNbhFmijKr8aJ46uJSZ4eTU7
         zBOYdVfpSMjOmYLVRZnqxCGkYoDu6TceXCdo0NpwfN38iOrV0w8Az7jBHX9ztbYwibQD
         Ma5SmloT+NYF3iTyGS3MrhKDW/KOpgDlNEMwFeUXQQQMC317sjRiFTMw8fawnxVGhuAe
         vDTtlA16aEOlap473uZNTDDkklGkLOLmCDG4D3ECaudW5/7zkLkJ9FUIPMpQbXPXTf/4
         Mglw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750951; x=1797355751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        b=YvJNazt2veSvLkxli4nCdp26pIqvOqLQOtAIIynPzEqRNzS3HHIA1AO9uz6+nPeuyF
         r9d50HasjXikUXRS8z4a3LZD8l8QYBWGtEo/fZDI4iiLqigJU+/9ApDiqnXaB/UMuehB
         vdVDJhVv4WF/qV3MgbBeEtZaEVtHGrYQnTnouyPlRvAZmAuCJ+jbtwzuOn0r3CWduci5
         gz54EhFt7qUO/+7nQJWR4C2LpDUC8FR71o/NChtyJm4Wsg4tZS4RcyDiESvgTm97VrhL
         r/q6DUSoNPUh5lej3gtEujO8/H2yPBfLu6Z9oMv2zeF6yWtbS623QDEg/XoCS+LE3SJg
         QNaA==
X-Forwarded-Encrypted: i=1; AL+hErFB4pO+Mp53V69Hv0WVjsWgPdmnW6XeiZ6Xuqr+6beuoO0teFobU7oSZRgGqRepKKXIxBXCnvhKFA==@kvack.org
X-Gm-Message-State: APuU4Z9GpK3RC2TGaEpapxuZzLxe6m+VFnwWDQCgWnoQl3Tw5xBE1nd+
	KtSNbzWqMpXaq/61ur4ireECCN8fOwgwjVN6hlZan2bxPgjyNAAahHh7A1a3gY/HxIww0mNee6v
	lS7C/XvGt0deTOVMX7NDI6WD48OVRkn7yTK60hs8M
X-Gm-Gg: AZFdTZc9cDrlXmtJyORMWVWWqgiTjfVDPA+o5NtEVhEoTfLz8tS1hD6jZe3SX5R0bLo
	rDeN4k4YH1KRz2JvKUQAq7vSnfhse3UFRD7tG9TMCghwMgZcj4B4Gsup+rs2xlPSDMIqv7wu8iO
	nZoHDPPpUbqm4rlz0V+iYXApbxJeBTUZl02r4cwK8Sq6XXPkj2XZ9/3nnrNQUNFq9xVZZDBBora
	hgNdGPBRfqd6Jmu8Q8a2M7cJSvh9DE4xYEcSvEvagPB+RdL/nMnEpsFATyUFzg9ZLgu7EGr6xEX
	6ECgHFMhgLLZGsrLge7LiotuecDURJvPLwsqZyX3Xi/8zUYRAx3PXE6U+D9SB1XmyitcfQQF7xy
	Se5n4OCCnPfgRw1YQXJsPfhz11ioqMfykOfMtCTH/O61dTiGa4sErIzF8tAy0GCg7XUk5hptsTr
	lXqv6ZTBpkC2yVbu8+K1w4yUI/ILMdQpaIWqall1/+EdPId281KCZdKa2Vhk/u43Eo3isIstVLV
	E7BIFoQW1QJP5xrMNHDDFW2fpzY+GM=
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id
 5b1f17b1804b1-4bc0ed3d200mr111185e9.22.1796750950412; Tue, 08 Dec 2026
 09:29:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com> <axfPeEoRWCmwMRpN@gremlin>
In-Reply-To: <axfPeEoRWCmwMRpN@gremlin>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 09:28:59 -0800
X-Gm-Features: Aa3M54qySu48ZnN6hYKKIrs8JogmOiKRpvSh8xyVrKBmnV71RVNY91YGRjHgMD8
Message-ID: <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8796918000F
X-Rspam-User:
X-Stat-Signature: o5ktbj6u9bywybnzrinsr5isj6o5qp9f
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796750952-467979
X-HE-Meta: U2FsdGVkX1+aqprACTrIbWrmWnRdxC6a6+X2cTgU8Ydi1QONmrsiVuiwfG6NqOldCRzEuS4YAir11U3v02CMonbZBYp+nau2rFoB/zglPvmOseB12aVL8v25ARGedJN3NrlIlRl8fHAy+V5XmiYHL0t+VHnGUgtRBGxSVOctah6GQuRTK8D3pgWGtoHW0hJoQKYRj/e+L0OB7J1c+ubCyGEABxwJZKy60/D49Be+rQk/XqgbacX8o5UauX2fM6RT29JBjDfMvze/1e+WF0IvMZeQ5S9C/bZbS4PpOntQmgocOZcXUSD7uOj2qbRtwNyR6TsJRj243uGKRWVL/c6I7Aw852hhwPLG1+8MEAifNzWv8GQTaFpFy1y5Rnem+JXSzTozUK0Stjl29QjMFkyphBXAD42igjpa6LmQO/gQGsdoOEGIjKipgk4HJEeQYKL/GZNTm4Ew+yEatfrhhs1LRwUIJ2dzDSkaUW2vhiapqG8OB3SqYJl4PVFcqHQedfWZNJL52GbIuM68Re8mWT8uhLfYgQxfVxaGLJu1YtlYC4W32LuWKQPI6LylEKJ5dxHMTeYPG7PqLH1nHvezun6btOlTs6r0/DqW0hbiuSLDWM4Fpzn+a3QRs4N5UIzz8dZ7ERE9jlvjDtnBUARITX5AVLHlK23MHdLL2kO+Gq/YUzWPsxV/VbytQcLka8QfK5WHUiRXAiV9Cg5UsKNNQ00KAoCJMmFEMq5GKyQlwlJwWA7eBfj/mD/NhiaLQFNlb1Zp0wTtXntjhSGQ4GLeS2HKK7Guh3VCxjHqfB5awMy9wV+DX0yo4APa77/pNzHyI42KGlw7ATFyFn2Acvu0ldF686pOY60oGQFpnN768xM0djNP6B0aTXk0y/TemGunuE5KOPNh+ZzZ6assD3k4JVYKn5wmDpsV3A3q1rIwR/5NP6xnDfGZ1WV0Ju2MkJ9G45cmi/J62A/PUZwFHfKA/QL
 uNgX1JyA
 LJ2yz19E6eeXafZcjL6GN4QUtb6Gmn83JGT2xLIuZrg6eMmO/GGXzCu/zwgo7ksq3CGdMfVyYNWQAbedGfX0rxvYgtxqZf90FHNzm96GPjPEdTr/xLqaD2/QPLzqWmZ9fO3hmQR4SQfPAlohR8h7fHTEVSUOEpcBFrm2T6LxrnDAMc6TWosCbfGfba2bIuw+0iKv3vNSjmpfD9cnLfQfcPe7exSjEuvwkmGYq3P//kDuIF409dYiVBVoMsJ+gac4GXJkx/jdNFoFAtHLjige3EdrMvV7OYL4zp0M5Srx4jPA8Pn2BPiDqyXD6OmRwSl4wQeXtC1/AdkjzyBHhL9K5sJoXBJaALbhvoifVyuculrObNNCAus4SGEK62ANsF+pdp9UIaUC8L9jtcIxMwl5+UQxBZihCKk/i/X+4Q5URcvRkPsd5i7BPoijCYzMXTMc/w6BdJWZG6KbXFSA6RYpj3UtwKwBvK0gA5n3fY4RrGedH/aVkCEKWLV5QhAa8rDBBjZigIDV+T15NDNOL0kYspuZ7o6hXSs9E+NsxAXa+DJuUkYLidSTm27DzzcyL+/POHBRM772k+EW5sp5V2HSzP7cnnk9OGlrYujFx6ZaADHsK6F+RHM6lma1lhKKUeDH3i/Gt2/xj5rfhP4E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 1:42=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Mon, Dec 07, 2026 at 01:42:18PM -0800, Nick Desaulniers wrote:
> > On Mon, Dec 7, 2026 at 12:14=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kern=
el.org> wrote:
> > > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > > index 3826e51b1bc5..d0b304e69bc3 100644
> > > --- a/include/linux/mm.h
> > > +++ b/include/linux/mm.h
> > > @@ -39,6 +39,7 @@
> > >  #include <linux/iommu-debug-pagealloc.h>
> > >  #include <linux/kcsan-checks.h>
> > >  #include <linux/vmemmap-optimization.h>
> > > +#include <linux/unroll.h>
> > >
> > >  struct mempolicy;
> > >  struct anon_vma;
> > > @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(=
vma_flags_t *flags,
> > >  {
> > >         unsigned long *bitmap =3D flags->__vma_flags;
> > >
> > > -       __set_bit((__force int)bit, bitmap);
> > > +       /* x86 arch___set_bit() is inline asm, preventing constant-fo=
lding. */
> >
> > ^ it's perhaps worth fixing that. We've had issues in the past where
> > kernel devs thought "I need to go fast, inline asm is the right tool!"
> > then pessimized constant folding at compile time (LOL).  We've had
> > fixes for that in the past (they usually involve __builtin_constant_p.
> > Something like
> >
> > void foo (int bar):
> >   if __builtin_constant_p(bar):
> >     // straightforward c code
> >   else:
> >     // inline asm
>
> This does fix that, and I don't think it's really worth adding additional
> complexity here just to optimise an unusual runtime edge case.

I'm talking about x86 arch___set_bit().  If there a further callers of
that, likely their constant folding is getting pessimized.

>
> What we actually care about is constant-folding, and using generic__set_b=
it()
> resolves the issue.
>
> --
> Cheers, Lorenzo



--=20
Thanks,
~Nick Desaulniers

