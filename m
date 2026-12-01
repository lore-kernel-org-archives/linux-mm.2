Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39EEC606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7pR65jU
Received: by kanga.kvack.org (Postfix)
	id 4C2CD6B05BA; Tue,  1 Dec 2026 04:59:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44D0A6B05BB; Tue,  1 Dec 2026 04:59:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3619A6B05BC; Tue,  1 Dec 2026 04:59:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 02A8F6B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:59:03 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8793F40CA7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:03 +0000 (UTC)
X-FDA: 85494965766.30.DF6EE9E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id B548DA000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:01 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B7pR65jU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119141;
	b=iE6dE6MKiEPbFyS3MaN8HW5TvSdUpFQrLvKRJC3kDNOhCKGVj/11FVcqZQleNxAxBPy1wB
	ssJmdGt0sG0X1CbqyOR8ag1PHiLqVKPxMuB2LBBbkkN2YS7ocOS2yF6+O81YpDOcknSgCu
	IUG0X3u68c2/UBToUu2zk6OiE0KVEks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wySsMzTqDLYbWTlz/ZoFIGq6/hBt5Bd3SkOrT7G0hto=;
	b=D5lhz2ZpXFBGmT8kYUxGbK7JOmN/KyCmJaZl1PWhZKCp7n8LMd7q0ax/iLSJbVgjby0flC
	mhCQBXFuOzKcKpvfFiQqaWSZSWHd/MsfXBEfyFjVhbbRH17IFFUm3jReQ0lsQT31cIfK/C
	kGumEzha+p/iHhLJ6EjEBS1HV9h8PuM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B7pR65jU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0512141198;
	Tue,  1 Dec 2026 09:59:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3DD1F00919;
	Tue,  1 Dec 2026 09:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119140;
	bh=wySsMzTqDLYbWTlz/ZoFIGq6/hBt5Bd3SkOrT7G0hto=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B7pR65jU2cILI+GRvj7qrkNaDlmFBe3wvyYzY+Q8/sHaIGUyNmBP4z+oIBT8yXbbv
	 5Q+F9TYDsW16Hp1ZOOTUu81a6R0vRg0kZCpPbwVXOAmoYGssJtVlPGJJ33soJPwcbp
	 94rWz2KyWl2UoHh22WTqpL88jLbdFzsST17o9BdMJrL/oMwp4CBBFNeToPrfV/rNH8
	 5/Qq8jHANFh7PXNpin96fJgo4C3NSzlErGtXvLgbYAbRwXC5EjswWmDNNVsl4rMmX6
	 pY5FY5T+4VT0P0je+qs2/zolacoKhiGKc3Zvycsd0hu0wyOATcofHRAgZIlUAicjgE
	 lNiWMb1neVutA==
Message-ID: <c40cfeb4-5891-49fd-b6c6-6de43bbd3fa9@kernel.org>
Date: Tue, 1 Dec 2026 10:58:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/11] mtip32xx: switch next_online_node() to runtime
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
 <20261127230128.111933-9-ynorov@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127230128.111933-9-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: a9myqfy7t5tbybu6x4kgwpamguibn9ao
X-Rspamd-Queue-Id: B548DA000A
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796119141-975535
X-HE-Meta: U2FsdGVkX1/g0lbQn6qM56sODJIbArhwMXcHt5WTS1GtvkQvve4lN/sUI9i/CtTQNdD7HtcMndwxL6NtbTnL8e8OQ3nIb/NPRQ1/JjqHx4cH076YZJj2EEyGG/UvCvhxbd/Z6Jb31LiX9htshextMuBK4aeRCu/tj0e/CWDhwMJyeQ3ELDm+kUXbwjDq4X4CnnDDGadT+bJowmfI/D5PO+ICAefTv461pk5CRLDxIH13JFqXr2mUJdiCUnfwNKBcXsIvVVaszjoIKcjYO9/agFga4L0oOtWu1eQEIAgg+AkzWEST59THmxQFlyA2sh7FE06COfk7hRAzPhpRXynq/7XyDciamVQkhImmvJAGuBpj5bTrgm+aaxHPSvIM4or+j++DxRbQ3fP+o9p9hw3y97WbGYoyZ6KQ2yrzySLhnP3e5mAzcjCOw2jSj4hIQdrqJuELVqrwCP3spfAf7QUSkUtjY0cM5aBBE27wBHdjmUSLHQ/VZnw8oD0PynjIoe6E8SA72f5nXrB7/BUGF7ESNiBUwycKVEac9dvWi72Ny55XvU0Ey9pWkb45LWKhWeNH6eCgViw0iA4SNGeBcoNp1gy5iSAhijHaaHe5xmX19GoG+bFO2kJ0QLY9fdN+6etCsDNfGkhFaWe+flTx7eur3tX5FrFQY8DkxRA1wtcE59P/28vSUcNyLaSCUX/se0/ckSgoPxmMPvgA8xYpPJNKmYmoWzMtlNaEBIgl/OlALGdI+WyiCv3y2ZP3hZ+0GCy//RFFs/VoIr8MVdZ9vFuepEmEYUkvDqnCgqyxO2cyzqScTvYCHuTrxFxRCdLj6o5LvjKxtKzWDaRQnOauM+KPYkqdwyzwqdrgFBB1QVJcCs6sf9ti3hLvd3K9bhKzO0iyMULXPFu7SO8nw7xswlxsaJLR8BftrpcOh+Dwzp3AOG3EdqKkA6Er7nZ5iAqjDBUF190AoCfY3l6t0jorE1x
 s6Cez6xj
 5br/vtVPCg05js07YIRkq7cdHOZ/9HNod3+DXahJ45JOpl3ywkrbAjnbC7xIzvpcQaBN45CIymZ3edPK19SCeI7Vrw3cUsxvs7yfGQPll7zna7Bw7Lkf4jbe6/ILdH/kDOYtipQebL+THrYCB4BWTSLQe5QsQDO5G/8942D2DsjIRmZyLpnaG8hJKTgLqxu1VmWxHZlB5eTlsdLuRGfwl2YU7aseRywk7qCb+QkXe7L8rDJRJSnmOrMo1hawVIEVuUNFKYoH46Mu6wdLSXgevyLmIIg3RuhGu/7IxTuFQW7T6JQFLhx7aJ8flKcOaB3xQqXlARhcOvdxrdpDmt/KyD23s1BQi62Gukc0OPHteGEtMLKMpSqwnHa0b+m3sI7RAzOoj+N+r6sSqecJmkFt02HLCVoqNV/EFDfiaGeW0f98kSU8SahEylw7HxMMaEUnB1EvDworMyswQVuXlQO4NXEnQ0H5q/XlK9IlJuM1S3ltZ37Fv7Mw7aJ9ySSctALOHpZ+R49tVIcMxooFrc/vJ/A/osZiq79jbuE0adwyjAFoA1JrU9dQue4HDk95gLp4E2K93gUlP44cWarJn7Z5xcS5YmRpn/wBnRuBV8A/0CzVtabxGux78DwffHPvYpqKx2pz0ceH27xarqIlmcMWh5BX8hmVDBVyqEB7arATlNyj1HyExyWkaKp+SlVrn1pwPevOdE5e1R3o+w8Q=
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

