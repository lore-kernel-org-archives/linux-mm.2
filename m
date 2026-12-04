Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B29D606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVQAdpm5
Received: by kanga.kvack.org (Postfix)
	id D570C6B00EF; Thu,  3 Dec 2026 21:00:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D081C6B05B1; Thu,  3 Dec 2026 21:00:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF6696B05BC; Thu,  3 Dec 2026 21:00:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 992B56B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:00:38 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 13E02A7874
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:00:38 +0000 (UTC)
X-FDA: 85504646556.01.D3BD7B6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 16998C0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:00:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QVQAdpm5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796349636;
	b=I+PFIuLGBozAPKZx5+NMDxwjfqFPz/pAXZhhCtdhN8Jx0vm+/Wr7qlG6hktojBS+5jm/as
	pMFgIoZIm9ofZhwkoU+ivk/fh0PS+UIsEKDUOWlzESi+dr1z8Po193zW2KjbC/Toa3kWN0
	OQYX5PDN9Ye5jmVei957gjhf4LodUg4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796349636;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qYwl2mr2pAK6QpBxjudBvpyae9OrdpYV7OkoAl16Mds=;
	b=LGK6CRZChOC5FO1FmHLdY15LrwfQzu7npO9M4w3+iw/ZUMFuZdIx6ticr42jCBgI6Kh/RG
	GuAvLIMmyXAk9JIFWsohJYE4axI6yTFO41uQPCFOnV3Z+8rPNJbst5Zk0Bq+AP7qDzob5O
	f5vBXHjKI1zTZswi/1wpdjp5TJSU8bo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QVQAdpm5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 574CC439B0;
	Fri,  4 Dec 2026 02:00:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F00A1F00897;
	Fri,  4 Dec 2026 02:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349635;
	bh=qYwl2mr2pAK6QpBxjudBvpyae9OrdpYV7OkoAl16Mds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QVQAdpm5P4OCeRWYj30qZGy2rE1paPueXmpeGh+P3cxm8y3u+friwPFBk1jMV2vae
	 Awoga2s05ciOEh/APTnfg1eFAd3gFqvGB1zE3nUooaylFyq6fxZGPnmFQIsi5nA/Jt
	 lfoOAlcmlzr7q4vBGnRB+hLdYKvUcAqoT1cLnKhrwXrBVHiZOlFSuZTsiZcdAXtRJw
	 DNaJY3Cb6sRLHvLo6iKqi8dwzCkXw9bf9I4Knl39IC4cJ/Krz4PEOzRsG9pwFXNKQV
	 pUK8XqC8J6amaGjFmQo2J8ilIErcqAcmIPFSH1HCFp9L7bHsiH7TZlNlUAINjhRxJl
	 HmrDFbvk/yWzQ==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id B1129198003A;
	Thu,  3 Dec 2026 21:00:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 21:00:32 -0500
X-ME-Sender: <xms:vh4Sa81y5AFnQw3wZ84MuqAWaNR8zDCrQGaiTk305jZihcQ-nIrmHA>
    <xme:vh4Sa4bANkbvFzq6uqSFGt1LSE2MGe9gIcKOeM4OyUKhgQCEkw-d-THeEfZyD4OuM
    igUHdaFYqUk1vhNhprVEGzkVdb4xzhUSz1EMl9b2zoLYcM3crF5DZh_>
X-ME-Received: <xmr:vh4Sa5hh_2B9cRE8_96xULdSE5LTw1cniPHbEREbYPSPmZg4PELwvhy8H5A>
X-ME-Proxy-Cause: dmFkZTFsbohJn7jGzyOnNhnEZv1Pootlclk+2dgvVTk2bnosMvprUFMtduTXUxwgHbE/C/
    TV7JnF9Cl0MZqjyLq7GVgQBaqd19+y0mXOkg/8FW1jUf5SsEP9KTKPhPE+bmr8VOOdUaKZ
    vA1AB8zApLZaEruvrG6nUzLIl1eB63salpU3GlNclXRSJeWXh44d97gQPXo/kZZxl+7hcy
    Ldp6OXRPjT8kSosdm9bP4o+MCdyjlg1PHQlbmsmo5INWRwSB1mGKPT5uuRzWk9TuWRRfX7
    TcbuRLq8u+q8L7Ix1ws8UfkTIFfQRrvAeEa6PLmhKfND2RBBAYjggFIzXrYX8HQJzOIhbG
    csdoC3nlF/VZDNaRMtARvunIiC/cA+TmVjehlKOQXA0U+hUv5oGGkqEh9OPt0jcLhQ5irF
    RScHPmuhPIGs8FwJ0QtcHY2t0tZFZdbLHrthpVa5tAsafsso2i1ubCFXyp1Gg0B7KxJm8h
    ToON/Apusq/MrpiXs0G7kWTW3oLWkQJFmmwVG4RBuBmTYOfLss9HW0xxSXb5t4y0BVozDp
    8aOLN3whMQHWokoJVEVon2MCXHg0MoAZJshUNRZ1wvg6247pnpKEONkI9wnQ2Z8kHal1QA
    hDeH+D+41j9YHBMtoO4x09ltMwxLeYZtszvSe7p6P4FSGCUFeBxvPkmrP+Xw
X-ME-Proxy: <xmx:vh4Sa4jFRjHNugk4XOtdnros7wwufuF_Swuq_zamcDseE2AHUacjDA>
    <xmx:vh4Sa2DoH-AOvmg3a-yJdkF8W93JMEosEhEjQnF9rCVHUIpZCdBrcA>
    <xmx:vh4Saw_4SKxWPJrnQCGFfGIrYfcq5y_wTJJ1Dz7U8hewAbfGAFrDCQ>
    <xmx:vh4Sa_BbgW5Q_TKm2mm9ZWEKgfSjwKcnwIKOs75xdraGT1Y08_hzYA>
    <xmx:vh4SayscJj0kBs0q_vyT67GPo8IMJ3SmhnW8vFVbGqayV5G4Ut2EezCa>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:00:29 -0500 (EST)
Date: Thu, 3 Dec 2026 18:00:28 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Zi Yan <ziy@nvidia.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Dev Jain <dev.jain@arm.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
Message-ID: <axIeWvZRPpIrmbJY@shutemov.name>
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
 <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
 <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
 <DNB9FFSLL159.2Z1UJ6BMHJ5DB@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNB9FFSLL159.2Z1UJ6BMHJ5DB@nvidia.com>
X-Stat-Signature: 4rkp8awrimiyx5fxnog8juh5fi9tufef
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 16998C0009
X-HE-Tag: 1796349635-32213
X-HE-Meta: U2FsdGVkX1/o8d/WGdRj23IW4AdVuH3reqLMfIyqTLDOc+751rVqkzkt7oTVWua76C4R1Hq9rm+QqimCmC2n6hndT9xSqtWnRldlMY1WzFgIB2MSjnvRAeYFGSv0tMKAbNcIdAaT/hTli71ERT7jgqdBlBXnr0HZr9z4vXDFDXm8dN7K/JOVJN247k0EtXeOOuJOK5f7DVh7yi0pZ1hVuby3ovNXsk1+Qpl/IFL06hWac9d6FZwSD8b9l+tZZ6/TllTrLNHX7ohdPXgeP2Jxk1b8yFcnPgpMKydsGJ6guQVt9gAn3I1KjEPzU67lCjMG+0kvHN50HAZPDoGsEyXYlJXkj+67g5/eeGtrZ1nm5+Qgw+xO4pNEEFFUHu7JH6k3vnzl2Lf6pQmQ3G7n6SQTGykOvzBDlVsMDyoaNFkdRRPhqpcJ5XIoWZQDyXjP6k9SMrR9qaus+r/yLsQO2DGq/FYr6aCLNBoZNR8A6BQSvpSOxq1Xn7IaouWfS8TDx8oFXBfoj9D4dgoT1+Wk/XV/OFsln9e2evU4PM4t5iOVTxhYTkL+NUDaRnj0q6jpy3E4iN6zQ3eR2t6n0dHRong9ZshaCMUQ3k+5kxMrKMJWAHR2ykelJSw551drU/kdFUlFLrQd6KFkvFgp9oajYiAH5KH9UWr4XJ9jwPirTWvqYhnYOjlMpCWDy9jFg260c+w+oQk1PhLosBQboUQOfDvQzW3VlZFS3ouZGm+EigQi+9MGuZ8D22azK202ZNDFNbJZuWcALBoK2lF5KKcDZ8v/JxthzYe33q3K5ldboRdw2s3JTLHgYJ9ijy1zTXqGFmKddRyUH5tI6r/GnM6OYos++jx5f/g/4pbkVVTRZuAODofoNOIFKJ4sGeh6vM3dInHJtRF7b7FUy9g2C/DiKq4Zbt2pP2euDkMKle7FynzU6Ij0Y5/FQZ/wng5wsmnsKXkix2BEtMtZn6IODi/071S
 KbZcuaHn
 mxWstwLiaMBfpwRI+qf/26LR1tWswl745xxzVkwGp4Kga/Q0t9ojs2kZCNR1dPXFgvaRtnK0ZhKkF2ULk2W7OsqUHUZ+V6ndmYvD5hGUqEhLi/gUndp37F/jgziN5FcZKEUkVxnOY59Ju3lJfO7bZLsxa1PPdTGYkzzMr/6PIlIoPVzwJTnzkzTKU2LP9zqXuw4/c/aCUwsYPM8AgcVCNGmxt5hYiGf1PlDRyFfixvjTRLp1vHjXp8W/j3CPb0BSw3jTiGNS+ZSgYioUBEHSwwokeSydYLuG2V6tGaSjN2bq9q2WP7X+AgOuOex2gJj3b/IAQlHmv3wKZFmetoQErM6CTV3LCTQ1TXTg7Pq9VcsrTwYT521Lch/iEucIBjcZooQyCQDqgWsZgVyVjQ1l/bHvyZqV3MMZHFE+8cQeQwE2QN33gGzt0mkiCxNJSlR51wPOdi0LiSCOmrf25rMcs2q+oVnJnDBag4IktGrJp3zvWszql0UlqRej8gmXwOfLXlEf4CBnYjWbfKYuicwkgkLXEJ2bRW5rPTq8bmz2E4RhQ5Nysg1oaKNHv0cnb12M1ALKduGBSYhH1UgIqYOfr/EVqyy/mh+DLltLNoKtrQ25MLDqtS6tLQYZyo1GYhgWeM4B0KQrdTyEV5j4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:05:53PM -0500, Zi Yan wrote:
> On Thu Dec 3, 2026 at 6:03 AM EST, Vlastimil Babka (SUSE) wrote:
> > On 12/3/26 09:34, Dev Jain wrote:
> >> 
> >> 
> >> On 29/11/26 7:53 pm, Qi Wu wrote:
> >>> compaction_capture() filters CMA and isolated pages but not
> >>> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
> >>> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
> >>> nr_free_highatomic watermark accounting: a plain blocking allocation
> >>> can consume a page reserved for atomic allocations. HIGHATOMIC pages
> >>> reach the hook through PCP drains, which re-read the pageblock type
> >>> before calling __free_one_page().
> >>> 
> >>> The gap has existed since capture was introduced; commit 7e8756d7ad22
> >>> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
> >>> widened it by sending non-movable order-0 allocations through direct
> >>> compaction when defrag_mode is enabled.
> >>> 
> >>> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
> >>> and the allocation falls back to get_page_from_freelist(), where the
> >>> reserve checks apply.
> >>> 
> >>> Found and drafted with AI assistance (Qoder); build-tested only.
> >>> 
> >>> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
> >>> Cc: stable@vger.kernel.org
> >>> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
> >>> ---
> >> 
> >> I think the main bug is about policy: IIUC a non-highatomic request currently
> >> is able to take a highatomic page only via the PCP. Once we are in the
> >> zone a highatomic page can be taken only by highatomic request.
> >> 
> >> So with that in mind I think this patch is correct for its scope:
> >> 
> >> Reviewed-by: Dev Jain <dev.jain@arm.com>
> >> 
> >> But the bigger question is, compaction_capture() captures a page for an allocation,
> >> with no context as to who will consume that page. So for example with an
> >> ALLOC_NOFRAGMENT request, we could mix allocations in pageblocks.
> >> 
> >> So perhaps there should be a check after looking up capc->page, whether
> >> this is suitable for our allocation.
> 
> If the page is not suitable,  capc->page is freed? Or we hold the page
> until a suitable allocation comes up.
> 
> Probably we should put more info in capture_control, so
> compaction_capture() can make right decisions.

Right. With defrag_mode, unmovable and reclaimable requests capture each
other's pages, which the freelists would not give them under
ALLOC_NOFRAGMENT. Plain slab churn is enough to hit it.

The obvious fix is to pass alloc_flags in capture_control and reject such
pages in compaction_capture(). A rejected page just goes to the freelist.

See the patch below.

If it looks good, I can submit a proper patch.

diff --git a/mm/internal.h b/mm/internal.h
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -903,6 +903,7 @@ struct capture_control {
 	 * original allocation order so prep_new_page() is consistent.
 	 */
 	int order;
+	unsigned int alloc_flags;
 	struct page *page;
 };

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -735,6 +735,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	    is_migrate_isolate(migratetype))
 		return false;

+	/*
+	 * Under ALLOC_NOFRAGMENT the freelists give a request below
+	 * pageblock_order only its own migratetype, or a whole block to
+	 * claim. Do not hand out what they would refuse.
+	 */
+	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
+	    order < pageblock_order && migratetype != capc->migratetype)
+		return false;
+
 	/*
 	 * Do not let lower order allocations pollute a movable pageblock
 	 * unless compaction is also requesting movable pages.
@@ -4203,6 +4212,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 		.zone = NULL,
 		.migratetype = ac->migratetype,
 		.order = order,
+		.alloc_flags = alloc_flags,
 		.page = NULL,
 	};
 	int compact_order = ac->reclaim_compact_order;

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

