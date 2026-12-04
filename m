Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64D47606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWahDub2
Received: by kanga.kvack.org (Postfix)
	id 1C2496B05B5; Fri,  4 Dec 2026 05:40:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 199C16B05B6; Fri,  4 Dec 2026 05:40:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0622D6B05B8; Fri,  4 Dec 2026 05:40:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CBCCB6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:40:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5058880331
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:40:18 +0000 (UTC)
X-FDA: 85505956116.12.E5F07A6
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7002B100007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:40:16 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FWahDub2;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796380816;
	b=P9pM/8CaKVC4JjalN7SAnwbJ8yrn7eSlhCT91Rnmk4fUvqLLBn+Fzj7IEL1dhb27+8Zmrt
	jGvoBM+KvmIKuV/LCOrCENxWADarNJhdi8QHR0xYHCsHVkiHA3WR20w1L8gQIoAxQDeNHQ
	1m6/LoKAkccZbHbUZ24Z/LbLq21eXDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796380816;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
	b=4BLTpd/uHEwSWvQ8/f+7F349CD2+q2XQkYCAdzQa129ZajUbljn8P6Z95/R/d0KeIqIjhZ
	yJ44kX/gA/GVQ8h7vQcQkmqf82novhwa/rPWs++F7Ich/wpc8ALbBFnvlITUIuCL7SYx8w
	+vRGdmvrwVuL0XKoEaH3caFhn5Jgzuw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FWahDub2;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso743455f8f.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380815; x=1796985615; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=FWahDub2AT/KDXBYTn9WIdQgASkeQt6BR8AwtYYNZ9xzBsQJv8RlXedtOjTAWfYD4X
         nuwSBcb+aEZkJsW92Q8sVZJC/tYj+oTC3sMMD8kB246CxcSc5MipwqtlM3Bar/G1iP5e
         /zxj7AVuryylIDAhq1/XJlwMd9P1MgvtBVm+bfTPNtKU7HbgHOyLCj6EZPCjTIlkFuLe
         PSWBDS8Qfx9QJoahOggo2j4d2YxvIqGU1/IR7jGpJOb+Q5iiI97BdPhhDDnONydn81eF
         31Etg9gBnK7sjizSyeXMOkLzdue2Pqp/gyGfTT5pN9L+HiJOjeqmiLu2EeYJgBM6jhg4
         TKuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380815; x=1796985615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=mqRQ22pw/zI2ATJCGousplkEQ2CpboCqsRbMBxq4YZsolEHG6y9GbUUg/GoyZOSpyn
         qHT4QXOi3C3WXIAGSWNHl5IK+sBBw75+/bflpYXeZB241SWOM+KOlJ9/8fJ8PFSkg4DX
         +U1DrOMeIK8L320nWR1aleVxjj34jqr4kiLLCJAOD5dPI7+/3RwccTl4cXrye9G/Uenq
         XoFY+JQOwOGctxvzjKGayYLFh/ZlSBexzZaw37n+MaD2oW3oktB3F2WMQ5NNCexAoP9E
         TVyz2OKuxBm6lxEporS1eoIji24AOWGnNL56cNKXMQO5XkKOQhToCKmV0m7TT2Kbuogo
         RMLQ==
X-Gm-Message-State: APuU4Z/tV0ChY6Jjv39JweDCW+ODOFHSCPax4dI+MnonYn0taIyYfxpJ
	Qn1wWjOm69ponL/DdPUpRjxAAGVr5ZKHrtK6IKOJiOp4oZrPUrziOpu2
X-Gm-Gg: AZFdTZdzMCpKhhmqGbsEAdMSE8ESPpHeWNlht2hafnN5dtyTsrAmv4zKV7cOuzKvI6E
	NvpGd/wEydFtJpN+J7qHeAhwhY5EUX2eYNAhZsN3+0jabAsMPUlqgrvS43DGfmj/5PL7GDK8IWR
	nHWY0WN7KFxAI4sn49keJ1MksTYT0kji6oVD0wu+X4ICTuc5lAjCHz44CZbJfrCtricrrOB1dE4
	RvTnAzZIS+9LfXJOojkofZQUVIfA393uKu9RfXJflre0M6PyRTA7lnQNtKG3soeYyrNDkTzOLXH
	LAORu2kw7tS4svvCabqMfi7nh06I7FfTcpr3p9KHpCaKDLdPOrXjCkdLilHm4hJgm7TunJncLiB
	BQDyWTOgDGN4MiyWnZ1FnW1ZCzEurgb0VbczgEBM/qVMkypMJieSyVvUFj/Exm5i/DmYnQhWiQn
	aSvFLk5Zwv2c4972kPI8FUFzzVd0Xh3ux0P/M3Rol4M7vi7pVFCpPyOvQbHl6/yXZjP8uoRjmk6
	FuejjhxPHIx/qJow5II6NwRYEKgaPzfMRRUJUDpIcdlqgqEu63jFRCTccGT7SwR7KAfzssNWEVO
	by8QaU34wy/FyNq7un6VejxLcbP/MjorUvQHegDmnLJ+a8Buz1/oyyg=
X-Received: by 2002:a05:6000:61e:b0:493:8847:841b with SMTP id ffacd0b85a97d-4d1e8db7bafmr2818374f8f.19.1796380814929;
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1058068f8f.6.2026.12.04.02.40.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Message-ID: <b51445b1-c983-4de1-9c84-e97b8bcc913a@gmail.com>
Date: Fri, 4 Dec 2026 11:40:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/35] mm/memfd: mark new hugetlb folios migratable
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
 <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7002B100007
X-Rspam-User:
X-Stat-Signature: ybteawg81uyy3fxt1jjj3jigezm6zni3
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796380816-128013
X-HE-Meta: U2FsdGVkX19oSyeWPNUaC1IgGTDcGj/IULpV+LB/mRlg6Z9QH+5tzgkvfe+fiw/t8MdTww6YwKEjktl07KxeN0M+95tOcIY1SrnJjbEOCe63ioNWI0qZZrQw5oOxb5NSEy2nWmIyFU8pafGcVhNRVyrsvdke1cNbVZ+jJb6/sQ1vQJOReSrRmnpkPh9zqvcl5vfa22iEXsyrDz3QoxqW73MphBNNx/l2XsVm2U/Nm7Nz7rLJSZMbfhQFHv/z6dyTb5muS1mUY6pGP9M5nJn6LpaQ8Pl5EGzKqNe2fE59CB4dDM4pUyjLOw3g35k2SNtiYVma/knPULLmnNWKYCarQm1SbSbxbBucUQCD7l+ADwtiRTInO50aLx1yaF3N46r77IFQw2uZ0MXglj30zy7ynGN9dvw0BfpxMDv6fRVE2xtspiuiz8xyT3ueeHzG1Fix9e6gXx+ByQCAnj04zIj1xlbY845K9OLGJ4wMbOffSbwDgqi5Bc/H0MvUNRA3sVyhI7fotA8WY0vl1pLAGPlUljKUOQbzBHU05qibmLiaAT3jH9JvO2NuKSQTNlLAo5M0liP/7bxCrK/A7mi3YehWy72rS7NAI1Bu/q8HzR/wktwHhM0w7qVJeLbxVdniwx2yFjpkZ2a+f3hd8zxOKGbd3ZH1lr0C66lPfKxOQLOhdQEZty/OCfrSi03pzG3aKJ1b5poxIOEjkR0XGbdVQcBRSuT3t3cSQAld3BzgH30GalU5N5TnMVg9r6HYvMFLTMAUC7grWPEPzjJID+2b6aRgPw9Z9R4UerilpdXyFtqJrQsiedFNYYWOn+sYrG27ujv1hTOMol+jeO2Qi8muTLkpnpWavYMQ8kpbIshpSVE6gFxTc16v2YOPI/pd325ckV3PZ2uvfgt6YD0FLGoBm5jlW2uh5gRipg/rBDVrK5kdYZoyYYbaK6TvsaDAlW+3l0a+wI3g5nj3P1ERuZ9H2Au
 FWnCeS2e
 2ilWku0MUqN5EUCcc3r7Jk0XnsX+ztH91PEo5ZwHQuUfh2+wfxyHFyMAI63y8Q/aGlblYoejNQ/77h/wSIz8m3aYQJkI95Se+NkaynAoZ5CSlAv+oB68WAfZiahKQLG53BApULPJfDpmeluN89dPy5kE7jAjJA5WuXDRlDwre8Biltwh7eZbOpkXMLxl7W+rLxGJhx5PYJAXIC3DEI1eZ9T/ZmjmtVIzcl+b8doXSvu0xM/Gf/9lZRiVWSge3FrIWLvyVZdG6UstswDuX1M5fNAluXXLtQVmp9lrpAoWEvxEh5wRod4tPjlcVke2WzSqiZw/TsiFZmn+GfEI4CUVsXK+zK84dhvrX3PlA9ZVqbgZAWRBApZMaL1EeWczV7DZc0SryaxIUiqasK7Et3MdJXFHpyAdRHb3hy3GtcpPtLVhGyUOQZfEEzT2K5oJ56/9z0ZSyggI9KV/dwupGSodlQBr2UjmMXifW7EfPzuMdxE/6AZbSb2zC2irFkkzalU8QogfleD8NLyA5f5rLZQolP5Olpw3qhn1TEmhHANFJ2L7pQxftJtqzNm36a4WWnMpL3qU6HzLORJHjhIGWVYtp5CjPnpsDRc7HhCvzmfiDGuWqKDreoQb2ZkwLiK74QKZV8LBhwLEjUrFLOjjgdf7/BrvI2k+S5obmmZ3iDhCMQU1bxIsAVQzPu+yhFC0GSZRAeSIMhZ1JlnUrdbHxMApCJ/dgYBJJ31fO2Jw30NfO6g5nlQx1mJsd4Rn50oJ35kXXu2s3L9HWWZZHvdCRitNp5To2qQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
> never sets it migratable, unlike hugetlb_no_page() and
> hugetlbfs_fallocate().
> 
> Later faults will find it as an existing folio and never set the
> migratable flag.
> 
> Such a folio can never be isolated for migration, even once it is no
> longer pinned, which breaks memory offlining, alloc_contig_range() and
> memory failure handling.
> 
> Let's fix it by setting the new folio migratable after adding it to the
> page cache, like hugetlbfs_fallocate() already does.
> 
> This has low urgency.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

