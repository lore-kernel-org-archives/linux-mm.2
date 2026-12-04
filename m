Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72A33606A335
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8+91Fnr
Received: by kanga.kvack.org (Postfix)
	id 746176B05BC; Fri,  4 Dec 2026 06:00:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F57E6B05BF; Fri,  4 Dec 2026 06:00:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 597556B05C4; Fri,  4 Dec 2026 06:00:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 262C96B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:00:53 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BCD1712034D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:00:51 +0000 (UTC)
X-FDA: 85506007902.29.CEF2ED8
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf15.hostedemail.com (Postfix) with ESMTP id DFB43A000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:00:49 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t8+91Fnr;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796382050;
	b=B13FoLp56oD5kIwFwYVyi0K/NbCq6k6rHhmMKbUskJDkz09aSyl0SRlL+oqFirdsZ17yS1
	QAI5YgfjUGHg4614pEU9DAYOX925LKQhWApeA9Lu7cWk3wvNjyboRj19Xr6aAbsDM/NAO0
	4Fx4dbSJkWaFbhJmO0E4RndJ1Db8hD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
	b=WhI63W2DSYMFSxE5Szv0Av71Ag116X+LW7dAcw9pLx5LqByU4uaEqzEauAtAbat9nK2dCT
	Rfbgm1CHr/l7ks3ecVvJBQ3Iy/UJv3jZ8KhTzR6IPloRUmoPeB5ionGvLP23QVtCgazMRS
	GcaoNe0p/Ndivc70uO1e0V3YwFOxBoc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t8+91Fnr;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b467581b98so5985565e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382048; x=1796986848; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=t8+91FnruaqsGxc5iAIYHWcGlZaVN+WkAnGTocyPPdQ67Or4JPSTHoLudQQoctCMhn
         q1NP7YV1gWEgViX0dP/6DOFu6laAvJD2kgncilxWlTkk36uAfmB2zlfKjxdL9W0nCy9x
         3vlEEVlcKVAhi8nVmU6mAy3hdVOaFAmb1rm4uHokq0hl7PFuginqJxh2dLAdarv8gdEw
         N+5Sn4MwUA+Nx+vzdQmU7fj6UyvMUeozgqhLYphQ0ucz3NdYCsTc4tpd9sa3Vanzu45x
         5AKYVYqoS3pptExQdNBOqWwIx93O0ITPSGbx3jrcLmz+gnDYqrf2LlNcBmGD63jsckPr
         R+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382048; x=1796986848;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=LZHQxP0CfGHyrOja1u4SQ9HV01O/KaXc4yd+2Zo6avChUwfw70eGS9o84ZdM5NsJAo
         RWBpfaWuWHksamQsf+1f0mekT0YHRyP+Bb8Bis36VWEolKUaqhQXIabqp6i0BkgLi6iC
         Xt28LuD/KxuSsi89MLaPjT43fog8ZrpQ5QcVM+/9pfKLwcP9fkSBh7Ad0ESi0M5HdzcS
         ULrlEQHLWrM5my18AhBlnON5DS5DR5HI/wqDNQK3to5ftAh51h30eAFr15BBLsqAncxl
         SWNmhhnyFzuiKpsFcpChcnzo7jEFK3E1xb+wq0SenrApV02jIQY2CYuvpCyfRe5+7PuR
         Ojmw==
X-Gm-Message-State: APuU4Z+ehLvm3Mu8iR2ZjXdbYNIB83R1THfS0ro888N9VH6PLlpQlQDb
	lQpuKYwnAInxNCiAGryXZy8OmZo9dPxim5GAn69rpul9YuR1Bjv7hg7f
X-Gm-Gg: AZFdTZdFV55Zi20cXRzEiGMLmkUjjpAuXWVAMGNZX/jrBBCj1ni5tOz1pZH03nTe+nY
	LurPxpgQJtGIVzzdwNba2Jv8xUZUjGPBO7DaBmQE6O04HVFd7CwAKrsUvhR2TlWHT7yaVCJRKoG
	J94plW+NTP7l63+GSAMXQMG0JkoID2MACMeVjjUzmLqndztwMCvgVoX5SIuRO+5GuTeXJ2y+iI5
	bfAcaAZbxgkLbb6EikkHBtKT5Bj/nGGJRlV4iXc1u+Fmv6himNQX7wjW/VumuiaDfmhYJQxfvzL
	QrWHLDA7lmjd355TY3vqyNELgcsKpC843OehhLd2ym5Jjz/CoAtF6C46TJSlP5eETSZarJGcy6m
	nci4oTrptc6Dhw+coZ98fHKhU5aM6GzCWgLCFg0yB9cPMqYG7uvZMo2iPOPmO5qd9Uja1NapuDW
	DttL+NzieO3taOg31vm7fuUPAyyVyb2IoAzevFMl1eWTWG4SGFVbD4P5H1jttjT0nFWAHV4qcZL
	bYrAxRcFOQTUI2uzACsoGeQihicKhzdX3BXC16zeJ2/0fC+H23miVjPEuv0UaBrEUBpyQZddZmd
	LDKFnG8dhdBRnG3sIq/Ldj0C5TEj5OvRxplLNi3sifz37yUR9BoI4ibwvgQa7lNpqr+x8KXEjL0
	0
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr28070435e9.5.1796382040253;
        Fri, 04 Dec 2026 03:00:40 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6b5fdesm24860445e9.2.2026.12.04.03.00.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:00:39 -0800 (PST)
Message-ID: <ae97edea-48a1-4511-8744-3f50b3a8b397@gmail.com>
Date: Fri, 4 Dec 2026 12:00:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/35] hugetlbfs: don't zero poisoned pages in a hole
 punch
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
 <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: rf5jznri1b5nqo5sqcreso4ssyguu48b
X-Rspam-User:
X-Rspamd-Queue-Id: DFB43A000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796382049-537872
X-HE-Meta: U2FsdGVkX1+VNhiiQCOSJOssuG8O+k6i6QgsthPc/jwwtUQB5/Cf+GmybALeAs+Ag4TxUJKnTa+AU74FN1zRJoXsWxPsOJAoQn4A7dO9mJgsTjKeaptab2PiEJgBpf3cEkisSkf29YxMGe3yO5zGnsqISls4AV5gTJ1t8wqcfvtD5xH9wjqJgMIACOG6lWS1mCQZ3BHud/BivqDl6HYu2ZWQpNkaD4dR+zSZLjf6GTjvmHB+wb6OSZZ02ymGWbv+44mQXicMeNKO/gecVPXxWfg0NBAhgcaTDcwXZ/3l5Vif97Xdg9aNYUhCzBmWSymcoPNseXuc0QlGVtAGwlA++f+kaUr6onpaIoeMniSSL2fUuwUqYH/p94Vz8d5rxYIzq+G3ymkRrhboR6AanTxLzyNBcunBztY6IYT9n+C7zg++a+4+QYTeKtx+k1fuTpasAZJiMur7KtXRMgiBaI+i2gl+0QRfIEidsncFY2hQ86/bxQwr0xBoEmtYLqqpJw40UaRl8leX0Vx5lsBhvlhSXWtrALLH5FEgoAvETGgeAf1HQNhXAFEAXjf+6Y/JWBniojWW4GU5fzRS9xnEIl2ptYpVWGP2sw/WmQ/Bq/aPoalVoWoDjNYQS1FlePNangkEthLsR5UdON8Hp7ebKqkxMANM4GmJ6BPTFwjVia9KzaNs235KkS4gag2XoD1DQeGTupGoc2wwStJB1HRx7M4T1JQPrskRGr7tl0OMhUvSZO0QJbBEQuUsRyJM5gxgGX5AVpXbjeP+u9mtWbBcih3nJ4f/cp8Ikso+x8wJGatfS9wudUeK8voMo48XZc9epJPwFLTQ7QsiGq8wyq58DHnaK4OKgd5XOEoNU9wPM4GyxlZdiqkiZ8GP9JLAq1+kA1ASo1p2EsI6zFFa2xTLALt2tMwiPS94p38hsDXMatogjtx1vVYn0PducFYseinAmh7xArKTg41sYqF0c8NRNui
 1ZFcrUhd
 /H4VyaEJ0UBZmr4H91EPY7WPfLpE6p/KByPGjHMWo0BHbgZ8rBbMSeA1/Kn+tS6JkhZRLAIUF6Z2eTxzs6/hVH0uX+pvyuNo4lEal03P4upkfGD3opvw67hxbFpzYXAYsDX7O4uj8H6ScpKIqTD9CH3+7+Aw9gpHLJbj89Absbx3sVGJ8rkHKz4pd3MjqEeXfuDQ4cip6EemqW58aKgP2awpCjNz3J6K8DSGT25GW5bfZsaNV+Pv1rRfmEzhd8itARIPfooK4J4IzgvLB60owppTtYQD+Z0qKvFS2hHFZoFhyC1jffbHNO6uENg0v8tOZZGSZDgzomYe9TC/Er3FMwkj9FqJJ2JxlwsNkwtBElfkOds/R3IigcB6v+Ak+Q0gCSA9x1qndfzgyaBfdz5Er3+nFe6i/3m8al7zJ9maKlEilXCLAj6dm9CoX5rJX4efH3DlWoMh0ej4O0cX42dx1Iy7kUM6qKDVcRSsMsnQQTlcgEpHX397iFNlVkWSiy/mkytlZTNcxssK81NagAvDUAXO/f64zG33hllcQ2HH0ulul4gvuZ93yC3MPyJpCbzr9PoaMToKeBGlFbEy2rXTpt9DeXF0+d7JMgyvSt20Vz8/TfufQq77/iaBBVLFdVjOb07N3XAMRs9A70oh9vemOVJ4VZ22y0vX34wPb9esI2cZ7CaJHwSrW/i7qWd+oTlf0QfkzkjBjsB4pF2Y2ADuYuAQgzQmS5I287eRq9EQwTDa+NZialzrTLKlJ78o7dJf5vXLM5Ng9bHk/5ETxRmXvyoU/oQdNI7DgfI8CtbIwXsTR7WY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
> 
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
> 
> Let's fix it by simply not zeroing poisoned folios. We don't really care
> about their content: the folio can no longer be mapped, and read() only
> returns data up to the first poisoned page.
> 
> Only zeroing the pages that are not poisoned would need more thought, as
> we cannot reliably identify the poisoned pages; that is future work.
> 
> Note that a folio that gets poisoned concurrently, after we checked it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
> 
> This has low urgency, as it requires a hole punch on a poisoned folio.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

