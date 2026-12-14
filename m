Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A17C6606A330
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MEn6yRCe
Received: by kanga.kvack.org (Postfix)
	id BFFF46B05B3; Mon, 14 Dec 2026 00:20:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BAFE86B05B4; Mon, 14 Dec 2026 00:20:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9FCE6B05B5; Mon, 14 Dec 2026 00:20:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D2186B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:20:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 19D601401FD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:20:47 +0000 (UTC)
X-FDA: 85541438934.23.918771A
Received: from mta0.migadu.com (out-110.mta0.migadu.com [91.218.175.110])
	by imf09.hostedemail.com (Postfix) with ESMTP id 0FFE2140004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:20:44 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MEn6yRCe;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.110 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797225645;
	b=EVA7GV857dvxlguyjydGpYlvFExhTvqqstVwhxAN/noigUtdtVRx9QVsZjbpKkNCpeoIZJ
	ctoLtJcCPzPbp/6hUPSZT85yM4ABO9kAF7awbCy2uT2PBzWj7JB1HJJzKS9fKKQYAu0/+4
	aLwln8yHofaPpQ77W5de0ZJ/G8JLu/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797225645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mZHQSTPuoYbzTpKNU54IO7tIZozbNxL+esUw3P0iaxY=;
	b=S2wa5PCjNH6Ssc6wKPdl7pIY+cbhJxHHqGwaSWuk1aO8IhFs1wmwDD5+G6M+D8ZqPmpBl3
	4jwIYAv0KSjAdI+arHaHdybbSK6U5preevIf/UsEJ7HgNj6phPYALdx+dyAtzZjwx2k09n
	buqMqZyCNdqLtLlztOAUmr7TUglMl9A=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MEn6yRCe;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.110 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zq0jCoeM71mvihd4oJlDNQZXzLcCMthhITpduBOKMVk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797225643; v=1; x=1797830443;
 b=MEn6yRCeaBz/5LPR55Z+ojkYXPq+AsvmgbD/6Afln97ldH3aZ2kE6E43isWrbdCjTRIcpV4a
 xW6e718sP7kSO2BXuH8/xkVWQBTG02xk7rNQcrA2qUgUioCmFgkndyhxboE7v2RzXWejKg2oxkh
 9H4nx15+mPhJdBXwpox8LPfk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8a3e3819a9384408;
	Mon, 14 Dec 2026 05:20:43 +0000
X-Mizu-Trace-ID: 8a3e3819a9384408
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm/hugetlb_vmemmap: disable HVO with KMSAN
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261213142257.17e0906cc1eadeda2ca3edcf@linux-foundation.org>
Date: Mon, 14 Dec 2026 13:20:27 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 Alexander Potapenko <glider@google.com>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 linux-mm@kvack.org,
 kasan-dev@googlegroups.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <457AD85C-6C07-4847-85CA-BF58686ADEC7@linux.dev>
References: <20261213104508.883929-1-songmuchun@bytedance.com>
 <20261213142257.17e0906cc1eadeda2ca3edcf@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0FFE2140004
X-Stat-Signature: 61ohpp4oqtw6fyp6obggb638bzeoithp
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797225644-831816
X-HE-Meta: U2FsdGVkX19flI/FGAqJ3T3OecA46LeJBq6sXiQU88psfCQAsqyuLvichIQovCGohXaCYJVM4P8YWornDfMmyUQ1ato8GA4H8c+NQHKbxcMH8GKGRakSECjBvt0gwGZZP4yvVA3RJV56ptoZiQtFQP68Tq8gBb1/MMwnbkIuFzR8jRckctyJ/uoEWkeb3qMyb/zhm1ifrk770UuYOgx2AfkYYm55VpROuBVwvrUlJ6hbrK0Bz2QUqCOJ6piXmj/Pzn0mOxfWoLgaCk7M3EX4EkRbeKbNbt/BEq+8Tva9Aj6UuPAY+4Jxa01W0ZOgcmnPp/7Q3B1xobK0WjltAjN5SNxHkRmeWBMMfp68a4+x2uLbma8OaTZ7OcpULalZCingDXwpEjeqmtLs+/X1Tc8A7DgkjlJcE4l3+6pSQswlR4mF9l5UnkOtVrV0naa4OeCwK2A5zRpVLhQdFpZUg/Wl8yfZ979h5zx2UZbIVkAXxfCfrdcX4m0rv4Gnrm9Ttf2bhEsnrJW7xIhPBixa8di5mLnrbfq9t+oRSvljPkruTBezLO4geDyDvmL/97jLKnJWbjWaw1A18sga/EXxvaYqRpvcRiD5T18OQLo479E7L3JZFp6Bs4zpCyDOs0SEhrdp61DXk2cBz0uY/36xp/pfJQ4dK3v7BgYCnAOGw4v/UivLwq7co+E36nkQNbSuAomTqjig7Ir+ZX+/8ArpOQsl89T5YJwx6q8KAHNUgy/wWil1PP9ONReKFzgZZRBZyXZ4w1dXxfxTTJgEj8M9P7aTmLhIfzOVawl6zNr2D12Lq9LyZsYAwYACQW5N12mtcJF73E44CwwMa5uOJf5FG/vhssOLEtFyxqg9PFBR7QIL3NCFNMly4J0uKf2nPMO1h0wd9tokjuVe5RL1w2w5M9CzIqex4FZpL3LaJDK/8lXrA4mGkRDBeHRBSJQ1D5RrkYYRWISnC1hNg5QjxgyFcDn
 cjfUdRO8
 BFKVklgvkzc3sZ56EoQDuJfb2uYG8cy9JqJ0cPCzy35jT/61pOwM5po6dkKykveE69XGqgOUGd3oir/Wgumq9ekhJZX42Yta1mMBzTmbyHRAqnSTwpHAxayj+z2inb3zonpNm8//BTmpX1r5ZFPDxemF7Hd+nV5oTCheRX1OaUUqf2woihCxGWLGQolXxSRmoxoGytxxg8aw01YGHi1TkYrDDD2+h8vzpXfw9hqCrdYQ5RoNOTsRoRGJmmldUPpWDXxdDTsU/mGymYRKoZYdygaHnAb/Qm+S1cP8Mr5NGlCRUcvjCOX+iKBu5Fk1YGe7BZ8lY+N1pZL9JDKr4w3T8mQFgz+dB9c4SBbFDLpXb3YKp594OlIKDqHyups5zqAax/0WWon6s270+fD57a0uKou7YATY7YNA6AGEgwl6XIO2dY7jWp3+FIjxzAx9u3Z0C0wo27vg2TNrsmBAOsMRvewI01GXY5WGYxwpGfQUixpao5GzO2vngzea0F1OMuBcnUSVH43/ElLgDc/7j7CTpt+ew2Wi+w8aoQbxcvK1uPEmsLTmpKTObyiplPN7mG+L+nMsny7X78kW82wrBnYQUXUz26H9StZ/YNYsA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 14, 2026, at 06:22, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Sun, 13 Dec 2026 18:45:07 +0800 Muchun Song =
<songmuchun@bytedance.com> wrote:
>=20
>> KMSAN assumes that every allocation returned by alloc_pages() has
>> contiguous shadow and origin metadata: kmsan_alloc_page() looks up =
the
>> metadata of the first page only and then initializes PAGE_SIZE << =
order
>> bytes from it.
>>=20
>> HVO frees vmemmap pages backing the tail struct pages of optimized
>> HugeTLB folios back to the buddy allocator.  The metadata of vmemmap
>> pages allocated from memblock comes from
>> kmsan_init_alloc_meta_for_range() and is not contiguous with the
>> metadata of neighboring free pages.  If such pages merge with =
adjacent
>> free pages into a higher-order block, a later high-order allocation =
can
>> overwrite memory beyond the shadow and origin of the allocated block.
>>=20
>> Keep HVO disabled when KMSAN is enabled.
>=20
> This seems regrettable.  HUGETLB_PAGE_OPTIMIZE_VMEMMAP is used a lot
> and I think the effect will be loss of KMSAN coverage for a =
significant
> proportion of testers?

Thanks. One clarification on this concern: this dependency does not =
prevent
KMSAN from being enabled.  KMSAN=3Dy simply resolves HVO to n, so =
testers still
get KMSAN coverage for everything else.  What they cannot do is run HVO =
under
KMSAN, which is unsafe today. This only restores part of the behavior =
from before
commit 4fae1d21a54a; at least now Device DAX's HVO functionality can =
coexist
with KMSAN.

>=20
> Seems that fixing HVO is messy and it's a bit of a workaround - a =
better fix
> would be to alter KMSAN and that's non-trivial.

Yeah. I think we can address this later.

>=20
> Can we at least permit KMSAN if the kernel was booted with
> hugetlb_free_vmemmap=3Doff and it has never been enabled?
>=20

As clarified above, when KMSAN is enabled, HVO for HugeTLB is disabled. =
It's
simply decided at compile time.

Thanks.


