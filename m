Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAEF7606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcyTIwCy
Received: by kanga.kvack.org (Postfix)
	id C6C2B6B05BE; Thu, 17 Dec 2026 02:39:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF6CB6B05C0; Thu, 17 Dec 2026 02:39:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABDE96B05BF; Thu, 17 Dec 2026 02:39:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 66B8A6B05BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D88D2C022E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:12 +0000 (UTC)
X-FDA: 85552674144.20.DAE4B2F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 470171A000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:11 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZcyTIwCy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493151;
	b=E0OO/yIDH63ESfgnRB0lcWDuF210yygyTTbuAGnkdM4eDxICLX00fJz7Qa8H9e3y/q8728
	MHCTjII4DnaKPJrmfyACINZI4xr/9vpL0+yFlj8KR6oFdt9mNQJTsDNCvEoMcQtlFxCs8I
	+Ri7upP0j5BX2en4pQ6eSlNo++37HM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493151;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qv37EgpV8S15kJrx+I2zstVsXno9hbiQwtaxWC9WdqU=;
	b=2ZAkZ78T9MC0up/U8KWtGcVahudjOylUKM92kA/0BSt6QOX0S4JIM9OlQVo+J/JwCJg+wz
	fR98f1doFdtn2g9ln7a42VXGJPATEwuCYhUID85of68tpJvro812kNppYnpAG4ycDw4hB0
	+iog6eTWNV5nDVk/gwoquFw1xyS9FkE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZcyTIwCy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCC4A61F46;
	Thu, 17 Dec 2026 07:39:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC501F01564;
	Thu, 17 Dec 2026 07:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493150;
	bh=qv37EgpV8S15kJrx+I2zstVsXno9hbiQwtaxWC9WdqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZcyTIwCyr/F1j8ETJQvMvns5esoJtigRTjvyAUoGyWW9+ry25wXEfiRiiQDuV23+K
	 bqmmrTrNnq4FiCW2wqMLCNybhtt5jVzIsdAnY8cfH7hPLiG7hA58rxZzGLY6HfzS3m
	 elvZ7hbHy38a5UZQ419ZyR7cMI5/E5WJU3odPlZweeFv3eA0XI2B1V7khRp6xYfPIA
	 gtIKt4OvCF4sdXegiOCZ2EU8249Y7H5fqnPvrdxbi+TtEy+EdS0/vXiF0hpkZZ924G
	 62iWUe4/87xu8ro+lJO72gKtAvXXLG7SdnIC7whRIKc76Jx+wJ7jLFhIQB0cchJxt6
	 rOBQjM/uijJJQ==
Message-ID: <sashiko-outbox-274709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/28] mm/util: don't copy a third page of an unaligned
 folio in snapshot_page()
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
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-17-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-17-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:07 +0000
X-Stat-Signature: e61fqqe3ir8pb8ph47xosuo1ffn7bbfo
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 470171A000C
X-HE-Tag: 1797493151-134849
X-HE-Meta: U2FsdGVkX1/8BrodD87PKX7h0X339J9ZF9lVQnV8Mx0h5aAl923SjFcIaxqQFWAZIp/HCDv3y8F+d7EvX+v8k7ysu7UhgrD1q23IUONclziCamDQONCM8e65BEX+pfNcVAMr3V8goRw3cqKH+NeN8rdDc3yBqtyQaXHdWMIZIRoQv0qxouLE8c2I56snULxHmL5mMcx0nkVX2aFMx/fv593aOQlZcKOhU4J2L6kWFJHEpXZGJpPA+FRc6n4kDuevZdUD4omPsY1cso1by1t2l0VRuyM8MFayrnTY3jHGsmqEJFRKZdATn3NiLUxAWmXg3r+2dK64SVG8bNgBYjpSTgElUr66eTJbFtwyStWkoJtOvKxq5VFWJeV8AJhnA0M6S7sDsmKEwcr/wf2zMkKqAEqNMa3IP6cxmUXB8Z3emG5W2AIKAPGMFdUKeO+0oWc5r69KOfu5PZT3qAz62kTED2wzHNOC+1hb58WrKDTwqUh3mYeu6kDGh2s0voclZr0htXbftJz9b95886DwAJworNK3K222vcWp9zdjX0lz/Yy+8lOlgGKYlDvO8DIfGMconvrrCuYAUkxT0kibeyYRfXVODwXZjsOawTE2/N69YDMPRvJJClXQCIzSnkQcHqXzm0a2dQCsH19VaDC6vPpSOavsn7DkBrnbUYqIA4fXIDE36PLqxCMKgSytc0T8fHSX93Ux+w9Ep/XsLsw8uccSgO9Hcff5cE+rSK1Elnyl4ZCdC9urrsm18RekdjuPjVUKx7HSxlmWuhuOSJxTHARg7H9yBPmsmOhKl0xWpER2DTbTBFGew40CPZhelPJxgNEjbacguN2nGhwyU5o9zYU8kDd+CClJJq8Q54ExHcMauJug9ICEjyiJ6bL1E1ye+UjU6qvV6yMzf42mfXqEmbKI3x1mI6AepD9yHX45VJaRIx4uIb4NESrADNc+G2LOHZEfUGg6WV2d8rRZATcdlrx
 KZH9+4S3
 JlwTBVJsmoFM3zMNpDj4QjLv2qzxGj2ab07lKIksMNa/yyhiNaPrrjyqAWqL/Qwg5W2P/4/oB+3DVMVHnlHPbl8KJuj8yMQglYgqf5jWYmgaFfLOD7XkdpTdheWCRg7g/MO8MvwYd7Rkez1EF6PPAmpf1j4++vc4Qp0/62dosfNmO4I9NOEf8GHWXcCbb15x8giW+1dg718bj6hdKzE7Nvp2x25cnEelU6QPv5ZzlGWyekFEUHIn9ydmwdUvXQF0B93zXSi24KikZitGeDUofrqdyk5Ne8DHJAPIQaxNOCOaNM1T9W4pT4WMyUb2PrGJ9IB6j4zW2FvnMwQkEAiCUGEDVuyMdpuBuQX/P481Yfogy8XSa4JNYRmJwofj/H5/r4F+dXMBDJNIKLkFJSrqsbyp0eAkJ51VWb2fMmrKOV9nCasPjjSJInOHkMg3kgvm4Fnleb68ru3poJ4d9435HC5jlCLlYzoo6SzoxzHnA8gMmov/Irr/BhgUvMI+CsnIBUxHs1A1/x5B/R6JQomzBODEL7NF2SBHSIO0q2Y6CtddLPHHhlsDX5Wqr+/eO2j98terUmCQD3f9Z8AqiHmB1QdNjJ6z416U9iQsn7i4GJxC55SstKg9L579+EFMdFYNoythec6xb7sj88ttTWRf3Ar++GYIIcjBcIerlajDJqvNO0lF8vzD7ahB49TBw1wohD+hCeoKANUlBZ8tm+9RwYX6EaRnBrSyN6xikk1ejd5+ftWC7xmnB1AEtT7yhDhjTo/l+BzJ2u15kxcwpMOfGBso5uQ7L50y4tyVZ2cORmbwNb+D40p6ZO3hbsKobh8rhb1IkLXmSQGkzUT2IVl/j03Vfkjm1sMGNDIuj4I3g5ngf2DjPGFlFihRLXKeZ8USnB5Vgf8BMPxyVTp7K47UGYYBLi/wJN8aHw9aNL5yMj5y26aI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: snapshot_page() skips retry when unaligned folio fails
  nr_pages > 2 check
--

commit c542510f3862cb6a0f67100e7b8656c83b667398
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/util: don't copy a third page of an unaligned folio in snapshot_page()

This commit avoids copying the third struct page in snapshot_page() when the
folio's head PFN is not aligned to four pages, preventing an out-of-bounds
read during a concurrent split of an order-1 folio.

> diff --git a/mm/util.c b/mm/util.c
> index 8073af6708fbc..ef572bdff4a1c 100644
> --- a/mm/util.c
> +++ b/mm/util.c
> @@ -1438,7 +1438,7 @@ void snapshot_page(struct page_snapshot *ps, const =
struct page *page)
>  		memcpy(&ps->folio_snapshot, foliop, 2 * sizeof(struct page));
>  		/* On races, or when freeing pages, we can read 0. */
>  		nr_pages =3D folio_nr_pages(&ps->folio_snapshot) ?: 1;
> -		if (nr_pages > 2)
> +		if (nr_pages > 2 && IS_ALIGNED(ps->pfn - ps->idx, 4))
>  			memcpy(&ps->folio_snapshot.__page_2, &foliop->__page_2,
>  			       sizeof(struct page));
>  		set_ps_flags(ps, foliop, page);

[Severity: Low]
Should snapshot_page() also retry when nr_pages > 2 fails the 4-page
alignment check?

When nr_pages > 2 and !IS_ALIGNED(ps->pfn - ps->idx, 4), the second page
was already overwritten by a concurrent split, so leaving nr_pages > 2
skips the ps->idx >=3D nr_pages retry check (for an order-1 folio, ps->idx
is 0 or 1).

snapshot_page() then returns the torn snapshot with PAGE_SNAPSHOT_FAITHFUL
set and __page_2 still zeroed.  On 32-bit kernels, folio_entire_mapcount()
reads atomic_read(&folio->_entire_mapcount) + 1 from that zeroed __page_2
and reports 1 instead of 0 for /proc/kpagecount and dump_page().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D17

