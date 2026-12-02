Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D8C5606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IF4AVc0t
Received: by kanga.kvack.org (Postfix)
	id EE00E6B0644; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E900A6B0646; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D58386B065B; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5A12B6B0644
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E1F141203A1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:18:24 +0000 (UTC)
X-FDA: 85499399328.21.18AFC96
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	by imf13.hostedemail.com (Postfix) with ESMTP id AB9D52000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:18:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IF4AVc0t;
	spf=pass (imf13.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.118 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224703;
	b=cG+wTvm8UsVGfdMiweqc5K79XPKVwxye4NlNWlwFv/zhTcOUQhlZWiOl4NHHnL3HJNaz5N
	wTAPUVP/LtYclegV6t4LMxWhGwxL8AiG7SgITZEklOlA1a2UWDRHCsawFLKrcQkO2FPo73
	lqpxANYKRZohfxMzRlaRNVw/RmtyEIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OIzYVyu3fT38/MS4wgkLZCv6NV1TAVDf1zY0S3bCfO8=;
	b=LZNKZShhuSJ/9wHlYXirH+hgUmP4jJIuc4LL+3wdGOLE99EyFPiT7BfIWZj0Wflkngj5ig
	2sJkGQCYGgZb2ELzZXhwL8QZ7WEN5e0f6mwATxfuUaLu9Grr13N+9w1CL8d7UdvDquO04Q
	3ev4tQE3ULFEfwr1ilBgZ9lpYCl4nNU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IF4AVc0t;
	spf=pass (imf13.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.118 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TaLHwD897dOPCUI1BvjYSSJChAIlq+geNDN9D6E6VSs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796224701; v=1; x=1796829501;
 b=IF4AVc0tse2CISZY3OcsVqg6dGxE01NAhl97Xkjq5EcBp9t+Ys/zZOS/9RVF4ndWABpdMWkD
 U7I9TAHMa4BladgkG4/IKeQGOOL26fVya3CHafZaATyr/FRVU79p6/GXtEnGKHyVlQaQTQaSYZq
 HeUIh4IqDmSRbbQFk31UFIXQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id a092f3998d600fee;
	Wed, 02 Dec 2026 15:18:20 +0000
X-Mizu-Trace-ID: a092f3998d600fee
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio migration
Date: Wed,  2 Dec 2026 07:18:12 -0800
Message-ID: <20261202151813.167220-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <3f646827-97e8-4b18-93cb-901c57158560@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: AB9D52000D
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jtrbrab1o9m9hgkesfcbrcfz8f113899
X-HE-Tag: 1796224702-254337
X-HE-Meta: U2FsdGVkX1/GfwDBfRjxC0S/WXKz4oAZX6Kie7H6PSqkDug2D8fJS7wjeLs+vR/zFtQGsGrWounJ940Hp/PCyoox603tEpHEl4SSm7cHusuChY8RU+9sf6h42b+jMtVkkX9sHwi5cwwNXe0stGBuLqmZPvT20oJPiyPgOkkrIz8M7cWeCdX2GQVDMGokUrUiBbTtPoBOzAgsoyUhfmVpMmgDIdj9W/vQfL68QnE1ofSyxpJZTU+DweY/R7ikqwJ+7su9RcXbn6jvZnNXywwDacto+fWhif3Jm1O2ZaYXwrYcDGpIUGBzFCXpX989fj7iMy/r2lnP8DghJynlHTQpc+MgQdLs0OyaTQZH22oDr+Ster51ZcybYynz16gpm2A+6bCNd+ob4myJKvFu0HIhbvpJaW1Z0gmQ8bWWSf8TQNZtSuIuWUPbWJvjCiQ6a/GkKC/mUZgUYweOjdvV9JbcKhqOY4LWYn2dPTsKNeHTIfBm4Bbun3/P4PVX95Zsw3vob+zumiocdP13aJPQCOLH2g3HeHQYvF85yS+8e7v02jZHiC8Kst43YcZMFGVl+QZXspJcJD/+6nSd95bmKhrwuO1T3NzKeXxzurcTbI4KHqG2Wz8X+z+wKdyXeFdeAb/v1n1YebgqycvGarK9XMA5uDgJhCB7C11enbA3Rxyf0ohjX9ytBuOt3VBxKdilstqNO2k+uP7e5BGmKDJC2RUDw2GaUgREajMF17qZ6MlbWx51rOKlyi3XQIbhVIAT3CUNKWNaqobd3u2j1GhxVg2PVe5hFWZFPP0OQuuFJ6D6sQiWkVTqdGhG3stayAy6BOrlQnX/CO3Ecw6yRVVdFW0xliIagTh6jwkj7SJ1QnzytnpFkRp7qyd09HvzybZAnF/xokcoXyYq+eg2el2/+b6rz5vaMlbBGDtWpqSqRVr7ZaGcc/+1U7zfL5E9RIjW0dYgEMSqb/snUoHYKlXrEdC
 SHSwjH43
 c6rGPhNZlWvXZJ5eEUBNMaLd9vX/2K1/XZqVzo5675vre6FTvQZfC4fzSNlPb8Pr/WoUmjTQfDO0hWw5m9sEQH0ahTt6G/YcNHyM7scEiJ5l95OrlXyDMtvQIhMIqncIHlM9l59+grcjsO0QHjVynI44El9UO4ARqJ367zzf0uoixhvq4dFgJuR/KCI/D98R/xJ9uk690U1IMpj1glFBPp18yHfhKq+B1d84+Ab1Rd44xQKRzFqGZElvSwFbmwHUiwD63P2JzK39kZyTg7AeDovl/AycRzIu1LwRjuN9PwBIRh3H38iJKXHmIYh9smoXcMWmevwY3koE351rIe3L+ArVJdIEcLb4XRL8lzX3TWueNDnLk/49fEc4GuCEJLgYlhJzfA2r1lz31AQSCtztLNlJSoC27qRqYHbBIZF/22mLGsPHlTlV+mGMO7LoQpMmmy+rsA9viw8NLQU0SflelogyRurQSmrAc8HoIILEjOOYjhoRl/KZXqmo7gq3tJhNZeEznOnIcE4qiEodL7JyDHu38a4J1vNCQMvgyhCdxGRq5i8+WO3M4GjmRVB3Y9ZWvdlibzfGtB+Opg9w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 16:08:05 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> On 12/2/26 15:24, Usama Arif wrote:
> > Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
> > migrated dirty dropbehind folio is cleaned without decrementing
> > WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
> > kick asks the flusher for that many more pages. Copy the flag along with
> > PG_dirty, before the new folio becomes visible.
> > 
> > With RWF_DONTCACHE writes and compaction running for five minutes, 1313
> > to 1709 pages leaked, all of them migrated.
> > 
> > Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Usama Arif <usama.arif@linux.dev>
> > ---
> >  mm/migrate.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/mm/migrate.c b/mm/migrate.c
> > index 96b66a272379f9..81a8e46778610f 100644
> > --- a/mm/migrate.c
> > +++ b/mm/migrate.c
> > @@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_space *mapping,
> >  		folio_clear_dirty(folio);
> >  		folio_set_dirty(newfolio);
> >  	}
> > +	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind */
> > +	if (folio_test_dropbehind(folio))
> > +		folio_set_dropbehind(newfolio);
> 
> I think I assigned Jan a Sashiko report about this yesterday :)
> 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I assume I can pick this independent of the other ones (this through my tree,
> the other stuff through Andrews tree)?

Thanks for the review!

Yes, the 3 fixes are independent of each other. They should go in before
patch 4 though, as patch 4 makes it more likely to hit these bugs.

> 
> -- 
> Cheers,
> 
> David
> 

