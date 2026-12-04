Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F228606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y2eRSNYA
Received: by kanga.kvack.org (Postfix)
	id 4A6906B05B2; Thu,  3 Dec 2026 22:09:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 457296B05B3; Thu,  3 Dec 2026 22:09:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31EC36B05B4; Thu,  3 Dec 2026 22:09:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0D4476B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:09:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 02D931A0244
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:09:35 +0000 (UTC)
X-FDA: 85504820352.05.6BDA494
Received: from mta1.migadu.com (out-81.mta1.migadu.com [95.215.58.81])
	by imf19.hostedemail.com (Postfix) with ESMTP id BC1481A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:09:33 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y2eRSNYA;
	spf=pass (imf19.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.81 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796353774;
	b=AdaWSvhitqXAoUP8AcKTXJEp+9fF7i0vG3hvA5DZYrdNIQ2c3j3LfzdPvL5miWDAsE9UG2
	m7ArFXsrvI6rrQcKZ92Xqw+VqDUcRDqF5CNr/jhpyndPc3EmcsnwWl3QBZo7a64V2RSRbp
	4xUEcmRR27Lnuj9wFwAgu2c3aJce+XU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796353774;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=chXcGVg7OIbCkbwkzBWiSfXxYiHYwL3si7u42P6SITM=;
	b=OzKYqi9wJcE6fsQLSdoOkqiIkqGU7/PGlaFGL9oFMiCAwZcnDsxiZUZq5Y0nDug0DAOORO
	dSHyNyJgQMqPskwI2Hdhqaveap4/hdgKWf8xT4Hp/1suQelr8253xtiircPUPwMb86H4Tu
	9qRkA92eXFhpRc3jH2TNu8k/aAo/nKY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Y2eRSNYA;
	spf=pass (imf19.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.81 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WFIaRxyY4MPyj6z/HclbT6a4lBAvwrMO9Hm2EtG8TgI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796353772; v=1; x=1796958572;
 b=Y2eRSNYAiXHU/tNesSR4aQGnYvwoqbF42ZIauRPQzXhWuAbKvY+51gCxsIpVZQuzXWL71Q+w
 x5oo0JibojyqgQl843dt447YOccH551tKtv6rnRUqj+SNr5AGl99K3xFenpbZaXo35R+hwOKOgT
 bI3vH6Nz0OFYwDqYbjDZJxvY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 6b20903da0a6cc25;
	Fri, 04 Dec 2026 03:09:31 +0000
X-Mizu-Trace-ID: 6b20903da0a6cc25
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: Felix.Kuehling@amd.com,
	James.Bottomley@HansenPartnership.com,
	airlied@redhat.com,
	akpm@linux-foundation.org,
	alex.sierra@amd.com,
	alex@shazbot.org,
	apopple@nvidia.com,
	ast@kernel.org,
	axelrasmussen@google.com,
	balbirs@nvidia.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bigeasy@linutronix.de,
	byungchul@sk.com,
	chengming.zhou@linux.dev,
	cl@gentwo.org,
	clrkwllms@kernel.org,
	dave.jiang@intel.com,
	dave@stgolabs.net,
	dev.jain@arm.com,
	djbw@kernel.org,
	gorcunov@gmail.com,
	gourry@gourry.net,
	hagen@jauu.net,
	hao.li@linux.dev,
	harry@kernel.org,
	hughd@google.com,
	jack@suse.cz,
	jannh@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	joshua.hahnjy@gmail.com,
	kas@kernel.org,
	kasong@tencent.com,
	kraxel@redhat.com,
	lance.yang@linux.dev,
	liam@infradead.org,
	linmiaohe@huawei.com,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	ljs@kernel.org,
	manfred@colorfullife.com,
	mason@kernel.org,
	matthew.brost@intel.com,
	mgorman@suse.de,
	mhocko@suse.com,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	osalvador@suse.de,
	peterx@redhat.com,
	qi.zheng@linux.dev,
	rakie.kim@sk.com,
	riel@surriel.com,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	rostedt@goodmis.org,
	rppt@kernel.org,
	ryan.roberts@arm.com,
	shakeel.butt@linux.dev,
	shivankg@amd.com,
	shy828301@gmail.com,
	sj@kernel.org,
	song@kernel.org,
	stable@vger.kernel.org,
	stevensd@chromium.org,
	surenb@google.com,
	usama.arif@linux.dev,
	vbabka@kernel.org,
	vivek.kasireddy@intel.com,
	wangkefeng.wang@huawei.com,
	weixugc@google.com,
	willy@infradead.org,
	xu.xin@linux.dev,
	ying.huang@linux.alibaba.com,
	yuanchu@google.com,
	ziy@nvidia.com,
	zokeefe@google.com
Subject: Re: [PATCH 26/32] mm/ksm: look up the folio again in cmp_and_merge_page()
Date: Fri,  4 Dec 2026 11:08:54 +0800
Message-Id: <20261204030854.515947-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: BC1481A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: syfctgtfxmwwywqpxrs8cguumym4ynmw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796353773-826405
X-HE-Meta: U2FsdGVkX1/swBXebQNTLU2L1E/iL44gzo27mrI4hvkYZ3OD3skBobeDYbrmw16ffLwvoLcHV6Svu89pCvKHxQz3G+tTo/G27pxk84FB0nkndS7TnXSB1kvii0bllIXcd+sHzlSzX0jxkiUiVUeU0rmVDvZx7MHDBo4saj0kaExG0YAk4XZqG+hemNBxDOa9HqGe7lRGCDLPzK9Of4GHF2Cmy5AJI0DjShy/tegyihmPscvYxjVac5r5oyyaqlqfVjxZ+7cP5ZvHb9Z7CTRu05uKmRDUClEwp1n1gn8Fr1SodKSQD/4MLC41YGaVbe0NGfb2nv6o6ERv56bVSJfF2zBW/9ZzyGetDoadHqdsqiePXQ0GPkaAQZzxF1no+UPlkWt75bT3OcBWVveXjOwidFxnVIDK6GwgTLTDoltKI+baiEmJbUclBRiHLLHDKj/5np3lKruCo9M45KwUklJSRBwOTdCz1tcWzZ6foRUjpC72XdkwgvFKH+o7pteeHFWmJmZLtpo7Pwm082oFrv2sHfSTOQ76/YQO1o6rP+NPHf58jRvDpFJeKzk1J2gBrIQXNCHHRykyRnHQ+9M0mnM+aNGRI35GzwPxj4344IKGJIHajnLHAB4wVsRuoZ1X7N4qott2n6rSHSl2ls6/t+xQrudfSDinKSYEMKpR+GGYyNzDisXwBXc3rET16BWFNDT98zTw4kJPsY84HyiJfM/0TqnuJ08RJeBQlMhjvb/KLjE2W0tSUuDux1Os86XGOSnRGurRA712jsV313oxwTNqqjJSbEFwpYQTjR5YuoJZeB3WJ7JY66Hrf3PAlr8rVB7KtPN0Ep2bYPqJqtZ/sPjaZmLTl6DPR65ECHeDN/d2VrC5vflXoD+UJ/wHHyz059y5NkXD9A8nrsjYGHyDdhUaUJessxJ4nyILQK28RXnTJlk3FdAt8tqa9ijX4qTvPZJacuzZuWpAn6F0+LarCEh
 zQnISDgE
 8GLDKZOpwUtCLGa7hLPKvyUS192lZ6BeqSqXcuSp0qq0XQb5CYK/Gck6zjG0BnyXDaiWo6FUX/TJvJDf1ML18QRA4YKkdIyq7FKkrzwKLCsp+BpbcFvLZBrdSRjwpjdCCV68xZA0YkFTe9HUJvH7U7XQzDSPWKjNQpHZ/q5BJRJ2tdBY5f1j9YqKI4gqbwkIeRDycHXbASlmCKzZfNcZyGF8+/jF5X2f1Pv0RO2dNUZc0p+JQSByI7ycOle8SNQ+RqbVorCeardNL243dcwHQZiqgByZlet5Ydb8OQoz9baXLR/lNF68XrEjQh+97f7J1JAv3771C4PlLgpnY1AKALlv6TMduhoGsDsneG9D4KtOtUOk0+FYZef9tWLb0Tpg9OfjbgAA/ZdgEKRIm0Hb8W5PqATEa9m9uRCIxQvRWh02DPOfgrBhOOcfx6l2V2lSIpRrEaOQw0Voj7YU2xn7Um+h3/JTNJhWVWFOQvqpYwSJLbdTc1AaD2ss/PouxgHqH7zSHYo8IvX4c+rTDBKPY2laYfreUL2/xf2w4CvNA1BQiVg/Pg5eTKsg5Pit1cYTbjVkEcp6o80gAI+Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Chris Mason <mason@kernel.org>
> 
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
> 
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").
> 
> Consequently, we can end up locking a folio we hold no reference on and
> never unlocking it, but unlocking another folio that someone else might
> have locked instead.
> 
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
> 
> This has medium urgency, as ksmd can leave a folio locked.
> 
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/ksm.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index 444bb7bb62cfe..90cc83275764d 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -2361,6 +2361,8 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>  
>  		kfolio = try_to_merge_two_pages(rmap_item, page,
>  						tree_rmap_item, tree_page);
> +		/* We might have split the folio. */
> +		folio = page_folio(page);
>  		tree_folio = page_folio(tree_page);
>  		/*
>  		 * If both pages we tried to merge belong to the same (large)
> 
> -- 
> 2.56.1
> 

Simple enough, and make sense.

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

