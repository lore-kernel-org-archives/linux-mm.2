Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD2A6606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDph+Qmv
Received: by kanga.kvack.org (Postfix)
	id C80126B05B7; Mon, 14 Dec 2026 17:02:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C30E26B05B8; Mon, 14 Dec 2026 17:02:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B466C6B05B9; Mon, 14 Dec 2026 17:02:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9340F6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:02:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0EDFC120E5E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:02:03 +0000 (UTC)
X-FDA: 85543962126.20.865E181
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6A27B180009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:02:01 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DDph+Qmv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797285721;
	b=0NVBv2O5I96HA8q3OB+1T0jiHlFg20pGiVGRQ1qppvWTEnI27gW0ogFXrzoBRfLthumCAG
	mBzeNCGswXRHsXSgLHo+ekp+BSSdORhJOWSU/T2L+OsgADMHKclrXmEm4Wp+pyORzPwwzg
	h4yyIvXo+OnahWHYgKyuMqZKXsxu5ek=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797285721;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UyDAbEk9hI7NVxjDY88NdLeyyQ7fZhf7lc8N1ijQ6SQ=;
	b=iWz2Cuerq0zpSc9Geg5MjFXO0TKgHSnYlNOLw0VNH1AxRB3+2KDwQN07RSUjMV3FXxLNmx
	vib2epK/vMcl0oBCYqToCfqH/9+ZRivhhcqhA90G8vGHoFPl7dkEzYc8AwvtecJpRlIFPv
	7+yneYvfFxaev8a78zLVQGxYPrJlM0U=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DDph+Qmv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3B9A600C1;
	Mon, 14 Dec 2026 22:02:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287321F00936;
	Mon, 14 Dec 2026 22:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285720;
	bh=UyDAbEk9hI7NVxjDY88NdLeyyQ7fZhf7lc8N1ijQ6SQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDph+Qmv8lyAVhiXK7qVJem+eueW+l/oLyQpS3UP8lDg2ceiFCJdxpppQpwIuLLso
	 R4GCg50usjnDv9AGzpVdW16Jn7pjR7A2GM964paNjTrN3+gsOz6I2ZiF6zQT+fOY6a
	 to/RE23uuRFRLsUlaQXsr0bvcFJs+z5oFKj1BuS64ZjLCHzZfAhgzW8RPXVTV0j0rJ
	 mhUyoUB5ifX1PYWRb6rhO3e9PPxSr4xomwYhjGhqKhygQQwmziGcQq4aJFn+AHFYiz
	 a6drO2gqOmZZXNTsGn3UlqFLkvVX2HI8W5ZA4bDoq9ehTPSx1G+/3sHj/Mn3RQGtNT
	 DqM6+wdXmuzkA==
Message-ID: <sashiko-outbox-269518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of
 CONFIG_MMU guard
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sasha
 Levin" <sashal@kernel.org>
Cc: "Liam R. Howlett" <Liam.Howlett@oracle.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Lorenzo
 Stoakes" <lorenzo.stoakes@oracle.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@suse.cz>, linux-mm@kvack.org
In-Reply-To: <20261213220142.7760-1-sj@kernel.org>
References: <20261212202418.664587-1-sj@kernel.org>
 <20261213220142.7760-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 22:01:59 +0000
X-Stat-Signature: cb1aythfsbgx9g8ijmxpyoioit6de8n3
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6A27B180009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797285721-964394
X-HE-Meta: U2FsdGVkX1/wLc3hEb+MoArB3sX+tEnR6o/fTDmBIN2RwW8sbIOE6Bw9HkgyAWREE4OT67mh/j+VXpP0uvqM5s7QY6TLIVcj2vvF1bLPZO9ObwpJijku+aQWZlmRdgcXAJYmdJHgNmnuRH6bdXfw4OVo+JXWH0l3m9V2DyGqdprpvtGly/GEM4hYU1159ovvutK4TRWiPSPOx96QwMITrShTa+EOJa9VMuOJwxqO6sOBD3Y4cwVJQXNqbu9L9RJMKTw8FbnkZn9YTAYE7KplduEytMImUxHwtC66rx7gHjiWOlc99ixE88fSzaOdvR0LZWtkn2awLA0FwYnd+sClQr4U7S43MYSlxl6P0IHdcbAnEWtVQ1jZOz59Ck0CZINdWKzSJT8FiUNw52uGEPNKTQaVFTOHe3YkIn4lrtdAJe99hohTG4tsKuRrI0SW5eBHLJKQlwPTevuPreG8Sg/lm0j+obX4oYpUtbtb2WmSObWeyXc+IuZXVX++xDF7AtnZZciMrATOncmSGP5X9ec0m2vUMA9g6L+mK4BFcJ/WuIgzdPQySnYikhIFCRFpsD9YCHDoDGjct0ygEQTTBr6CPCaWLgFXJreLJbiEs5yt3Qx1iJNgHy1YGaU17BgFG4Lzfpg8JiaFju8IIGSbFLcvn56W/7MdZxWGbsKNeT4jiBRd5tTMO4ypCJbqSxb7pRTLCAe/XkbjfRmmOLSR/D3gcqtPT2v1PjHi8J6+oyilcbEOU7Z+QXP6nWtp/XjMVXfPHF8vFoewKTAZ6DfnN2GWnPlSexSgLNuzC7wTbJmwbyEzR7Xtj/cDUVIGLPOgWHQ/fRCnd/Um4O7B0J4ntS0bDenaauPGBEoMhSA8Ht/YjMigCeR63bPywKniu3Li5XHlTk9V7HkgrKWT5dlxPO/OualIK7UI6B+HOx10aqrkdgGx5ifRS5vSeunrgcUSl6V0L8M0WSv6Gg5NiEkDD6Y
 2Aeij48B
 P+RG3pn7nqZUeQyIRGRPg46VhRCEUtHXm5EHy+TbsMwlorykD985NnkBeSG6ZTGvRksrACGHLKtG/HogQBMqGxLMNB0RqTR30hpXRLWqXprkokUylcxbNtfwfRYd8t+KXJEfzFTPZtt7LxR7tP2ohpm7Fbm4a9GMyzyg9hyXD8CniIZMdMkhqepYglR4SGWnp3rrlC8H/rkI5NfxcTD8X9TQ9QbspLbptTZi/PuqVYhXca3BIVamQnuYmDCRsPdX+BS0fHdbG66Og3NbqPU7k1oCXojVrAWBCUhz30blDrlLOXHjRTu1cllqqRwrDUzWU5oI+zPDgksHUEX2tnHyTQH8EKs11YsuBxdcOLmLxC94Ar3xqZbk2wWj6e5ZBByaQbKd7iMS6xjHCawd93Zh8Bc0QS+2483wDH2SotRV2//hgHPSCOnfnSFgkd99Alwn+jM5xDwDr8Ea1Zq5cWU2lTn36OOHunJJYTSWXqs/xhK9aTPGd0yVB/bB23M4Ey2Vq1qs5h8XczlyXI2tzFWVjx53EKKm5nmrmheEs5A3GuIlAsi+lwyT7vVHLceU3YRwlipDbrIi2ttINnkvoE9LpaTMkvkjQ3xnB4chRiyMwkx6Xw9Bg5993WvzQlbXoRxSWhL49zoDbW3WX+aYKO6Tcji7Fm4s7ipNG7VN5xGzXX98V1YjE1i/bbh9MweZpT1RKTUQ+hD0MMkTadcTLx5Gyl9s9i77Ajft60BzaUn5goTPCA6WykncnSmHCxDPnjszTn9bOpAlOpHxp14HCbJg5vgbiw53tC901aMLvJo/W2hw2X6Sxu03HGfn1aA9iaZCcpH8G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: missing Fixes trailer for commit 05ba2b7861c2
- [Low] mm: unnecessary CONFIG_MMU ifdef split around mmdrop_async()
--

commit e2fd07d69bc19566607b4cba606e9038703d3894
Author: SJ Park <sj@kernel.org>

> mm/internal: define mmdrop_async() out of CONFIG_MMU guard
>
> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
> unset, like below:
>
>     kernel/fork.o: In function `__put_task_struct':
>     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
>
> Fix by putting the definition out of the CONFIG_MMU ifdef scope.
>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
This fixes a build failure introduced by 05ba2b7861c2 ("mm/vma: drop mm
asynchronously in vma_start_read()").  Should this include:

  Fixes: 05ba2b7861c2 ("mm/vma: drop mm asynchronously in vma_start_read()")

or, if targeting mainline:

  Fixes: 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()")

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 2b2ea9507a63e..347380a2f835e 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
>  EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
>  #endif /* CONFIG_PER_VMA_LOCK */
> =20
> +#endif /* CONFIG_MMU */
>  static void mmdrop_async_fn(struct work_struct *work)
>  {
>  	struct mm_struct *mm;
> @@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
>  		schedule_work(&mm->async_put_work);
>  	}
>  }
> +#ifdef CONFIG_MMU
> =20
>  #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
>  #include <linux/extable.h>

[Severity: Low]
Instead of splitting the single CONFIG_MMU block in mm/mmap_lock.c into
two #ifdef CONFIG_MMU sections, would it be cleaner to move
mmdrop_async_fn() and mmdrop_async() completely outside the #ifdef
CONFIG_MMU guard (for example, right after #endif /* CONFIG_TRACING */
or at the end of the file)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213220142.7760=
-1-sj@kernel.org?part=3D1

