Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A88F5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EN1ohors
Received: by kanga.kvack.org (Postfix)
	id C94CA6B09A4; Thu, 10 Dec 2026 17:18:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6D6D6B09A5; Thu, 10 Dec 2026 17:18:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B82706B09A6; Thu, 10 Dec 2026 17:18:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 572CF6B09A4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:18:53 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E11B5A83E8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:18:52 +0000 (UTC)
X-FDA: 85529489304.05.202D002
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id E3C471C0013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:18:50 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EN1ohors;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796941131;
	b=ECsdbi2d5CAPqVHMPFiBIQ/FDlqVLoCnFQKaYTUzZcjqEg+pHAE6X5kRWGj1HqL6XGzDVU
	IhURN2xW4r4piaJWuaVSe9dxTDyhwJgYt0V6B4DWRZG7qL0RrfqQpfwlgJfFC33ZhV8y1Q
	4lrWFXX9hQcsJMP15nEr9ka2s3FPeyM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796941131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vu0zVai8y0xQvF2rT5se76ZoIE5DGZVnUYOcet5nIP0=;
	b=pYsbYESNzWsLc/sWHBrAv9F0+JSBb+YVi0UGZ1XcYH8aoCz5dkT4CZqyf0qt/2djG4Kbc/
	AI8nL1JMcH6WXp7z8p9+B3fQaVWbd86U+dqpWLzojMBgBtSUN4t3upM2KicjK0fW+caLSB
	zgGf9/Lk0zgwqPn75ec7xHdFn01+I94=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EN1ohors;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1FCEE45905
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:18:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9CCB1F00A15
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941129;
	bh=vu0zVai8y0xQvF2rT5se76ZoIE5DGZVnUYOcet5nIP0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EN1ohors0i8Z5hcu150RF2Ecuc67DfI4h+zn6nQ/NQVfsgeUvsXx4zitdctxQ+MN2
	 rU65QS6OArcRR7H2tqmasTuNDD9qt/IE4R/OpXubLBRTKoV9soRqAQfQFnp0DOQRnZ
	 Ujr8hhT/XB9TsuG773vjJkCINOhpWI1pUs6LqKA/X/DU665wnzcg4u5VEkL3dARIXj
	 IdoNLf7EH+ykcgaZqqmDUDRfGJZ4BO1wpuj6WvBgXKd3sb932FwwvW61TmTdnS+co3
	 zkBwZG4AoeAOzYp2oh39jzKKI+fnWY0XhZoqurAp178DckmIlxIMMJGzXAKD9QTdmQ
	 J3I1688DV+fSQ==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f22a8515eso23454885a.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:18:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJkMBza9MIsV5ixK4knFYGPsZ69UVlrogResWuWcrHTmAc03hXFmEi2LmSFiV2XbwW7Bf56rtaCQ==@kvack.org
X-Gm-Message-State: APuU4Z+RmKJR7ItAqprGc3UwjQLcJT4+pZo7dUNLSYqna/McdDhfRGJk
	0d5QnDDgTETZx/W5fuhWmkYbblexhk1KzoknqsLbymtBYvp7MMowasxUbmFogDzhLs8Xvnl4dq5
	mzipn8Etf3zYjbauqcYdENGmAqkmdX3g=
X-Received: by 2002:a05:620a:199a:b0:949:a71b:ec68 with SMTP id
 af79cd13be357-94ae6b35746mr79677385a.3.1796941129070; Thu, 10 Dec 2026
 14:18:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
 <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com> <axsV3Gb2Hg2V26Gn@quatroqueijos.cascardo.eti.br>
In-Reply-To: <axsV3Gb2Hg2V26Gn@quatroqueijos.cascardo.eti.br>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 06:18:37 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wFjvV08oWfDr_7gdjRMafHWCcRHr0R5=4QPOjWmvL22Q@mail.gmail.com>
X-Gm-Features: Aa3M54oDvgCX3xr8OGEFieE7xsl8lKx-RgtwA8ZmpDrO0dALGElsNVXyujyizLY
Message-ID: <CAGsJ_4wFjvV08oWfDr_7gdjRMafHWCcRHr0R5=4QPOjWmvL22Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Chuanhua Han <hanchuanhua@oppo.com>, linux-mm@kvack.org, 
	kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qr4ru8t7xfbfygm8zf5ub1anifghqwjd
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E3C471C0013
X-Rspamd-Server: rspam01
X-HE-Tag: 1796941130-395862
X-HE-Meta: U2FsdGVkX1+pSXWId3//nIuggFhhFSEr4mvet08rwrM1+G18DoNz3lDhVnjQ1HgaBVetL+gKPGJdJIesn1cbSvhbRS0INoIqdnPnJkc2h1OVBOTxcK6d3391s/2oEN25d/t5Zkgl+O5B1so47fgumeeiRnASY1aJq+/dhQkumtPRir5REn4eyddNNiIAQivSiX3/5Cp3ZTtor/EAg/MN8OoYzguz3inHe+smm6Gm9k9RVlXglw30RYQOyngV9tHhf3u5/KT77sWEhyUxhMyof5m0srnmpyDkQ5RbMdCLFq+kK/nK9wp0VOy/znn41vLaYCfJQgVLCrLmAJ0+HijTtRdl/FcvKst+2z0ovagixdTJwQ5x9g4dW3z2L/GD4GxT9EIrq17y0vc+fPgoznCfAgS8TAHDf1OiwsDHxb0h8cI4cjWgbElGgvA4BSSflkor6kf/NhiREsvw8CowvIX0Z/f9AY1SYTDQ1r98qLruCOJFGZNiNHmYHGAmKzxT8njoEV7spO4CIYVABadQZ4CBJTgLgNNpD1GEE+9efuB8xsUr60Gy/791D0Rf8jnUYCVmP+h1N6bfvydxpfVr/aRywyMZO1BfNoXq68znAt9GSq728gvyAx3VvnfbJ5vya2NF/nqhkBx9lYXvKJMvvmbTA3w/zcc9pq246InLiBOL4CtvhmvvwhQFRiqaOxKDmtvcRvPgw6JE0lLT/iHBPqc0wfEQhZm94MWkYnHPYwkdnYpnUhysVguHF/vcu8wzwCz9mLukh4Sy0nND2O4rfUIp590+8GQ4g6eBEqbK1qvw4izkfkARczUXQPg8eAF+TENJeuDJtphVIIy8IWw4tbr4Dw4/kvuX9x62Yjps+4znu922aHUBgi6KG7/bdOvpsBxZI11Ur4CnN86D6CNdV4YBr5ZOdQEO87lWdq/GH1SdrftHLQyCRr88oIi8uoZKqSDQYXsUOlY/eJtM/w+DgqU
 +lndsiAL
 iSL34C9xf5lZzBUegM6z9oUwIqEwpDD5I8hl8/ZkNNEpB+hY0ha36h33joW1su0W0eOisl4RqqiZm1ZPd7Xssd9U6kJzfJS2F/SybnP7dZ+SFrwXTcQPS9OKVGNVq9RQbuqMwDBEYlRmzbUmBNlz0YPu82JAEY1fiTQFtyOdOxUC4SpeOaxzgGFuEufQ16KvUvyUz7C6NTbFdbTTV6Ue1Y0zbEZLrA0Hl5FifmUOKAAio0HgdqoDlyrLl+DvqdC8V9Lrhn48y3wXw5rix6OGQ6Bto/QB6AHbMBgnmhOPKZyVCDBvKsekCPLkLSu1gAMShY575WXbtHrYMI2hA/HYAodKb6mjF3GbxR/4M7pToVbREf3fQLo1m7hsehiCS/lSVRTWzl+e3zcLz7+WssdJibBkVBPiisPYxkozxPUnIcxYUxX29FyHc8ubmwYOpzemzze9Z0V/TMsqP+MTD081nFIq6ula5VZl1V4wGabAmUbgpTT5vXGYpdRkJ45z8yogKKJsPR0sfASDwPveNtzIKosHM3BLV+05Wrku3317RNiy5gz7czOaANvcH0cxeI5z2SSkf1NknZxj0CwPar5m/8YY0as6V9UMowMdQa/8AgfNoTJ5WIgTXMxEcCNH6776WdDAs6R5jbBdgzwA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 5:13=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
[...]
> >
> > However, does this bug also occur with THP_SWAP enabled?
> >
>
> I could not reproduce it with THP_SWAP enabled. thp_swapin_suitable_order=
s
> calls thp_vma_allowable_orders with BIT(PMD_ORDER) - 1, and
> SWAPFILE_CLUSTER is HPAGE_PMD_NR, so everything works out fine.
>

I see. I guess we should get rid of this ugly "ifdef":

#ifdef CONFIG_THP_SWAP
#define SWAPFILE_CLUSTER        HPAGE_PMD_NR
#define swap_entry_order(order) (order)
#else
#define SWAPFILE_CLUSTER        256
#define swap_entry_order(order) 0
#endif

and make SWAPFILE_CLUSTER has consistent value for both
THP_SWAP and !THP_SWAP.

But I guess we don't need to address that as part of the hotfix.

> I wonder if we decide for some reason to make SWAPFILE_CLUSTER smaller th=
an
> PMD size in certain configurations that we would need to mask orders like
> that.
>
> Even though swap out on non-THP_SWAP is done on individual pages, those m=
ay
> be split large folios and may end up picking adjacent slots, which would
> the allow for large folios swapin. I can't tell how likely fragmentation =
is
> such that it would be unlikely to get adjacent slots, but on a freshly
> booted machine, I was able to reproduce such large folios swap in, hence
> how I could reproduce the issue here.

OK, thanks for the clarification.

Yep, there's certainly a chance of swapping in a large folio,
but I suspect such attempts would rarely succeed, as this relies
on a contiguous set of pages happening to be swapped out in
sequence and getting contiguous swap slots. Meanwhile, we would
still pay the CPU overhead of trying.

So let's just go with the change below as a hotfix.

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..312d488d8214 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4903,6 +4903,9 @@ static unsigned long
thp_swapin_suitable_orders(struct swap_info_struct *si,
        pte_t *pte;
        int order;

+       if (!IS_ENABLED(CONFIG_THP_SWAP))
+               return 0;
+
        /*
         * If uffd is active for the vma we need per-page fault fidelity to
         * maintain the uffd semantics.

Thanks,
Barry

