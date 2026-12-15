Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E28D7606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 18:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LzkiZ/PJ
Received: by kanga.kvack.org (Postfix)
	id C75426B00EF; Tue, 15 Dec 2026 13:47:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C262F6B05B1; Tue, 15 Dec 2026 13:47:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3BC66B05B2; Tue, 15 Dec 2026 13:47:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 88EC66B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:47:08 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1F22BA0823
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:47:08 +0000 (UTC)
X-FDA: 85547099736.09.4D23FAA
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1A42F1A000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:47:05 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="LzkiZ/PJ";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf19.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797360426;
	b=WfGI2926scLNSXBbLIzCL2U/zd7Gknr3BR4h9s1zrFPHrdFsv9db6Ps2pUU8e9PaUy3bUH
	45IuqflfRflkflXQdsve8HqMSuA4srlO1+vJEZexcrt8Fuba1pYfTmiqQxaersH8RI0sYU
	T0/C0+Vnnn/8PATRJPPmpLQGbTskw08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797360426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RK84Owm/F4QnTvzsPWzon2Ou69jOv1gnk++pLLhWu8A=;
	b=7ep0YOBUOc+8Qho2KZHh2CQQ1uGXNCuMcpnAA05ZpMWop+HQFIBDqt/eWvlS8qzWA/mqzO
	H7x204k1wcINe7Qfpr8s0wcSZAPEYGLH53ng41GO8F46Wp1fcywf8rX9XoiUzWuPkIZBbk
	MBqSUFCr3mT7WwD5HzN0+7UfQmonF10=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="LzkiZ/PJ";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf19.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2FBEB497;
	Tue, 15 Dec 2026 10:47:02 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D0053F632;
	Tue, 15 Dec 2026 10:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797360424; bh=QYpQmo910MVLwUu/9Vq1T0ddoVQ4uUzMbUYQ6kdYBzA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LzkiZ/PJ9pPHYxEK2ZBgS5+zNs7/iVTTc4giF94EkukHClNxEllbR5wB8Zt0gZQHR
	 9uSpxt0H4+hHWGa49NhZemV5tyxK6THO2baMZhrq/6D10ZbKdW26dJj74kZlJO5+AE
	 gy5fE+g5B0arqFIi4P8huUkHvMe3doL4izAGVT4s=
Date: Tue, 15 Dec 2026 18:47:00 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Message-ID: <ayGLJN25gusFmPlE@e129823.arm.com>
References: <20261215141331.35341-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215141331.35341-1-mason@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1A42F1A000B
X-Stat-Signature: izddgymg4wdoza1a4iqu8iu593ezaegw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797360425-358991
X-HE-Meta: U2FsdGVkX1+0zC0WX3gvxZG7fOy2awNoc6pM0YOWwlWlL1ni5XgzI1w/9Cs4PDT6duVdzykShnppbhPYOwyarS01nhh2OIJQzCu62T9WVx0qTiqq4gvDLSbJ3FzKidJFt+Oq3otEAj8jOasBnfsKpIU39QEfHosr25nqsw0Dj2iUOogdt/Gb2pAeT5Y+nD8mKwxv+Zs+sR0R+fvfkDKLmwC20MM6/EJXy0jiH88PO+AE4L+8uZcgUBqzVk9bFn1ZltzfRTMpHpM3v+8DbnNNuw3+X0qXtrbfVKHeEfvTVjjz3LjOwtb7QOaE4cyZ7G1LmOb1aNz+hCEgbJWmBUAdEvTa7HM4o2t6x8D+BqPpiJBXLQZx2JnMR/vyO23myzcaf7vFiELBa2Uyr/LCnvjMb1EHFa0nZoV1h40ErEEhNrN0stoFHFVQptP4j9O+Ak/I6Lt5WHqBDXruTHm8Wx0vsz9lfenOIMoOX0SHePpWEsuTwho3W8XGtKL4IrTZ2IqRk0s4a0AYUmhAAlXoypg693gbZi2gxM+ftcjaE9efzVdE96a19hldPr/UVQSavGPs+TfB+7MKxXBO+IRgoPc5H3wTwIm9TIVJt68XwzqvUGonjOprgiVccTpo1AQESfpqqG9qlsDyy3/L5aEgmmQ2+JrIfcaGhdV7pyTbaupZmcpzKveICSrdXoc5Qw2ehpPAi8Ft4zjJK5Ozz4EfYoZ+5AxqNKf6r1sN3dGte9h7NqaeQX2LFE5VSVr+aOxavyB9QaZXvAbw4gXUNQmZTzW8o55uHRNsJ0eBEpIbrPPaS8cjXeLOWAddcSBapGQ6xVR1nNXU7hbE3y7JWkKKgnKg+T1T4+xEsOGrivxmORpA0S6RmNbMCES4YgMkVjEZYLUj91CE68pkGruoiEw1NJaLNyhjVoff5N007hJgli3lPhiGMJmdSYcZATO8sRTNVCTEtAqKuLoMiT9HPBH5qsb
 wyHHaBlI
 M87z1BtwjnPdQHKgLdsLicVKu4M0UhsBHEVxB15miGrVh+xxAHrXnf4Y8vHwhLCID4Qt5bFVXAt9kNWm51lW0NVtU2fnhaeIwos42EuZ3/8dzDRLVySjlSMA4IlfoOPwsKL9xzOqy+MVAUIYNIN0sssLjzk9co42iCzpklx7Bm9KEeayJ9PPg89KtU7+9ltmfHbuPkHzfN8DR+wOns3PN3f2vxR5cNI+Cal9ET9EWCTyYAUCoYohre583ZeX9P3jxPiPh9PJ6C9OxvxeR1pCEBMyYpXD/65KDl3YWc9uLjDyiiLwEMw+R7+p1AG4jx9qyXFWmFceMlpWRQ+dKXJR21ryYGCYZbhSOmoVMA6ZDntPtLgHE9v7exbtl+7N7JKripw5tGHRwA2848P6eT82SmKo87dbRSZVVcpQtxvaA+UYOMZp2skz/WC6JPbieqp3m7rz+1ast+HsUn9q7DhW8HFL6c0m6OmJRGrg3oeAfaoESlF0tqxDFygYhxC7pdV/5YcRNKcothslQfsJ8JF5HiDrrjNOGfSq1ov8JtlcDB5MxQGLWnR1V6EVVXM62fWy5ZFbTVQUoEow+E0DrD/eWvr+XuQJe6Yb9zfiz8TvSXhNqOYK4pCn68Ijg0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM.

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Tue, Dec 15, 2026 at 09:50:31AM -0500, Chris Mason wrote:
> The deferred split shrinker oopses if it races with the migration of an
> unmapped anonymous THP.
> 
> A THP stays on the deferred split queue when it's isolated, unless
> migration manages to split it. If the process races in with an unmap,
> migration sees a refcount of 1, and drops the THP without putting it
> back on the LRU. A shrinker that grabs the THP in between is left
> with the last reference, and splits the THP as if it were on the LRU:
> 
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() == 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
> 
> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
> anon_vma handling into the anon split helper") allowed splitting an
> unmapped anonymous THP.
> 
> The fix used here is to test a large folio's refcount by freezing it,
> and to take the folio off the deferred split queue while it is frozen.
> 
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix for a regression in v7.4-rc1.
> 
> I do have a repro for this one, happy to send if needed.
> 
>  mm/migrate.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f52..7a6d2115b1c53 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct list_head *pending_folios,
>  	list_splice(pending_folios, from);
>  }
>  
> +/*
> + * Returns true if we hold the last reference to an isolated folio, and may
> + * drop it without putting the folio back on the LRU.
> + *
> + * A large folio has to leave the deferred split queue for that. Otherwise
> + * deferred_split_scan() could still take a reference, and split the folio as
> + * if it were on the LRU.
> + */
> +static bool folio_unqueue_if_last_ref(struct folio *folio)
> +{
> +	if (!folio_test_large(folio))
> +		return folio_ref_count(folio) == 1;
> +
> +	if (!folio_ref_freeze(folio, 1))
> +		return false;
> +	folio_unqueue_deferred_split(folio);
> +	folio_ref_unfreeze(folio, 1);
> +	return true;
> +}
> +
>  /*
>   * migrate_pages_batch() first unmaps folios in the from list as many as
>   * possible, then move the unmapped folios.
> @@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *from,
>  			 * was freed from under us, so just drop our reference.
>  			 */
>  			if (likely(!page_has_movable_ops(&folio->page)) &&
> -			    folio_ref_count(folio) == 1) {
> +			    folio_unqueue_if_last_ref(folio)) {
>  				folio_clear_active(folio);
>  				folio_clear_unevictable(folio);
>  				list_del(&folio->lru);
> 
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> 

-- 
Sincerely,
Yeoreum Yun

