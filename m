Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DF05606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NaderJnT
Received: by kanga.kvack.org (Postfix)
	id 0BD0F6B05B4; Sun, 29 Nov 2026 21:52:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 095076B05B5; Sun, 29 Nov 2026 21:52:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F13846B05B6; Sun, 29 Nov 2026 21:52:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C00976B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:52:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 37D40402B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:52:10 +0000 (UTC)
X-FDA: 85490261220.06.3658DCD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 65D5C2000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:52:08 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NaderJnT;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796007128;
	b=OZdPsQ9d1HjHks737dAHBLczbBniEurvYRfbsvIcv08kC1XA12kMG+rZbBCWvodtEe7U2I
	krhcNuzGfQKtOQm0UrPdKl1fMxqhLPAQmYFdlUcJ7iTaUYBEIkMzFJihJ9w52DZew8nJBa
	GmwS5EG1CgMCYktcFgNPVQLUw949Yes=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796007128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LCYwV2UZY94fogJKsEGUwRYwzPHHcWizjMco9U4N2JA=;
	b=tyOjimPcfrvfkDwwITN0KPRp2Fw5v69CD7qv2TRgV779j3IOW4CjxnaQfmQSqkIvvVabiF
	9/GQJ4tCdz4VtLCFvSApo5dweEtZrUGd4osO9T7Nu0YsIhGDxHj8JjNrCeavRV8cZ9uRf+
	rwMIOkovU8w1WEnHPOmD/BrbPFqB/4w=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NaderJnT;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88BE84034E;
	Mon, 30 Nov 2026 02:52:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A3B1F0089A;
	Mon, 30 Nov 2026 02:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796007127;
	bh=LCYwV2UZY94fogJKsEGUwRYwzPHHcWizjMco9U4N2JA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NaderJnT+1r8YxsOLT+tIXmHVGbp4tykE9eGBZqSHjzPtNTuDl3SL8rVejtwjHsF/
	 KdCHqeGX3Q2XxarV2NnfFHVHkGJLBMr3syaUtSGGhCEhx8tJN2EMwkLqTSTwT5v9/9
	 +kRP2IhnV6bz+XWW1k2JoBP+YbEy0DpQm9p5B2y8=
Date: Sun, 29 Nov 2026 18:52:04 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>,
 Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz
 <mike.kravetz@oracle.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh
 Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>, Vivek Kasireddy
 <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, Mike
 Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, Dave McCracken
 <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, Adam Litke
 <agl@us.ibm.com>, Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel
 <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn
 <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, James Houghton
 <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato
 <pfalcato@suse.de>, Gregory Price <gourry@gourry.net>, Zi Yan
 <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim
 <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, Matthew
 Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Wanpeng Li
 <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, Kenneth W
 Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, Michal
 Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel
 <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Michal
 Hocko <mhocko@suse.cz>, "Aneesh Kumar K.V"
 <aneesh.kumar@linux.vnet.ibm.com>, KAMEZAWA Hiroyuki
 <kamezawa.hiroyu@jp.fujitsu.com>, "Kirill A. Shutemov"
 <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, Guillaume
 Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>,
 linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Andrew Morton
 <akpm@osdl.org>, linux-doc@vger.kernel.org, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH 00/21] mm/hugetlb: various fixes (2)
Message-Id: <20261129185204.20f65fa57874e1243cddff42@linux-foundation.org>
In-Reply-To: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 65D5C2000B
X-Stat-Signature: z6nwujn3woecse659h6t9t3fetctg3s9
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796007128-630047
X-HE-Meta: U2FsdGVkX18V6sY23kKO1zQs2SYzJV6pg7z2KvQ7sG/AdW4pWxyCU36kppxvTFs2M3JjGxaNp3B2gmkGWZVIEfMZvbR0zmjngxMWYbjQMpd3mBceeXwhyc0Q5Y9SpIMfYgDkog3Ac5ag2VIixpda+lRbvqlxBosQe4NaIS0lfgglUZbkD/DLzQH5waqbLWzBUwk23V8zUX+ZbUVQLsJlCXYGaVwm4UkvZIlvoUGxGUBx0eZycoZZqYSy9FATj/BLwFEOKSRqRbh1TLMmf5cfhZwSnuyg+X2zhUU5ArlHt+YYqsUm6esqYsbUck6NXmKPVwS+tcqmLrTbGMA3ieescQj7Pvo5zn/K0ZHx0myjwDy75w16cVfBJlBRMzdEY+DHDXC9j7dkEHUJln0mcUfWuNXE9GQoWhLFIMGQTCDVceJc6temeYDvJ0oS/Ssnt4Nqv/84ScMFtSC3+mMQ0fC+WgcMLjRj6jJqHMTiramu2audLSxoYWA9EOSt2YJF0TIQ0QHox9EHjGrJm99r5pnOgRG0+imJ4T5q0NITPmkjDpjwGu4tDyQODoKcMD9v00r4lcg0zfIz6iFdasRqFQLrEZGrecrKVv3N/NnZeIhUk8MJBz3U6YLutmCxzfCtRcizNDWEb7wpslii7+xmBC0WsSxJ2BXXdYfHFnZGH5tyY96DMxlxCaHXvbt72Y6d1oJfhZfHeE1e/8mMBj1p7CtXil/tmSehZTEjNTkS+F0pBlN2ovA+xytzij8CJ05kLlvFXsV/xzv3kFnFfJS+eH2NVJUom2XZbb5ZistW1UP+eaXKHUyxlOFtD65CbgrU5yc0LHpGoxbtex9GSo4pZO/imIK/1vEIajJrpp9OucmouefF9QGqx+oMdu9JSLWQUSxaGOlMCDqskzwWcEbuGxro5Sez8dfdnvPNfJXFBE2xASOgP1S4dhA916ktnpuUc65eRwonsDqu131VzC8t/2U
 fPeVDjfg
 8GW3Y7HgdsA9ZTxZnsO8pbvalf59mwAPIxAngm503+grs+1UvFFBzOsFCEsRAD4o4QQii/7249hb7y9czumTA845OatSIzYXGD41DCZz64Ifm+ex2WFnpVh2dD7on7iBDijgYxY7OlaQjj0+oiMJk81RWRPY9wFmVmy4XF5da4yFJOivinsP52chA0ondzufE8c6gNCO0JCzSVSbHNy/Ji9zpuvc4kFxrsYRTY4RcCm/dRHfuk6/lrMcUV1cNXqDVsCCOI/s9fHTuwaL9zzR7O4HcJxrgz0bM3vZKpZ75hUPoOYTra27CyYDgHNSXxP4sk3eid2GYyEr2zQZJazDgvqMPyzIzezExnF9pMW+DBSuAYYp08NWxCQS/wOKg7wahyLQiXyzmgSDxEIHrIXG2pJsHQIvQ8WvJL/x5QsodooLjaL+KhaAXEcps7YJIthHntJeKSKlSErtFwbYCYW3Wq2S4lVIZkMegR+GtuogibD65cBRQKIOUJX9IazafcARReiRVbYMpxNo5P5bCxRUxtCBoZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 23:32:58 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> Hi,
> 
> some more hugetlb fixes,

What's a "fix"?

> this time not as horrible and confusing stuff as
> last time:
> 
>  - Patch #1: a hotfix for v7.4
>  - Patch #2 - #18: a bunch of non-urgent fixes
>  - Patch #19 - #20: two related improvements
>  - Patch #21: an RFC for a hugetlb cgroup fix

I queued #1 as a 7.4-rcX hotfix and presented the rest as a 20 patch
next-merge-window thing.

> I think patch #21 is the right thing to do, but I am not really a cgroup
> expert.

I added a note-to-self to ping cgroup peeps.

> Patch #19 deserves a closer look from our VMA locking experts :)

you know who you are.  Added a note for this also.

> Patch #1 should go into v7.4, the rest can wait for the next merge
> window.
> 
> Tested with hugetlb selftests and some targeted tests that reproduce
> some of these issues.

Slurped, thanks.  I suppressed the 1200 emails this would have
produced!

