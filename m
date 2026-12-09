Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FD1E606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyrsVXJQ
Received: by kanga.kvack.org (Postfix)
	id 30FB36B05B6; Wed,  9 Dec 2026 09:42:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C0B96B05B7; Wed,  9 Dec 2026 09:42:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FDBB6B05BA; Wed,  9 Dec 2026 09:42:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F38B26B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:42:40 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 87080A03DF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:42:40 +0000 (UTC)
X-FDA: 85524710880.20.CCB518B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id D40C24000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:42:38 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cyrsVXJQ;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827359;
	b=KCR0zbdBZQ0DmOZeFEp5CLNP1jfzy0PWKE+LyeAkfLtY/oWwJKkvRyncBAfQQPIalRwQVQ
	b1Z83Cj6PyPMnIbcMtL9Jr2VcIXZsUe11rLEvgvqJ2a04KW1f+TkRMp0uzr/v0rQ1+8WyU
	aHFbn7zu/2GYBWxGX0SNcKmPqQG5Kkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827358;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H1LD8cGxAIOIU35QX7OJrH6+iPB6JeXewInX8UUA23w=;
	b=X+Nit2o7r4bLjIafru+eY0bXvExrD8LXT771eH79GjxoJS1oPXedNx0KCnJP7drQMevkfC
	min197u41LuWcg7lqcsSLWMS5pOBnZa2OjNiHePjAowkQ2uHqMWb3oUm1fqfwnw1F12s6+
	9WboABmvNAI5dU1JoB96Ju574lcl9T0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cyrsVXJQ;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 55184611B9;
	Wed,  9 Dec 2026 14:42:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2C31F00936;
	Wed,  9 Dec 2026 14:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827358;
	bh=H1LD8cGxAIOIU35QX7OJrH6+iPB6JeXewInX8UUA23w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cyrsVXJQdv7s/Bpv3DQLxkTkxAK9DPLJcorHozbSlMm/eOTXYA3b7drM9qLKDlAyD
	 /y4o4o/pQz5JcSjxFlrhfEk5jKUqmcnsqPy3ApBj8MkitP2Ng2nLg0/vUZ6lSB15dB
	 lFnTb7Dw4AwD+e62ytM6GHyu5IY2itVryrBbo1R+KVBzPRtKHZDsBaLXsakKvOOjbu
	 hyeXOOnMI6X+RXyLlkNWfg3uIp0H4QIZdXHhes97nQCpMPhxym4utZNcy+Pu77SsmS
	 NltVvmxnxPGGW4tQBWHfmKruV1+EPPqaYGDyMypVCSvVEj8ypJa8Lh1uOrZ1OqOGss
	 3Xd1fl3stxp3w==
Message-ID: <sashiko-outbox-258951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hugetlbfs: unmap private CoW copies that race with
 truncation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jin Huang" <studyjinhuang@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>
Cc: linux-mm@kvack.org, "David Carlier" <devnexen@gmail.com>
In-Reply-To: <20261208144146.611017-1-studyjinhuang@gmail.com>
References: <20261208144146.611017-1-studyjinhuang@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:42:37 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D40C24000B
X-Rspam-User:
X-Stat-Signature: jw8cqsgej984wfd8kpku69okhdaj3a6q
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796827358-396248
X-HE-Meta: U2FsdGVkX1+hC7XzopYypgj6uqhwApPPyhdOP7IPXKeibkRCjolWkBUgAKMtG1qhgixI9FodIdRi/A1e3Hxil+hk9CGmzKXLlC4WdkQ7+tH9glmwoXTaigBJdmLe3UxxTUJT4JhnV47on/ShYtkIeeXEDP+hxSovlOjmjxzHZmauSkMxknJyQxuP+SgzMsg9Yu/NM82rYs6OXahkuEbZ/JBxWi1m9gED4rMyxoPje4hnt+qEjzBQyQMe2qmb76a0Z48YFowwY8cPpYV8QZnKh2HMty0tfexGFcH6+7vx+vlSGckYMbDEBo7AM7mxaJMDMZdS9lzXNqPQBE1lecw8KGKP8IqbaRNBbzoX1SHYoLkirSShdqCjyIJZPXxaJk1ZSwSuVziHu8vx+qCAiy+//wgtqd6YPsNlvThcQL93R9BFGH9KsV44/Qxu14fZOwtPB26xVQQ9zvdWhVgWy/Jq6a5WE3tmlHZngnbMKzucTR1TCycFhX5rw621KhzlwrSzvS7dBwJvhIi8V472IjeVjwjegnwfjeCq/GFEv473/JqwFeY3vNra6sSWbtPy+BnXaHZAwnPjIKFIkl/V7skpDTkDn7KOjMjW2GRJVNiVyVwfa01XTkNzi/xLjFZ2tYRat6D/5ptEsrypD9qE1JEiVnKqLMfLA7XvOtJjSmaROK6I/TfEb36X3y5wXJuK2I7WXBQH0ScfzSvcSn8yEaeow1fuvKcW09fRTroiRCvibIjMNz/uonlLG2Wn3xWXq1tjvD4V8f6DivvgRgiIx5oN+KCuJm37an75mI24PG4DWEvpWOV9fgvRoUiRIEsKk4ya6b0yDfYxPLFkTyX4KMVQmD5Hv8vBG1xCDwHLGcbMEib4AXbwUF1A942IFNAD2ZLWjLPR5nS/zQK/kizG+1oJSPidB7GcWqqfV+gm4t6XBB2b1/HLUx2Am7Bg2AWvsERQWyzVadjT5prLN9GnYEr
 /cDK+EcZ
 uShmzlC9khNaKgc7g15zboaPsTmQL9CPChlXV5e3CVZOSKfIKjRdaOr3PhjGjrrtjVaM2JrXZIS3LA8w2Eetl9IJ3xW9JXDvuFnC0tvw5gqSH2UXQ+XtNHWKdIAKa4K2ZQ4gCuEF+9vKEEmEIXmXykqZawp1dRCN3pW1nsmpaLVygsHkvtHCklgzCfUwYB6HM0JzMNOwEX2ZOskeX2MosUkSTrx5ZZThn5YP3yf4juRB6P6gYuJcY4AGm8MRK9ETJZfXyM+N208hCIDwDS6n/ClOxPluaFQJAnzq1txpGTteVieFEGddVI9fK89jWuJPE8DGKaim2icqIj7Q7HM1Gqv9u3pAAz5xCdwOdaGQkIHNSN1eJQquzvwAHrczW2HQ4bjH3T3JuzMgy1QtrucUtaYawYOhwrr+G3lNsxYHFrpRoJT6MwLmUtaEggG4tIZCu4Srua0n9Qv1ZHdS+T24B8jklIlYIqAlKY9BfnGhETm+sjX4VLv1TEQ7MeSpEGtZLdQxu2ONBhVIx+AZJrrrwJem/8ldqsQAdiCg16ng5D5A50QTosafKGdImTrnvfr/0H8uGxnL1VhYOf1XZhKAjMs+7lP4AUd7cAV9nh4E91KzCZs5obJL/bOqDppIBrEAaQ1RC5VvilY6ZW/fFkAmmtV7M669VXOLaJm7liqPCFhn8q9eAN9p/QDGXdZqqhZcqP7x/R3qJzlzF9e3eu8THJvU1/tS/gOI5ManbMxo7tROTNjPLHdJ7sKYbyYj8blcsjCkd1vEcS4ymL1M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hugetlbfs: hugetlb_vmtruncate() re-unmaps shared VMAs and
  empty truncations
--

commit 1bc0fcff790c8a82539ceae0f858316186ca522b
Author: Jin Huang <studyjinhuang@gmail.com>

hugetlbfs: unmap private CoW copies that race with truncation

This commit adds a second hugetlb_vmdelete_list() pass in hugetlb_vmtruncat=
e()
after remove_inode_hugepages() to unmap private CoW copies created while
truncation was removing page cache folios.

> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> index 90e5c304e542b..082f0ad30855f 100644
> --- a/fs/hugetlbfs/inode.c
> +++ b/fs/hugetlbfs/inode.c
> @@ -638,6 +638,17 @@ static void hugetlb_vmtruncate(struct inode *inode, =
loff_t offset)
>  		hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
>  	i_mmap_unlock_write(mapping);
>  	remove_inode_hugepages(inode, offset, LLONG_MAX);
> +
> +	/*
> +	 * Until remove_inode_hugepages() removed a page cache folio, a fault
> +	 * in a private mapping could have mapped it again and replaced it by
> +	 * an anonymous copy (CoW). Unmap the range again to remove such
> +	 * copies, which remove_inode_hugepages() does not know about.
> +	 */
> +	i_mmap_lock_write(mapping);
> +	if (mapping_mapped(mapping))
> +		hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
> +	i_mmap_unlock_write(mapping);
>  }

[Severity: Medium]
Does this second hugetlb_vmdelete_list() pass need to run on VM_MAYSHARE
VMAs or when remove_inode_hugepages() freed no folios?

Shared mappings never create anonymous CoW copies, and when
remove_inode_hugepages() frees zero folios (including file extensions via
hugetlbfs_setattr()), no page cache folio in the truncated range could
have been CoWed.

This pass takes i_mmap_lock_write() and, for VM_MAYSHARE VMAs,
hugetlb_vma_trylock_write() across unmap_hugepage_range(), stalling
concurrent hugetlb_fault() calls on live offsets below offset and walking
each hugepage slot under huge_pte_lock().

unmap_hugepage_range() also unconditionally triggers mmu_notifier
invalidations; on a non-PUD-aligned truncation with PMD sharing active,
adjust_range_if_pmd_sharing_possible() aligns range.start down to
PUD_SIZE, causing KVM to re-zap live guest mappings below offset.

Returning the freed count from remove_inode_hugepages() to skip the
second pass when zero folios were removed, and restricting that pass to
private VMAs, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144146.6110=
17-1-studyjinhuang@gmail.com?part=3D1

