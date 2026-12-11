Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7B53606A33C
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JVnTgKMW
Received: by kanga.kvack.org (Postfix)
	id 586F66B05F9; Fri, 11 Dec 2026 02:45:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55EA76B061E; Fri, 11 Dec 2026 02:45:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44E0F6B0628; Fri, 11 Dec 2026 02:45:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 96E7B6B05F9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:45:06 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0E8A5C095D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:45:06 +0000 (UTC)
X-FDA: 85530916212.14.6462C43
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	by imf11.hostedemail.com (Postfix) with ESMTP id DC0CB40002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:45:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JVnTgKMW;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.211 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796975104;
	b=mhf8g0B4qrCxZsjPT9wXYp9AnczQmfhRN34dOg2Tce8v2Z/VnP4FPcZpUTCiGUnGuI/C1D
	fJF7iWGh80XtBs4tGHd+cwh4vJUZshLVZRQX1SoLE4OIw6tRHQ0Soe4uhlvOKFZLqK+h9N
	YbjmUi4wZiZ7Bo51NjZd7WnajD1rhow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796975104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o8D06sMEfvMEszRvovYa7ZLJqsaf5EDrxgR4WDwiahY=;
	b=8V60q5fwUZV4UMOIAazJTPoBGHw6NnK5LjjM2wZj3LydQRZcbxpDVlwKGm80MkYTRYFcni
	LKJtSg7MRYkR1djrnuKsM3/LTWWfwBPWCUzrZQ3s6Wp+QDXPUIlAEzoOhExD7PYOQ4qEBj
	srqIozzCoTKBJa9fV7OIGcNepEHc0fE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JVnTgKMW;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.211 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TxnIqHoCsq8lwm3aBBhM1n6vBcwQp82VYV7kc5KFgQA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796975102; v=1; x=1797579902;
 b=JVnTgKMW8PluFBDbdQY+yUuPp62sRoYXWVSDaYA/n5B+YG4BBlkKqa1jEe5z9DBilPAt+t85
 KF/nqHej4WaeIaIarBP+oroYSv3Sruz/cQUbHQrDm5uB3cS30lOIOFIbkW9EpyoDkc2i2rdr+W5
 sQrovwqMaA01z8aECtKcNOic=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id dfdc3cf12d4340cb;
	Fri, 11 Dec 2026 07:45:01 +0000
X-Mizu-Trace-ID: dfdc3cf12d4340cb
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211064748.759170-1-vernon2gm@gmail.com>
Date: Fri, 11 Dec 2026 15:44:43 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 David Hildenbrand <david@kernel.org>,
 akpm@linux-foundation.org,
 osalvador@suse.de,
 manfred@colorfullife.com,
 dave@stgolabs.net,
 nao.horiguchi@gmail.com,
 Johannes Weiner <hannes@cmpxchg.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <07FE02B7-62C4-46C9-A2E8-90E634CAF901@linux.dev>
References: <20261211064748.759170-1-vernon2gm@gmail.com>
To: Vernon Yang <vernon2gm@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DC0CB40002
X-Rspam-User:
X-Stat-Signature: mk4yodr1harumjo5p5h7kepbkjmu3xuq
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796975103-662367
X-HE-Meta: U2FsdGVkX1+3kdci4oUBBkmE68JlwodcfawLim7fJIm4paySmRp0u4g6Sf5k9fCjOjGPKMMIdZUDtVFV6UY+XFRy97YGFHIch1q8OY66+FmbuHXY/CfogjMd4Op0BMLT9FMTHj3IqbnUKjhbmTmf2BD1c/mbX0t4qsZMJNzfD06PP2xyPJnOSs/6lqjJjbmVIb6E1cPYDezKB2FGEwGoGJGZEeVsxpyPhF0Z9qxDmnrzMuTxekr8pXrYcImI0Bfz+/PjgjGbcRE5biTPJa7DGPZCMVbTsUZUDRNwvk+KzVrUP5HuXv9q5KzKNqM16lUshrVgin+dsXfh4ut2NGjXDCoezC0E/rayJWXlhJzZsxoF0RWnrWIGIEpgKPeJS1A3h2XAGYb3KM52+ipdA7HDxaxipdJgWGnvGite72szdyF28kcyEzk/vEJmOkmZ0iSbYyuc8cUKqKe3Xore0KnX9y1swgwKtsKbtvSJlrNRP5rtFvcLlnK/1fVSBB/MZ/51DCcFAkRYaWCs9oXtA3GtThcqroPDGGXmnxdGlkUgubeJmXf8Dmku0huPT+L4Hxf3KP0FWvyNse5pmqbIatHKOPhmpirims5s2jyzs0mRs9qyXvQlMq5YJ9fZngeCY+EiHhfTkOn58w6mrmFCcjHByIkGBBoV6IsH0KfX1UenmfK24U9dAlnCVKvY7i9x/Wo9DuVH50j6H0OU/rrlDuCGUZGzD6LIPQlypdcAodvsp6QM55VIjt7KLHV1cprveizlkedWBMPc6g0wj2HCvppByo7CbVZQDgy2A24kqKOXycvm2YkoPX2/YkkCY4MJqfKPGM/Mv8GjtwVWPC9qhH31JLuAX5Dt1sS1WAN1JOCbrGAyRCFSJfvJaz5xHT7tFS5wewSDUegQ0ON10arGv8dzMQAZrI14rdf9JR2hm9En/K9q0+fzn3iD0f/+CxcOnaroQJmc8/dmaWYosBM00U7
 W6HPSJ6c
 CDEwZ5fHSC0tkEv02+1IJsIYN3uuXdyDM3sze33PMsP3XoNJopctb6HgoNSRUJtkTFXTC5mcozF9pPouA9HxCkScrDLf+G5RL8ruN/d+Bps2n73cCH4fNTpftYkODSZI9Uu8BpcOoGmGdEUcJzE6GSe+mhKohALOC6lUuO1YBBb865RdSoIrD2b60mW4cwxKipHe9zShlNwRP4aY3VRC3unaRCv40oIU4wJT6aDAMlzHAyZQTLbP3o1dZMt8/gzN6haL1QmOIRmeFZZ6eQI/Fd2+oKiOBOdmXSrvHme5EvtZ/tlhdI5lgpj34lYGS23T4ompaGNPQaslyxbgeXeje2d/J8Kpn3pkQ7IiKO9cjRlod7INaGQNdFZHpnMCxc9JInThAEF22w/0OSFJPf0pMQw9MMso/9RfC65PYwHD4DGC1Ot5EAogemplLmcxLgZjhhIVBUX+JjHtNM1DbDNZn9eZnT648yU9EGaiFfvhtFTq6w+8qHcoJsUMPKejuN9nN7mXQDjza/J5ngovoUA2B131e8yQe1nQXG9v4WKi/b57YFlWiJWnRsCIZ0M/YWFljD581JBWXm4hltt5ZmoENv5Hxvy9MwwtZmZ/GbHqpD+dvYk084Z3d5JcHXNIGCllvYjICdy6ieJW10nJFlWPR6u9reFLoAj/SnPDbk/imNGybvgQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 14:47, Vernon Yang <vernon2gm@gmail.com> wrote:
>=20
> From: Vernon Yang <yanglincheng@kylinos.cn>
>=20
> Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> allow shmget() to create invalid shared memory segments:
>=20
> 1. hugesize =3D ALIGN(size, huge_page_size(hs)) can wrap to 0 when
>   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
>   This creates an unattachable segment backed by a 0-byte inode with
>   no reserved hugepages while charging ns->shm_tot.
>=20
> 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
>   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
>   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
>   succeeds and leaves an inode with a negative i_size.
>=20
> So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE =
in
> newseg(), returning -EINVAL for both.
>=20
> Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size =
request")
> Closes: =
https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


