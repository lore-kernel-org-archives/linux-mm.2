Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 386ED606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un12x6TK
Received: by kanga.kvack.org (Postfix)
	id 4596F6B05B7; Sat,  5 Dec 2026 08:00:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4092D6B05B8; Sat,  5 Dec 2026 08:00:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D1B86B05B9; Sat,  5 Dec 2026 08:00:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F055A6B05B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:00:04 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7ED13A7AFB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:00:04 +0000 (UTC)
X-FDA: 85509937128.21.C093997
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id E2C921C0008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:00:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Un12x6TK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796475603;
	b=6aFAbrmb1eWHWqvdk6+Ar8D7VLtG4f98Sq+cca6RxE6HVuehu/Pq5zwu3NbC9YnpS9FkT/
	xbNhlaM1P7YKYzEr2K/8fStOBD1A+o/SnjRhIoNsURwV2R+6y1vthuDAS4Pk1olxgPDZ8t
	zqi1qGyXnlnks8KNkMPrCnHCNJqCt78=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796475603;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6pYwKRKP24nbXeZn26sCsKYlk4nA0d0Ri/ySYG0KgUc=;
	b=RxgUf3PjO7IvCTLhBruznaVe39jvcldoHFE18Co2T/9d356QtJWAUqdjxFrtNS5K/UdY2c
	LTsltYjtxvfKMn1KfMleiegKDqG4+i/5axv/g+zYRtUFdaq5U0pYXWiY1HvttHoOlqUAwp
	uBJH/pYGiHnuEfHB4Pso6Is9Sx1leTM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Un12x6TK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5C71160D29;
	Sat,  5 Dec 2026 13:00:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637BB1F00A07;
	Sat,  5 Dec 2026 12:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475602;
	bh=6pYwKRKP24nbXeZn26sCsKYlk4nA0d0Ri/ySYG0KgUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Un12x6TKkRgqc4YHsOfPvxxSLG9QV8vZVd5VhvEnANJunqdj8sMCbCO0nL5EDZlzi
	 6xRYtZZxOgq8Bd+1ILdYLbm6/1ZR04iWbNz4bT/FBYbAu3HiLETFmZNHdmGQ+VZW7e
	 Tt2pLCCDpau6oIQYPpi9Tre6tczXLxbEWfHArHRPwu0BbbYlUs8DVqU75TvO/f9NEm
	 vvjYAjUhNXfhRGa+miD/7JKn2ppoOgG597lJSWf4Xap9QeXzfjAonhYT2qJZDouo4e
	 /ud8CsQNnUr1cScuQYZjpHTGBDtGJOneZ9pzlAvU/mYY+ZV3NXiwcaQpOmGX+aQmSk
	 CLYTA72o5Lj0g==
Message-ID: <sashiko-outbox-251540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 27/31] mm/ksm: don't convert a shared anon folio into
 a KSM folio
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>, "Peter
 Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl Shutsemau" <kas@kernel.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill
 Gorcunov" <gorcunov@gmail.com>, "Zi Yan" <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik van
 Riel" <riel@surriel.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>,
 =?utf-8?b?WmFjaCBPJ0tlZWZl?= <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David
 Stevens" <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Matthew Wilcox" <willy@infradead.org>, "Miaohe
 Lin" <linmiaohe@huawei.com>, "David Rientjes" <rientjes@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Dave
 Airlie" <airlied@redhat.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>, "Gregory
 Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling" <Felix.Kuehling@amd.com>, "Alex
 Sierra" <alex.sierra@amd.com>, "Balbir Singh" <balbirs@nvidia.com>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Muchun Song" <muchun.song@linux.dev>, "Dan
 Williams" <djbw@kernel.org>, "Rakie Kim" <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Alexei Starovoitov" <ast@kernel.org>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Shivank
 Garg" <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev, "SJ
 Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-fixes_core_3-v2-27-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-27-9aad65727632@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 12:59:58 +0000
X-Stat-Signature: 7aozica8hdwn4cyhmh1s6qb3s3qzzdd7
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E2C921C0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796475602-972566
X-HE-Meta: U2FsdGVkX18mwgL+G/MNWqJgdrs1gGwo6ZlnibJzFyk09XOh+b8NxQcj6YjZJkgx3dZON7yl8XRCUChcuXSJq6g1d+xVs5Xky4ptcvlsb/caAEhHMqOnOvtFuBlCesjf6mdVrISlD6WHj6BaauPDrvCDIdT/rvxjVd3NaX6I0jTbILRbBfG83Fc2MH80pveZ8AmNaG22wLM5YKT9klrwqDAl3IftmjGZJADhq8GspVrC1tiljkjDUzAvcg+eeTFNI4bBlBKSCl8G5DK92l/QkHMd3+hpAJVL9aSkSy5nDE3UN3LvK2X3sOmhla5wAyEmwh04wjcXHALuAhl/ZXoJl4c2y3ajksexwCetGIkPzWmfMLEA3zKTXy7AM8BoN8CULC3raMLcI9BEvWoR/Ux8IkfRjoL8HE1iAP/rZwTamIHiKTgiSpiKeaZchnCuLqDr9rwRAs99daLQi3dD+YeaitrjIF6wR2ffFhUEl21omeAehmA7m0sUMaH5yUlIua65rKhHcISR/3CXw/lpkHrNPI2nI+N8lJx1aMQjvJXjaioC1G/SG28wSWCKkhHEwXcpbPLbLsgjpz/MQAjLmmVQStIdZtDGZaIOJzSN4mEq4nH+GIsQ8wPexAIxQL8dSql5ySX8hjitT/jkvCH7eg0oDNgvv+QKv4VwJ4gi6WhSWdK/RadRsF5xjgwLv0pJUbZsitN26wYM7nJqEkq+FTQScHVBTyD0cEInG21LGN9UAT7ZdhCPqCHw5r75Mbnxpp6wf5OAjPmCfrFAUPFl5ezEhjAl5R+1VzjGtufGE2aQM1LLqUz3W6UYlL9Sgr5NEfSfHXEejWcXSUaTr/qVuT3QqvlIfs9M7NhjZKF0R2yMig41FQ/WF9gpsemeQn6svIiKzBBlkOEd97E82iMu5/+eZQitW1Znyukt09alTmZTe3VKlcAfxnbZO/3ftKjbS6ZFW5JnqX70438qvWvFDNU
 EStXdZx7
 981c0i5fyaK/3UEgrP63cMyufY8MQiwATXF6uJKmmsev23ML1caDdPsD/76NwT+YnoaMN128XvsWmfdMWkF/PEz4xegdhnni2mvDsfzYzt0cywBvs3QlrYiSNi6m0d9HW9OsjntCXwdyVE0XgxvdBoxiQ34NptdVzXa2MRBkaSXmNXsi1VTLDKG+fNFGRRPGNZvK+al4KNztooL3gwX7xHaLFQiwpLn+ji6p0XENVX3pism2SuNjdziOQk7t9F52oryafd7vfCHPl6yG3hzpHOWFaC1eEAetXL3CA+PsY61MxvT77rCDj/1dgX211OafIjT9T1/8x2zSNKn4PUuwQKClJI8h3vLTzbyy78EbotmNqA2mTqWUVFSsu5a3SAitRAOU0zY5Qgxi4b7Sha4ZEDHR+Y7L+w7WYi91uec8U3aR6Hbpe7k183ahJlaInfIDqq7j1PCojCSHuSDmQ/Agki7sZ9NY/WXgEuONBsQH7qqhFkSkxmfKIz736sezhN25YIOmSaf8HcP4B/T4tCRGDpaHwokfblM4pQtVgwlYoYeB3dCnvkeV01o92ST5RVsl/Q65UBe5a2OSsWKnSgxKTcRi+CiFaMWAQPnCJIs/R1GRfSH73Mv3C9bE7NOtfz/MzyUyJ0oxCh/vpJrlpvSpQITwlo4utbTEuAr3+ynu/cV080UNGNRKO/vt8KQsvwfjwH8jxAYqsTjTvnnQA2JjCVY2bH/R0HCN7Ch7FJPdi9EAMhw9tDf/6iVhRiDX3Zczy3T8RoeztnQ764dj+tU1MUkgo1AcxWLI6aN8aFMrhcSuFUb0BaGf2Ur93elYNozgPSedPGqKJcXtt3RrfCjsEjZbnX+LsAFAlysMuPhW/ta9fa9XPpvOzGY0jMFasUOr28mJbAx1V6YYd3xigiguDQhxTPUuPt1xvwFVzc97bExZagl4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/ksm: cmp_and_merge_page() splits shared large folios after
  -EBUSY
--

commit 999d85f121ae9110b9d07446c1254f5c0a633c39
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/ksm: don't convert a shared anon folio into a KSM folio

This commit refuses to convert an anonymous folio into a KSM folio when it
may be shared with another mm or still has unfreeable swap entries, returni=
ng
-EBUSY before locking or splitting. When merging two non-KSM pages in
cmp_and_merge_page(), it retries in the reverse direction if the first
attempt returns ERR_PTR(-EBUSY).

> diff --git a/mm/ksm.c b/mm/ksm.c
> index 509bd78156583..fe7b3b60540db 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c

[ ... ]

> @@ -2359,8 +2384,19 @@ static void cmp_and_merge_page(struct page *page, =
struct ksm_rmap_item *rmap_ite
>  		struct folio *tree_folio;
>  		bool split;
> =20
> +		/*
> +		 * Try merging in both directions: if one folio is shared but
> +		 * the other isn't, one direction will work. Merging will fail
> +		 * if both folios are shared.
> +		 */
>  		kfolio =3D try_to_merge_two_pages(rmap_item, page,
>  						tree_rmap_item, tree_page);
> +		if (kfolio =3D=3D ERR_PTR(-EBUSY))
> +			kfolio =3D try_to_merge_two_pages(tree_rmap_item, tree_page,
> +							rmap_item, page);
> +		if (IS_ERR(kfolio))
> +			kfolio =3D NULL;
> +
>  		/* We might have split the folio. */
>  		folio =3D page_folio(page);
>  		tree_folio =3D page_folio(tree_page);
> @@ -2375,7 +2411,6 @@ static void cmp_and_merge_page(struct page *page, s=
truct ksm_rmap_item *rmap_ite
>  		 * split_huge_page should succeed.
>  		 */
>  		split =3D folio =3D=3D tree_folio;
> -		folio_put(tree_folio);
>  		if (kfolio) {
>  			/*
>  			 * The pages were successfully merged: insert new
> @@ -2401,7 +2436,9 @@ static void cmp_and_merge_page(struct page *page, s=
truct ksm_rmap_item *rmap_ite
>  				break_cow(tree_rmap_item);
>  				break_cow(rmap_item);
>  			}
> -		} else if (split) {
> +		}
> +		folio_put(tree_folio);
> +		if (!kfolio && split) {
>  			/*
>  			 * We are here if we tried to merge two pages and
>  			 * failed because they both belonged to the same

[Severity: Medium]
Does flattening ERR_PTR(-EBUSY) to NULL cause cmp_and_merge_page() to split=
 a
shared large folio anyway?

When page and tree_page are two identical subpages of the same fork-shared
large folio, try_to_merge_one_page() returns -EBUSY early to avoid locking =
or
splitting it.  Overwriting ERR_PTR(-EBUSY) with NULL leaves split set to tr=
ue
(folio =3D=3D tree_folio), so if (!kfolio && split) still calls split_huge_=
page().

That breaks up the shared THP across all processes mapping it for no
deduplication gain, since the resulting order-0 folios remain shared and
still return -EBUSY on later scans.

Retrying try_to_merge_two_pages() in the reverse direction is also redundant
when page and tree_page belong to the same folio.

Setting split =3D !IS_ERR(kfolio) && folio =3D=3D tree_folio before clearin=
g the
error pointer, and skipping the reverse retry when
page_folio(page) =3D=3D page_folio(tree_page), would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fixes_core=
_3-v2-0-9aad65727632@kernel.org?part=3D27

