Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C8AE606A33A
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=NekGkqjx
Received: by kanga.kvack.org (Postfix)
	id 16ECB6B00EF; Fri,  4 Dec 2026 22:10:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 147446B05B1; Fri,  4 Dec 2026 22:10:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05C666B05B2; Fri,  4 Dec 2026 22:10:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D02746B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:10:16 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C7439806C7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:10:14 +0000 (UTC)
X-FDA: 85508450748.30.02D04EC
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1494B40007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:10:11 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="NekGkq j";
	spf=pass (imf01.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796440212;
	b=WCxNhZAOlFwDi1DXTKTuwetycI2tIvMqqxMODZujcX/VuwsO8tc19asC9i84nTJUJ1NT8k
	N6d5tHz0lWoWQOCYXLlatQNyM6UUEPZOmNELlNoznDNOUtDv1o+rckwn4+XvUd5tuawGXN
	xz5VQBgTrDlpcK1T5UDj70G/gHsFkxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796440212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MWn2WtCA8HeCBMZb/EwMgjlkaWGV9n+WzJXGxDsxPjk=;
	b=6LujCEeX5fpL3weWhxJ5ZlPJINAUHJqXNmBw66OjLuWDf2nNoyyjwux66oSEZ2ZzBZLIqD
	wFKawhAh72/H/sldRLckQ/5uSg+JEsHpDezDBq7EyOBI6j9/0BMfdisaQmjUz1Id7VW/FK
	DH7+CvLvNIRe/u4WTFqosh7y8MuAHgo=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="NekGkq j";
	spf=pass (imf01.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=MWn2WtCA8HeCBMZb/EwMgjlkaWGV9n+WzJXGxDsxPjk=; b=NekGkq
	jxiT5M7PPptoqljtYw2B0VdClfEOZNI6TYq2v4FBYtPKEyqgFZ4YErw7ZR5P9NVTw6Da+lHJMjBMB
	+x3N0xqJ4uBvEic/OxscwmJYmepXdqlbt/10FNR8u+BdvXWliCd+dzJTsFnUeaQ2jZyZwVxAoJdZ/
	hU3t4GGP47gY1p2AQMFQQUXozgw5+c4+aSiLY6+MBRyv0n7VSTxzpFVdmT/ZupBbooS/JKqHzot/j
	cHXGP0+IyYLyRsT6EXD//m07iGQ7dhRyUiqRVXncw9dYBjsvMbViW/kApMC0JXEyUdJ9mG+a/wQxm
	0nLEbAI0zi87vfCwZKHT3fiaUnxA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZg8Q-00000002f5q-3Qdg;
	Sat, 05 Dec 2026 03:08:26 +0000
Message-ID: <e924ffe08095e7c6d49ef69569b207deff15c8d1.camel@surriel.com>
Subject: Re: [PATCH v2 24/31] mm/mempolicy: reject an empty set of allowed
 nodes
From: Rik van Riel <riel@surriel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins	
 <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew
 Morton	 <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter
 Xu	 <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau	
 <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, Davidlohr
 Bueso	 <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan
 <ziy@nvidia.com>,  "Liam R. Howlett"	 <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts	 <ryan.roberts@arm.com>, Dev Jain
 <dev.jain@arm.com>, Barry Song	 <baohua@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Usama Arif	 <usama.arif@linux.dev>, Lorenzo Stoakes
 <ljs@kernel.org>, Vlastimil Babka	 <vbabka@kernel.org>, Harry Yoo
 <harry@kernel.org>, Jann Horn <jannh@google.com>,  Yang Shi
 <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu
 <song@kernel.org>,  David Stevens <stevensd@chromium.org>, Kefeng Wang
 <wangkefeng.wang@huawei.com>, Alex Williamson	 <alex@shazbot.org>, Suren
 Baghdasaryan <surenb@google.com>, Dave Jiang	 <dave.jiang@intel.com>,
 Matthew Wilcox <willy@infradead.org>, Miaohe Lin	 <linmiaohe@huawei.com>,
 David Rientjes <rientjes@google.com>, Shakeel Butt	
 <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman
 <mgorman@suse.de>,  Jason Gunthorpe	 <jgg@ziepe.ca>, John Hubbard
 <jhubbard@nvidia.com>, Gerd Hoffmann	 <kraxel@redhat.com>, Vivek Kasireddy
 <vivek.kasireddy@intel.com>, Dave Airlie	 <airlied@redhat.com>, Matthew
 Brost <matthew.brost@intel.com>, Joshua Hahn	 <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price	 <gourry@gourry.net>, Ying
 Huang <ying.huang@linux.alibaba.com>, Alistair Popple	
 <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley	
 <James.Bottomley@HansenPartnership.com>, Felix Kuehling
 <Felix.Kuehling@amd.com>,  Alex Sierra <alex.sierra@amd.com>, Balbir Singh
 <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,  Qi Zheng
 <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, Yuanchu
 Xie	 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He	
 <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, Muchun Song	
 <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim	
 <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, Christoph Lameter
 <cl@gentwo.org>,  Roman Gushchin <roman.gushchin@linux.dev>, Sebastian
 Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams	
 <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Alexei
 Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, Chengming Zhou
 <chengming.zhou@linux.dev>,  Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason
	 <mason@kernel.org>, stable@vger.kernel.org
Date: Fri, 04 Dec 2026 22:08:26 -0500
In-Reply-To: <20261204-fixes_core_3-v2-24-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-24-9aad65727632@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1494B40007
X-Stat-Signature: 313p8d46ew39xa4xdgbqc8qd3f8hhaux
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796440211-375458
X-HE-Meta: U2FsdGVkX18Z5kdJmEP6IHPoL/MPJRY1nrvcNfaK09u4xPzfXEnZAiYqnpLvbhjw1c+ofcr+mxdyTCPa65RwP/ps3bMqyrt/DjFkUjEcWofvThzeRM2CUlBwArtHWOcD8QCk6LNVO7jLu3MhHqxhBty5+/9nZzlioQu6tWaSOXV1XwNk1SzQC8CBMAGt9B2LeRNvomQCeaiRRZ67k+sBY7akx05h9FKWXUTwxNrczRakKlTupaROQ9fIjpmYJG+34G0xgRUxWV5fL2b+XwD4EMz7Hmv/XYn+9Fq1bKNx2cI7wz3XH5Qa1MrXOSMjHuSQeAWdRPRXT7755IyndCgPiOi/jU+qaZdfqYenOi03XlqSYeivUT6rW6uA6bjgxhhS/A/0vH5kmkKbP36lGSbMZcmc6RAgFUVvNECVz+c3Cy0uJOuHAIwVyV6KL5Uq6QWqxCYeECQ7AoEHjvlKzH0tWn29TquQAPPwYyyxZ3M/hf1hVo3y8PTU9MOgiOVYA6fQcvpoJqSzBg1vxd/Bu4zaOLuR4IH6biqGPHDf1ZbNiWudVutRwBSQZ5SWE8Vc0sNsPLREZUXgvwG5YFe2+ISWgyURuoQ0D388B2pKbQMMB2OlbERSB93jgGYSIGwcpFqIZhsWjtv1Pq6KJFs4Yv4NJB6nSuCiNI51hEF6IcuYrq+42F1bSngczHJHApkZ0MF4PYGo4eFdrd3lwMeUPNodcjKG/b18f7xs+3mre+JFggedxJkTnHm0KsSzjLEBwApFVuT4KqgkcqsllMGfXqNmM2jlq5xMF1kg6deVb9cf9WAfu1qH9ZGXkrpV2S2W7/tdQFWAS76tVTBw15wsgZSeJDWHGQVj1Kz7KBrzhinxUfvsio3YcykkF38yYFCSiP6uX/zgS35PbAbr1T1/SqtEgQ6/r4f1yoxAQFBxGYPtktDKDppTfPjeqnuF2K7k/crz99OZ2URtj+E5b6jSsRU
 Dx/dEYyS
 rFXtiYvGjrf7enPehW8nHYLUkbA0JBQrUHa87UvDV9NTP0WPvJJJebaZw85y00lyjElSDZXP6jdmiphAWM/WW9mm+YbCZOfcLF0n56F9/bwFXyM6hcpnGVqHOXPP+J6r0Ne6iITZvckq2rvI/7tpbh49FumfVaZUj2YpMOmOJUPFmPSG/3Sc32SBqQaDtBROr4wN+RUsBOb1Z2ZxGOQhjkPxZQaYtJyz/lj9u+FQLGz6dncbRtv5vuRukv7tHYj3p1ty9MQk79JeJIq7h2+nw/oopwmz0LhGKXuDtQG4SoaKbSz/wD/yA+v8Pt9crJRU7G99r0zuJi0/8mP3o4/SpfpRBy3MfoudCrcyF0UEq/CFYA0VRVOIynUcb8WexLh5M9kB9KwtfGkeYw7y4BYPFYm+e3qFVIc+XWBp5CmQrNBsjvmYsdfwTIUQaj5H8gTcS06LMpmQr4gxdJyK/hz4C3wb1+8Nc8l6f2YKaS4zsp30tmTKRQkUQP5LVEx/vevFpem+AYxTRNf5PtIZ6KbGcFzD5M9/SVVtha/Gin4W7HvfT+PeUqSRzgsFBS2XLjHw8MGCbrK5PNWZWGZs2wplAXxoF/lm5d/241szVKcNL076ZT+d+28HiMsot/wI5twngmuFW0e3QdTL0yu9W5RgbCSWi1nnmhQpumqODoK2OcQ/82NJ+dP9ofRDRfLIIZxftn6JecxPYJiJ1Hb8AyaoATohHCM+GSG95W03cLiDU/UwGNsDe5kRBLn2x2P9vPt0uPYrC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-04 at 13:50 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>=20
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a
> division
> by zero when racing with memory offlining. I managed to reproduce
> this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
>=20
> =C2=A0 Oops: divide error: 0000 [#1] SMP
> =C2=A0 RIP: 0010:bitmap_fold+0x43/0x60
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 ? mpol_relative_nodemask+0x26/0x40
> =C2=A0=C2=A0 ? mpol_set_nodemask+0x43/0x90
> =C2=A0=C2=A0 ? do_set_mempolicy+0x5e/0xe0
> =C2=A0=C2=A0 ? __x64_sys_set_mempolicy+0x6c/0x80
>=20
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY,
> and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight
> of
> the result.
>=20
> If memory offlining just cleared the task's only allowed node in
> N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty
> and
> nodes_fold() divides by zero.
>=20
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
>=20
> Let's fix it by failing with -EINVAL early if there is no allowed
> node
> with memory, just like ->create() would later fail for an empty
> nodemask.
>=20
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm
> mempolicy
> to effective_mems, not mems_allowed").
>=20
> This has low urgency, as it is extremely unlikely to hit in practice.
>=20
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd
> when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes:
> https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.o=
rg/
> =C2=A0[3]
> Link:
> https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQ=
BbGNmw@mail.gmail.com/
> =C2=A0[1]
> Link:
> https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/
> =C2=A0[2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Acked-by: Gregory Price (Meta) <gourry@gourry.net>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>=20

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

