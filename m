Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DE06606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=RpwRXF5a
Received: by kanga.kvack.org (Postfix)
	id 4C9CD6B00EF; Mon, 14 Dec 2026 02:55:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47B5C6B05B2; Mon, 14 Dec 2026 02:55:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 342BB6B05B3; Mon, 14 Dec 2026 02:55:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0292D6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:55:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6C26014028D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:55:09 +0000 (UTC)
X-FDA: 85541827938.06.95A14C5
Received: from invmail4.hynix.com (exvmail4.skhynix.com [166.125.252.92])
	by imf11.hostedemail.com (Postfix) with ESMTP id B395F4000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:55:06 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=sk.com header.s=skhy1 header.b=RpwRXF5a;
	dmarc=pass (policy=none) header.from=sk.com;
	spf=pass (imf11.hostedemail.com: domain of byungchul@sk.com designates 166.125.252.92 as permitted sender) smtp.mailfrom=byungchul@sk.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797234907;
	b=JZRBCz8IgmjZHLqABz6/oGygh0twEkIkogpfrgF/AFhiKrQKBxlj6SLZQrAY3qlXLQ3Fcg
	FU6bXktz+v866ZO+tUV4uQsfYPUIorMDUzF9JgcytI35ulAC95YmGIEINpB4fatO9ItWB5
	MYStkazObsBcnwz/RCFtzwyXFlGVzL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797234907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dxbMy6LVypFMbdaq+zKEYjIBzrm+mG/cMsc5L5mD1W0=;
	b=F8Y9VScXqEl8DURVg2BmGySlp5KNLl7RuNJ4F/FX7kSSoAvw1WwAgETreFLkfX8N/OCTJJ
	d4WdD1x4urFaTE2jf0u0mVnzxu40SRWg2qq8buCfc3cqk2clee5x5SNqEGRBWg/lTMp1wA
	hKGSnuGvvr2+q5BDQPJlfvx7OW2Vp+8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=sk.com header.s=skhy1 header.b=RpwRXF5a;
	dmarc=pass (policy=none) header.from=sk.com;
	spf=pass (imf11.hostedemail.com: domain of byungchul@sk.com designates 166.125.252.92 as permitted sender) smtp.mailfrom=byungchul@sk.com
DKIM-Signature: v=1; a=rsa-sha256; d=sk.com; s=skhy1; c=relaxed/relaxed;
	q=dns/txt; i=@sk.com; t=1797234903; x=1799826903;
	h=From:Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dxbMy6LVypFMbdaq+zKEYjIBzrm+mG/cMsc5L5mD1W0=;
	b=RpwRXF5a8gvpnO/E1tAlrpS5UKz/4qVxJEDi8qqATVG3KXyOFjgIm0lYdfIMkVZK
	rR17G0iS7h62m1MIpC9PYrZz91QPOWjzXX90PcCkpchLu9XQGXCjsnZUSSQJUTt8
	vE/cL3FxAjRLHFbSSrSqxGG40+cHH/Moa+kGy8PpWz9rMjBA1d7KY6m72Bs8GoXC
	F3oLygck06cjvBYsGAlHlQoowqbwoCOFDnrVo6XbTCSup2idcrC9mfSMo5pXespq
	R8VP5/QB5/+xaEmaH/G2v4r7sQA5uZ8xjsYA9C8712IewPZ6LU56iv7DXjfpO+tY
	qt/zbaNPlNubMkowKXb8Rg==;
X-AuditID: a67dfc5b-403ff70000009fae-c7-6b1fa0d728b1
Date: Mon, 14 Dec 2026 16:55:02 +0900
From: Byungchul Park <byungchul@sk.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel_team@skhynix.com
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
Message-ID: <20261214075502.GA21347@system.software.com>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-Brightmail-Tracker: H4sIAAAAAAAAA02SX0yTZxjF837/3q9Nm73rcLzIJq7GzLCpOLx45gzZlmz7lmXJFrzSC22k
	kVJoXREUtwUmS4GiILgN6QpWwbZCo1AKXZmAtnaAM46psx2zuE4JsEGYhGCqC87WLPPul3NO
	znMuHpFVfSGsFHWGfVqTQVOoFuScfE5xcn3YnqHPMl+lYDvnFqA/sg0Gbzzk4W7gCAuPBn5A
	UFcdE6D7ygIPh37/gwGnrYWBqd4HCAZchwT4qmqCgXh0GEPVzxEWOj0fwol2L4Lw+BkE10bX
	Q/PxEQTdk6cwDPe2YrD1VGCYPOXFEI2FMZy9HBCg5v5pDq732wSYcD/iYfbOu7BUlw5/LTlY
	cPhjHHS03mKh606EB9+tJgyX45+Bd2gJw7TThmG8JspA00+DPNz09PJgbu9moMG9Ai6d8zFw
	+PuvEUxZH0+erzvPwLFrdgEeOEMIlmvqMVTP3OZg/uY9DPbxIA+d7nyYqmwQ4HDlMQGG4i4E
	34Ym8JtbJNeYhZfcrW4kBWfnWWkoaJL81iiW7J4SqdZ8HUtfXprjpUV/PZJ6XJlS2/kZRvJ0
	1AiSZ6ERS5a5G4w0cvwhJ/ljr3+Utl2+NU9bqCvVmjbm7JLnL5z18ntrZQfa+iJMBarCFiSK
	lGymQwOfWpAsiZ3Tt3GCObKWRit/5BMskJdpJBJnE5xCXqW/Wr5hLEgusiREqHNukEsYz5EP
	6GDYlwwpCdDmsRMowSrSgmhb1/4n+rN0tPluMs+STBpZnmESG1iSTp3LYkKWkW00eM+R3LCC
	rKEX+oaTtyjpkVHvL7X8k6Fp9KIrwh1FxPpUrfWpWuv/tXbEdiCVzlBapNEVbt6QX2bQHdiw
	21jkQY8f0/H5Pzu+QwtjuQFERKRWKEfqV+lVvKa0uKwogKjIqlOUfc9n6FXKPE3ZQa3JuNNU
	UqgtDqB0kVOnKl9b2p+nIns0+7R6rXav1vSfy4iylRUotWT1jLf8THZ5c268pOuFC2wPuqgw
	bmqJnTanFYznZfwtrsv6ZGeUe/Gdl57ZsVGvyylIPZKaYsmurp01Lk4Q//spTd4Q2n1wtc+1
	drtjUXf0vay3fOY3yrfa8Svtk7t0WDH6W/90w5RBbvx4S6P3zwJFMDQWfjt7VaMxV7yfM6/m
	ivM1mzJZU7HmX+2J5v+UAwAA
X-Brightmail-Tracker: H4sIAAAAAAAAA02Sb1DLcRzH7/v7387ufqb4qQfOHO52Fc6/Dzl6xO9u58+5HvGAnX6nWQ2b
	IodLc60mkUSbVaO0rEnNKqFik/74E63TdC0mSUfX6YhC03KOZ697//nc+8GHwSX9ZDijVB8S
	NGpFopQSEaItMbqobss81dIHs8B8007BHW8cNHb9IOGd6wwOgYZHCHIy/RRUPxklIf3NWwys
	5kIMBmsmEDSUp1NwQd+HwbivhQb9Cy8OFY7NUFzqRNDdcx1BZ1sUGAtaEVQPXKWhpaaIBvOt
	NBoGrjppcBe2keDzd9NQ2e6iIOvbNQI8d8wU9NkDJHzq3whjORHwcawMh7J6PwG2ol4cqvq9
	JNT1XqKhffwYOJvGaPhgNdPQk+XD4FJHIwkvHTUkZJRWY5BrD4OHN+swyL6bj2DQNLV7JOce
	BnmdFgomrM0IJrPO0pA59JqAkZefabD0uEmosCfAoC6XgmxdHgVN4+UILjf30bExfPlzA8nb
	i+yId38awfkmt4avN/lo3uJI5k9neGj+1MNhkv9Sfxbxt8plfMm9IYx32LIo3jF6nuYNw10Y
	31rwg+Dr/Wu2he8QrYsXEpUpgmbJ+t2ihNFKJ3ngdMiRklovlob0tAGFMBy7gqv48HqaCXYh
	59M9JoNMsYs5r3ccD3IoG8m9MlzEDEjE4Gwzy1mHG4mgMYuVc43dddMhMQuc8XkxCrKELURc
	SdXhP/pMrs34bjqPszLOOzk0dYiZ4gjOOskE5RA2jnN/LpveEMYu4O7XtmDnkNj0X9v0X9v0
	r21BuA2FKtUpSQpl4sporSohVa08Er1nf5IDTb1e2fGfubfRF88mF2IZJJ0hjt0SppKQihRt
	apILcQwuDRXXzp6nkojjFalHBc3+XZrkREHrQhEMIZ0jNidP7pOwexWHBJUgHBA0f12MCQlP
	Q2tXP7Od2NARp+4MJVpXBeSxS4zFJ3J2uAI31qiqfKceHaxcv/xNpHrC2Vf661WDbrTkwdDi
	Yzfe5n+/Ij+570XMhh5Pe3q8MaYAkz9WRef1RsXPZ/YuihwosCPZ9vxk/c6tXuJuwzfZ+6+D
	fl22Z6ZxbkXmioB4rCijw1b6VN8llxLaBMUyGa7RKn4D8g9tenYDAAA=
X-CFilter-Loop: Reflected
X-Stat-Signature: t63ajiceirmmjon6cttbi13qksqi5iph
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B395F4000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797234906-387811
X-HE-Meta: U2FsdGVkX18N1FsdQDfjp8zU0Qq3NLImQbAu+O7Ji0ymXXmbXXHC7HQAA1c97mqoGKLfeqMnioGvni9Vy+/+ddz5WaZAkGNpi4Sw8sbj2IjN/eX3isNgScPRxe35ccrHBDxurJCXlAkkXhcUQ7ANqqSgz7yxJrtN8FyjM7quVryQqUEvK0w/MBaGZykLGO8t5RX+I9xA4RtEJs3CX1FYgAl5U4wd8aBnpU27yVYQblSoFpv3AbsihjNmn/1M92jsFzyV8/GmW5OZ/HJ//w9Z7r159x0q1vmW8JPz8tjKhufgMO45TtHeTMcVjBxyr/Q9ltdI2DxK7ddSa6/Gmzp//g2XmPFcmsdUFna7ExzCx7HjfbDIdRzI/KgCRUB3Q7ilArS7+m5Nc9ksKwaDXuO9upm3+GgybLMw2kctZuHKANeRlcxlHm17C7TremxHaBjffc2E7nuEO0t5POwsy7g+atQRkb+zn7AE43mHxouxVC85fi0JX5t4hYx7vZ4xB3xHqE7nncgUYKuzK0RpugoNgVC3K9k7RMtrcvJSQQvzI4TXZ7u56bjBiffw+Y+N9iX0JNq74Ry4HAucUAd2XTxxdaomyqqDZxMg0lJh2AvjfNN5TT4FpBKlTEqCKDISmE5HlwmpUuunzHkdrY2WEHEHbrxfdipWvyhR+qgPXSVUg+Yc55/IHCGCbJoM36Wk6ey47l9QUYqWBAwaaSLZMftmSZ05yp1KydEmMlGC8WwKL+/KsA9MFkI956527vCEbGqVtRzrIxfvgLI6hnvFkGJxataXO5vt5CLPfByT2RYCq165wdty+RjpIWUqJZ7kbNj9MGGykGurmbItKSppLEaHDP3XzRLJyFN9397oDDDD3RbqljaNmi+lbxGlD3KjXTHfFqe6vAs8yxXdMPhCl3GXQsIb6PyUM9XbqPjb+XU3l9yAl1nerIttFoqy4mfXk7bfx6HVruWvCwmkGi3lFTx
 dhu+pwwm
 ybRnXhl5cUwZjqZLH0C92z4NTf62xaQWlNzzcxmMLFa7sCe3xTf24nq4UMKvn5rzbmzfgm/7umZHAeGx2qijmlzWoRXl3jhyVTqCoMHnOaLniHjo+SYxJKYK0oDafpE3IQco8Qj4ims8/5Rk0xB+EZukzTSxVg19MkUfigCPrX2BgWISqiI5Q+GCWaemxuw+VT7KRJtjW9NWaAhlNm9v5PhSYs8FaGqC2WTS/K6PQrGa96fY5YdYyirLxrAcziW8Gg6DH+wN7H//QAYNU8fdVwl+zD5D0+jnBtUdiZL66bOcOmygqGnaDRsvos8R+yRHMSxb+R0wt/op5ppCqADDVVbPxiaaiLHIjMG0PBEz5PrvZmEQ1iyisxfZ7Djwel5ApTCbNW/DVBp6eZ/mI9IYdk0f8Gmx/v8tm4cRFioxSdd2qNwc+CGci0P5JzJ8VLuw9b5DgeL1dFF5RfC1vQCPkym2tVGInaavXnVOssDe3mqj3iDfrKWVKFJsJ/9zTCu0DG9ykbkPFGzX0SsaRWKXmwNf5BTYeXKBhCQcC5YnnQYEe7hKPnsN0mEVc7e/rs2WIMZmD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 282 series touched the migration entry, drawing
> 1,328 replies (182 series, 772 replies over the past 6 months).
> 
> Byungchul Park - no replies.
> Joshua Hahn - 5 replies.
> Matthew Brost - 23 replies, 3 over the past 6 months.
> 
> Remove all three as reviewers.

Ack.  No time for that work.  Thanks.

	Byungchul

> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e5163bfcc858..64d95ecca4a0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17644,9 +17644,6 @@ F:      mm/workingset.c
>  MEMORY MANAGEMENT - MIGRATION
>  M:     David Hildenbrand <david@kernel.org>
>  R:     Zi Yan <ziy@nvidia.com>
> -R:     Matthew Brost <matthew.brost@intel.com>
> -R:     Joshua Hahn <joshua.hahnjy@gmail.com>
> -R:     Byungchul Park <byungchul@sk.com>
>  R:     Gregory Price <gourry@gourry.net>
>  R:     Ying Huang <ying.huang@linux.alibaba.com>
>  R:     Alistair Popple <apopple@nvidia.com>
> 
> --
> 2.56.1

