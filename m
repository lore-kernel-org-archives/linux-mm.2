Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F9E9606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvNYL501
Received: by kanga.kvack.org (Postfix)
	id 9277B6B05BA; Thu, 17 Dec 2026 04:48:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D78B6B05BB; Thu, 17 Dec 2026 04:48:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79F866B05BC; Thu, 17 Dec 2026 04:48:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 554A56B05BA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:48:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 84745A0236
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:42 +0000 (UTC)
X-FDA: 85553000484.30.54B2605
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	by imf11.hostedemail.com (Postfix) with ESMTP id A4EBB4000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:40 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HvNYL501;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797500920;
	b=SXPTBHYLsgx2uG4XvTWaBQcOv61Xa9PI8oKBTdNdB4uua7dfb0W9ZNxpvHf6Cuhx6dJrbk
	oSE+QOoCUd5f2fKdKJzdrvcfB1XD3CWMeW1SChoyGcBkZso18B+Ozi/jzqa0ozOteUHdHn
	k+CTwO1Ls9NImg6zRJpWLxAKN6XKK7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797500920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
	b=EvaCUOHbzYh0wT4ukPQp6UnqT43wsqqvS0KH77Uh7oAuel3LvqMrAmpI5BDetXmDT8XI92
	BBr+I9b6t7Kl981W33pNpv6TMxAh3aPBGoPzUQtVDHoBEYdD1k9YvhY1fS95z+FrNiqWp8
	RFMrUv/t1M7uCBd04GF/kjcV2wT+aJU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HvNYL501;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso375773f8f.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500919; x=1798105719; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=HvNYL501J6NJjFB+mfv7vjoSIWgD6s9ND+GWnl3CWHJ5n8xzXFlPx/UC4/k3gOmezJ
         y0tM+KvaWdQfC7LkvU/eGSJpShK2VvDejnFtNzygqzaalaskVr1e2li2vb9QVt6wnLg0
         MnEiz3zT1Lwl5XxI7QWEdogT7X63DINlsDWlzXajC1/NYKQ6HgRq1bo3TznJIl/Kms+2
         dm4aSgrW6qvgu8Xddm6bHCFwX1y71gxe93wxDlu95oyzOSBg43nvobv3dwBnTlza2sPL
         9Q7AdUYuwqdJHi7TtudIckezP9e1RXjK2moL3N2s1rqNSaBCNVzfX5mFlBrI5AmObBpD
         b9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500919; x=1798105719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=G0bMyeakGOHc9ah2F8XxwKjXz6zJOGWb4gBjQjEwaNub+ZaN/n3ntIx+slld1maJal
         8dCny17mbKP+WAHGRtZWHpBoD17nKW1W+hGYDoc1pn7ISOGJBjR0kdd9zAzaaLbXi63o
         sOSZvrtXyHaq4/tLyBewCrijof26/mrt4t6MIwdEuSB6LRUCC8tUzvW7oQdr7nv+X0Mn
         Nc2M8mDzMpDeRlriPswMc150Z+NlRODqvXVFcsH5rO21EhggcgZH2I+XEOl4HTLf1L0V
         m82pAX/5pulmV7Ju50cesGXrhAS8RFAPOwJZENMvchRgXBeB9/V3duy9njENEqUJHdGG
         Difg==
X-Gm-Message-State: AB4q+uFu9ZIf1OSwq1TT6POL6USTo+obAfSnnT8Yd5X2GrPJONZ8TP3t
	0UMB3kF4civPyaX2zo9Ea2k8UQri05ixSry+KjiqyQPLqqXG3pq5nYzW
X-Gm-Gg: AZFdTZdby6fQjC9l+SEg8d77O0//l7dE4tgG5Qt9OUGzDKboKaXUnwZsNAFd/f/Low5
	WAQWCzwvZmWt5AMV7z6bA5fsjaf45DhpV450KIjSmDka7PNccyeEuwzqBe7D75uRQadszP9Grub
	P/7aKBc9JqQSG7V4ZrZl0QHynlC826aB2xcWeTHWOubh5K2EpICM0voMkPK1K6LHbJu39NlRuRt
	g3lHlEqpQdhFLnM7fehbw7+jQlKEAGSJszciO4lkucaN1OEweqno6N1uuah3g16qg6dt9ayWE4A
	/dpwTroxQ4d8iG/jy/h4OS9ylQFCnFw9eUTEMXHUfLcOGr2/sFggg3Nc/KI1GdPP0MFlDu1QV6p
	rfaqUCTXrUC8nkgaBTEiMGocGDIls/i0wVZMkRie36WOS3pFoY8ICsFgqvgYPttfNmmmb3t4wTT
	mNPDzrULZX6LNCpHepwphoU91b+TLLEhuNOsy94Bjzj+8xs3G+dhBndpUtWSjM7W1YZ7Aq21nPC
	4WNTi16/eKaSB22v6DLX2u6djj3CZz3ylkyKoIPLhHjkywrwuF+8a4/wYfiomma9QN+tve6cD15
	5+mmXB26z59dcSoapTSm/Y8yDKBNDd1EWY+fk4vII5yfsPOUvCmXvKmPRCRN2SDDbh0iA7Cu2xk
	MebFHzwQ1dOcl3uuWgRINwPQ=
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr1395327f8f.9.1797500919119;
        Thu, 17 Dec 2026 01:48:39 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:38 -0800 (PST)
Message-ID: <89129ba9-3032-44d8-8d96-25c611199b8c@gmail.com>
Date: Thu, 17 Dec 2026 10:48:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: A4EBB4000D
X-Stat-Signature: uxqqbmromnbipo48stfosmqz8rpwm4x8
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797500920-516888
X-HE-Meta: U2FsdGVkX18tz48RjkAUMoMJ7n0fGC2PKpdyg06hWMIkRZVyJyhcno66lLS50s40GF8s6cjVEfZGGmm2oZws/9mvoe5Rg8pnVU+BOU5gTZ8rJehXlMCe5njSKFhgWdb2qRijJLlrzJQW4h1edIf9uCA04NYaMCEnwSNgqbDasgcGk0OMtpIx1zFy2OSsDR6E0DoOaGFdS76CDiOf/TLz6QMvQl8twpVWWn+VWsnRlzMMppXuxCmA3AYx6zoxrPpdLY0Csu/kSFtoYEABWkObcNIo4Y6pxyFxWsKwe9NIzdGrhOJQLuTtIHo71QAlES/XWZy8ItN8E7qvW2+r20CWzSY6JhvDZZyDagDJK0qNOfJITDhWaKYE5NHEmqi2yYpKQIaW6WRkIjFajRe49GulvuOSCj3s31Po6SvPY6KP6H9PXuEA56CNsWJclUfOFwH02U9ib9McUe1DB2QxrlcWMBxiElBCv/T1ITqEhVt3H+964JQLPQ/qSfhOwBN8bXgDUl+kTrRjlweRDsM6CoS8LCTMPigYbffIM42S95z676gQf17wlv2ynfmYWMVdJUxnMEDPxH2F9Mf/6tDQ/rLLw4VZFEw7DjQGA6FUA9sYKEbsCBr6TT4fAqPP1lkNyfd5i+7op7Vjux2BXpNuq9nkhV/NLK0O53Qv9/okiUd/Ujs/33dsu2OzK8OX9Z8gETmfx0KFWtiG/dBfiJvNWTldoJhdbbBqkDx4CsrDdWZFsA/Lr0OsXZewoTkub1s5zT2p4KCtKPLWOh4dzL815X7O25PBbPcoBTyjsFOgcuuEa2oOEJl6eE/9luwZPosfhIzYwQM1XlvlRANd++PzMfPOGf+gVvf8yw7m6pHhTD/+Ry3mdszyougvzV5dc8TQOxR9k5Kuyylc463sAW8DVipX2Vp1j0KS3XqYDBbgR907/yrE4NvyOmB9jH32HsVHWIloCaMuj6QbZrcYchPFE0Y
 b6zsm5D+
 xnB8mT/AXpBsGh2V+FA3SI1C3H+uYLrxCVte6vimU2Aw0RrX17ZQGBi57DHqiEL7X8U3cniJedirSk3n/rWwE92/If93LDaVgsLvR6NG9C8JNKZrLHV5RFjWAUE3n287fHY7U8BqkDYHLIs2RIIb7YYLfQ42deaHJrYCa8HSIKMz/dK57AcpwSf87KEEEH+v7qJmfXzueP2caqFyafind1fGETmLfAYr6AE8KC56/m66+O6oIsJiZnF0eKUu5J1dlBo8Y/3kwHsHrBsbhjrz+yMgmvB7MvHRpEjnSmuVEUW6AybihF2vT865fmijgjSS9VXttv5btTU/GkdDse7CB3pEwgMk0smfEuNx43PQjo5XOyHy11saoetV2i6IjPb+Y3CTpFMkViaHawXI8njWWDpipYaQQS9HpW1i0F1VvxK+A4s/fyPc66+MgeDZfgCJaD3sB89SA4TJY5NSliktbHC3Of46VYQl3XgPmdYGJ4te5368C6vqQE9cqF3NfJYBnxWatTcnIuMvR9kx/crTe+TVMcPNUeXZrlWQlsQIZ/t8zLk9Y8VvhGQwIg09iAMponzV6YxZnSQPa/Zl0yk2UyqbLW1RnqL4ASj0QO8osJkVQTop9zV5omwOEXC8O4YsiEKS/f9h4aiVwqzp4lkjLfkbhh9LcRVXZuaJS/n5I/7ZCV6q5WLORcgY63DR1211SmaYy3dDIv7RCmDumyaNN/zkaGtGPmdbWkW7b0K6FveDt4G3n7uT6QZ9x18/YQw+fQWKtFSs1lk8hWnRVoibmNdOsVE6fB9dQ3ARsYKpCIoFTK/e1FAu3EG9DYEuaDHd4a4Zs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

