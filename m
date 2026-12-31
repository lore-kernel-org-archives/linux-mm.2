Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E09C7606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 19:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhPMaeRY
Received: by kanga.kvack.org (Postfix)
	id 6E3996B05B6; Thu, 31 Dec 2026 14:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66CD76B05B7; Thu, 31 Dec 2026 14:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 536856B05B8; Thu, 31 Dec 2026 14:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E1DD26B05B6
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:57:05 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 65AC2160A03
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:57:05 +0000 (UTC)
X-FDA: 85605336810.23.295B2E7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id B39DA100005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:57:03 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MhPMaeRY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798747023;
	b=gKyM7e5wN0jh5o5bAlz/87nde5vtQxfh7yuGGe5dRLqKa7SKY0/tLDp/Hs5gBk465B1Nmu
	fFU81/ySqTKQv8U13+vCpWw8IzHoHHrsP9DxTUaUvi2iUe8DxEi5AvPtzXMNaUVTW1cDg5
	EQp4DtCXfUoMcf8hb0B/GQbPNF8OX2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798747023;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1lmimTYndoIuA0FsKhEqX/QTMvdBv+i1x8wiAtATHyE=;
	b=SqudaNlijKzvcfY8jaS61cstiZuNJhcz0OB2F73mZye9rgQYhxwC5yk/32jMs+cK/+1RcY
	aLrcHcgBOS+ObcCaRXldZtXS8HqVYdbzrQW5y/x9PwffLBX6ahfpeEt5Gtk4CnAFj1Tcfo
	5Bs1qCSUs1aF6HzNdul00deepqHTAYE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MhPMaeRY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4B27F60A4F;
	Thu, 31 Dec 2026 19:57:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634F11F000C4;
	Thu, 31 Dec 2026 19:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798747022;
	bh=1lmimTYndoIuA0FsKhEqX/QTMvdBv+i1x8wiAtATHyE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MhPMaeRYLTfBp6LKzsb7LJXDOKNJnTGhuRbPyRE+a54DjmN06kfuLzrZG3PpPdmNN
	 RyjhHBjJAFD71XWC1MVpOMLKW3NjKx28EnWGtbAU7iuQjWBAzsHZTjU6WicA8wFAuG
	 xcVpb1Q6sjmhbGff4B5toI0VTa+IiNIRM1BC/YFlSz9ZP2aRccGEyeL4fXlA185Dh1
	 8F4sUXQ1T7E4kATF3dHUkpBAvuzKQRMKHDizdpqVF3Dj6HK/74C9guyXxI1DUaruaj
	 gW4gs0th1YIhysttCAMEJJwswDZOchudEGJcfjapmUxFPUo24vrfpGtmNVTL941S8+
	 dF0WzhImr/VZg==
Message-ID: <sashiko-outbox-294234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/khugepaged: Allocate deposit table after checking
 for exiting mm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261230195600.30336-2-pmenzel@molgen.mpg.de>
References: <20261230195600.30336-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 19:57:00 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B39DA100005
X-Stat-Signature: cmzeijjqw6wng4hk48rut6otnazfo489
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798747023-693764
X-HE-Meta: U2FsdGVkX183fHd+sdFFFV0yj3lJfVyZmmf4aqZTPOCjHUQ1DyhW+k3aoCXzuj6OIgv8sE8DqHKmqQY4i84tRN912YxamV9XCvhL5i0CIE7roUPGXNpBtsOC+kMcd1X2FJvx215/eR3s5iFRc/UkSmrhCxHLXNyW2rFSGyQHwa1P2OQI7HHpXm3f22q2WVfeRIYZCYVbJrkbx9KJRYEFKLH3wJ0gJJahwWa3UQ4JFhX82dvnSVoiFc6W8y+oTQvN67LWDJSjs8uqdH33hO4TAHQLtu31q2aMK4HYHhWg0Nw1f8FNy0kZ8Z2sTUmJ8owSPMnkW2g8T0+QvianC+/0+RjVi9caAADAWbmRq5nG8135HKmscOWuNumJw+MMPmGkoZEa6D86ThVKlGIVTsq3iZ3DDLFC3VqS2NX4psYLGF2atJCXuKaw3ydKrkSorHAhv3wRCEGPQY6xum7xN2JDn6tG84/NMYugb82/Bz/757l+649kU3bs4OmabbIbxPAe2kHlhf0J4Pp6XQjc2zHNhGxiBmxhV0nMagi9XhqANR2ORh6DSdoOcDtBIKrJlCSjumyoAzbuZffIITFE7Wx6Z1srnUPURJXvXrgbUN6OQW4f7dpKd+BqKVxoqMkVs+4dyWhhgqH4C6kWH+473rYIoESW7oz958yRzg1kKzsX3BiNmGtiydEKcS9G9vItZZi4CysHJqHmhk/9YswTgGF0eWI1ZlxGJ67Ubq6LCSdISmMVWwwU6nH8zCrSwF3l894VEMGHmWrOBkDU55ratm2y31yGgc2k5rEnOrNrl1WdX0Bfxl0LcJ/j0sZIPdsut6LoXxlyxtSZGlcqzesuz0H3uWUmtfITDepzSIVJYiN0ZBjVaIK8WLHGblivqIm645hEGWNEL8xiorfaHyc8Ui/znUFP9SvvmWGeqyewRMpALZU9fYHOuN7TabUv51qpEBjJtrHUdbaTKpE1428wxrt
 eR/ol59T
 tHhPtE8IijJfeJ1S7EJN1VzIqQNPTozaWSIzeJ49CxPgRVW5xXoa+0oD0UHuaFxQTZI0MeYs3B4tNESOfZ06KlF+LTUPMNu821s5gLXoqEqCZ5z55oVMdKHAFfJ6BDxLSVM+8yBFLfEkfs206HX/nqUkIH6mZfH8I6mq5MhQde9ZiwWGQi9EDidg800UbmywUd+qgO1ea79jELwVojaAiv1h/U0fiB2jC6uo/BSmG9zxjENHEQf9knQILYYgC3aM/7XLRvd64O8DamWwdJdNmT6v9CbY/HcHa2/8McCujR5gASG0I0YgLnhqr31mhuJExEdMS69AhmBvGsMJhqOlPftdaW05NcjTyJyjNt8lCXXuWf6f6EslAKO56JeBKu2u25AucsteuUz3v0Yhzk1lb10gkbazu0gc4QL8UDUeUeqeG37SJEUBP85OHsRDiEBGS9ZrS8te4i5w8nD7CftjBsSzvPdE7SfnIhCSN9t+LmWvG31ZRNvvYygKPgT0e7JLATk+nMwKpqg9efk3yu85ciK1FDRr1cjsbcCUOt8UEhcY7bPMyejXyEwuuitp5zc+uCoiMCNpffMaLWnboYm1tyTnS5lhgUS3+9kj5hoyY+ms+Auuyl+t3UbxGQZ4NOUSt+eZbO9JgFWix7gCBVjdI4W7Rc1D6yO+PcpwkLPzR4ixAlB+6HO/hQ1xitvJHAyPxAdbuoCBTdEdgNF9uOtMpO+UDrGJ+fM84yv97V+BIPn2MA3L/eMX6tbDARGG1Xdt5Goy0YuEz1/S2KUw0bodICs+OJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/khugepaged: blocking alloc_deposit_pte_table() under
  mmap_read_lock()
--

commit c6d441e5a54218c8b60c15ba45166f5288085309
Author: Paul Menzel <pmenzel@molgen.mpg.de>

mm/khugepaged: Allocate deposit table after checking for exiting mm

This commit moves the deposit PTE page table allocation in
collapse_huge_page() under mmap_read_lock() after
hugepage_vma_revalidate() so khugepaged does not allocate page tables
for an exiting mm.

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index d0a07f83b0065..955f10819ae2b 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -1311,14 +1311,6 @@ static enum scan_result collapse_huge_page(struct =
mm_struct *mm,
>  		goto out_nolock;
>  	}
> =20
> -	if (is_pmd_order(order)) {
> -		pgtable =3D alloc_deposit_pte_table(mm);
> -		if (!pgtable) {
> -			result =3D SCAN_ALLOC_HUGE_PAGE_FAIL;
> -			goto out_nolock;
> -		}
> -	}
> -
>  	mmap_read_lock(mm);
>  	result =3D hugepage_vma_revalidate(mm, pmd_addr, /*expect_anon=3D*/ tru=
e,
>  					 &vma, cc, order);
> @@ -1333,6 +1325,22 @@ static enum scan_result collapse_huge_page(struct =
mm_struct *mm,
>  		goto out_nolock;
>  	}
> =20
> +	/*
> +	 * khugepaged only holds a reference on mm_count, so the page table must
> +	 * not be allocated before hugepage_vma_revalidate() has checked that t=
he
> +	 * mm is not exiting. From then on, the mmap_lock keeps exit_mmap() awa=
y,
> +	 * and with it arch_exit_mmap(), which on powerpc releases the page tab=
le
> +	 * fragments cached in the mm.
> +	 */
> +	if (is_pmd_order(order)) {
> +		pgtable =3D alloc_deposit_pte_table(mm);
> +		if (!pgtable) {
> +			mmap_read_unlock(mm);
> +			result =3D SCAN_ALLOC_HUGE_PAGE_FAIL;
> +			goto out_nolock;
> +		}
> +	}

[Severity: Medium]
Can calling alloc_deposit_pte_table() under mmap_read_lock() stall the
target mm during direct reclaim?

alloc_deposit_pte_table() calls pte_alloc_one() under mm's memcg, which
allocates with GFP_PGTABLE_USER (GFP_KERNEL | __GFP_ACCOUNT) regardless
of cc->policy.gfp.  When mm's memcg is at memory.max right after
alloc_charge_folio(), this enters blocking reclaim or mem_cgroup_oom().

Holding mmap_read_lock() across that allocation stalls mmap_write_lock()
callers in the target process (such as mmap, munmap, or exit_mmap) and
any readers queued behind them.

Pinning mm_users with mmget_not_zero() and mmput_async() around
alloc_deposit_pte_table() before taking mmap_read_lock() would prevent
arch_exit_mmap() without holding mmap_lock across a blocking allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230195600.3033=
6-2-pmenzel@molgen.mpg.de?part=3D1

