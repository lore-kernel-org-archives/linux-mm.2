Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBDFC606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tKQb5HOB
Received: by kanga.kvack.org (Postfix)
	id BD8946B05BA; Thu,  3 Dec 2026 15:14:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BADB86B05BB; Thu,  3 Dec 2026 15:14:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC5816B05C2; Thu,  3 Dec 2026 15:14:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4049E6B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:22 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BAB83120122
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:14:21 +0000 (UTC)
X-FDA: 85503773922.02.A0150A4
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	by imf26.hostedemail.com (Postfix) with ESMTP id BD744140004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:14:19 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tKQb5HOB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.209 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796328860;
	b=zit+6GbZrN6nvlipHurB72JU6I0UY1Y42yEYYegVdxVg/2rktWDwGv4lYEKMHOR0mWX2Qq
	er6+wngxOLUqlwB6UHkw3/FqwytDFU9TIUhMIjojDAY852qhjK51RkPQBM613BhNQgntUg
	th2hGtnOYAzBF4+YvQRKX8VgHbFO9ww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328860;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HaaAT6PRhVvhnOODxHv+E4fiM2Cqijy3MUFuTHSCB/o=;
	b=pUqLitJslgk53yOlZkrTv7sJg5IeWNsdNU0mLNubKLn+x4JSKBQvFnCNIq92gV3StSmyQJ
	eusOKAn8NkP/+xk8EWAEsSNhwVt/tBZFvpC9QzkeHJXF5h6i6uRNF4nQ9LWlUuQKbJWkWx
	atS3y5wFzZ0TSJiMgJgvtkAy1jWikCQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tKQb5HOB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.209 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1xmvzHlJIegbkcNtwDmWz14gJaVHLdB7rZ6o1ujONN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796328858; v=1; x=1796933658;
 b=tKQb5HOBiOG45kkZU3MzPx29gxyp6F23aEe5sgkoStOTRkqOAttvmQHHZx2YKEZYLvQyxf/9
 qmRG1sHWOqlo8+e09tgeqWTTTPmGSLAdmkJ5iyBqlMmFUL3wypkN7DmKO4EvirXOFkwK+QFBttm
 XjdIG+Am4pQXtyFXIGnI2IqQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fdcbf8bc30bf777d;
	Thu, 03 Dec 2026 20:14:17 +0000
X-Mizu-Trace-ID: fdcbf8bc30bf777d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 12:14:12 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axHNXbFRzigP0e5I@linux.dev>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
X-Stat-Signature: 6dmsdmbkec5fgs1q8hwa3r9cpqibwokx
X-Rspamd-Queue-Id: BD744140004
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796328859-749807
X-HE-Meta: U2FsdGVkX19PVGFnbQUWtZUnPBwVfFwkpY3CrIpKjpnNNI6Rn/aJN2083pJXzruHyA++EUpbCr5yL7m4cbFMjEVus68efR8jnf8vNGeq5UBo5D6pgZ30ZZ4drZyIQoiYO1W1ByznXpfBkhSKj5lqsVIpn6mcGvAQfuEnkTjFljeWQj2uPGVG+CDDEza37OJhaxmlBffx70FznT8H1leslow5lDkDfbY40V7WvdlrhHiDQWmMKEAd9zfdvJuaGg9W4yd0jFeQmp3Cl97cWIHjv/gHwkUz+b+P3tjPWmq2waMzFD5ggjkkRdw9s4ZuJVLW2my2aamyB2oWwlj0ngZrqJWKrn8X5KrJsMWNMGppjgN6C3X2k2Q4jTTfub7L03Hutx4V0Gyy6faCsR3p79dWHzcu1mfwRJo6yzS8PoX5sDfKzfP8HHG4zghqW6dUS0qCtedlg6g50qkNTqv87G2A+ykDkZduRbfpqxgdOPEAO9LFX1hGVZvPUpfJPeNjp5h/GZBUl9RSnEvbr7UJcf42Gx9wIcPfMgqhdoCX1a4VfBJpEBg9/koN06yrEZAMNm8YldV0HShojerEDV2XOT5/sraJRZHZp9fAUDovlyvBRbYYQSOSCgQUGGI8DGkPugQF6KkR625TTKjNvzNQox4dZnpiDdz9S4hh4aXtvcJEqnOXLrw9Q0zNouHmtAVCNP5trjs3hatGG8iTPNGRK9sj3/Cw8jARQA7JKeBENiJXKUcK0rt5dsCaAIcVr/wLRdcx/61ak1hss04tH4xT8S4sB26NHkAeia03ifXp8G3Tg6zrircQ/9edTreeFT0mKSqT8BLJylv2uZvkQbzGt0vhqfi4hbI2mCDtXn4KJbQnpz1DDc3s48CQriFRNoy89nXmCTghdO6CEDzmM0ApJwuAn4ApEL5Hl1+lb78Ik7nm/qRrQyaq99Dy0bKDQtwZtG2f4bjLUw5QQq93/j8jm7b
 +ZZfV7sN
 h5JOYMEPb0ca2ESwDSZ3OjuXNfCUTim1cFAzFCsq0uL13TwQgpQf1UvhPI2Scil1ayz0BQ1VlwGKsFKABadZ9qJ1w3yjmjQsU3aEBkYu2KyO2oaTJy68ZH/8BzskWvonBqTG1asqmuQ8qq8wNMzKHxXgrWZszYJWVDOWq0/eVN1mm+5UA8EndkDmlzZHIYx2mIu5CErf7A5Fp8U+Nxm6nFi5TjfKFMTQsCcMGASnOjNU9vGot8mp9az/qeIZo6+dGhZkHsmvXtcweUDjKKFKD5G18aEEHtcuHwC78Je8t0FAayaVGQ40qU+ColjHGsTtQK0+nUFIYpER6zyK8iexPSV8IOGtdKaYInmp35mA5SH1zpkpMO34WchvzIcVBH9HFbnxp+RGhrpKdvO99Xq196jY9TW6kodxcqKL+d/u9cYjMK7U5OSkSJ6XebUe79D9wEdSjBWbji0W3hmvuLltmLQE8WoSfVKUvEhss33HU7JCvs89NMktKZtZqI/CYyMVzq9XoXkW8+4mGZRhIk35LNkefVjDqiLxs6fuW2drtawy+5w5rJW/clVdBQiQFBUgHyRPcdVFwkvD0jJdxodOTVE9v8uWuGvh6Sns/8ynYlClVsD3jhj38el899SiW4pydyoj7qfc7HOTp8PE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:58:54PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 460 series touched the memcg entry, drawing 1,669
> replies (277 series, 911 replies over the past 6 months).
> 
> Roman Gushchin - 16 replies, 4 over the past 6 months.
> 
> Remove them as a maintainer.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5bc0167f1a48..77db5c2913fe 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6863,7 +6863,6 @@ F:	kernel/cgroup/dmem.c
>  CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)
>  M:	Johannes Weiner <hannes@cmpxchg.org>
>  M:	Michal Hocko <mhocko@kernel.org>
> -M:	Roman Gushchin <roman.gushchin@linux.dev>

Please drop this patch as Roman will continue to help in maintaining memcg.

>  M:	Shakeel Butt <shakeel.butt@linux.dev>
>  R:	Muchun Song <muchun.song@linux.dev>
>  L:	cgroups@vger.kernel.org
> 
> -- 
> 2.56.1
> 

