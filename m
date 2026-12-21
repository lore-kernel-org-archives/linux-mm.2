Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDB7D606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 20:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvYg8aIf
Received: by kanga.kvack.org (Postfix)
	id 0BABF6B05B3; Mon, 21 Dec 2026 15:02:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06B936B05B5; Mon, 21 Dec 2026 15:02:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9D146B05B6; Mon, 21 Dec 2026 15:02:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 965086B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:02:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1AB9F1A15B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:02:14 +0000 (UTC)
X-FDA: 85569061788.25.005F95B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 31FB480015
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:02:12 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SvYg8aIf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797883332;
	b=xG9l1IcUPisUT8fUMXOvocIu0LnVer9nTKvQZCPf6ZmCt+z5phkbFRET+WMO3ZoDMVKMgk
	1g5pjyH1f/bjlsuvVT1O3aKOA1FdjeKPwX6r7BLzs8JQmGTuTj4Rw3wJcC2RcaEeVH2Buw
	Ep2U0Z25/cVbhX/wsutNfip5tndPwXA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797883332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CcpGtkSOIM0ggOOJ4gl+i24Is1Hie3xVV+39mB/JRj0=;
	b=Fm9eyt/8W1ZEijMI0fn3RGvw+BESQdGmOuqsfN6/QYHqgRubAXNKyhLVgdyGOmrDAEtjPN
	4OpYu37n/e7ReGb7HVL+GrHuVP9QV2cJJZ3jGgJhsllBbyrr/RwHZU4dnoBPaX28NTOP+Q
	v75qWEnUrY79GsMZF5Rvx4cvXt/QRxE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SvYg8aIf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 096F743E87
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:02:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E226F1F000DB
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883330;
	bh=CcpGtkSOIM0ggOOJ4gl+i24Is1Hie3xVV+39mB/JRj0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SvYg8aIff9g1SW/uY4xBuBfVo6nBJANzcdhE2RMBaCHwlU1IVsotiihfpoLBzdUQi
	 3o/V4fElffjAYDen6AhWdR4wYkZhZARJg9vslZq++5MIOCmg7hPHv/nEffI0sOj+V1
	 gJ4lyIJxLLcm5Lg6El53VHRcGYituMPhJnrXSz1Gy9tfVx4gBb/ZBiFyYuIP2U32/9
	 Pb22Ls7gosKSM4u+sc1G4O6l7gfW8okd9XCYfCDZ+cX5ox9JpFDmPC1yi8PTTV2Stk
	 NSPgqVc+6dxAGWECnOdheURqsRHzhDsbq1+Wzvy1QpW07kHGmC+VOHW2lgH/ZX7qxv
	 Fc3KUafAsOtHA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so25448466b.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:02:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGK4QYXe/xYDwiyZiLUasSw50j2QitrBEI8uT0nOf4ByjTVxf+hn2aQM9Tga8fMhW8MeqfAGp75LA==@kvack.org
X-Gm-Message-State: AB4q+uE33n8Q//iKN+0CYkXsS073g8RsWMUmy3iwuy9pda2vwKKROT6Z
	PUiz7U3rDF5nTRWO+wktV/pnYbnKxvDl4rf5q/fmsuMFk0Q6VAMLIfcCUETmpgOX2xZN/JtpK20
	3sd1iSgQ2RJ9H+jajqaq6QQRFpcSfKJk=
X-Received: by 2002:a17:907:86a5:b0:c55:bfd9:921a with SMTP id
 a640c23a62f3a-c599c693ab6mr538321366b.9.1797883329707; Mon, 21 Dec 2026
 12:02:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com> <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 21 Dec 2026 12:01:57 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
X-Gm-Features: Aa3M54oMQrfBz9VhnxBFvCuKUBFyLWR57yXz9JzMbeDgUzZAFThZGLU6h-olYq8
Message-ID: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fr8cfk6rdf8phhxkfstjt7cu3hrsqrih
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 31FB480015
X-HE-Tag: 1797883332-541959
X-HE-Meta: U2FsdGVkX1/kVP3Y9yKPAqcfN12fwuJHDqyMwYlG1JO2U+1J5k8zruI8smvHhp9uhZJjucU1q6+BAphfLziXNNJQHQOyA/yggk0hlobZgQnDodXeRQJn1eyVoNyOO5MQaeGb8+CPkRI1q+Kxxx2IQqZOAqmaz/EUjAvh4YafWI3WeZgsBk/v82KdQFU/l3VsEufIsY9dx3YlDWn1P8vH2aHWXI9biyuBCkrQ+yTiBXWHHpBIB/V43cy2aO0J6kCAUlXMTWmYe78Q6UDkPYR2Xh+7hwzCasY2XJsUIo3IVliXuK+pEB1wOtRgzbOKJQzCGawRpiUXFOoi0vkNQbUe/7Tbf/iQR8fg64sLx4V8NShpfgBuhAA9IUIydO3X6pupDLTp/Nenrves7LHfOfqdVmSXla3OBI0mYvoIRE4K1Cbze6t4+wi4+Ch24k3xLWdHJLKGzBJpJjsbZa4mrvjR1nmpBzpzE/Cs2wQNwDnHBTpdglsq8ulJ6tCD6+fyd/A//AOU5ovhgETMuUtba7qPhlt8WzOhyrVRR4chA0LkpMiruEkNXaqlSoLwD8WklRrZVQ5+6i1Ox3IYVg98798aKdsiLaMqoAA0olo2UB7Ln95vqPwx0+MpJxj2H6h24DLfBtFXnsFO4GtOqpxQTAG2/nCi2HYFEE+hGfb87XAI2abjV/FQjfEJ/wi8BoISqp8Hj0ja3z3nrw8W6rM7xHJvKPpjUlKiC0jbHIw9JDUES1R3gbsy0LI7W2FDh8KJdIrm9UrqCBpSQgUIUq5H+EO6gGXpC348owrhY/xI/Ez2uXKPa/iE5ZFhyqZqh4BXyRzbnDM/R4HIOEmp15Vs1V0zAdnojKkZiZFICBYpS1Bere9DM59lQCRkj5RCg0cuI6JL43xZGrCPtlbFtVLWVR7EWuvKpjgg+CLB2AiIhyXhv7tLwu9YJVX47fsfRzEs4kmkj3apvSvTIn5ublxSyHV
 E0LBBVjm
 i4oaixBNvZWT6f1hdBRp7u6oKyqH4w00iseNAFxLD4e4TUdhZ5BqI4PZJ4v7rKDTgUtrNKlkNBh4xqg9FTkcdEwvJma9qPduzwZ9bk1lESFkswSZB4VqD2DdZF/0K5NSO2dZZcW+QaJLdjQS1BQ4fXYIKB8UG3YXXR7wewGDDfMkwANLJ+CHNUpXpg3uL/Wj1qSTFLoqOIfiNsPFoGgTtTpMPHHEtii++BsipDa7e0EjxV3jx9VnzIQJ5UfwvtGwVNgZyEInPK6jBfIUwP8So9gwC2hIlDBSC4l4pmhjGLkGi8r+PWpS5b8G2m9XMrTR3zcpimMzk3qDjzSD/tI+NZCMqONLqx9O8C1Cv0e7a0rh3iuCviqvvCsHqFXrGT+hDvaPjL+Wt+EZC6icJj7zb4J81dizPEk5oy0pPSsIziT3u1v8t0Fu2qPBDOv2YeF3cb+fYW3FDUHJbjw6ud6BWq9oVS8WgN+kawvwEAmH4Tfb7y3470puZ8Bp/wlH8ZAUUYBt7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339f..13bbbaf5b75f 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  }
>
>  /**
> - * obj_cgroup_charge_zswap - charge compression backend memory
> + * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
> + *                                from compressing a batch of pages.
>   * @objcg: the object cgroup
> - * @size: size of compressed object
> + * @size: total compressed length of a batch of compressed objects
> + * @nr_pages: # of pages that were compressed to store in zswap
> + * @nr_incomp_pages: # of incompressible pages to store in zswap
>   *
>   * This forces the charge after obj_cgroup_may_zswap() allowed
>   * compression and storage in zswap for this cgroup to go ahead.
>   */
> -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
> +                                 u8 nr_pages, u8 nr_incomp_pages)
>  {
> +       unsigned int nr_whole_pages;
>         struct mem_cgroup *memcg;
> +       size_t rem;
>
>         if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
>                 return;
> @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
>
>         VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
>
> -       /* PF_MEMALLOC context, charging must succeed */
> -       if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> +       /*
> +        * PF_MEMALLOC context, charging must succeed. Charge whole pages
> +        * directly and pass only the sub-page remainder to obj_cgroup_charge()
> +        * to preserve the per-CPU obj_stock byte cache (which is u16-bounded
> +        * on 64KiB base-page kernels).
> +        */
> +       nr_whole_pages = size >> PAGE_SHIFT;
> +       rem = size & (PAGE_SIZE - 1);
> +       if (nr_whole_pages &&
> +           obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> +               VM_WARN_ON_ONCE(1);
> +       if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
>                 VM_WARN_ON_ONCE(1);

This is something that should probably be handled within
obj_cgroup_charge(), and perhaps have it depend on the u16-bound
directly.

