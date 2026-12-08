Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62097606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpAzVSqR
Received: by kanga.kvack.org (Postfix)
	id 24ADB6B00EF; Tue,  8 Dec 2026 04:42:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FB5C6B05B0; Tue,  8 Dec 2026 04:42:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EA4C6B05B1; Tue,  8 Dec 2026 04:42:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AC34D6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:42:39 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4C6501A0AC5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:42:39 +0000 (UTC)
X-FDA: 85520326038.23.222669B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id A6C3E40007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:42:37 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EpAzVSqR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796722957;
	b=G0IqBCDSSFd3GUqJfaqUKLunpwK6TbdLagsZnPZY8E28/MQWtTacWoNgHEOBqVJVw8EmD4
	P62i5BUst/X91QTUkRw3i1RfRX6CYedn/sjWiZEovJ8WTPa5V984Sd/RHKlf+c88zfQrdK
	vVvaovp9Z8qgnZFJNU2VYIREQK8+i4M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796722957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qaMXVJF5L4QSdmHICzu+N5aoYomGNbNyGxYSVuQkJWc=;
	b=UxAhE7TiRPvpI5yfoUcbtMrP4iX4Rom/SZ6yszLLVOxgqzBT/mHxijfZN9zAxMB42qGLKU
	iOOMs1a/UjodD6nLmUzngiOXv4w0MrietRMSSAGDQCGMvBpLAVEgW2MhUyTia96WxPY100
	7Oq/m2fOWWh/lGF+B/jkT3s6NotJsB0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EpAzVSqR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 26EA760D65;
	Tue,  8 Dec 2026 09:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505B91F00A06;
	Tue,  8 Dec 2026 09:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722956;
	bh=qaMXVJF5L4QSdmHICzu+N5aoYomGNbNyGxYSVuQkJWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EpAzVSqRHRi/KA9UrvnIlG7v0Xu9+yRduCgxWHoEH7Kc/H6P8iVNBxCMNI3Q5UNhh
	 YH6eossIV1zUSBe9HViqcrtUygAQB/PUJZg3rNBa3WoO76IGda9A5c+uhrw1ab/WKW
	 sBCXvVGybfsfaDRyDLWC/nDfex8MbaWuFPPJBQAnOw6WxlaUi5+29dbRG0voIxE9tt
	 qtTwWUmBUdvLcJgsjFXMh7/OmLtPLhIxO2TAStDIfJ6mEc+3jfROkTmRo7sSrXuBpg
	 t/R/GRGalnWB2V+tJHMWI7LYg6RwKdkRsA4kgPRwa93YsGfzTopf47rdW9XPDa0VFG
	 LIHFHBECLwPrA==
Date: Tue, 8 Dec 2026 09:42:28 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <axfPeEoRWCmwMRpN@gremlin>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
X-Stat-Signature: dfb1j1waqdttrc61rfzchi89w954eoqr
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A6C3E40007
X-HE-Tag: 1796722957-91883
X-HE-Meta: U2FsdGVkX19MAmSv/IBOJ+EZ+4IbtWx825KehUrn8sR9auzv99nc7rO4pWTWsPjRVclXX4rbSAcO7mrxHiga3rL9iGotto+OxjCZxU9hC1B08KfTWSTQgN9JPFXHO7faW8GGb/ThFEtV2mLtB0WDxkzt0YZx5+f1LdVI/+TAW4dZ7OAWWC6gsCyZObRZhl8iZe5kCCKmUILrtiPgVMx9FAr7J/wCDbRTCO+5KCc17a7T5nl5zPmkaJejvfEhduC08nReIwguZ+fj+vKzG2tjaTWjqemkmWe708WBVmFW9D+0MX1KsxipoA8qFD/x0e4uNlZWrBjA2X+/crgLA0HVmnj7VLqjU/B5U88GJcSBFgM8kmjVtTl5hLmsSqa/oF1u37EFsjv1OgK9OTpq2ShBcT1+hyUnWRZ41QnuZpFbQWNw8bhKMkGshEkBEGub5AUkmeFEGvFxlYGt9NPFCJA8J1/WCVsBeFQMNPXV4ywqFi7GrBTRRAx6Rz3YvaDfhOBYek8C0Bja1Uv1+TYAEsMkFWTBbxAWsQbdRm0/RZIi4U2qUevQ9qLC/bl05+Sz46t0MnF+iRtskngrXCTTXS4+sqpr3gc3KK9wvmDuaHsoIjILRBgWsmfvvs7flWZFfz0cPz1sm9LXf/neGTmDfCjCJD/ynBfFCD0/d3Z8IhgMyvWHhizz4Wgdk7s4HVwAxk3Y/rnqF4zhjwcAGQNcaKsx9rSaC+HDMh6w3EtO59b0zcmOeIhuopAqmxap8kOexjRgh9IBIOIsKTwwQA3njxFdRmP2k1oiS3/PB+9IANT5yl9xissvbcclhMR2HExukb3PlePu3c2WI529Y3FWAG5ESuD45rdgMhpENMUpHMksj/ii4G9uGEuNrbh0VDxmUtYmOEu78pH5Ba6lXrQtCVbOVHDZytjNqwg0fNeT6KTHf5imAKiVkLVZ7Q01IVYDB263heAL0eZ0DpPvsjOjstj
 ESaNwrlg
 zZsdZV+DR5EU8SZeTAVRK2IYO861EgliXyDGlDvjpdMmnwkpfNNRMwve214cGciGjFkBiF4T9MMhHdCLUV19fCXYSCJAzczSFopcS52SK9tRYd+aSaN2i4dSTXkMVA/bKheT0Nxh9mWT518iBiyHf76CopLF8SeTM/oSZ18QwccXUH+MXKSfZO8Mu6d37dpsz/OYStP6ukg2BuResNbk3SGV9+x6niOljDyLnPhgwZ3pUUgmj/WKo1k2TBDntSdTEJvojKjL4vSz+Y9C8lQRnv8dimQcnokK1zmBfrEs5wW+kIv3Ai3O60JjVHT3JiZeLJgh1ANo/0us+P6ZzGLWxKl2x2pnRVF0n/1YohU7o4deCtBCuh3owVTYt8gUBo93mVAJfkOyC8dzju20y6zs/5nN35rIEz4bgBwJsKDEHYbSSpL9zUBmT43+orjrLURI4ZUjsoelu0MDFMUDEBQ5ihZEFOlSnpM4hXOEjqFzJcpq0t5o17zb3pra3GSgYV1EyZrNdRmDrZIi8GGAzWeFsCv15H4caLi+vlbR2RkisaoXeMfVc4yM3qr0JFgKdTNqQRzCGbleHJk+U7ZjXpedJMrVC+7x/sh3IYUl7r7yu5lTsyctAG0RjIq4ZCABbxmwvPZwZyftUXaU/Ij5rRPzcmU+4My8I5uQ3OzFfN5wO9KKtT19qcexRdrW9Ug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:42:18PM -0800, Nick Desaulniers wrote:
> On Mon, Dec 7, 2026 at 12:14 PM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index 3826e51b1bc5..d0b304e69bc3 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -39,6 +39,7 @@
> >  #include <linux/iommu-debug-pagealloc.h>
> >  #include <linux/kcsan-checks.h>
> >  #include <linux/vmemmap-optimization.h>
> > +#include <linux/unroll.h>
> >
> >  struct mempolicy;
> >  struct anon_vma;
> > @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
> >  {
> >         unsigned long *bitmap = flags->__vma_flags;
> >
> > -       __set_bit((__force int)bit, bitmap);
> > +       /* x86 arch___set_bit() is inline asm, preventing constant-folding. */
>
> ^ it's perhaps worth fixing that. We've had issues in the past where
> kernel devs thought "I need to go fast, inline asm is the right tool!"
> then pessimized constant folding at compile time (LOL).  We've had
> fixes for that in the past (they usually involve __builtin_constant_p.
> Something like
>
> void foo (int bar):
>   if __builtin_constant_p(bar):
>     // straightforward c code
>   else:
>     // inline asm

This does fix that, and I don't think it's really worth adding additional
complexity here just to optimise an unusual runtime edge case.

What we actually care about is constant-folding, and using generic__set_bit()
resolves the issue.

--
Cheers, Lorenzo

