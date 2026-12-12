Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0B4E606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 06:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LBL6Btkv
Received: by kanga.kvack.org (Postfix)
	id CD2386B00EF; Sat, 12 Dec 2026 01:40:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C83626B05B1; Sat, 12 Dec 2026 01:40:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9A0E6B05B2; Sat, 12 Dec 2026 01:40:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96B9B6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:40:33 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6199C80C46
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:40:32 +0000 (UTC)
X-FDA: 85534382304.19.71760F4
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3428040003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:40:30 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LBL6Btkv;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797057630;
	b=NyXf1xvEi+uWWyaCoBuGlmSySe9OXHAAAlY9QmJUF+ZJjD4dfDguWu8PcpLxrizd5GEEbO
	rH+rVOcP+xMRBhRGeUUMauS4Yt4vAf5QryZs5/b1dSe/LJWpirbsNj2BTK8U9n74wW5Mbp
	yrcA/1lb9JD/ZCm7gadLJ4tevLPBSWU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797057630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VkV0F58G8yPGNLbOIe3NEQ4BXGf2zS8xpLQBLk603HA=;
	b=L2t+VpZoDid2KImM3lV4Y9KUBiYmd/3wjjz8rK/2pecBSnObhwf1Ewku0h85zyJrwQUQ1N
	oN6sEFwDRyASgv0O1DKHUWtqzXrVVx0mjr48/2HHi0p2JL4e/KrtUePDRg2gNXC2ndvMT2
	v5OPN/o2CIN6xaVyrSctB757bWkCkGM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LBL6Btkv;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1uLgt0iuy9dk6zIfttigifBbrditvJpavju4s8PWACI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797057628; v=1; x=1797662428;
 b=LBL6BtkvyU1jzKG4UW8vWGA9uxdayp9zDW2AfYzvBSWsDi2bFpHLCtDKV/83XFQFiH58bCx/
 EHqa2UTRtMpXJvXHaLHRadA4QCkAP0QEdZCllqmUs3IshckuwITNUDDu+KLDOQkH6IpvumQIp/2
 9IqsJxZGxeM4qHOFdTgIMntA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 92d3134f428f3533;
	Sat, 12 Dec 2026 06:40:25 +0000
X-Mizu-Trace-ID: 92d3134f428f3533
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 6/7] mm/page_ext: inline unchecked page extension
 lookup
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
Date: Sat, 12 Dec 2026 14:39:56 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 Joerg Roedel <joerg.roedel@amd.com>,
 Lu Baolu <baolu.lu@linux.intel.com>,
 Pranjal Shrivastava <praan@google.com>,
 Ketan <ketan.kishore@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Sang-Heon Jeon <ekffu200098@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Sashiko <sashiko-bot@kernel.org>,
 kasan-dev@googlegroups.com,
 workflows@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1BF8F53D-9BA7-4DCC-A165-0594E1F2CCE9@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-7-songmuchun@bytedance.com>
 <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: oyp96h844nzkzj4thxzh7yeysnpipha6
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3428040003
X-HE-Tag: 1797057630-209571
X-HE-Meta: U2FsdGVkX18js/Wbdn9hC9DYcjFV3e4I6nUhrz0gTgFm/9aoIvgGwubNPHeuDdFazM/kRjhZ9xxbOrSogUQRbVPXnDQ0Q8ddPOYsPwpTiUcFlLa+nUIp0AJTKrNBgPtgZY7xbt3tpjW+4HN2CxhnF2xEp8bnI99u5880jX0k/3kjpzbvU0iJbtrjyZwJCn9KCSeUo4z6tnBqDfB31b5y4WgrLO0k+D++Dw/ZCoMjbisGqQK7fFOa44etzA68QnqNlOqUfKIWYGLgL+Zel6QOPmKcC540qmtNPmnEfxfw2EX7zaB3iGu9wzG4Ey130h8jzHKGlTkrZJIgiLFzWgWXLigaDSqHNueBF9QKMrOfPbGORHJYdWKzkJ4ugi6DFjSyQ7KdjzeI4AyMIufYRrA4bsMbT8bsAR95Jftif6TmIPro7tAHI209SpKgIIfRX8sT3ua5c5ApMf56yX6ZNwI1DbTKpBqbMDt3M/hPb2qTx377S0cGei8xgmPqyLOb6b3dM1EkQgh2LMyWmZ8cn97CfeW2VUYuZIS215L0O4mVClfu8sE5bFK5tTEHIC3Gxw+0OvIP27LiTkWPHusZq9L2RX5ZMaOiNC9bCObkV0Jo7KFokTbiFYOOl/grVo//eDbnLJAEBzcaTbvouzsCrH1U5RWUWZD+RrneQTd/jdjzrnSWLzT1FM5iI+QyRs3saK/iwlwBhcvw+MufYmk8OYUKNJTf5y9+mzTyQTJ1N2rOAvF1Is1nKDwsQY2QY4Yem1NRdEiqby1QT9ZYs8ut0VlJ11KndEd7r1KrhAuVvRnaE7yqbLIerTcWCuUzQfrTYXn7hFnuh4eSasoVLpER0hJudCCALEsqBKaT4Kp9SkR1ehh8kEd5rp7Q1bOO1BUAunD26OonJDxFTAFqRjYILkhWVdTqMz/oB2NpKKdOTyXh/52CPcdeNJkStzYnMxvnM3oXfqt3VgGKoFlAsO8Ug9i
 9Z8BvcDp
 68h7ijNvBEnR/XzgSq0dDIV/nrLJ1s9247WF5sA015IjJufkfqJDt5GMVDSJlbSfqYQu0ROl4BJtio3dO75nqouVNe8xsU2puoDh2P17GXGGWd/R34/t1lUpcuUCwzd1jnHLPXbgX+owRtLh8cufOdZd7vucHckbnCYhUZib9R14pG0z42BAhapdTA7CFGTydRrgABNamUZlJhIaXstrc3cDYEILoaGi8Z10Yv4QLZYUuV92IuV7BxN0CUbpUf11gF2wy6TIbqrikpOyAnkcp2yeF2hcI8hKhTG6nEUam3GDudB6uyPrbRCSK0mmM75NtOKUffCNl0VHS0xoIPsdgvonCG9Om38ire4JPUXfHoDuLGX7h8anKPi3xfwEbiwlMwnZFrLB864WBfV0S7WbxhtpOhtqISPjZ4MrdtHZjaPS6P7p2lj7lFAHe4UQ0bjytigTvW7Tod5ASaxd/P+kCpCoK/EGilk9h73054nxviaQ6u60w3INQJ+wP91BHA1eqWf1C+Dl0xZjnPP0btDsIBZJxWlBlhCa5CVSy7A+p8rwT+e8ZGA3fqK4FTNmEBJXT2WwS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 22:44, Alexander Potapenko <glider@google.com> =
wrote:
>=20
> On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song =
<songmuchun@bytedance.com> wrote:
>>=20
>> The KMSAN runtime needs an unchecked page extension lookup that can =
be
>> inlined into its uninstrumented compilation unit while page_ext.c =
remains
>> instrumented.
>>=20
>> Provide an inline lookup for this use case while keeping the existing =
RCU
>> checks for other callers.
>>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
>=20
> Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks.

>=20
>> +static __always_inline struct page_ext *__page_ext_lookup(unsigned =
long pfn)
>=20
> Can we document the preconditions for __page_ext_lookup() above?
> (pfn must be valid, we must hold an RCU read-side lock or disable
> preemption on !PREEMPT_RT)

Will do.

>=20
> Also, since this helper is only used by mm/page_ext.c and
> mm/kmsan/shadow.c, would it make sense to keep it in mm/internal.h?
> I have no strong preference.

We've been working on cleaning up the internal.h file lately because
too many definitions from different modules keep getting moved into it.
Given that, I'd rather hold off on making this change so we don't let
it grow any further.

I think we could clean this in the future. We can add an internal file
specifically for page extension declarations, because I've noticed it's
not just this one function that's only used by MM (e.g. =
page_ext_alloc/init).

>=20
>> +{
>> +       struct mem_section *section =3D __pfn_to_section(pfn);
>> +       struct page_ext *page_ext =3D READ_ONCE(section->page_ext);
>> +
>> +       /*
>> +        * The sanity checks the page allocator does upon freeing a =
page can
>> +        * reach here before the page_ext arrays are allocated when =
feeding a
>> +        * range of pages to the allocator for the first time during =
bootup or
>> +        * memory hotplug.
>=20
> Is the "before the page_ext arrays are allocated" part still valid?

The doc should be updated.

Thanks,
Muhcun



