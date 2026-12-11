Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97CC5606A6A3
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B15+v8Zp
Received: by kanga.kvack.org (Postfix)
	id 1E53C6B05F7; Fri, 11 Dec 2026 14:45:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 121066B05F9; Fri, 11 Dec 2026 14:45:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00FD56B05FA; Fri, 11 Dec 2026 14:45:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 895046B05F7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:45:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 90D4480AF2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:31 +0000 (UTC)
X-FDA: 85532731662.30.8981254
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by imf26.hostedemail.com (Postfix) with ESMTP id B0B1914000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:29 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=B15+v8Zp;
	spf=pass (imf26.hostedemail.com: domain of 32FIcawUKCE86A59zx55x2v.t532z4BE-331Crt1.58x@flex--ptosi.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=32FIcawUKCE86A59zx55x2v.t532z4BE-331Crt1.58x@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018329;
	b=HnFykwPYVL34jc9v/1Ch4zBs2SFVroydyQodl63SeMlVgeqQLAAmlrilnvreAuqXK+wVC8
	7KoFyIAo77zXhlnOk1R4H1vxdg/AXKpXRYQ45GsOjVtHI/tZ72Ryht2YQDugCSq8yoyCVj
	+x3aC/RcyAJtY5aFVpFZBREFuA+j49E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018329;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=9s0J41f16fO36t5VVGf+U3cI2qvkQlmrKD3XC0N6pdA=;
	b=Zvowi3ZLR/+vJgqgSVxVfKsNJJYhNgvFW9JXNwfgrYNyzbqZoJfQStRAzUcW55Nt5tXOny
	0F5S/vLoWId0xlvTsPqL4D5agnJDBzQZrJ2JjyOtNRkiUezKotSsk8SIMwwU3FQFa0AhCe
	Eeu3Dk8yqcADRVNUPoXBASUrr+7daUk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=B15+v8Zp;
	spf=pass (imf26.hostedemail.com: domain of 32FIcawUKCE86A59zx55x2v.t532z4BE-331Crt1.58x@flex--ptosi.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=32FIcawUKCE86A59zx55x2v.t532z4BE-331Crt1.58x@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bc4889feefso1213313a12.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018328; x=1797623128; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9s0J41f16fO36t5VVGf+U3cI2qvkQlmrKD3XC0N6pdA=;
        b=B15+v8ZpQ72rMfSy1CSe7ep09rPaFGfOo3l3tiVSu3TQKYfDOj+acLNqPhtMoLK694
         4POBxuHrblPmccIqEExwqiM+WkLeheqJ2sfoiWLJRVmugcbi2F9h5L5ZGWbKnd3Edynd
         GM4PzlJMNNIDjJU4gtoJMCuL7kTzjSssxEqwjt6s1QWBYj8CSqhc3I82N208Ye9VpqOJ
         wuFhYz8E1Fz0im1ztOzDt0HT/hrLv8qf0noEcqNgREIqSHzDFVM14YZVjei3r3ZVyRVc
         e5NvL2Z95KqhNbcSf9OHvIXkAMZVbnaFYEAb4sOpQM7cR0laconVtlIFUcmC8xLCRuNt
         JDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018328; x=1797623128;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9s0J41f16fO36t5VVGf+U3cI2qvkQlmrKD3XC0N6pdA=;
        b=xEPwX6VxtkFxEPpBYP7hGRPwLu5G9NwWi3iBcz7QYPnXzGxY82EnxKoU3PyP4lvNvX
         gIEBsqKnL+fIpj71wCST/gqkYzLSWqNyChT/jXt5Z46wQRCV+a5dPpPmB4Aho05TyGwV
         0cG13HEFzY/lLAqFDY+pLykMI4E6NDxMEXLCqpPDLplcR5f/ltZJsPbqIY/vmRyumNMB
         X/45JiRe6ph7H8hCaXc2r2XIs7nOfcs1cfWxtMg2X36KixOjObE6xRSkQ2Fe/res0w45
         jAX8uzq3p8gVziHliCLH9JwhkVtISSB68R6knHKE115atWEO9d6eVkYddP4hXewhWiEb
         G+VA==
X-Forwarded-Encrypted: i=1; AL+hErElXPz1ew496HgCKjDjVJwWX2FWmXb+GaTsa0TVsKo9BCwPdCJSzokbBd+oSDagp+rxOEnSCq8rZA==@kvack.org
X-Gm-Message-State: AB4q+uE+6ev3XCF0mVSTl7ALz5N1CpfaaPSp/B7xbKuuQvZ0dMm5C/vI
	7Ehje662fFuR+xoy/z5IYPyLUaGRdXQ/fAmSk92QdAGQVR2pmiSeqtkYd4K31GjZsUd2mfR7cSx
	tHQ==
X-Received: from edea12.prod.google.com ([2002:a05:6402:a18c:b0:6b8:8131:beb5])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:3712:b0:6b4:9919:b54
 with SMTP id 4fb4d7f45d1cf-6c16db2eb01mr2581085a12.42.1797018328182; Fri, 11
 Dec 2026 11:45:28 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:09 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMZSHGsC/02NOQ7CMBAAvxK5ZiWfMclXEIXJ7hIXObDNIRB/x
 0AB5Uwx8xCZUqQs+uYhEl1ijstcQW0aMYxhPhJErCy01K3ScgvTBHdKC5RxhRKOGa6xjIChBOi
 4w+C7Fq2xogbWRBxvn/hu/+VEp3N9lK/8Lfrmf4CE57XqORZYZuBEBMYiB2rRG9n1F/XuH0ImG JZpiqVv3CCd9vag2TqyW/TKMpNU2hnDSlo02Hp0LPbP5ws3bog09gAAAA==
X-Change-Id: 20261208-mm-zero-thp-tags-with-data-9f9da796d434
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
Subject: [PATCH 0/4] mm: Zero anon THP tags together with data on fault
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B0B1914000C
X-Rspam-User:
X-Stat-Signature: gdig4sy4ffwm519px17h8ori6y1fxf8d
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797018329-169479
X-HE-Meta: U2FsdGVkX1+nzRrz3GWpe4ZtJSsdblEDkwv9mwlGXAThLCcN5vWziadljAGhN5fg0oMJxcqLMW04pbHIkSegd6W1FS2lsvkGlsEOyNSJHqNgEAojE1uobxQVyGEyx/yrDf1i+MYlM2e5wQPG+DpSXVRV5ipLTDgrAU6GzWn85jSh5dmK0UyRxIwl+FepfTGWw1SBSVchkibpNb/UeYRWXCpGdjThDPq2b/c4Ou6qSbL4PxKuJQEkPIe7j/miJWmd2TsacF4YJA74QR209lnuWJGa8iNBSTFdTVplXnbm8aL2UZJc1bxMFuJYV2tO5lddxcaFXk+beMZwBcsgX03AxWqrKm0WkIzkx0RDOO1sJuJHEk2yI6xwgfxGCJopblQkzyF0hfX8KwqYwxVpPY/pZ6O3fWJi7pElSIxH6RPkeUrnrlsiiJ3sCux3yIquyyb9h5uidxcf4gEiPh12ukzVo6jrJVaJP4BuYOgvzacqRO4aSjiA5wxGS8C+TkYz9mecsbIjOsv+Xil/rwiZ9yDqnKi4G3MMxYXPSA0ofI8Sx7A1BAqljiYC2XchEZZYlnCnVyVO/ubT9Ht/JxD9LY8F7o9FbyMORV4HDcD7VPBnqSo9EFsOY3c9Pi1GOhiHZC2XXGqneXg3c1JfXjSX15Z+EkKQQztOicbnOUmZ1tumCkbtQ2sdT50gFytFiLrJuPYpmwsfVqOOI0tTtgGi5/+SNxyMCCtZvI02ai5QlLO8l8pVaG/fEKkceVAQSy8j9AJAkVjU96OP9hLzbiG0xMhFuXl5ri0oT4q5N6u2RsVLPy7wRTmCR8MLjQ1FLOqWffpepyR2WzLr3Q1pl6ECZEhcRtoORYHRD/nSdH09klhnRs5E3VZ/abQ9kVrT22DVVH5OCE31e3kVtzHIRBkGldi4+34HYJC2mQf6OwGeV3rl0mAR6chiFmuo4XKpRachs1wgOzawnb3PaeSemw3jjW+
 plfqqGM+
 ysTFKqE7dqh9rm+Fh7aJvhCwQb7jA/N6xxpuT2M9imnHi/1dlHLABzduOAe5saqU7L4oDjyddOF5YHB2gv2zCRF6xZi7HlUyTm8DihCFW77qLWk+5sXHWOSfnXjES5mqX1Bcp7z18KsXQmffEYrK5WuSLAis35gxQUK9S9QbvDXy7+2XN6alyf3FuDzRLT0mf/IjwZ+9GvQQIDlXi+tEWUHjDzVNiw9WrOdqZ1oeW2EfNU80OXZ0eL5mcxAzCxHV2tJz66XwweaeMJrPLliSbMs4fAelaEB4H6AZUQZW1u1+OdGqfzLLmSy0uSdgP6+4gLVSOaouY2oBoPJ5Wzuc82Rs+2CXFwLNnXOn8mqN+iHh4NO13p4e4kH/YSFD29sRfClJT4wu4DiFGTUU1Jmewopa790iZiIAP3OC8yOMBeLINJ07UGz7COuO1FG4yuUgnMUn+yBcacFooVlQrbCvWJ75KcgmTxd4Dx1qe5tzS3QT3dMIsyMNxGT3XtZKFHGpmHbbtJcocnEgX4IDxkA7LbbgwjWUr0+QXblUqv1SLvNihBdLqS8hOjgyEm6It6iFp+547l0uos/wH4L1cWAGV3dozMYa0cz2Ho/MS5NC3Zfz6aK44pk3T9MfjnMeJhi8ff7Ucw7i2wtoTO7XB5VTFk5OySBJ/hPej5fep3K6HYKtLKrNBuMZXQl2bLMDLPT/saWWasw9rPBzpb2IiAxrttcdPxNoosEVE/NlwCWCs2TvCDUmeitj6GFNP6MKeSSQB9ADGaxDYuxMDwbE9mBL+Pd8MDdJy7ioWfp/oRF8bPwtMRyRtW+UxQzkukQNe9hR/LYrJGLjmwZF1/EenJqXnZ3TWTJn4XouNd+Jl99ytKyeWVPXYxyM4bkAfvKKPJU17hgcgD5EGUK74DdjT/Mkatjmutq0pBNyWmQDLs3lMliu5Y4rgw8SbVbnybINuitro854n5RI14toUUZ8pjuvRgjTal+r6
 d1Di4zSb
 klFjNyWMJJJFZY0NR9MEpu7IFZGwROHz0m+8ICXgTdq0SRTtAbLK+UH5PE7JYOTzV7ML3TNNWjaaSsXKCBkckDP3p+nkMLLFoeqEfjDA7vSvTrTmCu3NbcQ3dPFETt1H58OMxkdXC1TS984XntlHCVyUmgDFUX6ZJ0HmZa/Ozk3KJC8zhvg5nBcpMBXmiyZ04cNrFnRynThlVXw/DNVryB2prQ5hauGuISH8VfYkVD0W+MSKvsWHMfaFrfB0yP5JF1NlqSjdB4RzbPKpRk7brM6XwkDEz+TEsHAf8kvs2nlzaA6stZ1bZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on my series skipping user folio zeroing with init_on_free=3D1 [1])

The arm64 MTE ISA supports clearing both data and tags at the same time.

In fact, vma_alloc_zeroed_movable_folio() already makes use of those for
PROT_MTE by passing (__GFP_ZERO | __GFP_ZEROTAGS) during its handling of
order-0 anonymous faults.

However, anonymous mTHP faults (alloc_anon_folio()) and PMD THP faults,
including huge-zero CoW (vma_alloc_anon_folio_pmd()), clear data during
a first pass using the arch-agnostic machinery and then arm64 hooks a
second tag-only pass (mte_sync_tags()) during the mm calls for creating
the page table entries i.e. while a page table lock is held.

This uses CPUs in a way they were not intended (details below), leading
to very inefficient code, and also causes noticeable delays to
concurrent user accesses and preempting tasks, while the whole folio is
being traversed.

Instead, this series delegates tag clearing to the allocator, similar to
order-0, and automatically skips the later tag-only loops, since they
detect that the pages have already been tagged.

This results in tremendous userspace-visible gains during faults and
mmap(MAP_POPULATE), for both single-threaded and concurrent accesses,
along with more responsive CPUs.

# Patches & Acknowledgment

Before diving into the improvements, I would like to clarify that I have
gone through some of the previous conversations on this topic,
specifically how Ryan originally had implemented the single-pass
data+tag clearing [2] then later agreed to postpone it ("arm64 will lose
the MTE optimization but that can be added back later if needed" [3]) as
he "was advised to keep it simple and follow the existing pattern" [4].

I am also aware of David's opinion that "folio zeroing is a mess", that
"random optimizations [...] [are] just bad", and, above all, that we
"should not be [...] slapping more special casing on top" [5].

Unfortunately, I am afraid that this is exactly what I'm doing here...

But I'm hoping that the large performance improvements, minimal code
change, reuse of existing infrastructure, introduction of (almost) no
additional tech debt, and absence of impact on non-arm64 architectures
or non-MTE arm64 are convincing enough to get this accepted.

In more details:

- patch 1 makes folio_zero_user() be skipped on zero-allocated folios
- patch 2 introduces a thin abstraction for VM_MTE detection
- patch 3 zero-allocates (data+tag) anonymous VM_MTE mTHP folios
- patch 4 zero-allocates (data+tag) anonymous VM_MTE PMD THP folios

Note that even with this series, init_on_free=3D1 still clears data (on
free) and tags (on alloc) in separate passes. This will be handled in a
later series.

# Performance Gains

## Page Clearing Speedup

Starting with the obvious: two passes mean more work than a single one.
As we would naively expect, the smallest speedup I measure when moving
to a single-pass loop is ~2x (except C1-Ultra).  However, many cores
show much more interesting second-order microarchitecture-dependent
gains, which I analyse below.

### Hardware Microbenchmark

For those not interested in the details, here are the results of a
custom microbenchmark comparing a single data+tag loop (DC GZVA) with a
data loop (DC ZVA) immediately followed by a tag loop (STGM), as done by
the kernel for (m)THP today, over contiguous buffers of 64 KiB and 2 MiB
which are either "cold" in cache (pre-invalidated to PoC) or "warm" in
data and tags (loop with one tag-checked read per line), on each CPU
found on the MTE-capable Google Tensors G3 through G6, see [6] for
further details on the methodology:

                           64 KiB                     2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510      4.28-4.30x   4.04-4.07x       3.33x        3.52x
  [G4:3]A520      3.01-3.02x      3.34x         3.20x        3.10x
  [G5:1]A520      3.79-3.80x      3.49x         3.17x        3.49x
  [G3:7]A715      1.96-1.97x      2.16x         2.33x        3.20x
  [G4:6]A720         1.94x        2.72x         2.34x        3.06x
  [G5:4]A725         2.54x     3.06-3.07x       2.32x     3.29-3.30x
  [G5:6]A725         2.54x     3.01-3.02x       2.33x     3.30-3.31x
  [G6:1]C1-Pro       1.94x        2.16x         2.77x        7.42x
  [G6:5]C1-Pro       1.94x        2.15x      2.81-2.82x      8.49x
  [G3:8]X3        2.19-2.20x      8.01x      3.54-3.57x      5.95x
  [G4:7]X4           2.10x        1.99x         5.07x        2.17x
  [G5:7]X4        2.11-2.12x      2.01x         5.14x        2.14x
  [G6:6]C1-Ultra  2.05-2.06x   1.01-1.04x    4.74-4.75x   1.43-1.45x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

### Userspace Speedup: perf bench

To measure real-world user-visible fault speedups, this series was A/B
tested on an android16-6.12 kernel (compatible with every device) with
[6] backported, booted with init_on_alloc=3D0 init_on_free=3D0, and with th=
e
same 64 KiB and 2 MiB sysfs config, CPU and frequency pinning, and $SZ
and $LOOPS values as [1]:

      # '--prot' introduced by [7] and 'populate-only' by [8]
      taskset -c $CPU perf bench -f simple mem mmap -f populate-only \
          --prot read,write,mte -s $SZ -l $LOOPS

This speeds up the perf-reported measurements as follows:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       1.42-1.48x     1.69x         1.92x      2.15-2.19x
  [G4:3]A520       1.58-1.69x   1.96-2.03x    2.12-2.20x     2.33x
  [G5:1]A520         1.59x        1.93x         2.11x        2.29x
  [G3:7]A715       1.44-1.65x   2.47-2.64x    2.01-2.29x   3.59-3.84x
  [G4:6]A720         1.68x        2.75x         1.53x      3.35-3.41x
  [G5:4]A725       1.60-1.87x   2.86-2.89x    1.55-1.72x   2.91-3.07x
  [G5:6]A725       1.58-1.86x     2.85x       1.52-1.75x   2.97-3.13x
  [G6:1]C1-Pro       1.87x      3.07-3.41x      2.18x        4.68x
  [G6:5]C1-Pro       1.82x      3.47-3.50x      2.18x      4.64-4.76x
  [G3:8]X3         1.40-1.60x   2.55-2.66x    0.74-1.03x   1.46-1.55x
  [G4:7]X4           1.56x        1.37x       2.22-2.25x   1.46-1.49x
  [G5:7]X4         1.50-1.58x   1.27-1.51x    1.85-1.90x   1.10-1.29x
  [G6:6]C1-Ultra   1.52-1.63x     0.54x         1.79x        0.56x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Note the discrepancies in speedup with the micro-benchmark. Beyond
Amdahl's law, those are mostly caused by the arm64 handling of (m)THP
clearing, which happens piecewise with a barrier at each order-0 page
while the micro-benchmark traverses the whole range uninterrupted. This
is addressed in an arm64 follow-up series.

### Microarchitectural Analysis

The following is my understanding based on PMU captures.

First, when the kernel zeroes data today (DC ZVA), most cores completely
bypass L1D, going straight to L2 (or even beyond) instead. This is not
only faster than stalling on L1D misses but also avoids thrashing the
entries, which would impact the rest of the system.

No CPU I've evaluated is capable of doing something similar for tag-only
accesses. AFAIU, it could theoretically be possible (bypassing straight
to the bus), but HW folks probably didn't expect SW to commonly write
tags without benefiting from the corresponding data being fetched i.e.
the kernel's current behavior when faulting in PROT_MTE (m)THPs.

As a result, the tag-only loop (STGM) triggers _data_ RFO and stalls on
L1D cache misses because it must first load data+tag to be able to zero
the tag of the L1 entry in place, which eventually gets written back.
This is slow (stalls on cache misses) and thrashes L1D entries for
everyone to suffer.

Since the tag+data instructions (DC GZVA, STZGM) support the same bypass
behavior as the data-only DC ZVA, unifying the two passes into one fully
addresses those issues, setting the tags directly in L2 and leaving
unrelated L1D entries untouched.

For example, this is how the Cortex-A520 sees speedups of over 3x.

If the core is capable of a write-streaming mode that also bypasses L2
then the same happens one level deeper: data-only and data+tag are fast
while tag-only thrashes L2 entries and stalls on bus accesses. Here, the
impact is much more dramatic since the data RFO must fetch from the SLC
(when available) or main memory.

This is how the Cortex-X3 and C1-Pro have a massive ~8x speedup.

Note that even when the pages are warm in L2, PMUs show that tag-only
still causes L2 line allocations on some cores (such as the Cortex-A7xx)
while tag+data doesn't. Also, if a core's DC ZVA never bypasses L1D
(e.g. Cortex-A510) and if the range to be cleared is large enough w.r.t.
its caches, the data-only pass essentially guarantees that the tag-only
pass will systematically miss in the caches, since both use the same
address order.

## Page Table Lock Contention

In the following, I evaluate this series under init_on_free=3D1 such that
the allocator only has the tags left to clear. As a result, the gains
covered above from merging the two passes can't skew the results, which
enables us to isolate the effect of moving the tag-only loop out of the
PTL section.

We also set 'hugepages-2048kB=3Dalways', and all other sizes to 'never'.

### Inter-Thread Bottleneck Speedup

We first run the multi-threaded test pinned on each cluster:

      taskset -c $CLUSTER_CPUS perf bench -f simple mem mmap \
          -f populate-only --prot read,write,mte -p 4KB -s 64MB \
          -l 4 -t $CLUSTER_SIZE

producing the following improvements to the perf results:

            [SoC:CPUs]Model     2T        3T       4T
            =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=
=3D=3D   =3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D
            [G3:0-3]A510         ~       1.17x    1.25x
            [G4:0-3]A520       1.19x     1.21x    1.16x
            [G3:4-7]A715       1.21x     1.25x    1.24x
            [G4:4-6]A720       1.21x     1.15x     N/A
            [G5:2-4]A725       1.23x     1.23x     N/A
            [G6:2-5]C1-Pro     1.25x     1.15x    1.34x
            =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=
=3D=3D   =3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D

### Wakeup Latency Speedup

As mte_sync_tags() also runs with preemption disabled, we measure the
impact on wakeup latency by continuously faulting VM_MTE THPs on a CPU:

    while true; do taskset -c $CPU perf bench --prot ...,mte ...; done

while simultaneously probing

    cyclictest -t 1 -p 80 -a $CPU -i 200 -m -D 10s -h 5000 -q

giving the following improvements in latency:

    [SoC:CPU]Model      p99       p99.9       max
    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D  =
 =3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D
    [G3:3]A510         4.86x      4.71x      5.17x
    [G4:3]A520         2.61x      2.57x      2.26x
    [G5:1]A520         3.08x      2.39x      1.24x
    [G3:7]A715         8.78x      7.98x      2.60x
    [G4:6]A720         3.29x      3.19x      1.74x
    [G5:4]A725         5.21x      4.14x      1.40x
    [G6:5]C1-Pro      41.03x     30.19x      1.54x
    [G3:8]X3           9.96x      8.08x      0.65x
    [G4:7]X4           5.10x      4.98x      2.59x
    [G5:7]X4           6.77x      4.09x      0.79x
    [G6:6]C1-Ultra    24.87x     18.23x      2.99x
    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D  =
 =3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D

Note that 'max' reflects single-sample IRQ spikes visible even in the
idle and non-MTE baselines, mentioned here only for completeness.

[1]: https://lore.kernel.org/all/20261211-mm-dedupe-init-on-free-v1-0-5cbb1=
2ae5325@google.com
[2]: https://lore.kernel.org/all/20230626171430.3167004-3-ryan.roberts@arm.=
com
[3]: https://lore.kernel.org/all/b2c81404-67df-f841-ef02-919e841f49f2@arm.c=
om
[4]: https://lore.kernel.org/all/5216caaf-1fcf-4715-99c3-521e2a1cc756@arm.c=
om
[5]: https://lore.kernel.org/all/afb14c99-162c-4c36-b1ef-fe971678f6b9@kerne=
l.org
[6]: https://lore.kernel.org/all/20261201-mte-page-optim-v1-0-322b9e4096c7@=
google.com
[7]: https://lore.kernel.org/all/20261201-perf-prot-mte-v1-0-4dc4e1da7460@g=
oogle.com
[8]: https://lore.kernel.org/all/20261201-perf-populate-only-v1-1-5053b83e6=
45c@google.com

To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Hugh Dickins <hughd@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michael S. Tsirkin <mst@redhat.com>
Cc: Samridh <samridh@modal.com>
Cc: linux-mm@kvack.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      mm: Pass gfp to user_alloc_needs_zeroing()
      mm: Introduce vma_can_zero_tags() abstraction
      mm: Zero tags along data on anon mTHP allocation
      mm: Zero tags along data on anon PMD THP alloc

 arch/arm64/mm/fault.c   |  2 +-
 include/linux/highmem.h |  5 +++--
 include/linux/mm.h      | 10 ++++++++--
 mm/huge_memory.c        |  5 ++++-
 mm/memory.c             |  6 +++++-
 mm/shmem.c              |  5 ++++-
 6 files changed, 25 insertions(+), 8 deletions(-)
---
base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
change-id: 20261208-mm-zero-thp-tags-with-data-9f9da796d434
prerequisite-change-id: 20261208-mm-dedupe-init-on-free-34dfae6d7309:v1
prerequisite-patch-id: 3fbe62141931ca1a69d788220e60e700bbab407a
prerequisite-patch-id: 7553e0734748e09d54250b96952d1cbc69191e85

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


