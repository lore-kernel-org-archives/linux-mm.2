Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5628D606A684
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvqBzFqp
Received: by kanga.kvack.org (Postfix)
	id 1FFBC6B064A; Wed,  2 Dec 2026 04:20:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CFCD6B064B; Wed,  2 Dec 2026 04:20:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BF5F6B064C; Wed,  2 Dec 2026 04:20:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C75A36B064A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:38 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C5ECE120231
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:36 +0000 (UTC)
X-FDA: 85498497672.06.F2F7CFF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2140F80007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:34 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HvqBzFqp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203235;
	b=DVTpVxLYFfIN9hBV6plH6PR+Sy7UOFxtQOkwNFA4wTkUDgV9rHci01iarL7Y01+3jCwzQV
	Coh9gfNiw2DgNXX+ff9oISKGmEQon44aiiBeTdlC3BL1uAXWCIbB7cUm9g1CRYjrTsTNKz
	matH7XGV90KzT4ipTjuXzg/2ja92iWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203235;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e5NiH/XC91HJjAHK76VRbVqHjkU/wU/beqP+s0k/S5s=;
	b=3IuCE4rQE8jsK1cyAaDL0xHCb0j3YMUugQgrjCrL21XfIngjL3VDnwHvGjIEiVDAuuUdVD
	N2L2akJTSrGiPfXAZJemaSMFY9sapmb1mmKqBqtm1aE7jhQ4xqkN9MIGzWvkwqfwXwubF7
	WOIKz+xGnrCp+QCRAnkQC3qY+F9pEPA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HvqBzFqp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 784A441A6D;
	Wed,  2 Dec 2026 09:20:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708C51F00893;
	Wed,  2 Dec 2026 09:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203234;
	bh=e5NiH/XC91HJjAHK76VRbVqHjkU/wU/beqP+s0k/S5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HvqBzFqpfDgUNKH6xa3mLQcfiqqrIDWbBk9SQAPl/DGAx2g60sOI9W+lRu21vrF+N
	 68gPl7wHcyaeVGZUtwMzojR3RLxEMpEkjRjHrZtGbhctRias9LAeVed8p7QOrTZstp
	 V7RJsoVlPCEf8TkT8qO+2k8MGXK49FYknZSQevOWGlZbKqcUZzf1Ym/G1ngRNMQy7F
	 6zzkilCKRV0PlesIPMdS0OjUF3u72R1N+rLAPFoFUptuahCHDOi/+OVCLJEo71S9jK
	 vw0y3hnQDBeBGKKdFfuusqnEU9PbobXRqvlJ/F0ei+YGCsqLf54DAnEW7rsAB6Rjoz
	 064/x/gX2n8Ng==
Message-ID: <sashiko-outbox-245282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd
 for replacing in-use PMDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261201150801.2239894-15-jthoughton@google.com>
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-15-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:20:33 +0000
X-Rspamd-Queue-Id: 2140F80007
X-Stat-Signature: 3ik9rnok9rw87r3a6pxck5qiwweife89
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796203234-420444
X-HE-Meta: U2FsdGVkX1/N1+zteq8qoLfV88DB3H0+UtDbmMGhC6u2UwQfg2AvfEOmDZk8wUlVBqJFKv1Rw38lEfWAcy4D3zjZ5EdCcxr0L/F1l2kzFM9J9PtjKhiV2Jqyb9np584KUUV5B20dVs/gjF6VYnTkkL0IIMkGeFLgRkmOLG2AnhprOFocHfuIvu/ztQel7mM88Rfcw44ehezbS8hAIf26VMKxC/S1rvCKqL0v2eDT33goPN1Gljv4+KlbmCihVjZv5A7HrXg3GiOPPigddiu8TGFTtzuS1yD/sqyhdr12P7F/J1Gd2MXMRETWvrFp/Tgbm5cKApbI3yWYdf0TS7yy9q6Lq9q1DK80jZF8+4HDiZSpGhMq9Cu5sDR4D0cn5Gd0mGdys+S31n66TkJ/09IBuXd/ogDuXt6TokkggPAqpo6sTtswRkKzb4z6W59fJD2LW9WGZC43ou1+O0lPlTGAlJ7rBqkYjTuz+ay6OauiEPT0E1qKp7r+Y+BKUz7iRJxbtpXAgUR6daaHBV/t1r5L8qBs3/SC9n0QldUZu4zCqHq6W/qAApjpaZr8bS0g5v8UBnLkI4szkwz6gF88M+6iJHY38PwPz9g1zO/svYgkpm7SPseF0nuoQ5RTRT4TLWUTl+6JfYVLJKg9VnnVUM0hZMVSowmcnAal64qz58OyJJ3RyUKlDfjyFjZLpDhHJyeZ9RvcPgS34Bx43cHmJrVGwC/tHTTzExtAenTCm5bixJdkS5tl+diOFhijj7XKjzD5slHosguJ5Q2PHEk5YvW9U/IEhOn2Oq8uWrtuHmYtFF1WHYxUoYEgxCeVdAJ4XFjg299ODWTVDlruxsoKdezghqFBqzPH2oZkG/nhElcuzG7pbYSDMxAYHR2QJH05QVhTmpDSDGHNYfiCSInmAok9JhgLuFp4z+X1B4nejFsTsZI9i6TVWUz7fzDWQ74yyFi5CD8pgnyZRwZ8optpx65
 Di1d35kY
 PpBvtqBSaIQ9ocemgUMUxn0BDPg4dhlFFASnAc/VIRzX43wpwPVUf7Vn/fUVp9Tdo9yuB+AFYew+4j4P44lProaaz4gOw64YraV90wnMH3YOhX0svgxzLipU5UwtwJV1F1V84yRxEvEAiYdhUJBNARITQVmdCDLbPHxQonxR8oKG6lo7FX5sNudvZRG68j//VFUvUJ8Lq9cvkLA8CmFcA0GE9JOnhhn0UYL51DrmMSh1HhcjFQZwvhQTwATAwWDoSY3AO5uEM4hJmVtM69WpzOTteRNIuT03N6l07ARvVDvRCVzl+JtDJ/4sul7600NMeuMEb6or385iU3Nsaiju9IbsmbdbOVEUh6sIHZBqbHA8naZiJR1F4rovB6TQUeIOVKqC5A9f1/nkvDN/1pfQabxdNfZwzc/RiRWMEZi+aVt9Tb6iJoLgprz3g3DqPyAa65HOCS7YrhykHtaqMWLcoXMWPcejvBNRU0nRok3Wl3OMbpeSP9vHjsOeSaYBHsjg80E2YKFAtRVmM20pwPYKCpPIIhxvYFAZ1q/v0BB3xESjPTXK7ukyUPFl64PJPW2UXNSjPyeQSekYQpPgQuGYZilwDXDJmiWyIxyxmqFFSmBcRRaoJ93vqrfKIcqbPQ8OMvHnKaJ87Oiv2qzs0esWshomxddpbvcx9pRi5t4lE5ptz4pp9EhW7dIjNkwilW3oN59hJCs9+RrDJS5EHSZEGJ//AgBruo2EyEASt6auLDj6Q2mildIqCwWQTradkYjmbbV2XxLVikuwoYgofd/MwKzIM5wSiXzVZzZTIEkdNdtDdaz+IGgFnVrIv7xyX8ZguoAKVptLhLkxXUZtls3WuKwVK9o1f1QkzBHtCvHRQ/gvZkvs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: pgalloc: unguarded vmemmap_update_pmd() breaks !CONFIG_MMU
  builds
--

commit a3d7576c0c3addc7b2e755448281986800bebe5a
Author: James Houghton <jthoughton@google.com>

hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs

This commit introduces vmemmap_update_pmd() to replace in-use vmemmap leaf
PMDs with page tables in vmemmap_split_pmd() without faulting, and moves
split_page() after the PMD update.

> diff --git a/include/linux/pgalloc.h b/include/linux/pgalloc.h
> index 9174fa59bbc54..37f930bec1dcf 100644
> --- a/include/linux/pgalloc.h
> +++ b/include/linux/pgalloc.h
> @@ -26,4 +26,27 @@
>  			arch_sync_kernel_mappings(addr, addr);		\
>  	} while (0)
> =20
> +#ifndef vmemmap_update_pmd
> +/*
> + * vmemmap_update_pmd - Populate a PMD that is in use by the vmemmap.
> + * @addr: Base address of the remapped PMD.
> + * @pmdp: Page table pointer to be overwritten.
> + * @pgtable: Pointer to the page table that the new PMD will point to.
> + *
> + * This function is only to be used to update PMDs that map the vmemmap =
to
> + * point to a page of already-populated PTEs that map the same pages.
> + *
> + * Implementations of this function must ensure that, while the update i=
s taking
> + * place, CPUs will not fault on the remapped virtual address range.
> + * Architectures on which pmd_populate_kernel() does not guarantee this =
must
> + * override this function.
> + */
> +static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
> +				     pte_t *pgtable)
> +{
> +	pmd_populate_kernel(&init_mm, pmdp, pgtable);
> +	return 0;
> +}
> +#endif
> +
>  #endif /* _LINUX_PGALLOC_H */

[Severity: High]
Does defining vmemmap_update_pmd() without an #ifdef CONFIG_MMU guard break
CONFIG_MMU=3Dn builds?

Files compiled unconditionally even when CONFIG_MMU is disabled, such as
mm/filemap.c and kernel/fork.c, include <linux/pgalloc.h>, whereas
architectures supporting nommu (including arm, riscv, m68k and xtensa) and
include/asm-generic/pgalloc.h only declare pmd_populate_kernel() under
#ifdef CONFIG_MMU. Guarding vmemmap_update_pmd() with #ifdef CONFIG_MMU
(matching vmemmap_update_pte() in include/linux/pgtable.h) would avoid an
undeclared function error on nommu builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201150801.2239=
894-1-jthoughton@google.com?part=3D14

