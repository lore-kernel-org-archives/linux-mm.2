Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E166606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 16:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAwNNFc6
Received: by kanga.kvack.org (Postfix)
	id 5019E6B05B0; Thu, 24 Dec 2026 11:23:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B2496B05B2; Thu, 24 Dec 2026 11:23:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C81E6B05B3; Thu, 24 Dec 2026 11:23:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1B2166B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:23:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9635D160B56
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:23:13 +0000 (UTC)
X-FDA: 85579396266.10.6B3633C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 07EB44000E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:23:11 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kAwNNFc6;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798129392;
	b=2kRO+sSWcHP9Iqe8U1RHAdUnjdDTZjc2sdx0si5h5Gqp7BVuXpw8FhSEP2YtjqD6BcakT0
	lt/bE5Wr42gHjOt7i9Ss8/6B2x6znvXKCfClMIZ0lOtJAQM2201cMesJ8erJ72NXk7A+zI
	OvI8JdW+NPgw/LMf2mmCPe1TkXk9sCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798129392;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FkiHhNzOR8ATHgrplPvxJ4eRcUasAINC5QPiOCYfjLA=;
	b=wkiTBGBmamjcMJYV/QSeAbvlxhP4k5P1eq71l2hps6IJafzuVM9a3rGp4kJ7OgqOnEB7vB
	9v7Q/jFxK6UEhLyLsay4Y5hIWGc/PFh9pBMkX0EVqDktBMHmtxd4YXFD7fe6kN/IDfw/hD
	ZozG+PlR78PorMEY3aMpaKwGxX6hb0c=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kAwNNFc6;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 499DB60CB1;
	Thu, 24 Dec 2026 16:23:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DA71F000D9;
	Thu, 24 Dec 2026 16:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129391;
	bh=FkiHhNzOR8ATHgrplPvxJ4eRcUasAINC5QPiOCYfjLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kAwNNFc60BMXBqeMCBaV37D1mCTcJVV/TwOli1irPEVGzVZLJlYLJb8t8rsUAKmOu
	 Q4dc70unGdg/5lohpZmZPZyPTAPvFmUWD1elTA05v1MM9WuNJZvhYS72yQVY8jWzNv
	 HWTpeUGXt9F/WxpT0zxgE0kyMAKfsg+jahoCBHTj9sRUU2B6OjU5eXaZ8K1DITeokd
	 fi6Dk6+zbfdw6sgQPEBSgMB8OtMr8rcP80ehACZreNC4NkIaB16bQMCl3Lx2QHVNeh
	 +vFEtsuvHVvkAIaO9zOOgWkSrV3k+DcIL57EYwrjDqtIRKODa/qaM17LA5L5uOO3W1
	 4Yr0bWZGMtDxw==
Date: Thu, 24 Dec 2026 16:23:05 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
Message-ID: <ay1GwWQbBvDJjTSO@gremlin>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
 <1e82acdf-63fc-43ce-b57e-ba9022a0b9a3@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1e82acdf-63fc-43ce-b57e-ba9022a0b9a3@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 07EB44000E
X-Rspam-User:
X-Stat-Signature: bb4unuqrdenctqnxuhu46chq3yziu18q
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798129391-704093
X-HE-Meta: U2FsdGVkX19STOv1BNnA10VQl+xspPEx7Lf/RzXQOg1DmtfPTfJqmKebIswlImsGjdR1dqrFCOu7xzuPoI5DkXua4QqOYXKEhtavb/rD1fsPmgqAqJvlMfz3/7P8I4AEABjFoYwJTMg2w6q6ZLj3UTNOO0+RSfXrsW+YPglPxnc2fhMAdiyC2RNcBLrSANFP5CH0nlFY0JhYBXG4RvAwWFu/6AHCgM+YhrSOV7wj6H6HwnF3ndQpC7pIOcLilOQjydUS8neoTLCH9pyQViBpP5kRAtYFQKPZTpcSBm0xAAsVy9vtzTWo5HXWODh0em5nG4BWXYQfG2Zg0k61FSD4qWoQPquvP2pyOZm50sAnVSeNlxWt6j4R/bb4DUubWRtVxq/0wbQgCeMwB0yI8hqWbovkWrVIg5GMuAFeNkL6fwKsK/aXIZWo7YNiat/lCfl6Wt6mgzTPWhG7dayrLLJu5cL44/iD7txPRnVRJJyll6JxkCb7uaeQ4KwcXvkS9NLv4kh0ZSUC52P9fjaHsmzIQ29kVwsEC3/dstHmdHX1iIhJzoiVXQrx0tW480m8viy8RekGK1sIoc9D9ywvOkiMu02mvTmWnE+9GBGWw0B2kcdiW7fNXzgeMwYSBbjUcymcsnVlhnq1tq9PEqorIZmR9onv6z6aVIKKxd9fzgPXpldcHJfmriJ33APEdTQYA/uCo0lDVIBL0h4M80gJBwEQi3Xv/SiNyZNi9U4r6stcY2Zv1mYF70vWtu/Sr/LgF3vZZq3dY6BedDmnuuko35EGnCyHmpsE7TPayaGdIorx954r4O+Aed61EAYEIbZX3V0PnEFpmjh/OGdlJjRLcWwdO1NvOpNUdi3R2dt3pH8jNRDCNTcTeI9zdwWLrfLmoHcL/wr2rMcBhLmhy/iPhtTwnXkL587FJ6yhk8yfFIw68+TcL3MxOdsBUKIOkNq5LcZ9RSOythKFsOZdyuANRH7
 Uc52zf4p
 l+D5Yv6Xmi9rSYGXCmC4w5uAqwvLcGxxvCsNuHiabEEg+AJpaERNVtsGER8CKSZLOA8kx0GAt+ndbyU4RvXfNDkMC9+Us9fkGy7/yhleDDtzBEzbPCs7YuFp6izbXjbbIU21D/x4xwTolmQfBLcNKqppOo0j5MJE70Q+lzsj+VC5ek1fplY0Pm7ZGfdEGk36vT3j//h9pqcY1Ls8y3m8PY3wiv0Tpkx7B8k0RBDVrkd6MWYf6utDJNH6Yuj2pTbh+em2BrsGrR1OSx1QgocAKwiFsaaqaRsXHZrjK6oUCSq/f/9Y0RRCRMsGFbgFSLokntDm2UfqTJdAwC29XDy5TqOGNuCrVW1a9i1gUYTF5UrXJsKUcDwrJ2tRnT1dxDiPBqyxjtfjKUkNJ9NEc+q/DWdeh4mnIA6tUEJ+sBl2nmUHF0s1157pWiaYHIDeJMXa2HqVxwUhNomAA87BfaISWE2hB7QDVRuiHLIw3WAIrSxFy3Xq0vdTFr4c/aPNcsBWxBJdkjXt6Fb7pxfvhgMnKMN752hw/DZgku+OReX7DB8wTkVX26neVAgDhj+BKxUOrVTwN9s2nI1Fee8v4Zn2IoYDEYQMtpUbZa7DaR6kSQqNeM01DtjHJkSa8WZTwwYtnF5PNYrOzkljsVfH55+Q5Yz0HUA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:31:02PM +0100, David Hildenbrand (Arm) wrote:
> On 12/15/26 17:46, Lorenzo Stoakes (ARM) wrote:
> > A swapped out large shmem folio is stored in the page cache as a single
> > multi-index entry, which however contains the swap entry of its first page
> > only.
> >
> > mincore_page() as a result incorrectly looks up this entry for every page
> > in the folio's range and checks the swap cache for the first entry only,
> > thus misreporting residency.
> >
> > This is an issue as the swap cache may contain only some of the folio's
> > pages if it is partially swapped in.
> >
> > For instance, madvise(..., MADV_WILLNEED) could read in only the first page
> > of a folio, after which mincore() reports the entire range as resident.
> >
> > Fix this by introducing shmem_swap_entry() and using it in mincore_page().
> >
> > This function looks up the entry and its order under the i_pages lock and
> > offsets the swap entry to that of the page at the specified index.
> >
> > While here, de-duplicate shmem swap sub-entry lookup with
> > shmem_swapin_folio() in shmem_swap_sub_entry().
> >
> > Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> > Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Rik van Riel <riel@surriel.com>
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> > v2:
> > * Factored out a helper for offsetting into a large swap entry and used it in
> >   shmem_swapin_folio(), as per Baolin.
> > * Collected Rik's Reviewed-by, thanks.
> >
> > v1:
> > https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> > ---
> >  include/linux/shmem_fs.h |  1 +
> >  mm/mincore.c             |  5 +++-
> >  mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----
>
> This is ... mostly shmem.
>
> So I will take this through core.git ... once we approach the new year :)

Ah OK, was wondering if it made sense to take through the VMA tree, but
yeah... that diffstat answers the question I think :)

--
Cheers, Lorenzo

