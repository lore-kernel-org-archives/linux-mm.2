Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42B21606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk+yZv90
Received: by kanga.kvack.org (Postfix)
	id 236086B05B8; Fri,  4 Dec 2026 06:51:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E68A6B05B9; Fri,  4 Dec 2026 06:51:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AF536B05BA; Fri,  4 Dec 2026 06:51:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D7E2D6B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:51:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 777581C3A4C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:51:22 +0000 (UTC)
X-FDA: 85506135204.27.76587FF
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8CCBD80007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:51:20 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Wk+yZv90;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796385080;
	b=n0fqFe0+ODJMWDfe4E0QetZLoPtLWvxwRqGW7FWNgT0wkONakkgKW2vxlzQA9b5f2cSYup
	ry2UiVujtqGI35wSEpatVwm66qmMbyheBTf9Aa0w66PlNv9O3OqPJDNg4pkgjeIXwcIvTI
	IvULii+LBQwK/VgeZKWZT7HK7D1q0qI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796385080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
	b=2nnuhzDgqVSEUF4jsnk3yo9SDpxO0tflsUFK+kLHskYjrQaJ1Ej9zqAEup0QjysYq2k7Lm
	/AYxlVcTo7aTjGfPTbpKWE21g0bE+UvIW0v74rDWIKeHm+1jaHUdPhUCqyHLsAq/wlQ20U
	+Ptx3B9JK45EOl2aDL/Wl9g6bQubU4Q=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Wk+yZv90;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso688894f8f.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385079; x=1796989879; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
        b=Wk+yZv904xCd0DhTeMr4bNr5Z5JW1d36gIqu22WSN9jq3WBWkYqAiL0EvQKQTQUZSf
         yoq3tgE2hD7x48ckzpUg51rfGzxqATVP32lIzel6ZDOdDSbpAtdda8i+5tVkW6peJamG
         Ryt7udbYPvA/+wOo/47qK6tTqRJUyE+pD7PUqJMSMYsTGW/oQQfW6KIOsZfpk7IufbtM
         ez6oP503+3pAgTcx1d96GvHFK8VshAy6b4rb9K+CwMResdV06ZGPUikzQiVG+UwiOmQR
         ixo51G4KBqGUIl6fdSWwbmxhRYDYBEfX3dgf9BBce4hC78FkU0jJb+JQL5xPG1rHts8d
         Jqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385079; x=1796989879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
        b=lnk4dAapUM7zSTGG92N+N5FVUButyteuRjutkYfVPH7x3NG7HvZsbLqqLJY6+rAzdu
         Ae3wYGzDeFxbrxUUhg2hWU1qbfKtrFNiFWuobXky/gD6k7OhNa2txyrPweROy2QIM0mj
         QxH7Occ8do+RxtAwgmtg4XH+VsjCgTC7npDsCYwWDGs0JtfPZxbNaJJxZT7XEwT3drTE
         end0LH6Hfgf70O66Amam710S5qwiEROnk9Od+BgPYLuWRcnQqXnaAH24bVu8P7tYwMKG
         B8Wgl98HjvYVnueh4afrTIekPHXEYdzRkKtrbKOBNLmqkRA6oEiqtGLNZs1yrRKkaSUU
         W9+w==
X-Gm-Message-State: APuU4Z9L5XlGiFiBp3elFNPtfgkJhcAjQBO4gfDRPAvzB4Awga19pwQE
	5WrtyGGiCjuZES4mefdGY3uwdBdXQ7I6TpK5/p7c0kzl2kcYtvUw1Uiq
X-Gm-Gg: AZFdTZf9WcJDtMtfk3RefV8QPyTjHltvKgTrcmNYWa2rmEtyiK4JCqRJK2RS6hSy6kG
	QyqpdTIZOd5Yo7h3br+HfMEtQf0Nw+6jEpSMHiWWrvVnSk2xk2WTELg+j2IsmRcLe7ZeJgpkpan
	dJt61FbcYi0FJl9ZxUOAXruUFkGzD45hrdm5HHuCbxoopujq1l4glAdEAvFysUv9dp6Af7YrRMd
	9qkshAateb/ipJY0bZpE3Ye0lfT31tknobW7HL1BPmXr4UQFW/9AenuZ1pjtn6G2NOp3frbWp4K
	JpAev3jKHt6XHXxoebGZK2eDa3WeXsBjGPlgtZmjTz4UpaLFUugKeMQ7TA/kZzwe8R5dA7fIjne
	nacH9z/2MfH+9XIzkum4JLdsQPGk1P3LOxJ450PF93t6KUcfesP2hlX9NgO+vYthZLCuzaqXA53
	A2cSllGTCe4VPNgFm1FaZzfRIYpCa7R5wtjZK4PJHOMaXltwaYwpa/aPug1ngZ8IXtV2wMAJNrN
	e61jVHBl3kikfXcVSgbosx/rILEHIV8TpEw8s45n8mAKC4BOKaMH8bWtt0has8RwE7lvwx1wWJ6
	wD3wUBEI/Z9wYc1e1oqI4k9gz3PHjDs38gPOwjPtpo8w+bdOZfRFO6M=
X-Received: by 2002:adf:e010:0:10b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4d1e2a13060mr2590800f8f.5.1796385079112;
        Fri, 04 Dec 2026 03:51:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm4331826f8f.17.2026.12.04.03.51.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:51:18 -0800 (PST)
Message-ID: <d270348b-23ea-4f5f-80fb-b77ff8b81e10@gmail.com>
Date: Fri, 4 Dec 2026 12:51:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 32/35] mm/hugetlb: stop accounting HugetlbPages once
 PMD tables were shared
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
 <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: f9a33rcoje5mqasr7h3r6zzzcsck3neq
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8CCBD80007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796385080-188844
X-HE-Meta: U2FsdGVkX19gAmNZYuo3lIUMzfjjR48ZCvrKBGnEO0dsQ9mKmaEUAjGzszH8PB4jBpOLZB94CzY6s9SLXXKZ/usg0vZ1nndpbtLBuFBu5MP5jgzvn3nAntugil0Ci0FRuI8z+bdOEXTkNSVMYG7Mt4C5mXokO25/aO/6Tr+2bW/sCd6h5GgJ0n/+Srsf1L6pTxpuSxDLtZed9ADzBSM3MybiiMZyLRoohzAnjIO49UQC+YKg1YX0XNHJCMZXrAQ6ntB8WOdVUHIyg6ohHHuUkMKyveWYWPvwPmD/YyDCMEapxoindE3euez0KmvMHuRJcSX2XMbYTM5osIehQFaNFGA+3mfc15yVhYqEuslsnBR5zPRY5+LYoCIzu7fVOC0O6VRnN9ENSYxSfuvKoma9PMw+nmmKkpiQAi4at7E38Dd2+WAK+VEWnM2GPnmSCv5/gBJfq1/GZaicC0a4NaLmNChaKEIQ7c9JKO6v3oPYPq/TKLlmCG6KKo1OcxLTexzeVmw8NZljrok8dgBr54Gi9B5ok/c5+SBeAfruz7aTlLoYIvdn7lc26MwOZsV/fdcj0tjEWVTq2FurBHdqOG4k3wRYaNFCuMPSyWkLij3KB49Unv49eDoywWK9F95tUC9aWyLYFFjVGGfJVeImJAjja/fGCIyNZjGQ+2T1FKkQXEUK0lHI5t5jezoCUhj9+ZhNNV1AyNKDHXPLlCYU6dlZ6CGfxC4A4CxqQkbsWmpaHU9+DLqzPUWf/aDiLKgR13AEmuxM+J5szC/MXNM+LoBj9rKITmwHZszxu8eoo9eQI6xbbIUlm1Zzg85Hw9m4R17AQDZp+EyysRhygxEmeq8RA/icXDdf98Q98eCW6pYO50wUGiHBodrU0X611yxj3ElZ/TT3kH3mQeEMjqQeeTzPbp+JnpnvQKSA93PB/p9hzahGTUK0T+KGZMJrm8LKLhiCM2bMcNDyxjUSXgYemO9
 RYkREp4k
 qqaK5rJavujTdNHzOhVD5wlFa3B0qLd4UYUUpq+DhwjuA/S2KUcWQpdfUCrLPbUmpV7ETqbVqSXA6utUIZrkC5mz3/w76ClUbb1gZKfou1jYXDdVP5LSxnzfapRIeq2DvndlUeLj8lXT/1HYhIyoYx0DM0lw38/D16E8HAGp6tptPSX+FbaLNklHbI4dU5FgdPogKfjgcGAKroNShaKuu7qmFEhClauZdIYRiNIiwzzrx3yEc3B5pOExnp/026dXBL08XsUJCc9H/lm6tOY/dsJZUxfbSvAwWzKtYcGw9hSCMh1mmj8erUwTr0WhXnSD2bSvgIY5ebbTSZVDR9mo8oB/eDXg/JOPuga7oyBAL2XnmSeI3466I/vtVFdJlYFoVi6pzrsE8YliwBfuL51RLZwWIEVoCXeXTXxvmEoPHBWJxQx8Nlfq2zFyCJDStPcoujQCE/FYs9QFMrUdjK9gnoKYilEpIvnelpthzcxEOt/1MsNTNJ+3Z+fXXG6PbegF0qHeLRx+061GrF2tDmMs3G4ayT3XBuE9Y8td9h0vixxIcMPgJo4TN23hMAJWUvxeXqxKwvpnRM7EaDn5rciktcXhDIB5RC5Qi/eMlITIdwhuiZjsx9piCj8EUeCloUtBMtYmEqqDKaEsj/xFlGmn7hjWnecPIcnE9njF7375CujuvNrTBZnmks3DN3nmM2YJRhU2SqsHjb7OVyWQkszzKLJ2WFZ4XzbkqyTGK4fX/qr3YiAkf22u1KvWamK+pls3Sq+zdIhMyOwK0Nj/UATLu+OUF1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Sharing hugetlb PMD tables can leave HugetlbPages in /proc/<pid>/status
> too low or too high, or make it underflow: when (un)mapping a folio in a
> shared PMD table, we only adjust mm->hugetlb_usage of the MM we process,
> not of the other sharers.
> 
> Accounting this precisely is not worth it for a statistic, so let's just
> give up: once an MM shares a PMD table, set mm->hugetlb_usage of both
> MMs to LONG_MIN / 2, and report negative values as 0. Later updates
> cannot realistically make it positive again, as PMD table sharing is
> 64-bit only.
> 
> Document that HugetlbPages is 0 once a process shared hugetlb PMD page
> tables.
> 
> This has low urgency, as it only affects a statistic. Let's not CC
> stable.
> 
> Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

