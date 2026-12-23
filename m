Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 692C4606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXmUkgQp
Received: by kanga.kvack.org (Postfix)
	id 8E2756B05B5; Wed, 23 Dec 2026 03:39:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86C536B05B6; Wed, 23 Dec 2026 03:39:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75B6B6B05B7; Wed, 23 Dec 2026 03:39:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 39FD66B05B5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:39:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 946D71418E5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:55 +0000 (UTC)
X-FDA: 85574599950.20.4DAA0C6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id E274E16000B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:53 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TXmUkgQp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798015194;
	b=umC3snKQgMJuBCCm12JsWmbe3B3vostHVxkSWNQ49ptYDvhxKNMX8o96Kaf8Lp1qGDfnRr
	7edLCIzn2bGvDEz1ZWCN641w6uuGS2COzO7KA53fkATjOzlJwClyu61czdmYnk0HYm8iV6
	9a9PGu5AxTVj4vZLqC8xqZe6YzyFN20=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798015194;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oZiLjw/1WKjzIDo3kQm9hp88S0AfWgXX3JzJNNQC83c=;
	b=aLndkNzaZHqzLGt1wLqguOW9vdZUpwoR+m4zHxC7+fm5AC88DBzLiYBKuG6KfIbF9LVTut
	awE2keS2MJiznQEu+fwkW/PZrgo9FgygaObaun2POy4Mf4YMoZMWdpfqxUnoouDbU1OvsC
	Mg8EXNvXCXuyolqrqXlk+2Sps/r/SHE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TXmUkgQp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F02761DF2;
	Wed, 23 Dec 2026 08:39:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BEC21F000D9;
	Wed, 23 Dec 2026 08:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015193;
	bh=oZiLjw/1WKjzIDo3kQm9hp88S0AfWgXX3JzJNNQC83c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TXmUkgQplHtDFwBMVhZMFjv2ibbi7ME01EC2fTZ/di3txEuNlHJXb/QhR5nZkLDp5
	 bFW1WAyZVTc4i4WTPyQYZCWOlRQl/9ysJXfKuzqcMHJG6ZX6HFo9t1Cablt7Xqeei2
	 XiJrD3T19XwaQX05h5hYAK/yhO16ERlKTsQvkjdl4D3CCpPVRJhS7bvqWFdkPovNiC
	 eh5n6Tt9JX4tHnGHnL5cniXVys2CcOkluGT1Z5gtwRB4N55+FHnXvlRHO9slNveuQc
	 MOlBGeuaB1yXsDR4+hMVMCxBPM4MC2bB5/SockbC6xzCEHAlZEhP/Mxz66vwF0KTia
	 A2JqFFtkPg6Xw==
Message-ID: <sashiko-outbox-285817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] mm/slub: tolerate faults when reading a stale
 free pointer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalesh Singh" <kaleshsingh@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sasha Levin" <sashal@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, android-kernel-team@google.com, "Willy
 Huang" <willyhuang@google.com>, "Martin Liu" <liumartin@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Mike Rapoport" <rppt@kernel.org>, "Will
 Deacon" <will@kernel.org>, "Quentin Perret" <qperret@google.com>, "Oreoluwa
 Babatunde" <oreoluwa.babatunde@oss.qualcomm.com>
In-Reply-To: <20261222083926.1848361-1-kaleshsingh@google.com>
References: <20261222083926.1848361-1-kaleshsingh@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:39:51 +0000
X-Stat-Signature: 1dtp5kobk1awjc8r18ohjmixkiungxgc
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E274E16000B
X-HE-Tag: 1798015193-40168
X-HE-Meta: U2FsdGVkX19AhR01iHDDXiJ43AeGkHVHwdwQNZrp2O9lFBAZnb+HAYPhwztNbRX+dwQe1DJE/+oZE/tuLyMY7HQstwzRFaYjz6ERLHWSfBBU1KGShTQk/OKMaCsPkLcpei11jWpm2vTLkIfiSa0vsshoen1V8Ptt6rRU8KOvw9zy86QlRFWU79PQtZaQvDQcJtp8+lsfRLJlo8Zi9FEUT/jlcLeVVUdGHNIij50gTkbGcDvgjBDL2BTEXxB9pQH+vaSbMXaD0sryUOu1rq9unjl05N4+e1FCIebtIFXq8vyovHWPDnIRKLAA3v+NVlx0aHiawx47xsbcZKUoqQMl8tj7uy1DhUcPifLJ1EufBsI+/RCYLJIUgLxe8x/noyyEry1GoDINTuKpjDD359Be54DlP86YzT4XDi/Es4wN6SuYJXecV2it9TpZ05OdgCcpcX/vymQ/DbTCo26nJ9b24ccJotHBCdG+oNWUPgSoFbjklKIhQ4iE4mJCB0mg490InEx54Z7SqPHC0ieSLgzYw3sXFcpl6dImlvGfsYcYv+E0uii8R8VGPo+7V4O53Rkbl6M9cpvIXV+XOvKQGSuMaJTEtXw5TZ7w/xKB8hqsDfsyS1ae4X6lt0yJMKPzP/DP516mn3laJ+poIHgT5pGs22CNFtgG1JGfVnqFb/4F1d7GdVqhJgVpt/aACd62+J6Q/PCPZ5bSDnO5dVil9Hc8tEQ4OSgfuxfNJCjC0eAgHvWuB/Yp7+22M4HpURSjzlid+wmc4u690UDYEFw4in+//AYM0y08VUca1vQVMbgr+jOE3t0pK7HKt0Shr6hnSJCMjJoWFF85hoAXgJjY2eFZVY0SDDML7MGiaUEc8y55r3i9aGq+r3BOu9d5GDnI0y4yrEzNwdqN0LrmE0y9jMIipr2M/EoTDXdkklMic7X5yHKNtyuBafuSz1tDteoQ7NDE5/7kUw9OMgwDmnDKcdm
 sxLRWTV7
 DEAGfP0zX3SEFf6RVoriuxm9YSswmTId2ErldpdyV16yoeVSdeg4bIWotY7W+CdR6q8ephWICXVvC9XbiOUpkXoJrjX+QYKK87jGN6l4WuIivYCEhq4Sv/eNn+GMJHP7PJZKP/OY+pLsSB6yBUpkugOEYFmJb/h7huW/nglBLX8pLVtqHYBi+WjevD71Rlngg63LKE2l/MWazs9xo21zoSA3qom3vIV5z66NHdEpBPtpsu2L6bc1YCrjgA0HyfpXiSPUFF1gIAtBt+TKoxsLwxbbLQ/xlkc+o4yms3d+GV4HDd99XW5okYWM2Ch4nlW1Pu7Jc1Dy+UM9+mPzEjCHa3DGSaEZHVv4mn9F+bEqlbv1c+G4QkK30POpiupLh36O81Dr5Uz/13YWI2seEvWXL7PGsp4sS377/9g1w7OrZPobM5aHR0J8T2HPdCMBadidq4l4yuCe+JGjdubFhirXZ22QG+P4xgBfRAVBKIjtHLBtAAjRwHQmkNN5JBC+velyu6xj4GPe1+FbYtQHhzEBDe63df1FlU5FDU9eiuv5awmX/i+NR3wS/gi8DZIbim3+Pc/6y9gRrTj0ARFNHI1oeFN7H2IvdaU3N/urMH68aETm4xPr5KJ8bp2TURlubPwGMFPdTzvH1BJjRO6d7I9yz9KQExbu7QOzkrzbzlrru3Np5XDcxJaL5CJhgSlQQxoEpqXd3mUllInSnxKoCzA3wunr2MUG1oO12oIkj/o6Cs0m98drG9J4AYP8UMfEcOjckZ1HAj/ePzZ55Ezc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/slub: redundant arm64 MTE PSTATE.TCO writes in
  get_freepointer_safe()
- [Medium] mm/slub: unnecessary pagefault_disable() overhead in
  get_freepointer_safe()
--

commit dad255b21b1388d31f19450b5abaa7bab2a7f3c2
Author: Kalesh Singh <kaleshsingh@google.com>

mm/slub: tolerate faults when reading a stale free pointer

This commit changes get_freepointer_safe() to unconditionally read the
freelist pointer with __get_kernel_nofault() under pagefault_disable(),
returning NULL on a fault instead of only using copy_from_kernel_nofault()
when debug_pagealloc is enabled.

> diff --git a/mm/slub.c b/mm/slub.c
> index 4ada836b8e972..3c73aa322b545 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -435,15 +435,29 @@ __no_kmsan_checks
>  static inline void *get_freepointer_safe(struct kmem_cache *s, void *obj=
ect)
>  {
>  	unsigned long freepointer_addr;
> -	freeptr_t p;
> -
> -	if (!debug_pagealloc_enabled_static())
> -		return get_freepointer(s, object);
> +	freeptr_t fp;
> =20
>  	object =3D kasan_reset_tag(object);
>  	freepointer_addr =3D (unsigned long)object + s->offset;
> -	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
> -	return freelist_ptr_decode(s, p, freepointer_addr);

[ ... ]

> +	pagefault_disable();
> +	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
> +			     unsigned long, fault);
> +	pagefault_enable();

[Severity: Medium]
Does __get_kernel_nofault() add redundant MTE PSTATE.TCO writes on arm64
fastpath allocations?

On arm64, __get_kernel_nofault() wraps the load in __mte_enable_tco_async()
and __mte_disable_tco_async(), emitting two SET_PSTATE_TCO system-register
writes when CONFIG_KASAN_HW_TAGS runs in MTE async or asymmetric mode.

Because kasan_reset_tag(object) already resets the pointer to the match-all
tag (0xFF), the load cannot trigger an MTE tag-check fault, making both
PSTATE.TCO writes unnecessary on every lockless SLUB fastpath allocation.

[Severity: Medium]
Can the pagefault_disable()/pagefault_enable() pair be avoided on the
lockless SLUB fastpath?

Each allocation through __slab_alloc_node() now does two read-modify-write
updates to current->pagefault_disabled, dirtying an otherwise cold
struct task_struct cacheline, plus two compiler barriers.

On x86, arm64, and s390, kernel-address faults go straight to exception
fixup without checking faulthandler_disabled() (though riscv checks it
before separating kernel and user addresses), so on x86_64 this pair
accounts for nearly all of the fastpath overhead.

This overhead is also paid unconditionally on architectures without
CONFIG_ARCH_HAS_SET_DIRECT_MAP when debug_pagealloc_enabled_static() is
false.  Gating the nofault path on those configs and avoiding
pagefault_disable() where kernel faults do not need it would cut the cost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083926.1848=
361-1-kaleshsingh@google.com?part=3D1

