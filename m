Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBA34606A33E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAK7R9zn
Received: by kanga.kvack.org (Postfix)
	id E55FE6B05B5; Fri,  4 Dec 2026 05:29:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E06C16B05B6; Fri,  4 Dec 2026 05:29:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCDE76B05B8; Fri,  4 Dec 2026 05:29:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A27BF6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:29:46 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3B2701602F1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:29:46 +0000 (UTC)
X-FDA: 85505929572.29.402CFF5
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf26.hostedemail.com (Postfix) with ESMTP id 50C25140007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:29:44 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vAK7R9zn;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796380184;
	b=U736DzwWairyiGRXQ1M+2tKImIPfM2YcvdFhH+OJNDhawauYSkRdH/O9114bIA1Y7l2WVC
	mxGiZqr5tubfqPOlmCyrxhM76CBjkY8eB2rVmsLy0Hu24ri5X8Y6OmJGSBdXjBlr16bcvl
	5w841gJPoZGVLQ/Fv7iN2vUXJpwH0fk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796380184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bcjxztZBC7nt7uOggykie7EuspGP2TjmJyfugNHmRJE=;
	b=dZ41lHNNOaCOqq0uae0pkArQlN+xxNuNbdsf1hySHUhM8mWhhggKCrU/mSAiagPBxYScYG
	OwgjkLOiwSXl6YZqx9Mc5DWQ/rBdF02N6GyBYV9Wv04X5KR7+W+YIUTjrgKmL/UObiONiX
	xbZld5P3rKgUebIkZqCaO0W0ZzWXcE4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vAK7R9zn;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb61185057so4150625e9.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380183; x=1796984983; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bcjxztZBC7nt7uOggykie7EuspGP2TjmJyfugNHmRJE=;
        b=vAK7R9znaQneFBEEGaetRgk1vruF16rrzDJDLzZXTcd8K0mw9noUU97MIJbeMATzTa
         2qiBALVdjmplueOP9JrcwLHfgEmCgED326O35yZvtLikqT6bOCeeN+C59p/caFTq2owa
         OsfV2/PFT7K1vVeQmJyHurS2Ne8HCU2kRU3uZcFzzptQ1S9VPp0M3D5noQ60E5AaZKdJ
         YTkgyNhjkcNXoiTGk/fEYpJemuqXF1352KQT2RiNLvLy/mVowB7SxzJqIa/lUDz2kdMG
         U6CKK3A6Sa06Z8YgkudhTw7DiGDsPRbJbwPd36g/lPiPvL9Y3m/OJW6rPJUnGClodlvH
         rbjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380183; x=1796984983;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bcjxztZBC7nt7uOggykie7EuspGP2TjmJyfugNHmRJE=;
        b=cUxRFT9U2ZRCkmHIKCKLqo/aqkS5C4OXdQmM4SMkJn9e63xFnO36lE6tOa3ad/saVK
         3De6fccleua7T1vyVFPAuTQtLZF8a4Bom1+Udk0rZAnLQfCzj+FnMAkylmvaY6LKiR7E
         W/yqalr3N1EyC3EIWFo5xKW5BxjKRInAPCWzkeE72MgQbG/jG610nqdmRVwm5nd8Flo5
         nD4Wwa4gwUV/1HJhrWSZPVrwRv+oShNhLRWMMJU4ng/913+cya93siQ4jsvNVOVWP3Hx
         /BycJEGqXCTwvfaebWcwLxdS1+z/mfGct21qyjF51jbrGWPHkmOd6uxgyxsDeqAsCJdg
         boSw==
X-Gm-Message-State: APuU4Z/SefvVOgx5dq8o0iLw9jfRtkX+o8ckmYTaR6e46WNWUWsEhvyA
	/CeNKZ11xsoOr9PCDDXxv42r2dZV0DfWki3EmbyzYY8MOJHu2Zj2IKeQ
X-Gm-Gg: AZFdTZf7z/ewiaA63w9D5qmgRuQi86xZQ1SX721yg3TRBFZQ7/XfcIJy9uieVpBHD9k
	6vLR3l0sfTGEcz+YwKu/N9UXEGcP4S17emxIkCwX4YqPivATyT43fdbfsF3u2xYP4W8NIfQQfed
	/jRI0gK06pKM0z+k6aV9gkI9X4r5G6oIlAz2optxirX+5ZasCsuSRE+i5BC+HWpbnZqHDvhs7aN
	gFH5yuJn0zdUihPZd2pTPCkVxQFeMye/xkc5dgxGwpYvBirBLpvIJy3vW4kKIAGWttTQ0X+S+9g
	t0jvaZMxYwiA1VVGskzQToTg2zwAJy/7cizy4lXR7/yI54OrVFHMmW01BOPMrKikzH1x1C7J4j9
	xLOfQegQ8ZHKSCVVSsT+O7dB75fJG0jA6GK0WfCki1/7/ZQ8yOg2DWZEZvp4iYacYEFg4VJ7t/F
	f9y4YHn/KZI/mxEuC+Lfs9KE/YiYYAgJZvoTjIXJGWX1Qo8PZatw+320IUWWyr99MTfJHfEQmlJ
	lb9dOlh9+gFLMQ9ZHTIOVIsKTnk/2Ze5gWVOPfdQ5q9qZUgDA/Ohb3tXKl2n11MGuFrgi1+y5js
	IsV8kFz+OHChYyGKJMEK4cntW5u0qN0s7fpJVluXG9HTaZ4ZcXtZJQU=
X-Received: by 2002:a05:600c:c163:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bbeb8d09d6mr30005375e9.31.1796380182883;
        Fri, 04 Dec 2026 02:29:42 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm151759815e9.3.2026.12.04.02.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:29:42 -0800 (PST)
Message-ID: <a6ee8b74-747a-4365-901e-ea11b6579279@gmail.com>
Date: Fri, 4 Dec 2026 11:29:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/35] mm/hugetlb: report reservations that we actually
 added from hugetlb_reserve_pages()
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 50C25140007
X-Rspam-User:
X-Stat-Signature: w1u6ar3iuxpe3jp1qqwcufqsj3ds1kyb
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796380184-587272
X-HE-Meta: U2FsdGVkX19lT8CJekMSQCoEdTxcXOHIHRjXzDA/BN8qHpmK5dLC2o93nQuA66fkbwM9VYeeMZWxLTEWkLKNh92mOkmPWDaatVC1PU96DTU3MrbYRpCIJDqVPKn1ILQKSu8HF3O2l6aAb/cEGe8tyNfz50kajIUV2hlh2A2pQ/EgmQ0ja0P9Ffj5hcnHQrLZKy4Uv8Gvj32HJXRdWDQ/nXEGjqKdjj+L1DSDmY1V2hrff/Nw9r9aPV65xI3qog5pVJMBIa9di2Jd2Kd/ayl0ODzTnfyPjEKnCUvaK0ksDva21BulSwluoPejw3gIzeTx3I36aRTqtM7Mvq3hqvbD51Tc2m2J12zq9kb8c3O8KW6zsxdJb0NoEgfkqcPMUDjfsw2RvX5QJpW9lJaEFK5rri9eLlPHufOqXLHCX0wL2zkVZHrdpqCx0chMD2J1K15A3n4giEsvZXKg2KHpoADFEat+ZvVObvjKsZa6Edqgazcdvr2xaurwAjFbe3qN1bRez+dDYVVEkqfz3s7aXJHs4khk3BF/ye3V7lpatnyN2r3IdXOru2pGq8R24BZ2NBT02GuloTovuiMbSzn37XBsGe9XiXcqiwficHeWKmMRAcIK55RdL6A7HEUxsfaxaV2xJJQy4SlG/ILnUQGcUObBj8CemSJg3kV61bXWxfLVKTv0qBv/3s6Gp9tFKU2ioSytjI03p/wC0eZ1gN4+t1qqnm4BevnsXdRalhN6LhXFYDlfQer4eCu1yK+/9iDNc1q581dPFQMPK/GZ1LyPosKNV9MXnPaojRVRyxUKZqWGn9GXEsJKMa/vgP0b2Hi+orzM8GlXeF/FKr+2QFqCrEg7bnZ1W3yqvduqNrjEmDAY918YnWd15WepXcf7CTSdNEvCY7e+M9SmsLKJkpgZtedEGM01IHkmky8c1f5Uz0BWyW0kkCySw4zAjAs7PcJ3CWgNei2vkczUjm7ljIQk8mD
 57Jv5wU1
 nB49hxYPcDBJRtPbj75n2kJ1V/LJo5xuIbdpNGT9/pd90UeA4RGOIwLwkEHm7A4MuEx9ebjWvJjzOgrXx/dzXnerXXAo/QUF/ZkvoWnJn3GGcD5FEAC1mizZ2qHIDedAHZbek3MuBVXSM03Wf8wogEWr3KSjSVXI7p0hw12xy4J3jvGGUvUAj9N5gxGe86dRtWraR+T88eLAe1UcvvroOU++TMbTY/I5vUkW7SDqEDi1+Bw3g0UnGNKq3VuV7jvWAPQjCRlOHnHXn1w6zb3D/YSsfZUkHNijvENqZh4JO6c9gbttT2EDWVlsU8LQMLFR+ICrXXbIGe90tfRecNFFBrxzknf1zg7inmAXzo3w3Flp49Fglx35hjjeKv1HicDGV+C23tNqLRKAm2M+ILMPsbcUH338kDBuULeZnx5BXgyuW6gdpUUbwFvuEoUQfD7soUNqn/khemM4Jmf2p7K9HPtLrAPC5wjcPQBTz2za+EsIjJ7xuyuqqzQdUBZ4KFNUtBT9TWRe7mRabidQJjRPR5ZHXBf9m4iLmwCx9yXPMkfhZGN3QAejcimjoBwzfK+g2IhpB1WbwLtdoqeyxLvpOnqytXqZMGe4iEOeZ1bSMNBCSCg3cfGmNHv0gtNWJk7qKJBao/tp9OJjxNrJXynJgVM1ZIwMGHMlXl8wKdfD6aIzwkrgZm1tumFaA90EWj+dwRcQwNFhcPcep4ynVXMmvHP8SgldJt4QriTCrIRIxEdqzvp20q3W7CNykH1h10iXW/k2GYXuRz3acsCrWaWg8VY6slxPCJjftfYCAX+RcLj/uI7YE3o1wkrlTTjTdk2qSlSNg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> memfd_alloc_folio() uses hugetlb_reserve_pages() to reserve the index
> of the folio it is about to allocate. If allocating the folio or adding
> it to the page cache fails, it undoes that reservation, but only if
> hugetlb_reserve_pages() reported that it actually performed the
> reservation.
> 
> If the index was already reserved, for example through an mmap() of the
> same file, memfd_alloc_folio() must not undo that reservation.
> 
> However, if hugetlb_reserve_pages() races with another reservation for
> the same index, region_add_limited() can reserve fewer pages than
> region_chg() counted. hugetlb_reserve_pages() will then hand back the
> surplus charges, but still report the number of pages that region_chg()
> counted.
> 
> Consequently, after racing with hugetlbfs_file_mmap() reserving the same
> index, memfd_alloc_folio() will undo the reservation of the mmap() caller
> on error, and a later fault at that index can fail with SIGBUS.
> 
> Reproduced by artificially delaying hugetlb_reserve_pages() after
> region_chg() during IOMMU_IOAS_MAP_FILE of a hugetlb memfd, while another
> process mmap()s the memfd, and failing the page cache insertion with
> fault injection. Once all unreserved huge pages are in use, the mmap()
> caller gets SIGBUS on fault.
> 
> Let's fix it by only reporting the reservations that we actually added.
> Other callers are not affected, as they only care about error vs.
> success, not the actual number of reserved pages.
> 
> This has low urgency, as it requires an allocation failure after racing
> with an mmap() of the same file.
> 
> Fixes: 717cf9357325 ("mm/memfd: reserve hugetlb folios before allocation")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

