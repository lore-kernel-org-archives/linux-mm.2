Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88376606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHlisB+Y
Received: by kanga.kvack.org (Postfix)
	id 827966B05BF; Thu, 17 Dec 2026 02:39:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D7A26B05C0; Thu, 17 Dec 2026 02:39:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A10B6B05C1; Thu, 17 Dec 2026 02:39:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EFBDA6B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7FCB51C251B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:16 +0000 (UTC)
X-FDA: 85552674312.22.9033D14
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id C595B140012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:14 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VHlisB+Y;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493154;
	b=VvM6YdBKapDPq5kvyXupSnne6G1c0C3eqC/J2VvN3cMDXwCA/UhUXm6XzHqU9WMeuDQDJo
	OGd5tNkumOt3DwFb8DHePOoCZzhWkU+V/kdEiHkSlgvgfwzF5gW4qRLmgcuFoRu0somEJq
	sESDrVXfjSPA8d90uOSj9eH3+Ev8/nQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493154;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=81Z6inRAc67+wMmwB1EuR5usZ7yVlV6DN+TIhVbmwhU=;
	b=t3T0D6yRIX2Lb3z+j5bS7+HGL/TOxP4ZBi7tI4ZE30SdCLTyVA3AuctP4W7AEsZxGnt++9
	77RtOfrrM4vIQrxtvRt215Z1LEteDJSIKt0fhOiVFI2uDK9h9EE33UyvyPuEtFQbht/29e
	jzmVVx/xSKta3ZTUcnnOZLT7YAGZsCc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VHlisB+Y;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4EA2661D0A;
	Thu, 17 Dec 2026 07:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081961F01565;
	Thu, 17 Dec 2026 07:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493154;
	bh=81Z6inRAc67+wMmwB1EuR5usZ7yVlV6DN+TIhVbmwhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VHlisB+YwBzpuZ2mY+BZeopN20eij+EwJpfmZbG/AgVcsv+uKebc5hVGxAx6Ywhd5
	 zOHWonSF2O7/0GQQSDOkwIr+WpNzRgbMTarVKJcLAw0ZtGYMOEDHZ65d7bK2nyrtzv
	 ntPTH7pG7a21UfsXQaXG6ZMF+zb/OvuwV+IduaR5PPgQRHcXdC9CHQWVTEaet8wWof
	 PNoil1E14dcX7K66u7rLKaYAALUX4w+0p4jEjQaGZyv6lTGmqtlnxD9RD7KflH9rHY
	 6o+l2MDdBPqWsnxjtFhCu7HrsXc1Wg3pFiZaIYZxOFt380DjpJ9bOG1N7jv3mJ4+ee
	 ENo/+JzaUAr7w==
Message-ID: <sashiko-outbox-274710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:10 +0000
X-Stat-Signature: hbtw4mncw558ytxkj9io7h1xpmhbcwhe
X-Rspam-User:
X-Rspamd-Queue-Id: C595B140012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797493154-188228
X-HE-Meta: U2FsdGVkX1/pV4pifB6CMQpLFczJFrghEQ1TKSg1OPeOWl7RbVtUHMK5AJIGOZPqRCeDyL702GCJIr1+VO6qmgm8ZbFRyg8tuNyCm3AFDivAbvpcg3qN6MsnES62lgtGoj+aZcF0vZs33XxiXcjXGeZwtk0LwICL5klm9vHSmNiRvqgbvXZNTz6UnoImp6vlz4b0bIEf5E62WBP22qjYgjrkkTAWwcYFh85Ar1KNlE1ghBORFz85BeaGCRbPtfdNqlzTAvDfLaLllQXu2qB87oBJRO6Z4UYN1uAOuEpK7lpzzJ0J2fV2bj+oaWmRBhW0wXzN0BbuV2wgo7OjH/ZprCdjneZZ2pjk6Gn4T8ynhdx1Qb2L1KkcPh3g53PgVK3+dtDKBzNeQZZXQ6++wbkLuGEysBzvF6WxF4mn+dDvXFx8wcrOM3Kcv2vlaQaQmsHZ4XhIbj//ygD5syFcYTEtbGRJ2rWOhRH5RuNgLg8b2H1pCM+TL0itXuTm9Wmz1BkMjU+qcJWpjN2dta7vxAfbIeoStLkNHJruhTfxz8T+H7VRol/9s1YAdS62hIGuZi5Tcpufu41AuTzGTZVcO1hA/VoMOvgUsqDdRyTY0eTGRQUoyJ1Uy/w7Kr4kj4FxDQ1ECQ61+++WsjmGZJtnYvwY+TLOKK0yoZIr7VfT86demoqu8Teup0iYJF945HvII1NeUwEI9gGew0MUloPIvS4MxpqmCdMqBiVA3jHQTMGtQlXSaU7f9k0AqOGxjibsa3/a9FKw85aRQO5XvFp76IbQy/DX4xIOYGQjzuh5gsxUfhyqBPrUL+Y6iP5Z0k3Odc47Ed3+5/NUvOu4m2uOS+0AnEL95QouvnuWJ5QzdRlQHBph56OpWjKIbWeY489CQC8UWxOik3oY2H5bEj40uK5Bvp1ck5Cig6iDRyQ4iIF8O1zGPtUYZOPFEVggIcScu9a4V1YrerVIsj8xrjnBryj
 x36S9E40
 J9RTNxQ4p/uo0rUpjsE5erEs/10ea+bJJpWrTbtmJEdppc6RcbxYY9CrgiQMxwh7gFaNw+z4Vv4r01QuCqgogujXZA16cDnzBxOZgdYBf8PbGroDcoCT1YO88s3StPkRiZ53/ueeGyRbochwk4ur8qzS2sqLv41YxTPkWP1mfM13+n+GwD8UQb+2vyMUxeaQHwHl7WO1exw7DaOa1tICHxY2XZIE/uPAYxt3ibXa9aLA/aXynq5FvEGTpAGmBwJqISBUGM/JxT8t3lPUYC03/E8UHuC+vJCIJkKNrDCf142yDIhftyV8C4w3enqcNqHpOOxOkb0e1ya8Ie7Ev3e+44qbh3DvNXot+TXDLqDmrD8QUoBVio+88wCTrP0XE+tDWx7ZRs9hn6jdJViwwIIrQK7C06ElpuPDq/BE6rNpG58NK4LCTsJCWbVvc9ByfwLgie9a4hyvB3ZaTeluSGIGvC8l2wTH9focsgO1fxRdxYlXK9jOsnndAFsCNQBF/Llbzwpep0vZ2E+lYUAX1w7caVv2+u4z7yVU6qf/u8I2Kemu2lXDZBudvHxOrjdX72CF+VbF03ueURSH7zASXRdnULwu0L0GCCNtr0z6B0byLMKMbxV+szPYNXHP1+l3FJ3n1RFV0ZpXN2Qi/hXG6iU9SuwAm/RCJFNHIe0KMx5Nyu4+XAed8vdfAUJyXyM/D4F9nQ8F6iV+WmqsnRkFU7jMb4WUDlMNb2mDsVzN0xat5r5jFteLqJxk8oF2mzS3xQFYe5+eLRrYAlnmABgE4TE8nGjf7PSgGWgLq//HXV5Vue20vAHquFvmPIj0KQqrtiSumNyqAqlMojlaK3bOfiSzP78ZgYcnhj1SyIUVt9WGAkh1UsMHLWnwuojipWgmMQ9IHPr1vEi83YBbHYVANB6A9eKqni5xuEFiY8/Nn7d5Z5BnaQf0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/shmem: shmem_unused_huge_shrink() walks shrinklist even
  without __GFP_FS
--

commit d2254c7eae8b4c3ef58ad5fe6fdfee29c5e96242
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/shmem: don't pin inodes in the huge shrinker without __GFP_FS

This commit passes the gfp mask into shmem_unused_huge_shrink() and skips
grabbing temporary inode references in shmem_unused_huge_isolate() when
__GFP_FS is not set.

> diff --git a/mm/shmem.c b/mm/shmem.c
> index 52d061d054562..44311de947be5 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c

[ ... ]

> @@ -885,11 +886,11 @@ static enum lru_status shmem_unused_huge_isolate(st=
ruct list_head *item,
>  		return LRU_SKIP;
> =20
>  	/*
> -	 * Do not grab temporary inode references if eviction is disallowed, as
> -	 * we might later put the last remaining one and deadlock (e.g.,
> -	 * swapoff).
> +	 * Do not grab temporary inode references if we might not be able to
> +	 * put the last remaining one: without __GFP_FS, or if eviction is
> +	 * disallowed (e.g., swapoff).
>  	 */
> -	if (atomic_read(&info->stop_eviction)) {
> +	if (!(scan->gfp & __GFP_FS) || atomic_read(&info->stop_eviction)) {
>  		spin_unlock(&info->lock);
>  		return LRU_SKIP;
>  	}

[ ... ]

> @@ -1002,6 +1003,7 @@ static unsigned long shmem_unused_huge_shrink(struc=
t shmem_sb_info *sbinfo,
> =20
>  	INIT_LIST_HEAD(&scan.list);
>  	scan.sc =3D sc;
> +	scan.gfp =3D current_gfp_context(gfp);
>  	if (sc)
>  		list_lru_shrink_walk(&sbinfo->shrinklist, sc,
>  				     shmem_unused_huge_isolate, &scan);

[Severity: Medium]
Should shmem_unused_huge_shrink() return 0 early when !(scan.gfp & __GFP_FS)
instead of walking sbinfo->shrinklist?

Because scan.gfp is invariant across the walk, shmem_unused_huge_isolate()
skips every entry and isolates nothing.  When shmem_alloc_and_add_folio()
calls it with sc =3D=3D NULL, list_lru_walk() still walks all online NUMA n=
odes
and memcgs, taking memcg refs, bucket locks, and up to 128 info->lock locks.

Once a tmpfs mount hits its block or quota limit in a !__GFP_FS context
(such as a tmpfs-backed loop device), every failed allocation repeats this
futile walk and lock contention while reclaiming nothing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D18

