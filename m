Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 610D4606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odf7c506
Received: by kanga.kvack.org (Postfix)
	id 7B1796B05B1; Tue,  8 Dec 2026 18:11:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 788D26B05B2; Tue,  8 Dec 2026 18:11:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69F886B05B3; Tue,  8 Dec 2026 18:11:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3525E6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:11:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DDD6F1C3164
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:11:05 +0000 (UTC)
X-FDA: 85522363290.24.A490BDF
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	by imf15.hostedemail.com (Postfix) with ESMTP id DFE1AA000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:11:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=odf7c506;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796771464;
	b=FdsI1oMdtjlww1FsZVYZnxXTf7b56AOIaZ15a2VixFA22zJXrUqQc5YJTNfPith8c695pK
	HbZo7LqzY7QX1yCR+EysA5mfxoRmYGlHSh9K1x4qfLAZEqN9CyXAJbKioFdAKmCDcygvsW
	wggKOFvBmjucvywsta3XDZhOGbBHPAU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796771464;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
	b=m+msI8g63yA32RCCKhi/w2hKDVo36qXV0Oa7+D599wPyYzJwUrGn/FgPdnq9A50qWcztkA
	xU2OKHlB4klIRpkfo6t/QEIltPee8u0+3Kxd6ujQ3g++MUTRln4vf0ZRuC9xvPxlfvttOy
	UQLcz0PJZVZw8ecrKd+nOgdHFGTsZ94=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=odf7c506;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67ff65fec69so67080d50.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771463; cv=none;
        d=google.com; s=arc-20260327;
        b=YA+THHDAQ0z/jMnPAam0K3dlIQEIHTGjPqEuVkydrcT/F1YNAfoNqqmNRUgsaluD7x
         l/61YvUgHgjr2ocJi4scin1Q/9yttg26o0W98ooJfW4wA703CCvCqXA3uHyDDR0vUKpy
         +lyv2H0CJkoz7t9P/b5/9RAeEBUgXoLBlxSrvLqn0xksYS53/cn7bSx7Fz88ZO7VGBSY
         XnxzbdAsGtTZ79kRpvKwztsx434qLqWKUsy+PpdVjHfeMXrvtUf6LbKU+8lUcksf3pjZ
         Zdx1ycv/TF879C60QTlT7+iT+iM4FH1TIn7pwbk5qgpdCA+PxL4Bu8KdXDsya5xO5Zk3
         hSxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        fh=RbcxGVFqziFIO4ZRHeKCX5vtpbGAvN0cuaM4IzO8gl4=;
        b=P3IcEBhnpv4TfYmkS76m0yveL2C5y6VUPyJu8TDHg3c5bMkGR/90r2hGElAFgdPRtM
         ct1IngDwGdQe4UnSCcYzlwAwa6jKpugdFWJNCyb47h6FejrE1D6O3cBxKejElCbrL2kt
         kyaIIwflREyxsoZkAxuT/C/9AUZ6yy+dmGYxYcMgJ3njeeUtZqsyT+quXFifQ0vKgCfA
         g4Wc6L6id5VtjpKaE+bHNAb+UdSMTHLu4QpieZmTxtCfCXvz4EeqkKtBqpC0bDc/kv/I
         z/t0Zzv3/TYaUZSCWze93Wb7lGk0Nx7Pr43waBiPZ3kG018jA4pxqa7yf1NH5HOJTEer
         bKNw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771463; x=1797376263; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=odf7c506XllcH8Ilzrqh13X9joS55QAvsxqR2z8bYhb0JK4wqMNhXe3YgZ7MzaIlxt
         jBgsmmW/WNm9vPD44Z1hykQffRNAQI8YA+6JPBONJnV7D2l8d4U8aKvt9ztK5tADaDV7
         jKntyRnP1WxCWDFKpFjb/w+TO0an+LpLGMB66H1KMZSbNTxPV0B1K3dhu9xhe9VFeTsD
         pMC5XqKMi6kGWFiZuZkBvwI6RIdicbNh2vXg6k19C1316peiadPuqTxeYgIv/kcvZzum
         1gg/SOMh+1Ed2Nbq3nsiBvSWbE3jbQkqV/rJKK4bWTM+RXB4Qu6NxLdgZo1QPJp54lVz
         S+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771463; x=1797376263;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=oGTv1JCXjgv+k/xrHqfir0kPYR7xC8omRsppSRCbLlDEbdZ6e/8YWWaeVXEI5APKI4
         KtanxNufXeoigyYqzo62AdmcKjpQnNg3s3Q9k3Go9cvQ54v9P+BpkIOr/Rpx0vA0C31j
         kq1jMOWHER2QvXiqstlhnTNfHKWjxn8OmMlnHYgtYICqb4ME/pXuE3HIA7G1EBnD1bE0
         5BTwuLxzQ/jXYLbAsKqemS5xApNcf2Z1ML/+ulLDhtKLqDUhRpeiWUDxps8659MquBk7
         G3apCkjB1Qz+rlnhEPwWSjB/JNsD5GWzu900zk7a3zOcbaMZOINzLNY5VqJ06evIsPxD
         fb2g==
X-Forwarded-Encrypted: i=1; AL+hErFHvh/pmxOGGtZXXxEzR/LwL54zyQmdJJJCrU8YMVan8/clFajeCGYuLrgDVx1FXxhfQLBm1UWTTA==@kvack.org
X-Gm-Message-State: AB4q+uH0PDexcoDiS/Dxz23NBNWuVCrjiEiXLQCBlVZis01yCltuFch/
	VZkzkI9JSMTRf+qh6Go78I4JW8HiGgjNVhQZ98PyoHNTHYSNxNdNvgI13/sTprwF+bPn5iXrWDP
	hsxFCgrRZenPGWnw5+MxSxgVuKWYh0JQ=
X-Gm-Gg: AZFdTZflnvKbDk54hNsB8cyavF1jkazxvItTuXVgzmJZqoc6HVbe1qo+Kmx666JqOzs
	NkyDmzgwtFiuaAB0pjcFk+tWbd3934TnBnVmLS2Yahsi0CvsCFDSre17nfZqkt19Z6P4whpbUAL
	evv5cK0q/FhQGn6Aoz+ByKu0HZd5jbsHfhPSNsWCfgCBgIlrylnfXyJBqfPK8N9sm/BPvSA89u5
	yCp8KQx+BKmRonQKcz/GXCA3BcPpfrfYRwVaI7uEgEVF1KeIs5MMw4XwLxQTGUET/xIwB3yvIzW
	HfmkfluKWvBXTfZTQKbZulFlJMeph+SXYCLvTxWn9wN1mVVXeU8LV1h8I6mGFWSRK+5kbsTH3GG
	cDA5123ckOaXz4osrOlzfHHIcPDPL1F280V6y
X-Received: by 2002:a05:690e:1389:b0:67d:b1bf:c41a with SMTP id
 956f58d0204a3-6802da88a6fmr652754d50.3.1796771462871; Tue, 08 Dec 2026
 15:11:02 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:11:01 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191131.329097-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com> <20261203191131.329097-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:11:01 -0800
X-Gm-Features: Aa3M54rfVO0mWUrlSnRprW3KC0qCsK2Vg0fBzCWBJxV3znL3p5bdPwnKkgTBaho
Message-ID: <CAPAsAGy_yvpv2+qZw6ezV4f95b-JdrcbW51=hHRe17+UBTOq5g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: i1yf1hk333p8yrxki4hgmk73hxhig5rb
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DFE1AA000B
X-HE-Tag: 1796771463-19101
X-HE-Meta: U2FsdGVkX1/Ckz+908gUDgFAM/IRCWH5MgZuBF53Mvi4LovEaQQeTcOqftQKH8Q4abNdl0R255xdqTmmr8FohZAdRK6TWTg/Oyu75jPstu4tX8Xr/WqlBztZvGv0tK7DMddjg5PbKEhWUzpm/CevBykSQyaHVnpasWdBbk4wNmCyXV4vJmmFrVqVwkErQExhnZMOQCqjq13k+hQDCy3elThmV94GsiULc2q7q6BlOmQ1+exANXZNvYWpJilVKhx6qbhCehnciouFru2DSBT/+vXavp5FeNEkXGF9GwNFsmDNGxNFHCntCrPeCCpM5BvEMeUlMWpJ/UwgTEoF/xD0AhHPSjWfVxrY9r2SNO65FoLPxTSmrmQT+vM8AzTA9CWclkLxJycl8RS4t+o4fpqk2Wv292LfFQR3K9BiJTe59Gvmk7V/GnPCaC33BpPNgtj/1mGl3fiMY41WjuIyYrR3rriPAT2BdXa/9PHGpoynVeK3tMyemnNi3zVJy3Hofi9GQGz5r6tVnVFxDYFpCMg409v6+qX9dE06ysSCNllBgmsXAP1cj5DoDL2WUfwNI7A9HDGEgAhm2Bimtr2YO9XvL4LqoHo+pszwYivLObu5OjSmCUCSPz1MslBAImZNShQlQrQxkgtnTWe5bXX0XFHnYFAktjz+Y6FzruxnFfPyWVSTyQl1NlEW3rPvCDM2TsDqnbYsqcFh4x3lSrQkzdZ1mq/HMx5Eo4d9VXdYBg9YWntoG75qcm6eGToPTh4b5AZBg/pkDGI3dkFIHTH4Pgyb0r4ooHFFUaJD8dTq3OmJ2CvSKYCkpqaUicqnvf04pmAiiWO7KLW7NGRIf+4Eybh2U8ETj00sJS2xGY6WlsqjcF+RUcrIYpQjg8fOUU/QDT7SPXNHjX0hO/XguVLglsl3e29X/5MLZhimHMo8f3o635PQ2YjqITGD8feylLr0FIVHCROMnRZZ/0YmQY6lEnY
 vyxukh38
 j4s7gIIrunegLubnsrhQmASD7bdTkJX5CVdkXuTwFYxAUX7UrUKLgg7bJ+qEdfp2b3Dz9UuJtUpA+1jz8KAPf5wklS10r0e5VJyV0NLXouj7ULjvq52oiVXIO7lJxy8UoLj+R7QxtG7F4DzrYAaQoJO09en0Bac5CdXrMojIuUp180pDxPus4V0Kl9KHYHxGiFfI7cThBpYoRrq+ZwMCv4WKB+QPHkbLuUYJgkIgZFtuj8PnbUElTuRQQmf3xGkp2jGwdnK1Q4rltZoASlwlL2ZIgFyHcXnaC/NL+ycRjUfqjQSTWhdr65LBgC+OYpj0M44RuP/KYSl4H6PsU1u6V1/cC1ZeV+J8pDXxv9ZCOqnCuuNG932Oh+uPXlQcAJQMnoojKTi29NY0DNr15zZIkAwOcI93c0wHF9e8WVNs6zQy2+bfF9tQMqWhC4jhz45vB04cwOUz+WMWkf0WKiTlzfl9He6v2II1kw5ziivc8WsfXv0nSZHj6Pp0O99w/kHnY/3aTWYTN1Ir5zRtC03BzfQsMZuA8r8Jv00v9sr+grXpFlq6S1xrCI8/hHD3HrgNVAkDP2CZ7YFZdPS0rtPPiuJ2KHGJzR+uwPyNt08g8vbijg4J58mP7LkUjZBguuJiG3yOfsAusAEWIFxGiR4GlBsb6C2MDeIxf2y1MHL9pd0VaQf3CHYw8UEP+IEhhzksQKb80XtKMjpBMxtKUhdJ8UglFj6zVyC3zs4T68WvvVOK+7tG+mcFrRy15YeYSjA7fbiiVJzf44zWVlfp1KglUeA5xHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
>> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
>> > close) and improves an app-loading OpenGL benchmark by 15-23%.
>> >
>>
>> The changelog describes this as a performance change, however for at least the
>> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
>> false positive.
>>
>> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
>> mapped with PROT_MTE.
>> Anything that can be mapped with userspace tags shouldn't have
>> in-kernel KASAN tags,
>> otherwise it would lead to false positive.
>
> Good catch, I agree with you. I'll update the commit message in v3 to
> describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
> alongside the DMA-BUF/GPU performance numbers.
>
> Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> for stable backporting?
>

Yes please, add CC stable and add Fixes tag.

>> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
>> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
>> > HW_TAGS checking on those pages. None of them store kernel structs
>> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>>
>> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
>> because userspace might use tags and has nothing to do with not storing kernel
>> structs there.
>
> Fair point. I'll reword the commit message in v3 so the PROT_MTE
> requirement is stated as the main reason, with the per-granule tagging
> overhead as the additional performance benefit.
>
> Thanks,
> Jeff

