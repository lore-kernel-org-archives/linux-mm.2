Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2DC1606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Smkw01bX
Received: by kanga.kvack.org (Postfix)
	id 70B4A6B05B5; Tue,  1 Dec 2026 04:58:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BC5E6B05B6; Tue,  1 Dec 2026 04:58:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D28C6B05B7; Tue,  1 Dec 2026 04:58:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2EF286B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:58:50 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B4352160DDD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:49 +0000 (UTC)
X-FDA: 85494965178.03.EDF72BB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id E300312000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:47 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Smkw01bX;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119128;
	b=nV83qRYcrZwJHHL3BLoRRo/mBF1Nfr9uRJNVyftjmRdBeVAcIyIAmDyiqRiikpdXHv4BdP
	pkF12VbhSC35CEpmoxRkp1pPgVN/8vQqh43gs7uobgu7gIQnUCim5AhpyPI+HrzbpUwu8n
	iY7qJPKojE/7LBcUSKv6NpiSRqcH8ZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wySsMzTqDLYbWTlz/ZoFIGq6/hBt5Bd3SkOrT7G0hto=;
	b=k30EdIQcXBPIXM4JXRfMtex8XH+D6MI7rpjV2To8DfvxKmXQ/1caeEqqyx+gJaK7wXO4c+
	+7QHCujWabfEiENR16UaikupPEmNc7kSh6uOK5xJjqeNVOKv4D/ENXsYlhgCiFbPDhuSsl
	z85Pa9efwKt0gTRg1XPECVg9xesP2MY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Smkw01bX;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 420A440841;
	Tue,  1 Dec 2026 09:58:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A088D1F00898;
	Tue,  1 Dec 2026 09:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119127;
	bh=wySsMzTqDLYbWTlz/ZoFIGq6/hBt5Bd3SkOrT7G0hto=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Smkw01bXhYePlhHbdJl1sWxTLdVxt9hfqhnRW7YI9pRgEvrODEXFk8ds3gZJZRAf0
	 UMctkjKisTyt2N8qgxKjeqc3d1GcvZI2NAqKpdNXqlLnhi2xIwY4dKlN1yhoG8mE2z
	 FlL78pW9xGegpBQtexKZHz0UfJokRU3uCP8kbIdft3IK73U4zTlV4jkuwArxJ05YmD
	 D5aMUSlKEOyzz9w30ZRyLMd69M7sc/9G2qpUK85m3FQj8mCLIyg2Y4fBMBjZaA3Lg4
	 +0dNfDcFaRc/+YVjPWEmAf37HgEvpZ3mkvG/UWSVS6vh3tLjNIZm2l4ck/fA67MvfU
	 jXLiPZQLC5ltw==
Message-ID: <cc018f1d-bc61-4b25-84a0-7b2d2386135f@kernel.org>
Date: Tue, 1 Dec 2026 10:58:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to runtime
 nodemask length
To: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>,
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127230128.111933-8-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: E300312000A
X-Rspam-User:
X-Stat-Signature: r1w6z91buuctsy796xkegkd5aho47c1w
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796119127-626758
X-HE-Meta: U2FsdGVkX1+urybTEa65aQ3NlD6OH6vNXTZNNWOeQ622d9yAYI9MQ+tEZ7NoYZP02tSSeP/uwYHOidkmmkIjfToJGjJWQ++t0lvB1m2sC4vX7oCfwXiCULa5IbESeS87O9daB+sOMDzjWnuq+QhC5FXZSPi7CyR9nsi7YWd7hyPRe0wLVdBu+oSON1pFCuwq2RYSRBF1Aer0g+We/DCrYfJUMZYEFpn4IX2yifkfRpNYveYHQc09iEYrOqj07QKOT6A85ZWAQt9AWqgOXW5r0nhlbGGpuUnxemJ8rkDTDweuQr9443j+oU4lDrVLpKFeO1Q3ZvuiWCQWd+zS+Vk5fDTK5aa/cNrAXHotWwcorsQ9cUXTm1B0SbXMmqyMBUFCLJi62CtuHCsrNFDuX+MWYcMiA46GOLIUeH8Oqzz5CeTXaX7exXzfmguWA3ZWFCwhWMB4CjGhr9wIskxW/BO+/7E6b6lDWBdqhlAv8z8kf1vpQYU/eK3r7sR0gF8hyB1684pDQH0T335Mk2y85b+qmsFy8+Rgan8yqDu20ve7PcidD5IDk+8IgmmW9acFwsLU0YPzYS4JI/JlCneVRutNPVYliv6IG+1uoHyYpY4yVbdOtf2DRcXKd0zgRlocn9uJ7IG9wC3+FSjUM4ZaOEwuwKjAPrAT4S9A6+z1QivGJzlQIOrsNbBlI+p0f0ySYkFHvEAKmFs+kwqUkqb19l18XjtvDSUS+nQumqvvIaEVomjtWgmpaLumNdihWGvXkIuvPtyxRUg2gr/Yd7LTzYI1whp8qRHKWbums1/qNJCF+OymKRj+FN/ZtmSnSdNYQaVWwySOy1aboRl0Q4Q03uZ+/EaMyC00DYEb5Z3uJMNWLkN8BQJSqY4On2aSphpFySHkH28PK6YkRk3ivFd134nygSPXR8qC5jQtSlkjEL4qp/P+x5dvRz2/7kZ9TIIb5Ch3gFfUYd5HXeckxkC0dMZ
 JKOOgssS
 Q05WKDg47OCMBop1dyRweA8iHKwWRDAQcEhuy/lGo7jftnlFDCcyy7F4F8jcWNvI8ONgA+mI9Phm2hAxtpq1sRKcUCmx2yw9yxmfr+H6UyOj2GAPJQHZBLBx1qXwtzTooeLUAEUoPcl5H/Frfxmc2P5ZPG+tGooIxSWcKfIfovE4kRmsLr9S3UTqe+KRqXrkzBqLjZly7wWL/oTyr35zzSIEuM+MCu6sBhx4DQ0L7LcYUFM7PDNLItyiumbaYfQ0glrbKu5SrzqdUbmwKlKmDA3QBKEmXnA1OrTwPcpVLwgtO5Al8E0mODVWlq1NdZX+Lw4HHs5iyPjdBgepwmewk+cRqIV9+hguRcVUuI7JyOM0IYlItuVX+muphNXKhMiSOPs1VMUmWP7Vn/zrnr9N3vsfqTDBUIxO3g+AjytUE1CKdIJTTglAsG278t4NCnacP83djNgVqUcN/17QpdecXaMz3bGKRbj2RcQEY1mxVoIvdDKPftmCYf5qNLFebJV0WSc7duX3A6ZPGcEBMjKpjwyOCq40ksth8/7hEQVoLMEvBGULnJAI5PNgsxPkbW0Ug5IcMyexXppuMMEtubIoGgkYVgwEnLBFyLriV+Uf1+vGaOJLfprjyPjTC0/iy52JJuWystcs0SWaZsMqaVQDq5fjCSVzs6KwtMevrg5Z84U9eF46Gs2PcOmeyuxDygUFAcIaMa1uWE5oIikA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 00:01, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

