Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE1BC606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWiXcRGW
Received: by kanga.kvack.org (Postfix)
	id E315A6B05B4; Thu,  3 Dec 2026 13:37:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0A096B05BA; Thu,  3 Dec 2026 13:37:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1EBB6B05BB; Thu,  3 Dec 2026 13:37:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ACF746B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:37:49 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3790D807E2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:37:49 +0000 (UTC)
X-FDA: 85503530658.01.6B928BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9A6A3180011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:37:47 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mWiXcRGW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796323067;
	b=dQk8e79pvR9nXSMNoHXNbTjMzphKhN1otcunvux4Yq7nI84SvHYJjhZ2BxuXp7izip/V0n
	WCpBcir0gE+f6l+JqehkEvINtDKmFnYhB2FEPfGcB6eG1qmkdkM7+vL6FGL2yU2OSJxXF3
	lvUz89hZJNsjXjvEJLfsDBUlX9yeOVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796323067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UDgIOdcaBkS+Nivyvn8W7a+nBHPzfWOXk+fHCYYet2g=;
	b=bbUU8RQO/1USMFBI2poHvcIsSW0iJsz1qO+kblSMbq+EE7sOURnKReqX2PMVdXnehSIFS0
	NcSKv3upxMLJvLh9Y4r23LOBV9OWDa+RuIYEwWCPKoQHYUSrQftxxQVU3HYrbziejD+mCe
	9hVRz0lcoKgcDlSmDBMXLZKXgQBK70I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mWiXcRGW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C5E7B4192E;
	Thu,  3 Dec 2026 18:37:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F44E1F000C1;
	Thu,  3 Dec 2026 18:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323066;
	bh=UDgIOdcaBkS+Nivyvn8W7a+nBHPzfWOXk+fHCYYet2g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mWiXcRGWyJnO1K/0K/PB/yutGIe+u0LDOfUYZsg8G59GobIlcYcazEeZ8dur5QcHt
	 UFZxoi9385/hkMxAxr3uOrlwCPOFUFHZY9V7Qsf4VFX4B3mE43GxOKwPjA/tnfXbjF
	 HU7eXX/Z8fEMRhntM5XqySu6/Oo8N+m7NYOAWYSZbXRpNEyyMSTeyOC7dzPAuofLoJ
	 0YtdrRH7Mxd41t0B3NytvTBNCL/vJCsmrOc/EpehHmxgtHj5D/7R+ZNlvZWkFgvbnN
	 fO76RwfXvDEld4Hjqm0FvzMtgjnhmTIL8XhxlPcF5Nq0P30sBYHtJbnAUpf9AITaEH
	 B1eunPZzIj5/Q==
Date: Thu, 3 Dec 2026 18:37:34 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, Zhang Peng <zippermonkey@icloud.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>, 
	Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
Message-ID: <axG2wcIK_oMR31bR@pazuzu>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-2-994d587aec8e@kernel.org>
 <axB7IBBaEEbsMrgl@gremlin>
 <e22f00be-8914-4b42-8377-07bba44a5fd5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e22f00be-8914-4b42-8377-07bba44a5fd5@kernel.org>
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: 9A6A3180011
X-Stat-Signature: 1ox4cjxu4r5o9e5iqk9weeykfop9frfh
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796323067-214225
X-HE-Meta: U2FsdGVkX1/+7cgdSXlla9wavjRZAmS6H9gG6Myvev8o9aRCftEZnec0vfhoys8aFLK9rsEAamhFZ9ZAWAycmE0M9LYiU8htzl1hu2EDhj9EvmJKBbhxBwwy1gUDCcMSzl928WlE4mQ6oDlf89DVfS+aPIft1GqJyFxAaq2drs5K8nJGxThY9qClDz7Rc5qBuyyo3NLfhBdOA2DEjgdyt4rpoTO61ViD/9NIqAD2PS58V5N9zgx5h1JML+a8ngTLq42Ka+jJp14AfGS3dU4fnmtHrJNU9/QUq7Sf65KC3INM2img8p+egwiXIoyQJfVTOgkgwZQ4BjuB+GOJAkyLhqgfmua6S4DJiF6jVk0fqFZHaYijRWkyQWlElO/qMWF6kFQ41iG6710Rgubu0DjVHOGiyoPkanVRPEtqKyNVwYCmosEbwrByOM+UfAX0TJYq86QXmS2ZLaqVM186mwxfKks2Fb3yC3FrxDty08KGHvzG6y4ZzQqY5bix19+0nsW1Iq0m0sPCYycZCMp6nYTvDIuc++W+DevSK7XZHf0aZG2CSZTdBL8A2olKgly+W+jHk4b6o/9+jP8dI6VbuocuXe9OCknqVKoySNCvEp101oZUjnvR0nzJ2959N1FuEKDdvgx74W2BlG3ifvRjyCghWkir42LuAsQyRLbiKQLpdSgSmDnVzUWl7MQrapmyo45/0j38rt3yvwmIuL4ina3byPQHMhpo/ii6AyufSWfgBjnthUZB7ZheCNd5V3RzmCUqZOGy4JX2H3QedwgiOIlvhB0xaxuomteFkM8syZ9PSFLtTXXro4ebcVQibCSJg/saPwDfjxcrOHArN1sLs3w6rqPnFpkKS0oAfGR2pl4K/tN/AvQp9yJWxHz0CYbGSbBI00P83mO00CRb9VDctd5bW8jA/L8DwOu7GpuMX/vCzvBkzD4S43EIGE5TgJTbP3AzHu+SaDRT2YKeL7GivYz
 ykkpWFz9
 euWLOclLLLZ6RJZLdTA0H+0vzO1zGvgNcU64jfIy5Vl3VV/3kivY4ee8SaWqcCsW2sOgxvjBg42PN9p0CKUs+Q/aGmvQnvk2cgRe0SSztu099Ih0vUBEn3ayT8SkrDyBjHIlYXvciXEUQDu5O4G6zHxusQb1E52NVjPbmg8n+mGbTMXCGhbINrtLDUy9+M8gGZV1p8uSTCx2KAOsEHMmo5ELgbBlCFESXdMdbwLuEbtWDXBfeCOBsnLFZat+xYg+rWJXG0b+eWQZppm1F6ZDmqiLJndRt0Lct7peS0Q2ZMSofG3EHSurbmsG+BRI45mRWWhxXtOyplnP1YqaCSfjDvO2u2LMHQvwe+xvnSDJMaJF/10Qul5zcD0W3G0qGV3f3y2BwzkZQu3m1s6KewXJTpCGndVkjy3wC/g8oypzhifcfdZiuaDIPcswDI/ewU2HTFDYOQZzIGy5DOJV/pyTg1b+Pe9pehMOd2+6NmikVS5c1EV61V37ebeTNpgvg90Pqjdi46i61J1Q+p5WKBjWWpnsyOCHrant0aEq4zEi9e0E46Ke3JxtVAnXdqw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:35:59PM +0100, David Hildenbrand (Arm) wrote:
> > I think the rest of it needs to be chopped up to be really reviewable, or at
> > least it's late here so :)
>
> This is not really the material you're supposed to review after a long day :) .
>
> If Kairui, Zi and others that are familiar with this code give it their
> blessing, it should be good enough as a fix.

I think in general I need to significantly cut my mm review load + focus on
vma/rmap only really, so I will leave this to you guys.

--
Cheers, Lorenzo

