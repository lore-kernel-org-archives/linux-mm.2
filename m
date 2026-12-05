Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A2AC606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRDbX7nl
Received: by kanga.kvack.org (Postfix)
	id AAB2C6B05B6; Sat,  5 Dec 2026 07:15:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A817C6B05B7; Sat,  5 Dec 2026 07:15:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9976F6B05B8; Sat,  5 Dec 2026 07:15:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 722CB6B05B6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:15:37 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0589B140391
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:15:36 +0000 (UTC)
X-FDA: 85509825114.16.14FECB3
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2714320009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:15:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RRDbX7nl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796472935;
	b=Zk3UpNYbWN/JI4aDLl8VA88ORGvl/agmBwowFlHfcrVCUcveLkmchEPPGTOCgEQ+YDLF/Y
	Mr/Elezy6ySDProWb/IDT7ezQgLAJ5vQWbiD5jdeSqNhgBBIYYvCor+7EDrLT2pAGWz+BP
	0Wk61njVj807+FsuAGP8DR6/5/1D/qw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796472935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eLK3Bw1NzOKzIUF0h8AHZZnNbgtzT0hGeZiU/uLFLtE=;
	b=yZwy78npwDnE4oD6AlO3IFBZuuPTA2LIyFeSqEIOkM9qkmFXBSlT4z3nlqYLRjJvqcUWBY
	BvC+0zbTbfGfvGu9eR7TPHoUkGSL/A9REMqDNRrQ46TOseBKowWS+AQzEm7qDKTqMaXbHG
	vL5jemEy1zRt9w6Fv4zPp37t6zeAm0E=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RRDbX7nl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so17932705e9.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 04:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472934; x=1797077734; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eLK3Bw1NzOKzIUF0h8AHZZnNbgtzT0hGeZiU/uLFLtE=;
        b=RRDbX7nlEOlR+C8/ADdDK7IGgvpoN/yk/tHg0EfakmPQq9R0cR8+U+TelOI9tTsIuo
         4uCTkFBMcvioEs+alSM+Pt34bO7dbwOXsufIE9gD+Atvcjbb8upUNwVH3sgIN9rjXV2l
         k+kArWEQDDYS2jxNCm/4FKVYVOJl0pKqHLd670Q3xczWKTFDeAkEJW6p/A3dPCstpqPZ
         z/Cg9hZv2ep7vb8/XiyR6l933IpeqTXqQPAUfG/IZlrYMek/b7iEABbZ7GSCm0QxE0p3
         JPB8IOMHAXTb8WILGSJWgsfUbnZxDi9hU+kK/B54ej+jHOu1ZxNTjqSvp9os6Kpu7O9F
         6K1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472934; x=1797077734;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eLK3Bw1NzOKzIUF0h8AHZZnNbgtzT0hGeZiU/uLFLtE=;
        b=XftFVhLSqhJrAoO8bRVQ/eguzN0eM5CTds1pmQC2gE68NzMjQs0Rs1z3JxeNEwpDD2
         hsv+JOhV440z3ww62b72v8UMh0PBXbxsNfsber7eANgW6D2L4NyuflKY5lS8CFVVMKU5
         IzK9qbaLJNDCU2oqy0tDokUEXU9kPi/3BzL4VbEO+U+rcUKrdxNeiXPG7q5XAQazvfWc
         HFQHh+7iD/yxVop9ONyZsCmlJTbVjpI+3eojYS53+gWlDKIXECqGle2/cPELf2WkVmGj
         UBQzp5VeO6pyKIGCDwuwmzvg1KBpaNsBLM4VjMl+PZ18e5TeKlcJriRlDHedbh9IZbwB
         Jpyg==
X-Gm-Message-State: APuU4Z8qMm5x+xk0aAbBw2cPWyMFYYu1+cklzlcEHYndSiBXUrvyzSJA
	nGubYRCJdfR1c4xPwCiOS4NcxTbnnSC1xmweY/gwxI4gyZTLEFBL93+N
X-Gm-Gg: AZFdTZdf9EcQv6AaLcZmfOTzEAkfzCoB/kW9dsvFr5XMA9FswhamD8CaLgOMvYafU0k
	V7/D8BejF9anRzG5jH+4d/rcd6Z5EEr+PxI00e0XjxA1mEBGqZL/54fnWCbhmkIknbkKeovOe0D
	zgybr2TIkgYOT6bV76hA7s3P2CKDun2i0oEmUTnRldzZbmV6tNJETgm+mqzf58Q0XFk+lK4Qh7J
	evvpbiNCMiXvIuQ7+NmPJ7sTIoAG9ODVCowMqYXDIqhEdDD3t1LddfctF+alfgxNZubgWj2eolV
	dTaaElrdYzg8AGBtjJjmGvjgRN8HtLCV8NCO2J1fXnY2CnB9Jufm3bQxkzaf1Qe75TYh+gJw+2P
	N3oESmUSMYjIi+fmvg7eQt4ZRfYVmDJWeSi+SsOGr4OHaC8fUbauGKht2SV5qEfbKYfyyA0dsDN
	0TV5BFkspLqfjvTpwoRXcxFgXuUzLXgmrPeH6I12NMLY92Ted04M7xreiFFchtkYtig3Pdebk/p
	ErteUG7EEiua/ChAD4aZbvL+GSfzswktyxNyFecgjPAKljEKFbWhQzHuqO6+iq5sKR6MGmrmSwY
	54lpPdNhjakGe99orGYJASdCBZYEVlbHKgFHHy1Inbf5xn9Xraeief8=
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr93634795e9.24.1796472933602;
        Sat, 05 Dec 2026 04:15:33 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f8casm130670575e9.9.2026.12.05.04.15.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:15:32 -0800 (PST)
Message-ID: <ec66670f-72f8-4f36-96cb-80ad2cbaf960@gmail.com>
Date: Sat, 5 Dec 2026 13:15:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 35/35] mm/hugetlb: resolve protnone faults without a
 uffd bit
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
Content-Language: en-US
In-Reply-To: <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2714320009
X-Stat-Signature: acr186wq7h3f1xkinqhtmt15cf5k9guo
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796472934-432135
X-HE-Meta: U2FsdGVkX1+p+JJ9RemTZj/xOAeueig9a0SnnYOUrP7/VbRPoNWqDWXlmZ+ZctjX5WEHIWvjKp6I1X7iPE8R5iMmNmXpIYKYlQCHVGlVNFBwciV74o4gmOUCX5bU6xy8LcAE/tNuN5BKHjihK6p0nou17KfuYZQ1rmycrts98Z+bYcDIrUjqUcAQe3oVQb4TfohIPk/b2+O7HnFnNKt6R3KubzcibC3LtZtAtDQ2lykeaoRyvXnNtgqVYSKK+NuQHBqJOFX+R1bpDFwvCd+flrqyHp14rS7EBDg/Scg4HJMD04tyo59rEkBfAKrrddFH3dLFBoIF1wvTSck1y6xflzDibGeZlq1aslXxD1EQrzrWeIxigc9IPOMiehCMHZyVTTTfPgp5L6PXNZk6ZjalYaXgSstNgwwNvKbOgNKmQ1qR4bseMcSxBdx6OgNS12+Ik+UMEjejoUDXI9ezyIVjtPoBz5xmMZ5A7LeO4cVjbC7QHh99Kom6ylWejVtx+Ayg9npdwY7Qu5Qa/W2ZuQCiJR9veUOosbEqExOiuk5yWUb/TIFA9FrMzQFUjZyExmYTRoY411pdZ9gsUtnaji0bYAAjpktPF7QJ43jLpPcr8wXk6BlUPapCL9nIrsVEn3goIpdya5WzeZia1mwTcijKM5FaVicT4KxJGoyvuvaeq0ekcN5HgFq1m4fK/Hv5b30U08AFLsX6MpCGNuHE7XHu9Sa5nx989cjQGemcYWUDm8f3KZy3E5RE0cEmX+ro/dDkRv50UjI4WavH9gQD3fDb8nbcJs2wOedWO4szDLEO9OctADjywLONW1B25OuwVuBUtjvEBOKX7pCTrjPq6CqIwTD72MySYozzJ2tqRp11yzsaAO5OI1khrXxZFAUSkK6aT0N4awwPPrYwkQnG0mjfmus6oAQswEKb0a5USXZp9PMeaZl84c2zzwxFRxKrilwxvz7286A7aKAD0f9PFvp
 6ejYrJtS
 JtuEejXHl8xVPTx6o4MQHEusz5q4KBN/gfZ1jJLWQ34f2q5eM9R84SStJN1mYbxLYSNaEPnLmOpVY1BT6gvl6C/QKMJ+Sau00nBcthNKE4WzrPDNEZnMj0wgcvQbnKquyCc4zeWS31USrdmwUuUG+jKM/uzJNuvWnPvE5HrLXOh4MDIrCNGRmSKS5AmAgacePXu+6fa+7TxoPQb70BOckCClAl490NrgH/+h7o3AS7zByVDc4lcwjXzE0jNsyHkWcRjeJGMea08SAxWB2Y4bgMDdCNDJEve7Hai0BAFT+h10MR7rvImarSokoAY1n8taIBHvojI/bl4pdTmAZvMCAKpCIPxT8cuQs8gQzmvTZI7+LrUAZE9NgL68wUL8hl0v7dLj/NvELDYoLoFC2ETOc0IOknt8vSedaqkt9RB6442izRUxzq9e7ODFpSZ9kbLx/DHhIqUSi3ziC/9949tLlfH9znm6gmw3+tE/WVuSBxLP1Qe2/NxXZoZ8WJ4b6AEqdPN8hGsHRptRvfKG7npHAX6hpHBv4cvXybNGqcxq5jgGaYg37rTfni4oMDmdqIKNZed0C67ZmVESpdX0ctzIpvK+9ZQASRiks5vjJHNdNCR5nsQBRIQtr7sPURT1T3xFUPIr80VhWsnwHTBVWL69x71/wyssmn595sZSyxia+o67rF53VeFO3tzPdcy51OoaIgieM6Y2IIKlkjav9g2jOhf0j4em0dUF1pwDxBlj93U0oDgk+hQxn0IFmbdVJd0Cs+kyZGeFFepdChRWkZzWfaY3viA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> hugetlb_fault() only restores the protection of protnone entries that
> have the uffd bit set, assuming that accessible VMAs cannot have other
> protnone entries. If such an entry existed nevertheless, any access to
> it would result in an endless fault loop.
> 
> We are not aware of a way to trigger this: paths that drop the uffd bit
> (fork(), mremap(), unregistering) restore the protection, and
> remove_migration_pte() only drops the uffd bit for writable migration
> entries, which cannot be created from protnone entries.
> 
> Let's be defensive and make any protnone entry in an accessible VMA
> accessible again, unless it is an RWP fault that has to be reported to
> user space, like do_numa_page() does for small folios.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

