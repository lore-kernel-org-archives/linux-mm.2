Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18346606A33B
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXyoil35
Received: by kanga.kvack.org (Postfix)
	id 3497F6B05B5; Fri,  4 Dec 2026 05:58:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F9DE6B05BA; Fri,  4 Dec 2026 05:58:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C19B6B05C5; Fri,  4 Dec 2026 05:58:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DA5DE6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:58:20 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 10091A035A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:58:20 +0000 (UTC)
X-FDA: 85506001560.23.D283022
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf27.hostedemail.com (Postfix) with ESMTP id 239D140006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:58:18 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FXyoil35;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381898;
	b=r611g8Cd1O/lcATtdayCUAhuZl4730HdH/7yc0B2cmIsr8XWBeSi9Fid1KYL1qLmf+lWEt
	HPO2Ft1zqv4gEroWfBQxvSsAQ2Q+BNxIZT3i/QIte2TrJT5hYlxAJxHiRKEWjsdo5qS4Ac
	7x+VYHuoE49r8Bra+yCtaPnGMmot6rk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381898;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YjCet3Hs5ZF2AWBKnxrEpOa2Ow1nzsyQ1/K1K+iZbdQ=;
	b=oBm/O1Q+knqbOJIG2WnPQHKhCavWUBXlnbDJ2HBEcr9tLGpt4ao2P0YwJuvfPniSEgx8S+
	NJZOiOLIHsLfwlBGK7d4yFW97SOJEi/asZrYxY0ajgUt1wjftDYtls0B+S9NbLqLRPTK3n
	bO0ioiuOLsAx1++0CiCMFeXgFujNFVc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FXyoil35;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso395029f8f.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381897; x=1796986697; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjCet3Hs5ZF2AWBKnxrEpOa2Ow1nzsyQ1/K1K+iZbdQ=;
        b=FXyoil35NLAREnr0HbY0/c7KUUzIf53HGEmTy7vt22TJvOpFyDOsdyGQm+GGwSZ3dl
         VgH4U/ZkYjwYulrT4nrLyhJrEI0mG3sTw73qDfgmDJsd7kW+VH7e9R2F/jB4tMx1bPcm
         qnZtdUjh8cjh1+fB3trLWuQKX/yUb4wliK8DOC57gJbUEEiQ4JdfXZCii2MXcatVGlTc
         yys/SPCahsMix2aCazc7HskvndnoP5cMTCZRNrwx1iTF3lW6lOxLTEOP0UCnjrI4mZVy
         aI+VqX/8SGRbAAjN9aFVjAi8MMsHntl5xLpszX2tA1jrvcCNv4E6ZN58jUojfwdkcrgW
         A4BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381897; x=1796986697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjCet3Hs5ZF2AWBKnxrEpOa2Ow1nzsyQ1/K1K+iZbdQ=;
        b=uHklCwMczSZpNJKbpYVip1X6gTpaP73yQ3Bwj2lt7biMH3Il2vmWYV7TUrmEBFQCwC
         kuSgntvDKDpBeTNWMSKpDmYyu0nO1IOgEJzMwFmIdBBI2iUh89OYucMCPjijR5Tpwxjy
         osz6kmndUYx+ZXc6wyUmx7+rKIcfbd88O6aXO9tWCjpwpQtgtt+gmb+SVT4WFQNp2hk2
         wgqbf1NPzMdrjYXFVU894L5KhIZt/Ren7b0vLMUXYkpY7ZrF4nI9tceqHPkp/ID7lePE
         p3r+/5Rxdff3tkN/zNYAAp+Qx+4pJWErw2u5I5szdXyrbPBnKUF8RBF5wi3DBMCgrN13
         L88Q==
X-Gm-Message-State: APuU4Z8abPsCGl0X4I1P6lv86VtpPhb47UO8HyBx97qEKKUJAZWWpuuU
	K6R0T5h8zBPVMwymhI2bFN0++ti3AAqarsB3vXO4mARsTjAu4pZhwyn2
X-Gm-Gg: AZFdTZc25IpRDP92hbSija/yf3xTeXnDyk3vCkgPROgQnkirFPGqne8pJBQBetdDoCC
	/DTBwbpvTLaf1hLDp1CyAraxxnFy2khnbuJ+AGdaH3fMiZJUsB51VtfhgQUzLVvs86xAzYS0qMd
	jDrLAAl+MPLHUZrL2AMfCYK7xe8rg3YvLFYIyaFGSVqzAaF3WFAJ1F265XqJHfCVdY1ssIJwVWA
	vCPiaOVntCxnu5TT/iVIwTbzZCBpi7rCfxHLnk0r13H35eeryIq94hskYPtyqahaXbX9hmMa6ok
	3DG7GwYKkivLU1yDrW77Zx9aZwlF7kjCaWuJjbN7Dajn4U+EX7rdkg5PLsDWEZDsaVkSjxSNaan
	UY3dzGjx4rVeqIw2njWi2wJKwCVKEkJOVSzjlZyELCh7tdYfunZlfvfEvhYdTOVz2OJAzgRK0vH
	K3I7XUMgTuoqfaKWgkD+a8ev2vCYrL6EK0gjn6is0+F6kR5YXC2JuNCTb5X1UUl2JewOpVwH0kv
	KGnLNlOYWUuWhf94h1cP/EeejHwhLSOxlRjPWhZqhScf8KxMHlN+TD3B4ZkhGqhjD5B5DErMe7M
	O3SR2lSHTdxQQlmI3Zq5+POx8QQ7TcJpN1K5Veo72z5pgEW71q+likCI
X-Received: by 2002:a5d:56ce:0:b0:4cb:8315:ba1a with SMTP id ffacd0b85a97d-4d1ec91887fmr2597102f8f.50.1796381896721;
        Fri, 04 Dec 2026 02:58:16 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm5856187f8f.9.2026.12.04.02.58.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:58:16 -0800 (PST)
Message-ID: <f36fdb19-e61b-45ef-a356-fb47a1751a7e@gmail.com>
Date: Fri, 4 Dec 2026 11:58:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 14/35] hugetlbfs: fix integer overflow when punching
 holes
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
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4z4ft6aowoechzc7dpsmgnrmpufc7aei
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 239D140006
X-HE-Tag: 1796381897-36377
X-HE-Meta: U2FsdGVkX1/wUbtpJBRheGELbA1Eqyh/VO8OczP1Fk07ijJBcEMJYoWuBVpEjRuOZu/GEbE6FuQNS785TO0/I6U5WkIRPvr+ewTXNM2skSvpbBafR1RG1WaDYAlxnHH17gk5NEnSASMUfC1ojKBewgz2NSIPD7UbaVQsBbR8GZbuHXNOe/1q2XfVpqcOM/opOaPOr6pi6h946+jSA1RVL1rtN/caZ2V8UEL8fpS4jMiu72OyA/wmMNt1820sG4xPQsUbcybhjaLbl6IBFEWELd8dTBbx8mqvwQvf1WT1Y58MfqrBCEu3QGOmqYTYyvvS+NzBimMUPohQo+Pjihhqi4zG72haKyAMYbWpIRjXyHykD/yFCclpUV+a8PUEufKrL+/DqzZZ4WHT74tszxMxxS604YjGvYmPf6kCxsNbheJEe6C9+GnsP+70uTA6gY3URENkYLJGCAndcxxI6wCK+ME0rxAdLD5A16bXH0YbaVrIFsi0HrkMeuVkJPM/mERDEcrIbVux20O4D5Btc9b2TkAB7HJMPrSVdTlLOWB4GDedaOxUDpaQrU7ym8zZCzWS9Wu6IFJvFwFa1RjgcHQ61QEBLfBOtzSJ5PUmeG7fP98L7zF06ZqfuvobBjGo2RrtymunP1fR5Vjzx5iPW2Pev/u1OJaYvtS7zNoInymAgWrxAUH3P43NmN/DKr8lJrBnHvYaQBDKSgcpKNRKwSC5xOIsoaz/ZVTCoWC1KM83dLgvl80SQmiOXqRhvKAj140rVEg82AcFHA2K26qtQezrLBeu87velyIL+Lho/A3YDKy3toXIKln4NDVf+MSt+iYFEsfHkE2MxMiDXwwgNAWqJlRp6yAfGFSXQdsA0TgETzAXE7vZXUUq4jVF5eUG+onz8UJ8i+/De7eOY9h5Se0e3rqx/+LTjERERLmDi2mljQDPsqlRZr0Bo83QdF/3rVXYr1Soln8kNNRyNKm7HJ2
 JEF0AaFZ
 q7crxBQF2puVO5MRiU9xiswoI1VQXxlq+TStUL9i9IdWDBdQTbpkDYYRHtXn5Cq7KLjO7C0fy69wrnyWuCQj8MR9SLj1QZ6sLkMpvKtqTwVqt8eufY76YBMvDxvgiBk779ZiG81+evWgpebdHWZ8vQbrtNB+tAVoJphS/5ExRI0KG8oqclCbGQudJ5MjzyKVAJw7v3U9MPxfm+gh0+zY/jE/RDI74Ig9Fid0lQzJflOpplpob+KJEivMQnTihdFD+THv1Kdiv38QAA6g5elVOGAeLu240Sl9bvGbFuVba+wjE2y46WFZaIo9cZJcjgVg/8Nx1EmfHb2SnIr3fp/L6SgS1ko77sC0AF01XzQkHDoqfv203d4m5f1/IazTOMWDSQ09kDjCKuIEJexhJ0O2FQvVOrVLWpc/sBg7oWqc0LAv/GTqaRxFdjBb25VsH+FzhA8jmauavH/Ce6shmI31pMo2FWILN5EJbDt+8TWeFCVmNhJFE+78sZmb+t2ycHKowoLU1RxZMXXDMFJ5gSjoQQFDq+M3ycQXVfqjG+Cy+8+FuXfmhNT6Lg2hQDH5dBS0AIFj7R2vE8k3+OrE20BCjysxPg/31NBwNMJYP/rRTB8AgGpRB42n6sTD43i6Kpc0NIoK5wPyGLUQtyaEuGb/7Gmgr7V9a/ZZ4Z3bCcN55o/Y0qyGcNLs+a1+Trg7+kTr06RD9Etg6VC75ZICXf/99itethhMeq7CuqEaCDoHIw6wE8cRyd54yxPptWLMQY7bwl8Cw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_punch_hole() rounds up the offset to find the first full huge
> page in the hole, and zeroes the partial huge page before it, starting at
> the offset.
> 
> However, if the offset falls into the last possible huge page below
> LLONG_MAX, but not at its start, rounding up overflows and hole_start
> becomes LLONG_MIN.
> 
> Consequently, we will zero from the start of that huge page, not from the
> offset.
> 
> Reproduced by allocating that huge page with fallocate(), placing data in
> it through udmabuf, and punching a hole starting inside it: the data
> before the hole gets zeroed.
> 
> Let's fix it by clamping hole_start to offset + len on overflow, as
> there are no full huge pages in the hole in that case.
> 
> This has low urgency: hugetlbfs supports neither write() nor mmap() of
> that last huge page, so only something like udmabuf could place data
> there, which no reasonable use case does. No need to CC stable.
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr

-- 
cheers,
jose a. p-a

