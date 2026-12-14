Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 123D1606A697
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jv57gU0P
Received: by kanga.kvack.org (Postfix)
	id 2D1566B05BA; Mon, 14 Dec 2026 13:56:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A8E86B05BB; Mon, 14 Dec 2026 13:56:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 197AD6B05BC; Mon, 14 Dec 2026 13:56:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E66AF6B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:56:19 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6160B12049E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:56:19 +0000 (UTC)
X-FDA: 85543494078.21.55B84EE
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	by imf26.hostedemail.com (Postfix) with ESMTP id 594F414000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:56:17 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jv57gU0P;
	spf=pass (imf26.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.43 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797274577;
	b=xNBfMk8JLkchvcKGmZrWHdrdzSAYB1XZqIqrxdjrDxcSHsMb/9c4EuU+eejwcEdljiQpWm
	Okv+Y3NhvJovesmnPtttpCufCC0Ofhd54otYnA4fso1FskjbyZgYcpMDmnaAC8dyhzSFNd
	eapzvktkE7C/hSHzAw3Y5RP6jrBI34Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
	b=IJuNA/h/9IDPaLTGn1ORA+OVBS8KGaL8hxGirvaaNst2U06WYR69c/X8rQb0kbx/m5pAnX
	XKLwAbjo9tkC8GNMxifvmqaY8raVssaqY68aeDHeb5w4Ww8j+188e/L3I+YhM2XgveQ9bV
	F9+m9APOdnscfYR/zy3H1eXF9WHTHLA=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Jv57gU0P;
	spf=pass (imf26.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.43 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67da2dd63ebso546660d50.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=o24QxAJKX785QXfwztzAaflu23oWLs8RuYuXmtAdUxlZj3aKAnRU+cwHecP4ioW2Oh
         K9lUmpqT3QkG8w2ojmAztrNWHp6JIQI3TeZegnAGhUzT8gQftoZlIdXi6KSk394rC1lh
         hUPOId5m7dOmMxXk5kahB1VGgGtSrpQ3KCfthlr0lfAXi1Z6KlB1Zr712c/OOvwDH9X6
         3W/9pa4/tQiAA1vmk8VP932/w+m/foiH0xoxjgqVhy7BAb+9fQmu8MrwvBx6YBsNZbsG
         aK+oV4MLHBLi5R+Zm9dEgOtq2Qm/osUzo+2z5VDwRU5Zbjh8SdCHZb+5Va6+ICEUbBkS
         AcZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=sNqbavHm3XqEZGCcLXLd+cRf/UMkU53JhPDDu6elamU=;
        b=Oy3yGyhlI5p+ix89BR9se60tUdY+Z0K4hUPFWFwkGuAH4Ewf6xgk1vD5lGn7h+owjc
         Qy79dx3aqAdzgYOI0B+3acBYiZUJ7LRn6lwR+tq9VPmU2/FOTLg9NkgBYYBMbl8azA5Q
         fSXmH1NwhQWlDHPOPuvzqIhIua16mvRQPNlh3C+R8wC8Rkmx58ABE75QzX29zLrFU7Cd
         /zlzl8T9PsCScKBSW8BPPY3/QSMqWKPaXGRflKlSH3+T45eDtux22aDIlpvRTmzCyIe+
         TiqdrF14zpMSdw7DskN5ZHD8QpQi3qkAfY7mGj4hR5QIlt6ItjyU+dPDoHfEcQv4p0YW
         NHhA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=Jv57gU0P8c8b7qzC+/gU2p9lMIyeHwhXkz6B+qSUBd3Xu2XjAlKgK2zQ2gpoBHjd1x
         4pGCXmBWTbx4cPFsdEaeTicsZ+7EwmAt/rC3yiQ3PaE9oqSo11iBs24nXNnHsGhehNrZ
         xzhyaZgL9qLO21jbyqnPXet7MTspREH/nKj37E5tbbv6kYYjGe1Snvo6lDo1Qxkfgleb
         OtVwF144FygwywO4Q17PUe9SAGwSa30QUB2rMMfxx7plrWbGZg5uVnu0SPdG2pFDzvMz
         0eLy4fPkqF/0p7dleU2eKX5RVlaSqEjCF9PADJMI0CCz6fXXvDC2EBqTyth4qmeUguc3
         IR/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=2o3U1VLsY9+T7cOqXRUten/jKD3bExO7WeIxXoqtT2Eq/bwrNBg2p0SeWeFq3Fp4/7
         59IxSc17O/OIVh+zxigf8/IeHu0xdY2ApEuDs7HWIi9LruzUeai1Y8KfKiGQ2BXa0xHA
         /T9oS54NWIAn6TFsDYTqo4G3IGEt1PkvHI+wIwkDGooa6zwPYNhFwodEzD8GaDPpTSaf
         Gn6Ah2qLS55618abM+YJapwn36v0ZMLvNJP2K9NLGjkr7SjBO20yBLvgjLbvx7p4oVVX
         S8gTM3DZme6yCLHYoEnUfdFGe52gMBRUs50PS34m1TeeMUVySazmPjpGr+OFCQ8Wgv4f
         K1ww==
X-Forwarded-Encrypted: i=1; AL+hErEuTpP2z66gZ2wNc0FEng35DtsgfplR/tngeEVo1div2bEhHoTuXptJVVuUo+iQivhAHTpODmJpWg==@kvack.org
X-Gm-Message-State: AB4q+uFr6pJb+x6YIHTqbtqJYgwZtXpk1pr6UafczIdpXEMbHWkBcAlY
	xU3tkSTPVaDTA1s3AxMevvIDuXYpPZ34qU7EvIzg8Ai7enR75XpPU5EMzPdJolYnrf11Bro4Nat
	H4aB5bT8TIeJOrt0RuFgqp3QzzDWc7CM=
X-Gm-Gg: AZFdTZcEXdn32MtxOQi83GpBM+TZAEd+3jTGQhYT2FDnbvs4zZWtny86X4lw8GioXic
	NqrZ4q/S7aKBRA9SPe3KgoAIqpc/jRSRYaPVn5qcWwBkovkLlCV+Cc+za7L/oixqai3gsRFa5lq
	hePCOIkWZdWZIvzH5zLRRzWAf0oxSTtTRhAhbN73xX13MyFv5m2M7GHet/mDGBFO5etlIVF+r1Y
	IISpzFQyqi6GosTqr/gHp/wbmIGrCO1A6cNi+JmgPBl/wMOFN2b6DP+iiqMRWoFPE4TIMnrSHVO
	RubEaqm76712yw+1d051TArsmy/yDUgdpETRn6M+zekrMq+VPnABRYpUMoH8qiJaMRJEKMg948P
	bZp95nQU9p57sRe/SStej2gMzW9Y9soSCxR0rWVsJDnZJKSXLrpLQ8Hdy
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: ks3btnfkc3fup4gw9e4ntbx4uxta94hz
X-Rspam-User:
X-Rspamd-Queue-Id: 594F414000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797274577-154118
X-HE-Meta: U2FsdGVkX1+pDx35B+cCMYWDiNBdq2dPbfLsgzHquQRCqUQ+xfUpm8rv2BFmyZOhIP1b2titDopjrBO95qsKsLqPIvxZnzxgLRHRY/oJu//UfyYaeek5ZjwqulyVlrhkf1YYc1ts/ebwLjV+6pfs445Nz9YjDAInbtG8/9/xKZehdEVU5Zng/UxoaRAPyQnr+dYoPTI+YSg+PVWM7opmSwWPQiGX+fCEViov2aONnsesWOqNSIcNsUs1otmcVAxTnTSFB/ulvRxlzqxOf2Mz6hYYnlFSPocTT5BC7MrW4JQgyGEFDuncyEVZWE5MUqWhhbMzohz07p2SiZ8wnzNC2va9FqQkQWymfNEN5XYiZOJEIwqJ/eib+To/rZ9wacKhuSNmOZYCkfxiF7Yt8Wv5SHzE+HP7bbM9qN1NSNfyp3k+mX0ENB2OzK06ekDiudb/iBqjr3FQD/MIueZYphGmA7r2RITAlzEGPDi+cby5WOuQK0FE+ucP2S/ohnotWbPO4vnjDnNFobn+q26XzKhiAr0CtwxmTK/skK2frJRTPWrAS32YSq0GqnumwEJqOKXpOUtQku7aWyyCuVWZ7P2rpjjytMVnF4dXZMwNqeLdJPiBN81jSeP4nYSMOjSQ70jaie5bQMWFvX5QKqOzTg4gYLmC+MbfwVW9MT4Do5RWbxFVXR+dksx2HDqGSiDcQFqkKOEuDnQuJ7u74D/uO3Hx2tu25Nb3oNpy4vn9Cn3kwc1ppM9dCEsdpv/QeoJRi0Gv0XXGMnbWvflR8kYx6+QOWr7LUb4PWyC07wVanwpAdf58NVO6/afB2VMG76eTWZQ+f9YGjhDpyMihEfzEaDjHPDkfMTeOHo/7SC3bRJ6ghdk9Vdw8w/smV3XJUQGHOBZtiwxEvyB8CFPWDWeeSIdqp11oW3sDRTc/Y/T6ViChCMWyiw7ZSIs1ghbFwF0K7nEL7urcVpNHG8KU7vaBhoW
 GNepFJbV
 OcJ95RjZFE+uHfRwcC5LQ01bR/t1jK7N2ZctHtEYR9qvJdQEAc9Wu1kO5sDZotIsUWrV+Ab4QmClui/XJGERAwGh2eoOUvBUe4vZ7qhtV6mK2+ZyQTwWD7Bf6l+Cyi9dSFaf0ePm5GjgmtePy17IOiQ7tD0WOoMh1Va6L5wOIfTTY1vwj2NWVyNnd0aT7lrlQ5tWS27QPjaaHdOfuoEJr23YyrmjPAZZlzGZKvgbm0L5OXbAp41ZgiFVjCp8gm2yNfdvTwMU9CP5jcYAneimqAvuAHEWtj3eRToMtpCYFVfI1KqQz1qRla9D3pwesizkSDKbyEM1gpqnR9aUvb7/H0wD9XPQemr3iV75lx1PelFaPYp5FYWl7WN//2891QcDtAneNubcRZ/YECZ8snyC3hU+cGfd2YvQAqFdjVXfx+IaRjAoihB0bO0Yy51xKG8jIcW2nvMb5Jnqvz0MrDQNjMkWar/VX8A3yCVGs0H/NjT/PYvV1BEtXUomGKO1cUOcb/EzdsL9NuQsbfYgUhwZAl6K50MXWMlqHwhP4wGd37/ZhetEJv05mXaZCMUgDy0fTXLv9I1xqN4IJKNW7LD8hzrAnooe7I63u0foiHmosGSOjnsaXf8iBli/Gzn77z5J5Yz68I5o80D/a4Ye6KbL7/tKsvXjFUlox/PoKkPeeywd7a/2gMU8Ihn8N9zSoX86ykI1cyPPshedOrFKrHyev5peBbACKXfS5WCGksPrkKE/0nJwUPnPMBWv1lIhxydgEboUXDpfSMClB2uUuAt8g1AlhWQmolmM6OtWBDqpaf7OMnsyKHzPpJwcf440UGrvXa+fE7y+IVyMPfa7uH/eiq/mk/xMauPSyeMAs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>

