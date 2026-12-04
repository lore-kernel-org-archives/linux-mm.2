Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96A0B606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7q5VkyL
Received: by kanga.kvack.org (Postfix)
	id 305006B00EF; Fri,  4 Dec 2026 06:39:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DEB56B05B3; Fri,  4 Dec 2026 06:39:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CB676B05B8; Fri,  4 Dec 2026 06:39:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D992C6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:39:01 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4A65880375
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:39:01 +0000 (UTC)
X-FDA: 85506104082.16.F3AC697
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf26.hostedemail.com (Postfix) with ESMTP id 692E4140004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:38:59 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y7q5VkyL;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384339;
	b=QHUNbjxU64YtqZ6hRQ4TovxeXOVG5bEKSguBHqO6VfV4zu8K9a7y3Au0E3/e9OLKYM1bmS
	p4CnLjyMLNfpgfvwWTxF7qmKFjPddScuUI+c6Juhce1DGQkbPYf11o7foozFYP8Py4KFzx
	OU2dUfBiOQnCM7aQQVbk/LX/WtrRQZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
	b=M4k2Jj6bVzE2aG8P+93OzAi1FnZXIaal+fJjeNVUiS2RBRNVz4Jjzj2JRRpYNYoVNROWa+
	kt3PfFoIjBmGZl0oLgSbK+LSSBJV1TG6Rc9WDJfRq4c6b4iNv+ox2rGQwoo2GGxbQAMTBY
	NzPdd3qsF3klIr5Cf705vC4T2bBtCEE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y7q5VkyL;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so7029905e9.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384338; x=1796989138; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
        b=Y7q5VkyL09zfKRAVJqTi5fJ/djetJo2/MG7k4zDUZtBMIDUyxCau9qd9LnVIOkr13f
         LUemXUSNWlB0LR6KtuXhXglr431Oz05dZFd6Sl1esaaqhzjPhhlEMWbdT97+DAEsvbLV
         4IuDBXUKaA7UcZNKfaoK1sojENf8Ut4bUi6OZVsML0wdkH9pZbAicimBPDzwaQhnsaMk
         xYuULrQzPaZRkHZBa1ZDRgf4iyWPvj1S1zIuJDxG7oNiPfEQ5Ctoquea5FS2tkhVOFEt
         4buWCVOeGZZgzZvw5vrmhqoOjo71XJGqGVW7HS/BdZrKZ/NMlLwagNCQCBjf4EhH1T3l
         B+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384338; x=1796989138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
        b=B1OIKOq9XSGBU+auHRFNXOnMLhA2Hd44IM5dIlvEh7B+ni8f2uCMZWxxA8gKiiW35E
         db9fyqpCcgaDU6zUXRRai7FPaF3oGJ65gpJ0KH+n7pmkAHf/b76qo60+xW0oh1rbQzZ1
         kqPsIoX6qM/R9XJamP3dpCC8DUTSLJIHZbwrFQoG34a8js1Pf4jX5Vxi4m40tgAcxy7B
         +EDYBySHmDh0R9XVdp1GEHF0UeOGcjUuWXLYBVKrHEq5VcrS9o3DOESxWGd9qJiV9xeK
         43D2/EVbORaCyOmJDIQfIp7xurAVjZH2itQMQ7LyzXrzXs1tsHzRBnl8hmk1spJ421Hh
         nrZA==
X-Gm-Message-State: APuU4Z8hp64RWVGJotDpN6i8KaGA04br55eZ4/x77L074NaR4WC5ZA/g
	LkejGyqn+i2z55HbrdZH5Ec0VDhDjXPflnmB9ycUeNY2FBCPc0eMnZCx
X-Gm-Gg: AZFdTZfUH6HCp7qwTQjTGR7V5o/4YhGM0C4+66GRBgUnyc42wMPiAcdLqtoC+fZB4Ed
	cjslQjVcjBWnnAySlPjZI4qMPXFw5dBKpJnBmHI3D5fz0GxdCMdHMDFSv6MmgkN3piv99yJELOB
	klRp0Eh1gMb6qGMjav8LtCeOjAKlfmUrQAR00n6goD7NYI1HZ3InyiUueKqa2nHgoA7fWbjkJQi
	5q9o+09Z3R9AlxZQkcVkMj/SWsu3tq63FRYawO7JpCyBtjhUgBp8rmt/uvShZ60p0SNf0BHMpfo
	11g1whqRmcUyjIMsCbX8l/+K1gxs2r7fE9M0btq8LDkVgBJ5no2iAQezeRdJD+XB6xPF6waeq9D
	Yh3mJDt3j6+SATHn5e90oUdq2uTKVSKRDbvJmt+09soE0Kgi1jZ8FOE7x6ZDHgh6vn1NKe2rcK1
	FUQKvC2f5pwN3wwYH4sse/Fwu3CzyrM4ImNzCuwIaR3Zt7ucH7Exlhrid8vQU8BNnQkfzn3iJF1
	ggIzAOFcSQI654jvNFUu7DZwgDokSz7pA5Oprp+GxuOn52O2Sl5wvFqPm2IpMeMCr1NYmZ4CDf4
	gfBNPVXPTFv3dAPf6hHtJO8ZkjWysj81QsaWhWZw6hs7pLmlZGXKi3I=
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr35149925e9.2.1796384337949;
        Fri, 04 Dec 2026 03:38:57 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm161983035e9.14.2026.12.04.03.38.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:38:57 -0800 (PST)
Message-ID: <1a321e6c-eda2-422e-9396-7360cdfb70f2@gmail.com>
Date: Fri, 4 Dec 2026 12:38:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 28/35] mm/migrate: check hugetlb PMD sharing in
 move_pages()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-28-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-28-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 692E4140004
X-Rspam-User:
X-Stat-Signature: xdmiscaun3ubkz8b9ysgfnh798a5sixu
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796384339-380252
X-HE-Meta: U2FsdGVkX19fo0ub8+mFlXCOf4uUhDA5UqnaKNxnLYyChpxAJso5BItTgxYIwNiLDJ37HVjoe9Q5J1gPhVySXOOgFJ/OaE2qR0zpeTlXpz62Zzlud+lpr7PibNfvabXMQDvHAm4WntrawnH8KDLWNk0NsAYzbaLHO6jy/qjelMySOZBY3W+qoNVS6v5AM0oaUEAHMXqhQz4Bhf8c2+98DWhOBxkpRsauS1Z9vkdRgW9OpzkrYrmQj5M9NcQGASdVCbmEpp2x7zvAez/u1M1RRll1ym13Y+sdjlEG4ws2byVbEeWZ5gpqJ3IRWkeJ2OoCzplYH+CM87d8W7s55ZQQ133WCUGY5TAzXsOBWc0zKWWCaxVGEeRMq5L4FmIynVMD2t9GGGs2+WHzoV2Dalpw39xm8rtdlFKx8MAQAZceZ/VKsmWgnmFB41vXf4SxT1bOPiD0aapG3/lLnawSLUp75vEPGfWYYd7PmO+WYUCzRWZa3MqH3Y5a0kCgKd7GvS4EQG51L0WmaUUY5RK/gl0xKO8+wi0BN6gbWZm++u97lkmKrTsv3mEtAXVSUjuV93ORcTgp0+vJASX5xTz+eQzQdBgnX/skebf9SrG1IrZzxXCcsEdPa1c8I+guUxegdRmkLyGhXgXBdfVvs0UIse+Lt6tT5u0YBY1JujKl9h1vO9nExO3N+tfm8DHpnOBNLIu0fadtfaSF7yRZjdypfzgZg2rD+8ah21u/20XfrBPNyfMUoVxaVi/j4h51BrQ8zvnCQYApEM8bF1IoZ2oN2RIBnCpiE6i+Ve3VtUwuoh83W/VTI5AYn0UKgsLAztK+yeQgkwxjlYjBY63zPdJjV77w/HBkpnEm69DYPjFnQnyaUG+AAwEx0PNBzBkSaV2pr5jE71gPWbuuIRYnYBu4DyQH3h6HsceiQqW85YKuq8NP9acH8xNxMmaoIIyOeuPjO3sqjO14KMUTDNyI0goj1tB
 ZtO/WoYx
 ccOZ+e0T0RlQhF7u8y/1fLe2VZRMyGzUURtUvc0y56KEiMTQ/6BfESGZJbceZlA9OOHrb62tMaC40/6kWDw0axQoaA6jOSc6DliAuIg7rj8RHB2b3i0O52sUuWAG30acvlx6d3D+Tkbe/3TnDNz2ydnIlsNkNIG/ztDrmadNCpK5qxJ9fayCOXnBBkmrkNzHnAPA3e+02DSkemJvdUasuoysaVdxvqVGT4lQ9x9fcd25NFyXWboVEpM1AHYwRrtrZ2wT4ZI8ma3ekOGv4XixSzO3cRk8XYdozOlQQs08pstPT0O9H4+Oq739J6toH5SxYX/0CN8sXj/So1150WZlrSRNQAnM8o7k8qCd8sGh61UHri08ar53Yel+oJ7RieIhFa99W/w/ihIcRJU/V703f/3jx2TuQogBvwV2MF39nlNlEeSLHZhZQ+YzK1AtNo4cIjYzIjOBe+5kx2soIZc3lp2EtdPa5wsBIVrkUP7Q7ix1UvV1Nhf9OJJv7wmBzdBER85Ji94+iDlnNQacoeL4EZYkMxiewA7WSBzcIWjeoOMK2/dM4oVslchUOaz14X6KfLohjqeuwHBP7WpLOaJZTEm5UIyRBO9WttSGZxG/QHfUSODa7BYxHbIjDtCuZl6i2KE6teNzA8vw5jzu2g0+Hp9AXWj4v6AWzMTec4Jemi1ztZvltFhqubBSOtAWWnG95ECLj5XS7kuLHfftjayiYwHr6INnybLZCvSzwjmPx380xm0U5di+d6QziHQwM7kD8roCyl0hoedN5iOpJ4f1m1vGQvv/ZlRxiWtMMRqMcUGn1xzNCTEwrzqyk+pAxODM/fv8R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Without MPOL_MF_MOVE_ALL, which requires CAP_SYS_NICE, move_pages(2)
> refuses to migrate folios that might be mapped by other processes.
> 
> However, folio_maybe_mapped_shared() does not check for page table
> sharing. So move_pages(2) with MPOL_MF_MOVE can migrate hugetlb
> folios that other processes map.
> 
> mbind(2) and migrate_pages(2) already handle PMD table sharing since
> commit 73bdf65ea748 ("migrate: hugetlb: check for hugetlb shared PMD in
> node migration"), but we missed move_pages(2).
> 
> Let's fix it by using hugetlb_folio_maybe_mapped_shared() for hugetlb
> folios in move_pages(2). Such folios are now reported with -EACCES in
> the status array.
> 
> Rework the code to have separate checks for hugetlb vs. !hugetlb.
> 
> This has low urgency.
> 
> Fixes: e632a938d914 ("mm: migrate: add hugepage migration code to move_pages()")
> Cc: <stable@vger.kernel.org>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

