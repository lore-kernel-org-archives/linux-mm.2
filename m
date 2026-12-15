Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DD61606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBE1a+Eq
Received: by kanga.kvack.org (Postfix)
	id A64BB6B05BD; Mon, 14 Dec 2026 21:58:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A13236B05BE; Mon, 14 Dec 2026 21:58:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DC286B05BF; Mon, 14 Dec 2026 21:58:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 45A6E6B05BD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:58 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 06D1E140E97
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:57 +0000 (UTC)
X-FDA: 85544710314.29.5C2F8BA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 648B41C0013
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:55 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JBE1a+Eq;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303535;
	b=4a5WsWE1jnRgVMFdlAb+AIC4TB2j6fDksEL5WnRMc6JHBABky1+7pzSdKzMrbiJzYiJ1H1
	U2fvOCNTlp5A6pPTBcWR+cStKtKzyn+ZzBjIdttoMkmuznzxwsAZQ+VD1/JSRuT+/OPMuL
	vrsaO9cPXm7OWkLgmgtflQnin0H8DvY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303535;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xc52RMGESyPlbKv+MCFivD/3B+SxpVr3JMc7kHcnFLw=;
	b=IXsfXPMzrkWy1rU53UB6pxPa7R3c+jhH+05Tnwuniqisvhm2dM/7u/Fui/JCr3XktmGB+Y
	lc6WEB1EbK2JssNltxfj6cl1lCbq6k0FcyTlJ0HBqI0Gd6E9zZyjITGgLbOYJ8YFisAeUr
	TJOFxNt80Q4YHDoD0YSstIcqPKvHa3A=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JBE1a+Eq;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D42461152;
	Tue, 15 Dec 2026 02:58:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875811F00936;
	Tue, 15 Dec 2026 02:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303534;
	bh=Xc52RMGESyPlbKv+MCFivD/3B+SxpVr3JMc7kHcnFLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JBE1a+EqmWy1a3oZjXXOGBCTFdpeFXXMJQjJn9vjeccMvbNTgiqWsFoNUuMk4zrQ+
	 5MZ5Os/UY6kw0iRcXCPAP/hZyRaqbyoNzxdyJS88pLdhv8+gxapBMm9Us7vKYlU3MN
	 V3WemoP5Is8JHVTebmco3AyT7M6/hWEQicOKVGzdZD41BzFGS4SXG4yQ1ydpnccmEE
	 qeC78akGJh0lOJR+ntuLw3K3QOlG14mICppknMLiia4wbwYX4YZt8sDuBT36N2VtAm
	 5lyJXQlC1b1HyEKFBgHIVpwR7KfhvorpyokiyL4LAmGj2/QYVLYQqJR2isJC7cnFnh
	 KPVsn6gOcLvEw==
Message-ID: <sashiko-outbox-269865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 15/21] selftests/mm: add basic HugeTLB page pin and
 unpin test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Aveline Noir" <jm5905938@gmail.com>, "Chris Mason" <mason@kernel.org>, "David
 Carlier" <devnexen@gmail.com>, "Gregory Price" <gourry@gourry.net>, "Hanxiang
 Xu" <xuhx@hust.edu.cn>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jianyue Wu" <wujianyue000@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Josef
 Bacik" <josef@toxicpanda.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kaitao
 Cheng" <kaitao.cheng@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Lisa Wang" <wyihan@google.com>, "Usama Arif" <usama.arif@linux.dev>, "Wupeng
 Ma" <mawupeng1@huawei.com>, "Zhao Li" <enderaoelyther@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-15-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-15-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:53 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 648B41C0013
X-Rspam-User:
X-Stat-Signature: bfnfb7weyqeyeqybq57toz8tkbzypm3e
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303535-218923
X-HE-Meta: U2FsdGVkX1/8cuvw9fuZM/kS/wRK/Vx3pGDOPjbOkCcRumspDL8AeeMQr+B9h3tg9hArkbm5ALUjA110BQNqQRd3Gv4itEh4qdRVT9KCfcd+AfLL4Rmtm4GNE/ajcvsAD9tgVU+yocltiabJcem1hAyW5jLwuGbVZg1/BgIA3yac3b62A9GBZJhMJDSWWgYoprOEDkGYZautLt8KZtdfXXZJV6Yam0YaElPSWqK3uVHX21wjHSvad39Izq2ILkptXzp/0kWITIvTeqTrhS88Y3ggU22oRLL6O83OH1agopqyCWdzmuY7/pKFvpuAWyrXei5WhKP3TkuPo3X35urHP4xJJKG4Uu2Xe0u26p59W7JV89T5TVuAZD846zbvoBvOD3ODf5EVeWXSlTgu+LdYwx0XkxAtzKftMc0+4eu01dElE4ZIC32tr9u2SgfzNmYz98VfSUGpGNzIjw+O087fikn759lB6Q7uNN/LCMS0zGPP06aAlU7LkaaHWW3DsVRffjjSFXM/r8enR5rFTPxwfMhnYmP/NO/nFFmpPc0yITwt8idAhcZoNrNNpCTedG+h5L5pTod3cKFyl17Se7hviR0qYRU++j6MYt9Fk3g4w5hoB2ofej3HUQ+wnS9537VFxssFX/3PNa4ZynFsjg/C2aWcyyTM44D5F3a3RJfn9NgEvGUFzvD+TNzoFu2qh+krgg9fysA4mCw3oSBpih5on6SwM3Ek706PGCrH1WIeugnntfCFwRp79tw/GeEIsi7fOkyNyGVAdY/N+voflMTJGxalnoO58DQZJw8bytQRN8kbamP1hw1kexBwrbzom3leVaedF18hZFSELKLzZLBnjR4Li6wxgRU306+5b8QkPwj21ONnzE/M02n8lqhgtpgW3/4PHloNFhlqkChM55JFLzVbQFaeXJuSSFRHZDMfQCSPksb5wwtp8HPMqj6lH0GDaWZcAgTwRoD5jH/Bk8s
 YVGevg+/
 36+JbGgKZPWTjr6xyjTNOv58aVUl0sQgZMOEm5qRqx5TK+MSS/XghlzsvoijtGP74vI/rT+/2dqUijzw11l6jfD4J4+IXvegSDE+UzglHHDgb4RKh7hg9wIZvmDwi1IyGny9MnqYv8zXHSdhN+dg4UwbK8a+4V3xyghY8SHe+wk4g9FYAFWg2TJsM/o2k38pY7OEMcQj7bh+oBAGkim97WwWVPDDjM+mscsWxOpvo/e/Ab4tLyt0PJMakyGVyLVI2lCBxcbZAAMDLXLUgl6WDLD7g/mP7k643adH7IK4y5x+3ZvavRe7e3BRx9ac9YD2Kt96cuJ5V/OV6SZKvTgUJwv+COP7ljkMfIcVM6eOFP3iBXphAXCeyEyJ9Xzcfgi6mw1aoUOxSZLdzqej8yCkEWjSd4LOigNf4SbNiov3QSJ/jhQ7ZucgTyRQ9a8tzDWnf/sDJ7dltx0rieJErypFxjvJv17rB815pnUgBEtgmYkDZI1i0M/UJz5GSdnrtXLBFSYpMCFq5RIc3r5psWQdpX+c/9nbTUzttT/GW+pUGF0ZV17B02BoOzux9Y2iIWawM86Cd8+eUeCYd0ld68MwDqIuRLDdSPiAYHaH/NyZLJgklJiaJQ7M09+iSAwxsmFByFl5xVlUPYVYdE5zJvpZeHaKtVQz1t3e54Zk8xK2FWJgXcKcT+8R+Sdj01ohHQBJ2iFebT1rrF1soSRzd7ULxB1l8RT2ZFaqJW61j3tp79W6bIga9x/UaYnGWA1XiMxIL0DmB1cXRYaDrMpNxOB7UcNCwF7m981swszKuwRuHtrG9PWVmaWjCJA1AfYr0PMs12sCQpZDIruk2R6bRNVUtRvovd9vBYgRoW9C9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/mm: action_free_pages() -EBUSY check mismatches
  kernel_free_pages()
- [Low] selftests/mm: missing rm->mapped_size bounds check in
  kernel_pin_pages()
- [Low] selftests/mm: pipe fd and pin leak on partial failure in
  kernel_pin_pages()
--

commit e645a18efda0aff4bf055657b794a1ea56664ebf
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add basic HugeTLB page pin and unpin test

This commit adds open-mapping page pinning and unpinning helpers to the
HugeTLB accounting reference model and kernel test helpers, along with a
selftest covering pin and unpin across all subpool variants.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/too=
ls/testing/selftests/mm/hugetlb_accounting_kernel.c
> index 92faf5e8d3cbb..3c357ed3ef1b6 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c

[ ... ]

> @@ -347,3 +380,52 @@ int kernel_free_pages(struct kernel_system_state *ks=
ys, long nr_pages)
>  	rm->allocated_pages -=3D nr_pages;
>  	return 0;
>  }
> +
> +int kernel_pin_pages(struct kernel_system_state *ksys, long nr_pages)
> +{
> +	long base_page_size =3D sysconf(_SC_PAGESIZE);
> +	struct kernel_resv_map *rm =3D ksys->rm;
> +	long i;
> +
> +	if (!ksys->h || !rm || rm->mapped_addr =3D=3D MAP_FAILED || nr_pages < =
0)
> +		return -EINVAL;
> +	if (nr_pages > rm->allocated_pages - rm->pinned_pages)
> +		return -EINVAL;
> +	if (rm->pinned_pages + nr_pages > MAX_PIN_PAGES)
> +		return -ENOSPC;
> +
> +	for (i =3D 0; i < nr_pages; i++) {
> +		size_t off =3D (rm->pinned_pages + i) * ksys->h->hpage_size;
> +		struct iovec iov =3D {
> +			.iov_base =3D (char *)rm->mapped_addr + off,
> +			.iov_len =3D (size_t)base_page_size,
> +		};

[Severity: Low]
Can iov.iov_base point past rm->mapped_addr + rm->mapped_size when pinning
after kernel_allocate_unreserved_pages()?

kernel_allocate_unreserved_pages() grows rm->allocated_pages via fallocate()
without extending rm->mapped_size.  vmsplice() can then receive an address
past the mapping and fail with -EFAULT or pin an unrelated adjacent VMA.

Checking (size_t)(rm->pinned_pages + nr_pages) * ksys->h->hpage_size <=3D
rm->mapped_size (and base_page_size > 0) before the loop would match
kernel_allocate_reserved_pages().

> +		int *p =3D rm->pin_pipes[rm->pinned_pages + i];
> +
> +		if (pipe(p) < 0)
> +			return -errno;
> +		if (vmsplice(p[1], &iov, 1, 0) < 0) {
> +			int err =3D -errno;
> +
> +			close(p[0]);
> +			close(p[1]);
> +			p[0] =3D -1;
> +			p[1] =3D -1;
> +			return err;
> +		}
> +	}
> +
> +	rm->pinned_pages +=3D nr_pages;
> +	return 0;
> +}

[Severity: Low]
Does a failed pipe() or vmsplice() on iteration i > 0 leak the pipe fds and
hugepage pins created in earlier iterations?

Because rm->pinned_pages is only updated after the loop completes, those
earlier pipes remain untracked and kernel_cleanup_system_state() will not
close them during teardown, leaving the hugepages pinned.  Unwinding and
closing the i pipes opened so far on error would avoid the leak.

[ ... ]

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tool=
s/testing/selftests/mm/hugetlb_accounting_model.h
> index a7c7449de17a2..fcaba5612b319 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h

[ ... ]

> @@ -391,6 +395,8 @@ static inline int action_free_pages(struct model_syst=
em_state *sys,
> =20
>  	if (!rm || nr_pages < 0 || nr_pages > rm->allocated)
>  		return -EINVAL;
> +	if (nr_pages > rm->allocated - rm->pinned)
> +		return -EBUSY;
>  	if (nr_pages =3D=3D 0)
>  		return 0;

[Severity: Low]
Does returning -EBUSY here mismatch kernel_free_pages() and hugetlbfs
truncate/hole-punch behavior?

kernel_free_pages() does not check rm->pinned_pages, and in hugetlbfs
remove_inode_hugepages() removes pinned folios from the page cache and
returns 0 while keeping the physical hugepages allocated until the pins
drop.

Calling both helpers on a pinned range returns -EBUSY from the model and 0
from kernel_free_pages(), driving rm->allocated_pages below
rm->pinned_pages.  Either kernel_free_pages() should enforce the same -EBUSY
check, or the model should track detached pinned folios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D15

