Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEFC6606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 01:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm6pwsMd
Received: by kanga.kvack.org (Postfix)
	id B10F56B00EF; Sat, 12 Dec 2026 20:49:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABB8B6B05B1; Sat, 12 Dec 2026 20:49:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A9646B05B2; Sat, 12 Dec 2026 20:49:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6C1C46B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:49:03 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D2E3A1204DA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:49:02 +0000 (UTC)
X-FDA: 85537276524.14.684426D
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	by imf20.hostedemail.com (Postfix) with ESMTP id 29BFD1C0008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:49:01 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Dm6pwsMd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797126541;
	b=cuwAN0Y/8RLEXiY8Wr9tFBu5BChUI48IACLxtERhL39bmoOjsLXRmsxpPug4qd9+vxIG9m
	3cl/eAdJxb/RA+LUnozDC4nFFdfWGKa5JaVXjH6NUcgV+GlvDhtSuwQuzFPrzW/TejiHkJ
	yTIJa1oqhzvThajkm5XU/vvz7gmJesk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797126541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=qsd2mEGYNQdkm1ExKvZ1azSpkzynS2LvbOBOtCW2w5s=;
	b=qpANuilUO8hkTtTBLJTIKx7UCIJUcM6Ne0d2m2FNnBS24v9JE82MQoRyAsyuQOrc26cx0n
	XBOe+D2sk1U9vZQ9boc1IoRVVK2zH7dh5h3poYMznONpp/UnioGB8q9T2yKnTSjV/hxHQJ
	JZEy+sybI2Jlgdnvtru9ZM8G6Je5BOc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Dm6pwsMd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4061371c88.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126540; x=1797731340; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qsd2mEGYNQdkm1ExKvZ1azSpkzynS2LvbOBOtCW2w5s=;
        b=Dm6pwsMdmouwd11WegcfOK0m/+2DzBmzJ25mOA4YFeUSTAmEBqF9Ipv8J9wAvw2QVW
         kS0DVoyVilxPh/s4PRUIoxkVw5v8GIgdk9DMeR2t5T7BaSusJm56z6XcqbVk4myuBcFi
         fLwv7ZLOv5RNqJ5jr0RMiQlgcNSb+fhifqpxaNz+gdb0EeEC7Bk4ncK76mPJQlj60x1+
         eVg9L5bzc5AJbKFGGKNsgzoFA0gE4gTgPxkT8nJHaGONJTWT3sqks+gJbcUN7DsjD1+b
         KRIB3Tw1pYbFqLmrrsJUzman/UmaHsauXsd+kGHgRq01kZJ8eYEDX7tJ8uPful1stN4x
         CvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126540; x=1797731340;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qsd2mEGYNQdkm1ExKvZ1azSpkzynS2LvbOBOtCW2w5s=;
        b=mksCssGjBWSZKQ/1QMcN0QNrQXN3cJfyOIgsI/2xEhDnp1FK8HatXcqGSMzp0n4AXd
         zZUJ/MuVMMuhR1/Ex1TinaCVRxQ8szQChTkfesLFANFLWxnKfeCOz/spUtdvpE8P1Oom
         sDL3VPPcWjb3BxZtQq60IX7nb0dW0FF/1pOGn7ImJxSo+HjulFi1h/A+B9UhTuhrwARj
         rdP+Js9NzsE848eOLhXoeWsfAViEU2Dyj6cF0cevYEnLWKMq0kxTC/C6MsDD3SFaIgPZ
         Dw2L7ptwRTLaYoGd4imFNSo5fTBQFdAqznQHK4Z9OhGC/n57aI8WcgGAMmPiAmXuKjNH
         Cl/A==
X-Forwarded-Encrypted: i=1; AL+hErF/cDKuqpcD+mwGGKhiB/C15PNUmCJgCqZI5iBuIcgcf/uj2+UW0n3d1KPlgDke0AkeqIsIRWdZ1Q==@kvack.org
X-Gm-Message-State: APuU4Z94DyFBKaOBB1Z3ayf1Yej9ki4Ie5P6Msx129eNR/gTXnjvT43P
	Wj4gXSSZYzPF28DWSKDPVg19eb3LGWKM3SUbRIoJPqO9nEIMKLUhWD9s
X-Gm-Gg: AZFdTZecQQyGZr5oTe4JpNerS2gJJ8MahFYjpjcIk6GsnMnMj3m0Qwd2PGQfp68kePR
	CIkNrhajWChLyrXXZqI33DWKAmU/xQxKONHMshOtFcDyxZ1mvPQDRkSu+PHX0LSAwjwsRAkQyhu
	LdbNOI6h/ArCL629+Ztskn+afnAvmvZSL+84kBOOksTe5BOavt2qbjFALE/NGCq2OQz+pSJp2Rr
	56ZHbvSVMPVJkZfcXEzV2JesP5UGUxEIgV9diWYoV4qhaaDa5256QGzJVw7pYIHH2AZS+xPMa7N
	Nuv4Wn/wZEAOS7I9x6sd8IaYh/rVQiP7Hrh01pe1vjyg7Deta1rkEdCxDTK/qhB2vv6tiOAzTWH
	KR5gEQaHN6hZAPZOwb3GoIEux1lgH03HZbRp1XJrC1dQIguBViEZ8vEkXK7arC8oE79PNHOb5yq
	WtT20/J29sneEQJyE+V+oEhLCVL07Ho2IZrfZoJ3wLVnprZQDh9w3RUpD2xULHCNEvL4iNj9Dwe
	GwOL5pGbuMIFVHE2LgIOdUT+0ErXM5uiNSjPALXQmhMQCeBuvFmyjD31jIuMZok3GBpyj+/Z5fF
	p5243VNdk6vN+Wux2bDflXdcn8I=
X-Received: by 2002:a05:7023:cde:10b0:1b5:888a:a1a4 with SMTP id a92af1059eb24-1b62529eaaamr1453711c88.19.1797126539690;
        Sat, 12 Dec 2026 17:48:59 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62215cbbbsm10144570c88.12.2026.12.12.17.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:48:58 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
In-Reply-To: <20261205032627.4745-2-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 06:52:25 +0530
Message-ID: <4iciug8e.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-2-songmuchun@bytedance.com>
X-Stat-Signature: rrjsrtii1gghnaay18by1tn34bqu7pkm
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 29BFD1C0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797126541-455273
X-HE-Meta: U2FsdGVkX18gltVxH0d5qOcE3H6GYSEF1DxnzH7gsHDB0Yj2DYQ5lhXo9mgLIqS1VdilSRb59uz6I3sos+gtL5kFM6ByCeuVps+lg+2ME3eQnjFOWPSdJ2m+zZcZsMXe05HKHN+1HWdEFVqxAKs5rkQKk7xpe8L0JPAoYMpWMnsU11/Ad6gmGcd7rWWeE6I7zU5d8Y2cM6k6ff1vT8F9/YVigQQzWLs54FmCvhrK3cgiCnH5N+9ZPvtFo6XHXQe0eyU9ruYzcUeKLlXMH9rh+p65+PbJTJH6t2CsbmjN9w1T/U+k7mtQsqPufdWjQEP45NoK3l8JX5s17jH6/UTF28mc4oWgqiMoa8n4BBy9+ZO8ynbkvG+4WOPVM+LybN2FR7xEzIqD38a8fOC6KPbQlQPbxCcJqjFWl3hR512jDdPuGqD8foMSVdwnUE+BrQKiXZKOYEheyUAUtIxRDRBz0mWfjUfu30GV9P/ncfdbQZ3GAcFtU4Zc0P4xhpzOW/0IWPUtgbGhGj/mhm0VTsAdzx2mkefWlmKdrpq1Qs0ZaVUpTgAo+aUkweG8CLmnmWRA0rwWYI2hAzty/U8CvVVYPTxDtt0tnBBuehYpw0QnYf4hGBhpzylqve/NWVAqft/1pz4e+vWYI/xoheyBC57X0bmHl8muSuSSMlBMkCifl/WEk6pfm8/2Hi5UajeUx3nxPTtXiu+5czh6h3tyrVp0+wk60IDu+INyYLeuOaveLxmWK1VtmbhMUvRBDSY4dZ00D9Ur6dWw7wbdx8VlYvSd27+P3I8VD9JtaAbAm4jKX2LXzknjdCpd0B7qfl6D4q2Mk8GLdScOG1MWcNFu7O93jOoxTiekVkVqy9Z8Sw3VZ+Ot4JF8rL26azGS5gs2iWUunCa38dLXDVDzqcvauCM38DkS+ZwlfTy8wgrZU438L+1ihBlif2W0KPyLed/Kigpz2TjjNd7HA5DgE1YNbe8
 Qt+4g/XE
 f8Svp86Y76b0i+vaG35EZ/jTuBAgqDkeVGCYlhSux5KRO7W19QMgjIJe38SnhozgVNz4CVPoc+vOPhbYA//ceJgjaFGTgXXzZU89WIibNw+LXuotW4Z4e2J5lpepaVwykGLjnazcOUEv38q+A3Shf3Svnnr+8teIF4HESLmGAyJiB9b+sS+cKUjTGtXf6Ve7HVKc0EBWtw04Qg7Ue5l5u97Yl7RR3zx0aVnG45WJ5gxcw2b/U+MzouJBg97XHQafMM0TmwDZG56gABm2X7YzdTfZztHTvusnpVKAsG9Hivj/IBqW5sYYByqzYrGxy0kfk+O2XW2ciXnxtReMNTPjuYCf2TJuy1dKZp2Ocf6XpVTjTICobkp2MM5fjmnnlLdYkO9ZVPEQLrCOKlk/xjRjCXkwJ/Gsjj2u7RIYe7ZFXufXKlyzzJPmSC79xxB3YBPYmz51B+rJzui3lG1A8XzziW7huK9e52/15gcUbYFF0imT9zJbPDfvhWVyb3Y2oOTlxrMlWwmAgaVMJN4QaNqaSvoIvU05b/z6FpSsarfgLg9q2Xgkg2FL3ghLpbOnByh8QiPJmY3Gc2fOBuXbtO+hQQYw9gcTWK7/VFSc3pQm1XyRNsO+RRz+4LupcugurBjuiraNAkfWC/ki6NKbFVlyU/GqLYxo0k6bqS9BHo4J6kI5IU9sm1nc0uPBfvr8qIyjcfM2BND9dzlc86s4Bu5aylToHYcZlmQ9Kn16F
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <songmuchun@bytedance.com> writes:

> Runtime page-table pages are expected to pass through matching
> constructors and destructors. The generic sparse-vmemmap path instead
> allocates intermediate tables with vmemmap_alloc_block(), leaving even
> runtime tables constructor-free.

Right this is also a pre-requisite for Radix to move to generic path,
since it's runtime PTE/PMD page tables uses fragments.

>
> This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
> x86-64, arm64, and RISC-V. Use the standard page-table allocators once
> slab is available, while retaining memblock allocation for early tables.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Use memblock_alloc_try_nid() to zero the page table and drop the
>   explicit memset() (suggested by Lance Yang)
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>  mm/sparse-vmemmap.c | 89 ++++++++++++++++++++++++++++++---------------
>  1 file changed, 59 insertions(+), 30 deletions(-)

LGTM. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

