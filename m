Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A912606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 20:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR1gvhI6
Received: by kanga.kvack.org (Postfix)
	id DD8F76B05B1; Sat, 12 Dec 2026 15:24:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8AD26B05B2; Sat, 12 Dec 2026 15:24:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9EBC6B05B3; Sat, 12 Dec 2026 15:24:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A02366B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:24:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2419F120CC2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:24:29 +0000 (UTC)
X-FDA: 85536458658.24.6DEB120
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 742514000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:24:27 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HR1gvhI6;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797107067;
	b=LMkzPYPU74Liq6m2ZcGFhRwrMcqavdwABBdMByiWwuB2p7O1ZqQF8tSPqpmGKxPxFuR1ec
	mi/enz9uN9B7E6l9MJXpRvpKuyhVPSqemZ94yYdtN5X5v434Tx1lRm2c8CJX1SB8ofPj4J
	8yQ+GoONPUrJvXjPReQaR/ukuoaTrdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797107067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wzpPLUuUe3Lf8B9b777e+hNBMRoYpGB2zqv05ALgSx0=;
	b=iPsemMhz1FK/dsUkf9BzbRWqaNhSdnRwc4iCpk1t/deQKoEqe/62+luvuewnspl1wLyx/U
	9SeDy+4ILST3xLMD/tdTRWAGP6WRZQ8ctVGfM6jwq8EX0tAW9A540M8Nye9VJC8Aq77m8y
	guQISfnrtDa8XVOl5uTis5s7KSvadNM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HR1gvhI6;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DABA940F1C;
	Sat, 12 Dec 2026 20:24:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50DB81F00936;
	Sat, 12 Dec 2026 20:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797107065;
	bh=wzpPLUuUe3Lf8B9b777e+hNBMRoYpGB2zqv05ALgSx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HR1gvhI6IuBvFm6IZjxvNpqMu6h1VyzcF7T/Jvg0qFT8/5ZcuF/lQtprFPhT2m2By
	 j3PZsii4yU75npM03+9teYEYUq61pxWszO2zbsE8EnWJjFcjR2xIHC9Y9q5j126Exz
	 oRaniuQC8fNBjsIZOg4oM4j8OdNqfAJAkhzSTutdf8JGUk24uyXhPhJrPbLNa8dsUX
	 MbywTPQ2k2BP9sj8h0Kr/jTCt9PN5dqL5mSRhdhw7FU/pxuofGMoc6t626ZbkiyY8z
	 Huc5uhkvUODUm5nGEjpmTmy9t7cve5NZo1KN6d5vXWvhYx3AlraACF7fTVS8SWQboC
	 Z8lRO5c1t3Xng==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 12:24:18 -0800
Message-ID: <20261212202418.664587-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212202140.664425-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wig4ubfezrwjtqqa9i7q1njtka9bm1db
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 742514000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797107067-98905
X-HE-Meta: U2FsdGVkX1+a/3Z0nH2VtQg17RaioYSQSy6UKYPSq1ehhW3aMrBHHFSXxoawlnBfcC+sNqyhC+t7po1oDuQXAYlMdumC7JJYh+2lQzlSNHyaNpwTH3z/sRffc+TN886klsmbvL+Fk8jtAinVM9bJkUh/cTmzUU5lRF0bQ73cBZ+vNOsJsUq2/kK0U6wLbesTHOEF78bf91l4KPLCFh12TEGKjuTkKhNfTqdj5/8vl6jre1QMDbIbPoS8LX3PNjOxnmP+u8qqDM0POkO5WsUFfqSLQT4n8ry9qb5ppPE2vKwLLz4piDLMALPlC+wWcO4vg9RHEycrXjSo+CgzshufPm/jMbMHMEYlN9ItrWkYzDNsKmssZVYmTeC44wlPbzXw28AQ3AvjBKw3ARtn8DIEI+bqROWjnAj/F55JqOuvPukOnObxAr2dO92Q8tWfIw0//Eu7j03+yso3x1CqulRMqIYWv93iz3uFAfPmCrE3MDsK1/9qw4P/wYabd6R5CY1SIHtgOgsaH4YSB9XEpk2P53qC3UYFUsy0H15Xdz1eunV+snjtxMJPrZpcx+F+JnroTOTkixKPNxy04ybHfTwyCULXeYhuRPjNL83Of7MDzksDY9qjItRtvQK2LYYCmagBCi+8xqVjN9OJxh2w8Vb+k3t3lLYJoRHyBluKdh9YJ20pBIFfHEagtYpblje5hWvoeG1c1hvpYBnmEODe773CD2qTLq8y2T9G1fWpJyt1Ye5X0B/Hgog47JLRC6er7KvQO9JzGeA9NzPRZnPF1mpzAhNW9cfOfq2kV0/Zatch4mG1/HKnqsj574z7p9H9Et3d/wuVzHsDEIar9HZ/Ygjf4wnCh+HurdVLq9vFys4u118QuX5Xy0MuFi8el8+xPsHpHzkDJqvhOJBB16uLuWRmdgfoA/In8jMxB7xCcymrdlhTfcjjzaBSiqqoawr9kbyhXwkdKuwx1LLQ38XSib1
 cw/QIjoe
 yRxowMeZ86cTszVzaaBK9Ein0llG5OZ46i9l4JYVX0vTYRePULJFmQVfHVdt48BU2f2If3hoLQRxznZeEgyuzEOVktar5tnteBbCKYuhUN0UmpNZp+pDevl7DkX0S3pyzxXm5g6CKJyPbQl7QaFaM+1R+X0IwHSiqpDyQ0gEPfjGAKCocnh2E8QYo8KDsy5w8D5Ln8FCD27CzW57XFG7xuWCMOiesWL7OBjkKQYe9fHxsu989KmtMxvCiu5skzNI9mcDzOWhnt+zZ01O0Updb2CanP2pe1I1Y7xsu66YJECtCWSaH8CLSR6PBXERokJIpvZGWgvtrpqNn4kwYb+CqYd5wBdXxrQEFLrZIB3SbiJAYtOiUUeYNoU92vkoBRUkYAd+h17XxM9FyaDSHv0E2uAmaUwQzA7156+kPPKv9MLieXqkhUuFnc6s+EonN9hO6ZNWCpuS0n/Lg2D9sU5Sojgiw4j2DrRICEbLmE+JCXZi0y3ia/z4HyS61wv1BAgAH4PIGV7AvpYZT4Jigo0oFCT/SKVzrDO1hBjxngy3WuoaPDSnsYEPAvs29/YJheyJvlgQu2AcFU+MVuM4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 12:21:47 -0800 SJ Park <sj@kernel.org> wrote:

> On Sat, 12 Dec 2026 15:02:06 -0500 Sasha Levin <sashal@kernel.org> wrote:
> 
> > > +#ifdef CONFIG_MMU
> > >  /* mmap_lock.c */
> > >  void mmdrop_async(struct mm_struct *mm);
> > > +#else	/* CONFIG_MMU */
> > > +static inline void mmdrop_async(struct mm_struct *mm)
> > > +{
> > > +}
> > > +#endif	/* CONFIG_MMU */
> > 
> > The empty stub leaks an mm_struct on !MMU. mark_oom_victim() takes a reference
> > with mmgrab(tsk->signal->oom_mm), and free_signal_struct() -> mmdrop_async() is
> > the only place that drops it. Before this backport kernel/fork.c had its own
> > mmdrop_async() that really dropped it on every config, so with the stub every
> > OOM victim's mm_struct stays allocated on !MMU.
> 
> You're right.  I provided the diff as only a proof of the root cause.  But I
> forgot my own intention and unnecessarily rushed posting it as a patch without
> properly taking care and wait other's opinions.  Sorry about that, and thank
> you for catching this.
> 
> > 
> > How about moving the mmdrop_async_fn()/mmdrop_async() definitions in
> > mm/mmap_lock.c out of the #ifdef CONFIG_MMU block instead? The file is obj-y
> > and already includes internal.h, and mainline has had no such block there since
> > 47e725702b0b ("mm: make per-VMA locks available universally").  I haven't
> > compiled that here.
> > 
> > 7.3 has the same layout and the same link failure (7.3.9-rc1) with its queued
> > copy of 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()"), so
> > it needs the same fix; nothing has been posted for it yet.
> 
> I agree this is the right fix.  I was trying to find a clean dependency patch
> that would do that, but failed in time.  I quickly confirmed below attaching
> patch fixes the build at least.
> 
> I will wait for others opinions and post the patch as a fix that would make
> sense be squashed into the original patch, tomorrow, if nobody stops me.
> 
> === >8 ===
> From 255241d66236189e8e32e49301ef005ed0375e25 Mon Sep 17 00:00:00 2001
> From: SJ Park <sj@kernel.org>
> Date: Sat, 12 Dec 2026 12:17:51 -0800
> Subject: [PATCH] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
> 
> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") fails build for !CONFIG_MMU, like below:
> 
>     kernel/fork.o: In function `__put_task_struct':
>     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
> 
> Fix by adding a definition of mmdrop_async() for !CONFIG_MMU.

I copy-pasted this without proper wordsmithing.  Maybe a better wording is,

    Fix by putting the definition out of the CONFIG_MMU ifdef scope.


Thanks,
SJ

> 
> Signed-off-by: SJ Park <sj@kernel.org>
> ---
>  mm/mmap_lock.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 2b2ea9507a63e..347380a2f835e 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
>  EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
>  #endif /* CONFIG_PER_VMA_LOCK */
> 
> +#endif /* CONFIG_MMU */
>  static void mmdrop_async_fn(struct work_struct *work)
>  {
>         struct mm_struct *mm;
> @@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
>                 schedule_work(&mm->async_put_work);
>         }
>  }
> +#ifdef CONFIG_MMU
> 
>  #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
>  #include <linux/extable.h>
> --
> 2.47.3
> 
> 


Thanks,
SJ

