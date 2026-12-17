Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED486606A699
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rxh4A61S
Received: by kanga.kvack.org (Postfix)
	id 279EE6B05B2; Thu, 17 Dec 2026 03:46:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 251F46B05B3; Thu, 17 Dec 2026 03:46:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1416D6B05B4; Thu, 17 Dec 2026 03:46:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E58E66B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:46:17 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 34FE8C0266
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:46:17 +0000 (UTC)
X-FDA: 85552843194.05.52B00CB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9AAD380012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:46:15 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rxh4A61S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797497175;
	b=4D9o92opm+U05E5R12fonHhbRflh8oN5dEs9UFxxl+BQm9lX0b40lI2yukzXsaNRlgSONM
	q8t/7RPi2/JVSS1kUtB8hncRy5aftLymAX2shsmGSnSyNv02nfsARVRy+65tk4pojyrgwq
	agAavx87b89b7d/ohMd1urX8Ha+Vrpc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797497175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2PPcxj5/2ZFmDhYa6vL6peodPrVB8BT7PhgC0E0swEk=;
	b=FyHoWbytI503MmgP1gLw3kLQ7e1sFe/xidvNmFnKfQHyHJSyg2lT56pvQo01v6Zd5c37nc
	cI7jr+fEpIty39WEv96Yt0BjAVp/BBosPop7x/EBlfQBai1lp4HEDFPttZOQuiJpvqYLfl
	k6VmLNBCOBGgJKyZ7CeErwItCDxlKhA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rxh4A61S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3139861181;
	Thu, 17 Dec 2026 08:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29CA1F01564;
	Thu, 17 Dec 2026 08:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497173;
	bh=2PPcxj5/2ZFmDhYa6vL6peodPrVB8BT7PhgC0E0swEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rxh4A61Sd+7fgAjy6mZzJPMtqj5ccUT2gU57QYQeaqgE2k3sGO+TjP8EjHg5BjwHc
	 WJuSakx18XqjqwhqkPn9pDZJeF5xv+MC7qd6cMvFAutqm3el5B/U5YuUcGUZslzurh
	 NYCXUVBt14exDNjbthmvB5N4wGtA7ISZYl+hsZWrQ7WVaA66MlZO5n9JO1YP0zDjzO
	 6NvsNNQPeFFVbDBSpJ9b2KfvgLs4zrSApOH/wCiZOEBpXjOm8pOwSRdg15XhmzTuuc
	 g2q85QLZO0r+hNMuk5FQfweeNhAzBQ0rMgu40PsamdwB3iHViwAVG5DoBZqB/gamg0
	 rXDxLIfVo0iTw==
Date: Thu, 17 Dec 2026 09:45:52 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hongfu Li <lihongfu@kylinos.cn>,
	Jinmeng Zhou <jinmengzhou22@gmail.com>,
	Mina Almasry <almasrymina@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Andy Whitcroft <apw@canonical.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Andrea Arcangeli <aarcange@redhat.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Guillaume Morin <guillaume@morinfr.org>,
	Yang Shi <shy828301@gmail.com>,
	James Houghton <jthoughton@google.com>,
	Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Hongbo Li <lihongbo22@huawei.com>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Byungchul Park <byungchul@sk.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andi Kleen <ak@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	Joern Engel <joern@lazybastard.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
	Sashiko <sashiko-bot@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 16/33] hugetlbfs: don't overflow the pseudo VMA
 address in fallocate()
Message-ID: <ayOhQGhYVUo7DipV@localhost.localdomain>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>
X-Rspamd-Queue-Id: 9AAD380012
X-Stat-Signature: 6kx6iqsgergdsoxuz1qah1ywpuxbihzi
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797497175-536345
X-HE-Meta: U2FsdGVkX1+HLEhrf3isxBd5AwB+k6sx0hfdX5AX6SLRot4aL4hAfKswu77/ZfKaheMX+fU9khx/4F+vQ4C9Pacp9yVkYyfoxI5YDiO7YBEne/Vq7Bxu48LCtkJTSHy2r0cYH5G3lZhWQWLmDkTrNLmURp+wvWp0ckQEznp1Dk7kNa9eAi7zKNyimqTFUovm9soVklHljxaVQKA06ah01H0BYKGCGsq4G2R9jUaniPvPdvWEPpzkA1U+mgDhOexBcEj5kSo43nB64AWxh+bBpTThUS2Fue5xH4isETNs/v98SAUxsr8oSj1FbTfOlVJg1orA1jDsxzTY62Q5I+gVj4T43RJPnUPEcwf+VDLbdQUekrLHyT5ncG8I42TeCtha5+eHaiAn3A+LtTgDrj7X6kE0H+o3TlDu7hS7TYivgkfYzi5V8fFLtE+1/g5MpH2DEHS1Q6NVw5k8q3gGg0jhvNVyIQwcudyAkK5/h58o0LdOU1Zgj6BalqeVwKUx/YrGdRXuzPQpll/wOneKhG4LHDxWPULjJyO929R1FU5cV3pLYVT3xLwL1LC9sSpaPZa3AWhcsY6IoWpJ8tLxzg2PjoVOjCxMtAGTePaF6HoFNQvzuws5ehffTT53gTnEkhlH8aBBnaTJ070hxWCNK84i31xwQa3FS+cgF3c3UAjYOMUqUs66ztE0Gm7M3iEkhcgxOmaDCFKzCUA3soshW+uckmqWK1NjyEkHutxryc0r9q4PWtoGDNWJ/arcF7UtWu9jydywhLNqlVflOUz1MSrIIpW92HdJroh6BAkG1Qkko9RAkE8T4HNo3NpCeWjFUTxAY8OoxaDAL93/vLXFxK83qGoB0/cQT0As7rIcRJ2OYsO1khbWMiFlEcVlxCWMrg123wLUFwDAtl8JEzK2/nTKwoSTBZDrmyYjsAVxFFXsveIW2kJuWBOuRRl8/KmxL+lawW4sOfVbErnJsPgx97p
 fQ7SLSZY
 7T5cJ3wv/j1hXcJK9mKgCdNj1Dxs+sjdzkpWB4OsnWAQFqfggP+9FWzPHn1kDhpizuV2gJDQcYTvYk1HAV14Jt+WIvdciVfNS8pW2ay+O1W7CusbiEdlA2VXsdzLr09YTA4bNKwU5U5lwCCxMt7g+y2PBTissI6WlywPmwpRk4XHAmsGhvvNsD+3TZxxvQZaep0qshtJspbdzWiBkpRl778DpNuykeaFUCLiTmdk3qLRYFaL8jcqyC75Fpv+CpkJaf3F/2MAvooeIKY2BlROfo8WiOlUZQj86hf/XMq4qUto4lBeGZpeW7x/0O4oI3wVNxKcP5t/7Ev178m3vGbk7XMOIJ/3O/Zf/dKuWi2b+nD7FwgL3eAlPcsZpZyi9oMfUuWCiqbeQ74vsmgm2yybTakWZVsyYJRcPQxEVXvZWakkEaBKdLIcu6f1HERmTKiMmdOX71zoYeZOVKWwyy5PWCPVAz+C4RO2mLnRh8cOzrJojo9/cAwhkn0eyCPi+Xee6F4/d6r7IrC7rDHcJUeKTXJnAlj9gE9sAaHlgCNbsDcFO8Buu1qJ0oAKYkQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:08PM +0100, David Hildenbrand (Arm) wrote:
> hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
> at address 0 and file offset 0. It passes the file offset of the folio
> as the address. The reservation code then derives the reserve map index
> of the folio from that address. Confusing.
> 
> However, on 32-bit, that address overflows for file offsets at or above
> 4 GiB, while we still add the folio to the page cache at the real index.
> 
> Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
> consumes or restores the reservation at index 0, messing up the reservation
> accounting on truncation and eviction.
> 
> Let's fix it by setting the file offset of the folio in the pseudo VMA
> instead, and passing address 0.
> 
> This has low urgency, as it only affects 32-bit kernels with hugetlb.
> No need to CC stable.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

