Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE31560A5BD0
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=as+Nn9ct
Received: by kanga.kvack.org (Postfix)
	id 1201D6B05BB; Fri,  4 Dec 2026 06:31:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D1396B05BC; Fri,  4 Dec 2026 06:31:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F01D76B05BD; Fri,  4 Dec 2026 06:31:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CBDF26B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:31:42 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 674E2120358
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:31:42 +0000 (UTC)
X-FDA: 85506085644.15.F976EAB
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf26.hostedemail.com (Postfix) with ESMTP id 81604140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:31:40 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=as+Nn9ct;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796383900;
	b=GPcOj+bLHr1cfJIL6W8GBD3Nx/c+Y+E5d5MPmfDX/ZuNOrecr/Ec7TSHGZJlcANsrA2KvB
	/LNiRnPrdhYahe3Zlo5y+OGwcq3DnbtnNiO8bnkCNY3VKyNvHcLPReNnpafmgTj1rtOU3F
	ZmeX5rZldLr18k0oGyiDYodFvfeomjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796383900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lk6hlCDkLZzPkkijHQnk6Qw+vjvdmIDcakQOULDVJNs=;
	b=F914lbwtzTvTbHjjHPq9Vpbag9ugBiIoP0Bod3iD2apgsgQSarHpdwK3egA1ELVHYuR4+P
	ac2ZVdXxIzGhg5mhLzQjw4ypDNirWdilGEjAn5BwSMzXWWFOXtBGEQWWdL06pYHbpY5QGP
	NjOXfC1Wx4waor37XIJw4tnwMouxojQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=as+Nn9ct;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5499315e9.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383899; x=1796988699; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk6hlCDkLZzPkkijHQnk6Qw+vjvdmIDcakQOULDVJNs=;
        b=as+Nn9ctwiuc478qxfDdmXFOEqo+TRsOcVhKQxPbkTYAiEwwmm+Kdn6+B4j7dcxcf5
         NjlLDxbevRmOELgzbVE3ZJVrwbu7T5EMKRXFi6J0KRvZiNWtFqIgzbdNvpbk0v3LbPOg
         tIhyYQ8UKipJXIghmVv2EGh76Zo6/9BAS6zsD9kw+j4WOGBMiedkkvizA7iStra7xan+
         LNyEJH/zdr0IPM3c4gBI0SUqkW6iFHnljAQ9oyxAS449JlQnhG2pzELbz2V3XAeNzDaa
         m+ndcmDHNz02IM+Tb0zOaCyUbXAl1Qb4egEYOeq68O1imnunVmMBO+jYVBhqQxCHYuVa
         Kq9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383899; x=1796988699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lk6hlCDkLZzPkkijHQnk6Qw+vjvdmIDcakQOULDVJNs=;
        b=ml4pc7rW1vQGBt+nt4s3eIS5d9qu18JQUF4ROO/0gbtPUZbl0JTr7xTwE2AqwXk70X
         jUr6PpKucwzcd5Q0/BD/rJz3UDP65EemIWYLO3exbYnPf27mTpmnfBmtrQdOweGnTJdM
         kCqn91burPeopN+7Ek8XSC9u8cglkm8J1frEg1P4nqjDGmfqEtf2BNETG+AGDoL18WVh
         RH4VHOH8+T60j7vOd1653MsjzDQbjYlRYYhvGEBrcK8EeHwz71i7lVvQV0JXUWsCPJAr
         TEBfiA3rcYo2LW1AaPdRgsxqzDnx7ALQAPlPn23ZorPWyJAYqj7sSt8LKg0nXs1ysOzC
         sTrw==
X-Gm-Message-State: APuU4Z9fr7XIsEUi2/BEoDKjGJfMAtE5SsE4SFrUaEIywohWpNptR8S7
	U/uF5Y8FnpyQcuFYegwIe4ZTk1VObVnDXC42BqueY/pL4CQZZ7TyAjV2
X-Gm-Gg: AZFdTZeA/HennP/B22To2sS+BmzG4bRw65u2zaxN3JMfwy9m52i2DGE+2zFTwdtrtq1
	Xcix/HUtdsw7S5I7cFddetJ7FMYQ6O8wgDlGRwan8EBSGhTC6qVandELob8ORVU85V7VYKpum7L
	znyysCosE/nvTjn5GTOBxU5gEy9mWZZr7zC+WvAmBqjP1TcDeANtnXAAojTP5oaW+RrkB0dop4G
	T3tmX7hX0XJZkdbQgaauwcQjBB1IZrwC5uHgCX9DO9uecLGhm7xQAwA1plPTSiXiNRGOGEeLnj7
	V6Kl1WdMpBn9tF43K5SM0K4nx/XlXXbRc6KTQ2JsMnMs6vtebeCpp5nhZZ9vs4x5KIrhZhUJlXI
	rsDUP4svfcnBOWatjzIG06hkmMrAcOifVEYSF2xxUoueScorGmXWUxycxmnRALQCz/f7v1z8U11
	OMteGm0lhO/J9nzJkqwQewegnH8QaUy+PgrQ7uKWEBI6/Mk4Cu274FU2SZddID/B3JMCiwyBUTv
	5vcSZkvX22P7tvSGZLr0MG1MhjAYDdCgajiyIzPfHqdqOxqO3wZ5v3O69QBpqHlBnqaPO5oaHPw
	oc4M8ZEfHeTLC+knsgRlaoTY7SMEATFaj3pX3OzFDle4eObfsiklwQA=
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr30752485e9.25.1796383899028;
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm160240815e9.9.2026.12.04.03.31.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
Message-ID: <38adf826-32aa-4313-89c8-8f5ddeab9918@gmail.com>
Date: Fri, 4 Dec 2026 12:31:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 26/35] mm/rmap: don't fail unmapping hugetlb folios
 from private VMAs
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
 <20261203-hugetlb_fixes_2-v2-26-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-26-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: za6qsjjauuywrb3pmdayyso6x1b5z4kn
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 81604140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796383900-653643
X-HE-Meta: U2FsdGVkX193xiaKtipC6DGB8qmh1hpzzoBnCsOfnHF7tXHx95465QfwdtMHmolOj80TcH5dS0L95MuMhjHf0oyCZl9D2NCw5MJ15R/uA75FJqEG+1sjxHC5dFK7uWogJSbYhg1WvsGGjwxGsj5jH8holRQD2RWDO4n1qxNU2z5QgS9UJov0Pkyb3fG6QAyx6A4XlQ1SlOpA8BY9pfm8H9iOLodBrGrjkOkF900rq0l+OZjByFvfeg9cTTfLaVZ344wPTeqG4jFwojDba0O1Afr6EFcOFeSTIUA65uvjSByzkk0jtXTC91AvHCjNQgWUwQINHH0y8XtFX3LZ3wsdFdWtZLyo2kM0Uvwyvc6NqE018YpKpBRVZubiHqZMJfi1FN2cECuXyHei0hpI7Lvbqoo1RAbfQCEHDeZnRKf8cD4bWoXaNeP4ZCAs4/wcqOoK+Dbb6wqBTsQWdhRj10XhaOFfX7T17PfhF8ON3nlGJmB2PzmLn7Zqjz1Uq2Z6cqr9c06zuGGP9XmTUCNYYCSGyD9RqYdyBwxE4WFrLGU285QZnGHxMCApdxfje0+BixmCn5EufOrfYmcoc15QW8oZA0b/2HTKYWcGlN+6CItFFDgWjRYp9U9GH2eelTXuw6N6wao7vll0JTMcaHY5A1238SWGX8Jeo2TqaizZHMHnKOmKx8fwRm4vf6n1dv8vdVbd4jQj5/FVHGfM1Jq2H95KdHICMykyJCWOUnVcEXYURHGxZZ+FJ4O4pjqzMAgOkG2T1IwoQssjDMhW712QOVDJDFMV3Wgq1OmLXdKIDG3c8FCeIaj5eas/u+Rml4tQbbKgIwlP22kc+9alMQHtn0Bt1Y3Kwh5/s+iYDEHeaEv2N9xVgzAzSQBIcqrc6uKnkurXjBLu0i4pHtuAmb8YtcZabveEd4msViB5qGOiF3zfSXMvS4swlLp3XnTmJNQhCeXVtiV5ZO2vy/XIzl4h4H2
 8OwRmFRP
 jkqHZ2Hqrl/0dgJeoieCRk/IY50EirCsYlLhOjNe/yvE4h5Y9qX4pYTFWQJIhybaqTzXm71ucI8CMt02wUjfCXhFN39pR6JgmtTd/n+F8n0CV32lEv1bFH37kq4LLhPG2xgpl8XE8P9JBLsxWbspuqvXbXeWUsJyeNEcSKvAUzLb+TxAuewiQdnooqN5FC+YfzV0eS0LUn6Za+wifipwlZRfLH9UVhL2GgEdul+gSeBqbUoKZP8gJliNfY+d9N3k4rvPfvlb8Si2/6oCBjCSPsYxLBITeETrJqkmbeSKO4zgdfvt53JVUrEZOsoiCCwFujnxQUVa0IbS7p3VYNIoekAyYOaFO5IUQjHFXZWNF4+S/TDhnGaEcA0z9gj0AAxS+epgwd1v8u90S6G0nd8RhDEq9XgDBtxw32qu6di9PUQWYwHSfrOPUMdkaMHiYQM86AZXlbHwcxUdfcrHR+Glj20+Zln04PxX5dV6zUF1JSLxhdCmg3wHQF83XcvBYkw7vTnW6kbSmNZ8/jaFlejAHUxsNlIhQ/JtNjGYlhIpi7jHo4EKhp/9ZamjStYCbTSFIMvhObuHGlsCGWmwD2gzGeaffcDOwc/wCLfnEz9dE5VPn6u/9zkJ+rIqmGkn99m2wBP1QoAPJCK+aoBtS3g93ELVGWxVOBOi3fCHEXS1MbTD1vp50iNWoZC+XVE/luUYHNfTDCrarcNItCYqAI5I5ju1MLt9WZkqTiqXgo42ZPSs44z4O/ZLHAt6HQsDTS6RMjfkb7rofLhNR3bCSHqO4rDiftg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Before unmapping a hugetlb page cache folio, try_to_migrate_one() and
> try_to_unmap_poisoned_hugetlb_one() try to unshare the PMD table, which
> requires the hugetlb VMA lock in write mode.
> 
> As we already hold the i_mmap_rwsem, we can only trylock it, and give up
> if that fails.
> 
> Since private hugetlb VMAs have a VMA lock as well, the trylock can also
> fail on private VMAs, for example while another thread is faulting in
> that VMA. PMD table sharing does not apply in private VMAs, so there is
> nothing to unshare and we fail for no reason: migration fails more
> often, and memory failure might leave a poisoned folio mapped.
> 
> Let's fix it by only taking the VMA lock and trying to unshare if PMD
> tables can be shared.
> 
> Fortunately, we can drop the anon folio checks now.
> 
> This has low urgency, as it requires racing with, for example, a page
> fault in the private VMA, and migration is usually retried.
> 
> Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

