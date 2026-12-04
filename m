Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C12B606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfHtSUSW
Received: by kanga.kvack.org (Postfix)
	id 24D696B00EF; Fri,  4 Dec 2026 05:32:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D6FD6B05B7; Fri,  4 Dec 2026 05:32:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 077DF6B05B8; Fri,  4 Dec 2026 05:32:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DA6DB6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:32:32 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D3B50C032A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:32:30 +0000 (UTC)
X-FDA: 85505936460.04.3A3BDD2
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf02.hostedemail.com (Postfix) with ESMTP id EA3FC80009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:32:28 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YfHtSUSW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796380349;
	b=eZVY+vMmJKilKm6sbB2Qavfkac0VbbovYDZhd+JK9Bw1xic3IB/wTRh2G4kgsHeilGwB/4
	rJkvTfcjgoJ9O1Fmo1OfpD0Fy72kg7yXwbmyxPfIckIA6l+FyOJqj9mk1vv6kMcfslq+0P
	81459POR8KGvf3wmUtP7Y2qVsvQlrsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796380349;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
	b=LacMiXoGOWqs1dTPmQsggYARgsU0g+zQ6DyGKKgusYfbQUoJEa85hE8b4VIUIamSGZ6AB+
	uV0nzAwy4tkBrM2vmJwwWeebefC352lGPGcDs0yyNOaX0WkGF16RdIe6Z9VPrLy470r8Sp
	GKDgCsOIExDVIS4D1VaoFDOH2cR3M70=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YfHtSUSW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so521855f8f.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380347; x=1796985147; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=YfHtSUSWMX+B1pmCiIvo9XVBEkkjdoXGISCelDopXabQTuAkV1JvgyTpvLUWKOQo3Z
         bLEeWeU3aJJ7ZYZ3dYFJtO4Zxpgh+SWpHRl7vdV855VHSDDRNTvlvTGnJA6UNmYlr8Aa
         VUryaakinALfhlVdnujH+10A+pOymN+bLIkStIqsMGyR0IUe20ZE/8mjVH7mXbns44k9
         LalCUNGc8niS0MhQ/sGAHfDLyhyMRB1l/puyf0Yj34b5DqOdqqGeuHUPRjBBu99nhmwl
         C3HeP6f+xuoOCJleweLzlUzhg7ato4pKshBWtX+ghG0LkYsMQOfbnVuAANzqhkRCcAmp
         Mggw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380347; x=1796985147;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=jONswXuq66GOonYBwJX+Za04QveNVNtt5VKwrzGG9EYwCgmeOgqo03XVdO5lyprrft
         /nC5YnTqGghtfW3sDUbuyrhiR4ubqlJu9nZNAi3z0RC+agTRhLnTIEFmMAM4cimeKHJ8
         l5tVbEWZrCnc6a0Ao9j3AVhQLYaF4hLrgt+Qxi0ZxnXPv8QDMkrjOg9PIAKV+l85ahdq
         JXLgpWJ/8reaMmyRd47BtobslRA5qjMlLkZP3HeVycGcNRILCvotABnKfPCDHdVcY4Az
         VbIZNXaGqA1A+oXfouUKWLWWcvfWR5VzjEtPP1VQ/O60MbUjeU1KUyHocgGG7w1NQ/N2
         jJ2g==
X-Gm-Message-State: APuU4Z8BiM2dsoImvh1TSN8MYYSb6J6v9b1Z9NnHa7oO07gmounNfuwA
	dULpSSeRz7+YT/ubXSjBqxb1ivTwl55rBJnn+gWehI6dPiq/SKvTwyad
X-Gm-Gg: AZFdTZezx6bW/6/cv+uswFlj4cQSzXNdeJ6+9rEUyL08TnxqaPb6Eph5x0xU61AbSb8
	/Via19DOpOXrjx7Cwz+RH4eKNcFt5rG/g1qPQ3mvf5rUJZCRVcpSCEa/bc7vzz/j6jgEbGoRxxg
	h50Hyvg4IMSZWuEJCMUaOPE/PJz7WlO4z0TBw+BhYyIG7sdIzFsIu8pPZNTQSW1D3dSEOCtdkrN
	V2/gVmRYlHubVPzpxwVmorWO8RUackERsaS+yvIjiuIvjHaREq2yNTnIrvSbXChW2tmaqFaKX0S
	q1cXkmXw4XbeymNcZgm0QxmK0HgTrjcisNw4ZkCQEcoq7QKUsDJdJMqKe6Lwlr/rR/IUef0d+WU
	BglaGVw/+dfwEKoYMBJ43T9Yj/TowK5TcV/N1qFRxc7TfDufpEPNts2b2+DMJd+c1yMRLW+f+/o
	WBtoL7rE3UQTbCZvD3gRCVIYNIi3xxypWvtHwiHUNrq9iNI30v96wmfI9E0NsFTouYhRlVy/yDN
	BU3bRZP37qlaZPjcBZPclC+YGZLQcWRuEOdl7W9kgizzDakdlbcsAGK7t/SICAq93beqt5b+R6I
	FHaj2DQuEtPD6XJv8i/KNNYHpYT69ORtNf1+WB3vyghbR2YrckbSRMlGH0pJwu3uG7Mn+P0IwZv
	o
X-Received: by 2002:a05:600d:82e5:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bbeb8afe06mr28985035e9.17.1796380347133;
        Fri, 04 Dec 2026 02:32:27 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1029408f8f.6.2026.12.04.02.32.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:32:26 -0800 (PST)
Message-ID: <c8ca8c96-c9b2-4f2b-860a-3252fb46f064@gmail.com>
Date: Fri, 4 Dec 2026 11:32:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/35] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when
 forking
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
 <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: za3fk3hiz6ax4psiwkg7ojodsec661hb
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EA3FC80009
X-HE-Tag: 1796380348-949376
X-HE-Meta: U2FsdGVkX1+MRLRGVxsSJ1mBKzjj6Ah+WDtyH33AKs89pdxSYmWHruIvRH6xgv7dApnNtu0u5Z27oTlarIv1PCaZTx/iHTfzSVGIL9rbzUhz49wft9ygtTlKIRGIadK1uXcSXHhPrfg4e8qLkFicjYiK3+CPTjybr6/cH+euqpphyDR/IEZGAa6JACmtAEcXGN4dKqU6MThlWz9Qy6xv/73J9GxAGMmI8hQBWcBrr3sB9JmgC+nvyjR7urJzKHC5wF0eT9d8/c9FncvC3U505gIcKtBTEK1hWLRn4UQ+fPC5D4My9AhjpkgGZ1KhQmwwlHt33hAjomuNKlPOfNywgnQY0mzwqru0KUloycCo8LCI1sa3flfb268B7TgMSgZqnVv/Q6watyQuLjomPH3qOjYVDBIVNFcfqPWgCSP/KIUS/DlIdPS/b3lA9N/06Me0OD+7YR+SiUKioGUKJ7vl1pyBKvutGvLH6FMgw7Pqyzhe3Nld74pQoMxaV1MB+rvyzwnact04sBInnOi0dZ17mOfXb9d5L1WlgDkB3fta49B7IH4sCHaVmFCS/t8GYSUg0Zmf9RfVjMxt4MlsLLaVnNqfK+HxA+Ry9initYWXikq5All4RCXWUmDFic37JTliivqrsaARCb4kV/TKeoaJHhsL0EJUvn+QgRG6BOIGW40OiMj3fA3W5idzhj8myGDtsqylhYImWvMdXC08fTW+Kfr98yK2Hs+QJVWMwARwOWCRI2eU8BHCC9pZIctg+lLiONTlpUNjrMEeGQAwZlhN/xnSgqv/ptFdagDgHqBp72Gu5GJ6dkLANKxq9tH7ZKrtRFnTqNWmdX2Q3BpUbRU6Q5eKbTuig5RBUYIR3Lo53KyRFNk9xdYjwzj62cUS1n6lo3R/P0UgRgSeYiWnGqX6U2DQTYUEVaQxot4/KSio7kH/IlZnU5pJ87xAOVYh2nONxZuCBOY1GLvlH20POMB
 aaO83IX3
 SWpxwOsdMemT/53Sjgf7jkllWurCEggHa8vYjw6F0FeINgsNcxjCWREHpe3gvGm0UhRnDcUhylBJy8BV5LQBNukCIYRgCybDC7C14x0RHUy+rz0EuAFJdgHEH/vtPubyzOSG54YpPgwySBHhtdyDUSN401NIr2dSdUMs2Bx2yzvnF0ZvmkViuRZysqWctkDwYLPXMn8WO88BRbCdBx5AGVM3lkQgAABLR2/C+Q8vuneCsYVVI/D2F2PGw57Z4pjLfypvp+opjo9ZJvDGzXGILoFRaSrtZKxJeOnisQg6Jae666+hDkK0tiX90BZCsfFt3WPcPoNgyn0SAtBqAB0Sa0/LP3BKU1yYC5tc/shpm3qvQqzVshJoh/uKo9ujy6ccJ7l+RCjajAEln+RdfhqAEMnCEyL0Sh1e+DUDM2utWIgjOmuTYUNQJZyjY1k9oJ3HL8k+1z43WzjqdLhw72UQI6byFFb/nt/5GsHBKdEF4Cy/Qr6PkKidvmhT2iEAORQrYMgbNlvvApyEMXjPlzOX4Wa5JTBtuNiRMU0saoFdV//e7Yk1wM6x1bzjTMS7n/ft0r15xbvO/218hIPy5mTMyqlbCdC23TGlCjgEXuHA3go2Lt8UKPxUxQeym4qU5Oz3SLByoTQe5yOOsKAGB+AaLt94UoHc9G5rIXmvgNrDFfNrwv0LN0WmdAQUnBvfVJUZveCNUtErwQaIpGRq2AcmM5byz7x9SObD5JwQT3TkOTtlg+I0G6VOwlupkJMYxhj9zLsKMRL0d2V5HmAq6vsvvE/Gq+fGbTVs5HuiAalOZBcvxrNDcHpE/VnpnuG2ZUJHRkvW7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> If a COW fault of the owner of a MAP_PRIVATE hugetlb reservation fails to
> allocate a folio, the owner keeps the folio, and unmap_ref_private()
> unmaps it from all other private VMAs that map it.
> 
> We mark these VMAs with HPAGE_RESV_UNMAPPED, such that future faults in
> them fail instead of looking like the data was lost.
> 
> However, when a process whose VMA has HPAGE_RESV_UNMAPPED set forks,
> hugetlb_dup_vma_private() clears vm_private_data of the child's VMA,
> including HPAGE_RESV_UNMAPPED.
> 
> Consequently, faults in the grandchild of the original process can map a
> page cache folio or a new zeroed folio without any signal, silently
> losing the data.
> 
> Reproduced by forking a child after writing to a folio in a private
> mapping, exhausting the pool such that the COW fault of the owner fails,
> and letting the child fork a grandchild after freeing up the pool again:
> the child gets SIGBUS when accessing the folio, but the grandchild reads
> zeroes.
> 
> Let's fix it by keeping HPAGE_RESV_UNMAPPED when clearing the private
> data of the child's VMA.
> 
> This has low urgency, as it requires a failed COW fault due to an
> exhausted pool, followed by a fork(). No need to CC stable.
> 
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

