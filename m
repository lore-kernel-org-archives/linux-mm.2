Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 503EA606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebyhJDaT
Received: by kanga.kvack.org (Postfix)
	id 1306D6B05B2; Fri,  4 Dec 2026 06:21:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 108476B05B4; Fri,  4 Dec 2026 06:21:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01DB76B05B5; Fri,  4 Dec 2026 06:21:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B75996B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:21:19 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0D613C0349
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:21:19 +0000 (UTC)
X-FDA: 85506059478.19.36ACABC
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf06.hostedemail.com (Postfix) with ESMTP id 26943180011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:21:17 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ebyhJDaT;
	spf=pass (imf06.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796383277;
	b=RevtVseOJYhd75lqcYNWGTiQa7oxDEPOfvqVB2B2lnDwBGxjhYHuFEr+fKPXsIn2rYVH7Y
	PireO/b+sX6iYwBAEeuMDxKjstsFWZxJvYVgh890Icrzzvj/niE+2UyyysF0tllA01jSbI
	qt2y9x9fOtZykjmulXTcyVoMYxBPB+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796383277;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fglGtPlPornySKUmWKmYMke/+iF+4QKkQJ+kPOzmGQU=;
	b=dKQhTm2ZFt0GbAZcrW2Pw9zCF0N7WtT2mYU8v40f87AKDpKmQbHbVb6486wR7kMeVfXWlV
	CVBwUjoaIH9NfGDr7THsp9kqe9z1SD2ZLXFvUj3YNvLLZ/GXNb1btFEUkrWvv8PYBILJev
	6z1hyySDVRMZSQpk6Zq09RHHsqPsW1k=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ebyhJDaT;
	spf=pass (imf06.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb606491faso3108185e9.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383276; x=1796988076; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fglGtPlPornySKUmWKmYMke/+iF+4QKkQJ+kPOzmGQU=;
        b=ebyhJDaT7YX64ZmgwICllxUorz/9AM2pIVMirpwlf5NmXFPkKPwqpAsTRdk8dN/4TP
         eUyYGt24Rv1pDFjuKJNzyvzQ39uEjK439t4PGwAUW+urhYQPl84e73ywpdWQ8KJHXfeG
         nN8tjcxe1FghyydyxEE5Cdc8b927uPW/Etzi+tOcgG3LVz/2drybXgPwKsd14mfo1HG4
         dZdHJLucasR/iwLd0qbTo0X/Q178GLwENOqMNIeB5QWi+NEK3OxDwWLV0ofLdK834ufW
         szeHDCi1wJICs6sfx3AFTRGeWNG5xQzCK9YWd+fd67euYRXh+uVIn8yD//EWJ9kq3cYk
         tKsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383276; x=1796988076;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fglGtPlPornySKUmWKmYMke/+iF+4QKkQJ+kPOzmGQU=;
        b=0QvaOlFsdrRy74eO5ZAIm6Xr1YBUCEXkcO8dXA56bNBN10PIp1RYzSYE4mU3dqSlSH
         5t7zv87PHAZu5C+ffwLrZteNtwCPwcwSnzM+2Qi3iuw5DFHIkWp987R5XLTIgaCrNWgF
         Xk7jza5uu3gA/CIWGaFGd288EToLlZohcKzfZ3W6l+S1JGn8heXxx3I9tCh8ZEgXD8mA
         bBHd5TG93rF1pzOmFkGSGKqzSAIKi+pHaGOyP5Go/15reS91N0dYfMpsKDeqagQKPbqW
         KUtl5rH3p4PZgYlSEoQZDHyVH9LbAg/93wnacAPc27S6c7RiY7lNsHZHf270FKZHVp0O
         7g2A==
X-Gm-Message-State: APuU4Z8Cc1099Za8i+Pu8Mkiohsspj2XTb9kgNBPr8y59gVVgnFJiMcf
	HSKKhTZ72zI+COFLvO4SDcjpXekzmCGJrzZQ2LklmEI6ZPffgJponAI3
X-Gm-Gg: AZFdTZcURmZvoLOd3Hj4b78jBYM+OjytN3uZEplhMkhf6NLq5C2TKHz+fGH4gF254+H
	pxayiVepMogmkpKSl5jiJoapE8/MQ8dQxJlyxRCrA0nyRaT43WUxYnSICvfilZw9mjYT2XByV9x
	PZZ/kRQyx6pLETTqp8RjgVAnV8xZtiWnMc/hwJCoj8mavNv9Bxqtyc1mZZstlG6m/FAAx6Qzqi6
	aeUYjRnFR+0tdnsNbYyLK+v/Hx9i27PSV14y5/UvG68sxWJjhCegPZuH9UoazV9Qw1Qq/EcWcWl
	IsgRQfgvFZH4n/P1NnT5YqLtPMQO4k8fx1jg89n+QBaOn0HX+YP4wVqiv+I3GoxJbkSF/aiQCXN
	pTb+fMvgJQWGxY/2Rt/Vf9YoUDIw2UhLzNTfyIxJMzzpHieVwGQZFTOfcIhfSY4ZXSG149IIoqt
	8jUhJ83Szx3ViHhPXBul3pvVnkd7mlYYN6hRx1CVZ0JJkQ9+PXlxNQTAlcvc+yhC55tn7fcPk2j
	kc93cZ4LCChVuWe19TfcKeRl47JOGRb7WjhdB6lYBzgTlugsma7dzB/aE6GYyn9Yr9Kz+RhZoks
	dcor+6Zk+mPQjjuupFOdUtL7Ip8LwlCVVaU5f1bF3BQyaac6hD8dqMHyPdgiWbTcXmf0KWC/kKT
	g
X-Received: by 2002:a05:600c:828e:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bbeb8ede8dmr30219875e9.28.1796383275509;
        Fri, 04 Dec 2026 03:21:15 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm150432515e9.10.2026.12.04.03.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:21:15 -0800 (PST)
Message-ID: <7c01cbd8-2ed1-4445-9ac0-6bffc19acaf6@gmail.com>
Date: Fri, 4 Dec 2026 12:21:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 22/35] mm/hugetlb: serialize private faults with
 truncation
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
 <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 26943180011
X-Rspam-User:
X-Stat-Signature: z95uc83cdreq15ta1u6kigm98ifbfxmu
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796383277-458666
X-HE-Meta: U2FsdGVkX18EknnJ49Hsjgbqg8oD2UzPvTZK/dDJFS8rmNrb0ZkDHI65MuwJ1D1AC70c38d4Cl5XNbd9dhJi5YyuxPdES70Qq9SEZy39w0fJXdNPv8TQxrbW9TlTMQxExnTQ9byu+Wif+0H/x8azbRTST+1GRrTaJxafbAEZNOCGkWvvX8DIgrIhK4tjpIMbI0ln96ED4RKKRgh1FYpycjeKCSwGpuCGgLRsQyJZS/uWYutyAdw6HeAO9VxFhOb3lTyaUPp+Pb6zs2aZbYFeBkx0ieHsANdvkoZHgP2I4AJpaG4O+Q74HnVu22afymt/YhqY3zBLlCSwapg0+6iugFc9EmmRYkW1LBe1P9Eyp/sPDrbZfrZ3BrhQvpFUEIk41ncMFSGS/dpLemC872R3XKOSHn7vV7dcjNn12QQvE99F0QP+voXCgiGo9rgSIJ8vSBZ5Qbb9LYG2gclF9VFUKneJx22Y7YUPZLXkW85CwKIonPgO/7+QRDPkKtSj3i8vT+fwNghfcwMdZLwjc00wPTURgi752Ed++TJF1ml6mx71QIQ6S/N4DLN6E/X4CyU36EkWAC7rWLDjoo5OVI9c+Q2Zm+knsRfeZH8cbW4SjwhPXMCt6S4lXIgLeNwUNlr8Sar2yL260yw2wKIWMZmZd8KZ8lOyuUs9MnhvozghNUr+8/9Z8XAuChtAPpK6kE5ZCyeOl21aBML5/IDPHKu0Xq+M7Cpi/J9QetAiX/dEzX4ad79vb3JtiUiT70s/9bbvnz3+NICCE9rS4woVcjYXCZwAZWXHbeYBOzKbuxNzl1QYfWScVp5GIezzqD/EA7Tw37/PCJMIkkiQ/5mGTA+cEot+WLDqHfPMIE6z+RXJbFZn8G23VmElVHdWd1HuY4rCVbiZB5+Nfa/N1+oXkyUslvuy7tQ1GDDlRR8m4b2FzZCCeWsqFtGky9OTnvOVPQmHmFj22PqxJvMCaNff6zv
 DE+pYyQN
 KxOZBkIMX1gqDsIQq+++ookTg0oB/5Pwo4sRVjrcy75OUa35URsPiXVEgNhVH8Q9cyc0UqHc0rGV+YTt+goBipBIPpnbDQZRckyRgSLkekrwTZtM/FULyN+ubLUl2PlSNc8BWX460AsCX2IylwnO+qkrjk8psaGXT/d3X7Yvzh3HZiTuY7AaN3ZstpguACFHttjqPk94uZQPqoN8RRWNYyCYBDe9IbHQgkFPfw9xQnF1g67A1lMi2mKaVlwS/QPFriDzDHaR9k6VFXkUZOrAi6JM/i2UlGEUfl3a8QL06DLNELViVNttlTyvO2/hf4RDPs7o05O1M2aXWfucxGVBmdX/9GJs5fSoO4U1hgR8MoFaH8JXc4VFFNFdi1/+jLEG7jUnaVgPOWsh4BFTB3GP5eZsGq5WNaoUKtIxx01bC+Ekm/Wli+TQ1wCs5W/cd6d7KMc1uIi9wWiWB7YFzgMpp0ORK89ggSctxfZTOB80B1lKtxpTLMQlJKzUiTuLV60kpBOwFWmeflfHGD8b6W6GIEmqjcVHUJ9LvTEhjeDs5NZGOr3OdD4Blud6mWnQBiOVhHdcTDhjgOF8FTEgC71AfquLIZjFLOu2mTR6d+UbMaWdN0Yg2rXJvq0n7ns05Bh1J68fX1m1vGn4GQfBS9SNbAJf7VTrjmcK9mDTrqdebO6sxypYIOLAOGJi56z4uk5mjbLiOp2yjOq7nN0i3OIp25GYY/oUu7dnbRtZL8E9GyPg4LDOgxf/6EV0XNVgbBZcZuWCciSm596zWcbiKMs7Zb/lAJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When we fault in a folio in a MAP_PRIVATE hugetlb mapping at an index
> without a page cache folio, hugetlb_no_page() checks that the index is
> not beyond EOF, allocates a new anonymous folio and maps it. Truncation
> first updates i_size under the invalidate lock, and then unmaps the
> truncated range from all VMAs.
> 
> For page cache folios, we recently started rechecking EOF under
> filemap_invalidate_lock_shared() to handle exactly that.
> 
> However, nothing serializes the allocation of anonymous folios with
> truncation: if truncation unmaps the range after we checked EOF, but
> before we mapped the new folio, the folio stays mapped beyond EOF.
> 
> Consequently, accessing the truncated range does not raise SIGBUS, and
> the process keeps the folio mapped until it unmaps it.
> 
> Reproduced by artificially delaying hugetlb_no_page() before allocating
> the folio, while another thread truncates the file: the page beyond EOF
> stays mapped.
> 
> Let's fix it by also rechecking EOF under the invalidate lock for
> anonymous folios, and holding it until we mapped the folio, such that
> truncation will unmap it.
> 
> Like faults in shared mappings, faults in private mappings now briefly take
> the invalidate lock in read mode, and might have to wait for a concurrent
> truncation. Which seems to be the right thing to do.
> 
> This has low urgency, as it requires racing a page fault in a private
> mapping with truncation. No need to CC stable.
> 
> Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

