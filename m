Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E276606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jSSDqp3+
Received: by kanga.kvack.org (Postfix)
	id 454726B00EF; Fri,  4 Dec 2026 01:17:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 405886B05B1; Fri,  4 Dec 2026 01:17:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F3636B05B2; Fri,  4 Dec 2026 01:17:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 051CD6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:17:53 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D57A91C26F4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:17:52 +0000 (UTC)
X-FDA: 85505294784.12.F0DD916
Received: from mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	by imf10.hostedemail.com (Postfix) with ESMTP id CA909C000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:17:50 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jSSDqp3+;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.109 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365071;
	b=RdYjN/l5jXariNldNQaxxQLnEXGTZRpFQYKJ/BZlXfva3/dYg+EUfpEq/gah2Ku9z8KbBM
	KKvHekcCY8qCCqsvskgwn6KTsqU1x3e9ver7UGkoh+3/lJD/TwX7nUnWjffNpIUO7LJKaB
	GaOASGi/+AT8gBZw8BVfBft/pv+VRiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365071;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NPHzG15zwfglpJGZs818FxGK8PBfkRn7bUepdpTX62I=;
	b=mQNOPgUKp/Kt5yjw4i8Gg2CORRkb1zJTQMy4/2c2uyrIjfUPdPHpDJ+at7wmz0jaZ/xfAl
	C0g+KTWkKnkgPea+U14vHPLrlYJsm6pa10kZufDXyAlgVSnU4nm5a//1ERzSen4J3orR40
	wCpa8Sn5FHkwSTBdRpKJj3/y1Ug6/6U=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jSSDqp3+;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.109 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NPHzG15zwfglpJGZs818FxGK8PBfkRn7bUepdpTX62I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365069; v=1; x=1796969869;
 b=jSSDqp3+UcyWWYCMPahkNhj8f1bcPD0SUMUK/cTyIwmI2bOSgYzYwAZdg52YW8NrtSciu9Zx
 abgGaaMebIJrnokLFzy4Zb/Baw7qftz3psKGhfexOMTN/JEgWAqvULvtWHXDaXc8GhZeb+Mo26x
 e/bfvBm7ivGs1zaknRDoOcxM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8abf6b67eef481a0;
	Fri, 04 Dec 2026 06:17:48 +0000
X-Mizu-Trace-ID: 8abf6b67eef481a0
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 14/35] hugetlbfs: fix integer overflow when punching
 holes
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:17:19 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <6BB802DB-7E76-4676-AAAE-8FB643ACDB7A@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CA909C000D
X-Rspam-User:
X-Stat-Signature: px1w1nodtbu6cehhg3y1pmwtxca813my
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796365070-296797
X-HE-Meta: U2FsdGVkX1+nNVGzcusYb7jj/4nROt3GbsK8gNQAx7QUx9aaCxa6K90fRAxAZ/Vcg1tLuHgtYRRWi04823N5jFnLZz0YC0XcpWaV50JznHkSRuRB0g/+NWalrTq5YR9YiX2vny8mZ4AFw1jSDql6rzhKML8byJY6SeWsPnJax1pYW+98iexE9Jln4oQdp50dOFs0wR2dkLGUgVA2WchjrDHcatW8Ja71XsjzPjsQx/wC1HJIwFLeZ+m82gFy9L9nKkb3g4jc9xnfCCUVHDPDatjodYwqHkQBLGLQYY3KVBkiok2NW10/5hBp3wSRxCaHB75B/sAdu2im9Ml+UrVkfWX2X/YdHAhSj6595E7Hw/iKP+TWwPBJR481W2Ej+sd2Rj6gYhF00LvX+jc3pZ+r47+3kLPyAYCP3jA+gQVM41e/TTMpJVEVebWMSnqAaAak0XbGs+w5AUZnGF8BfVjXFdF24pKzHMnsWrIaEzT8MamgsgLfWc1flAG3LWJvx5aLHYE0UfokNjL7T5MITCKM/sihlwM0gYPio8aeZLemN6IhNFZhBGaHvvIz25ku7Sdeb6h+1vDQtyHZ5hdyG98l469MCbq0hfcIskPSIqffjuMLrhIgyTL9AFCGBODQ/etseeq8G4YVmS+sbGXVA+pNk/lHnEMj0vfe7O0Dd3lolOqDGn1H46bSnWa4uaNnaECTbd/v1PFD9MJ/e4C+aYd41hBNmJS4QOj4r0qHvze5RPioUsgGaegkl1qoNxsu9r/bET6retPlK0C/UUbbDyC6Af9+mG44ztD1g0e9zmkPO/7s5JEw68+k2w8eO497AG/CV42VgsjPI2nggKzqFx5PVtmzovtCYch0V5PCmG09GPbnjSPDoI9B6foEmFWgO/Eiz93I1r1RRf0vRIAMX2M/AGsgy5GJXyTYYNySrOHwvXG799/3nTG7ehG0pqvxrs2qSyxBpzXz/HdquLR5oyb
 c7QZxk1g
 ACJdtXmJOaCy0AWMblEnYnRwm/rb4HYc6JttjJzShrUctQyxVADUQ+BmsuYIWTlEcVtYkH4h4DKnIRWctJXtgINCL4CNdGZp0VBtevXyCIuPDmwTUansT8VGFTN8hg+YqC7jv8d6SwRZGvxjuGlA072AE6+L8D7+4muFBFnlVrj/7+7tA23mUzhKi2KGgMY//jJTXyKNLGXlDHarcNQVPJeEJclIxOQyY/9Ifg6MgGfYewh5izJOD8KwYIjZ5xw0ds/MCYv4La54vNMDzzEgrTpVTFwtHU9+DNH2GHd+2XoiHqVktwct3bcI8dHCwpr20M+tC1QlbHYPi8hPpNQ+d8fGudwhjz2VnZOWEPmyrFZd+eqRfCXGXxg8vqD8ZCVKkrSyw8So9AgjFgURbzvVwboQASCoFqKV+7GHYAvM6GwJd4zlR0+o3KUUVuQhjG0zR60iiPKEi+Iq5UrYPvlZRIn/hv8sYnZBXxRIjYny0ogYIWMh/QUqeXt05pGlZdHCv+1q2DmDpnF16b9JkjVhLjLrPtUj9oqvXMBQRGIgA/8m7mMZFA8TVoUS7PQGftT2UA/ilDFBxUhLNVzikozz1LL4uCx9rfgJab/v1V1Pv03gJBqQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> hugetlbfs_punch_hole() rounds up the offset to find the first full =
huge
> page in the hole, and zeroes the partial huge page before it, starting =
at
> the offset.
>=20
> However, if the offset falls into the last possible huge page below
> LLONG_MAX, but not at its start, rounding up overflows and hole_start
> becomes LLONG_MIN.
>=20
> Consequently, we will zero from the start of that huge page, not from =
the
> offset.
>=20
> Reproduced by allocating that huge page with fallocate(), placing data =
in
> it through udmabuf, and punching a hole starting inside it: the data
> before the hole gets zeroed.
>=20
> Let's fix it by clamping hole_start to offset + len on overflow, as
> there are no full huge pages in the hole in that case.
>=20
> This has low urgency: hugetlbfs supports neither write() nor mmap() of
> that last huge page, so only something like udmabuf could place data
> there, which no reasonable use case does. No need to CC stable.
>=20
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate =
hole punch")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


