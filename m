Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCF66606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 19:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUmuxCyd
Received: by kanga.kvack.org (Postfix)
	id 1A0F76B05B3; Thu, 31 Dec 2026 14:49:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 178E76B05B4; Thu, 31 Dec 2026 14:49:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 08EB86B05B5; Thu, 31 Dec 2026 14:49:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CB3DB6B05B3
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:49:10 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2F46A120485
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:49:09 +0000 (UTC)
X-FDA: 85605316818.22.C4CF619
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7304916000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:49:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VUmuxCyd;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798746547;
	b=1Lo2sgAxx+gNCC4slYQfWpKTxjkedieU5JnEqIiK7CysxtjiQvdftk1im8j8ChW1VDEBni
	/ZKH3DHjdoDRpGLVxCIDzl9o8UHMPdHMPYbhYF1d9XxaEsJTa6NVjlQzWsKeDC0U5uApmt
	JlUN6w2aA/6s/RLnlsTjh+yoeqS7738=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798746547;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zZEN4B/k5Z2e0VE72JqmekJkbchh2tArb/8USe1jZow=;
	b=AWm7BxOdj7n1l9E+MLViYQNWEsanBhjHL4oZLs3NVJQcogWNOQQ70aTD86AuKFKu+atxG/
	jj4C1C0J+x3CV8Pvdv+4o3nYEv3y15K/LcGIyENBoyVIvVgv2aGVD4TsoW9SrSJvsiBHAw
	f+G3CYvJ7mg9hfqJOr5RHHG56E2iNmI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VUmuxCyd;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D74F3611E3;
	Thu, 31 Dec 2026 19:49:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BECF1F000CA;
	Thu, 31 Dec 2026 19:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746546;
	bh=zZEN4B/k5Z2e0VE72JqmekJkbchh2tArb/8USe1jZow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VUmuxCydYtppH+XTmxeOYghorYVmfGbvn2IOs2+jqhlhRpjp0gy3J7/ETEdDEDlnA
	 nau1AHpKR8BugzkdGU/0Jd7wzBs/G4OS/BHpHx6n7JkhF9muf8r8Knx788hpxM+N7j
	 fyBrgGxvBVbnnHnQCJtFHoufrKR7KjCekL6p7pvTzXaHcV+TvZ7ApjDRsSgCBBmbjJ
	 bR4OrwUqi6yLKNjXSDEMADLSoSmBj16ahGgvwAgfzeHAtftnxd/z5FoS7x0Y3qUhVX
	 xOk1HKrN/9wYUXCEha5rSNZmOmC5XK2rVMx5WiePCJjdZqZWhoc3LeaZIHxBekz1nE
	 tAtPOdc31TNtg==
Message-ID: <sashiko-outbox-294217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 29/39] mempool: don't export mempool_free_bulk() to
 modules
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KQ==?= <rppt@kernel.org>, "Alexander
 Potapenko" <glider@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jan Kara" <jack@suse.cz>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Alistair Popple" <apopple@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Dmitry Vyukov" <dvyukov@google.com>, "Hao
 Li" <hao.li@linux.dev>, "John Hubbard" <jhubbard@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Marco Elver" <elver@google.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Muchun Song" <muchun.song@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Zi
 Yan" <ziy@nvidia.com>, "Christoph Hellwig" <hch@lst.de>, kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
 <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 19:49:04 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7304916000A
X-Rspam-User:
X-Stat-Signature: nhgu7pt1pgokqajkwfnwe1674uord1ap
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798746547-207529
X-HE-Meta: U2FsdGVkX1+x/2ME+G3GyAkKu6rjA39I5mWKJSufImCVmGhsa2zno2M33O/Os6XURKHuCC6IQVn1atO0kdQ3qg95SJ5onIgs29SL156J8BoEnSIyrmWcWye0QxmX+Jw//GQrf6Qmx8I6N7o2kYIjj39AItecABAGKTD5d98wnrVunB3daYXxhfikQbZYJiZvRcdJD2F8HgyCisEb0EN02uRXOl6IJSZC8oqVjr2BGl4cCS1/+TtH2cKXUwhpCcZxuKqZDBHp4FDjbSF0XmRi4QgQti8sz6NN7bnYHUpcNlnsSA+1FKCPD8b/RyjxMGrQhZWHnQZB85msUvecjE073eg51PU6DAhlPo3QsGTG4Es0bPZVbREdhcPX2pN5bnc/HEF+MxJ52xeuvRpkYBNmNU8G+3glZewvzDECTnfrDCRBFTl+rlILrD3DEBNuk+IapVgPi+EJ6JZBCh6FCr+YfKmbwMINLJWQ56WFhstb+moE6C77IVqXlQ1Tv4R7tr6rAgOZIKXFIYrbRvcqq863/vNw2lZSwoVgAf5XclyWGgOd+gnNUb5qAy/bHopge1Xycs53QLVz+f/GSv7JPli8JlRmGufJSAM+MBRBuDTBBGN8uK8JXiORGsFuNrGoEXI4QBTRvlV7ZN8DmRPQ8UvJ41Uw7qeRKW9asyga0cNCA3VXzMomc+9nN2qrML3kXpiggFgkAfwvG7UiBsuZB1fNRyaKvZp66yCk8QjYXfeWosnEFOCyrBLr285h6TvlCFVwIB6k8nlcZjcRx1YgLUSXMApyJIaPS2i/x68r8FFw4DWRDvRxF4KTL5C31k5IO+ClN5lVJL/Tyqa3HDJscPiSc27aDZcS7BnFMwCF5rhZBN15XB5/QKL7bny0a4Egtu8F7ZUKbL5sSX+EYNo15fQIJPfCEGG4MpjSuu9R9sGUcwu0UqeZapcePqHdORTnFHdNCHvge8z0p7x6Bcu/SRt
 k/O1H0Cx
 hh//nsqUcefpg2u1R2RYlf6GFn0iR30TKDbYXLCM5BLtoaLKyu+WI2tjK3xzeDga5sYBovoVC1FPASuBNIDnWdfj5EHrF/3pndtaK1Qnbk0+Sod64whUUhh9h5XG2j4Y2kmXGIMV8EPANTRtzYrI/IKot7Lr8qEDBTCEKmNLwr7dQtXTJ5L1iR8BKq1aghTsks60BH6AMS4VvLsE1EpoBLP9ze8SEHHaz2e+XXk5a2tVWzuH9fc3AgigwLIYNfLrWomRhPVtrfFqMoapSSw9RxEIWffITSOL+QOCdZbK0vX2wix4uXvkqLr81ViCzYkh7Jo8Yx7t1ZWd3j7O1wMPtJXYm80c4hybMjQ54LoAJWM8IEjWheO+xGSyssrO6HGhUp5+CledNHE8iME2DqYyEP07NQ/2pV6+If1OHbc5utff7QDt1nDnrwn2jWFOFHqvBuctLv8JzH2KA4+Kb3RDU25TYnHJTEJIg3FVmI7aUacC44mD07mXOS9YrQvun/GX3dBrgh3HCrAuYQR7dGHS49Gg4Ej117/WPI5bl9e8c5qgkt7/h6Wegdy16zUA4F8X0HZaS+a66HX9c/a3PAxtjKtyT9pRfwgmyhMZz2zUHn+Nf3ARNztIoQogAMSkU7gyFtLcT6mUeUMLW7/VAoio1B8Yhw5d4bbVbpRr3EwSWsCFucaqVtFT1gkWKQCR25JvYJfdB5S6PXM7U2Iu0OWjWx6E2vcEtZEVS76eZGpNtvUocvzMig4pJl96jSxbuGzFb+VGcBiOX+QFPrTkmFvUX+1l1yTlytscDVndsR17xzZPEOnBKk9oKUNf5rV5q1J3m6xdC96xLJnhLrGqcYmzrXpeG8/m2OOWHOKHA0gtGNANr1JXWgbxOzXe5jv6SqSOZS0y1JZCH4tCiXdmI5cXxzE+8mFD9TI6Mo8xo/12ET9dHqyGlGNDgkHKuVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mempool: asymmetric unexport leaves
  mempool_alloc_bulk_noprof() exported
--

commit 56969e27bad748219b05c963b643189cb1d8a557
Author: Mike Rapoport (Microsoft) <rppt@kernel.org>

mempool: don't export mempool_free_bulk() to modules

This commit removes EXPORT_SYMBOL_GPL(mempool_free_bulk) because no
in-tree module uses mempool_free_bulk().

> diff --git a/mm/mempool.c b/mm/mempool.c
> index 6c9f89c3f48ed..0709bb227a91f 100644
> --- a/mm/mempool.c
> +++ b/mm/mempool.c
> @@ -702,7 +702,6 @@ unsigned int mempool_free_bulk(struct mempool *pool, =
void **elems,
> =20
>  	return freed;
>  }
> -EXPORT_SYMBOL_GPL(mempool_free_bulk);

[Severity: Low]
Should EXPORT_SYMBOL_GPL(mempool_alloc_bulk_noprof) be removed as well?

Unexporting mempool_free_bulk() alone leaves an asymmetric module API
where mempool_alloc_bulk() remains exported without its matching free
helper.  Both functions are only called by built-in
block/blk-crypto-fallback.c, so neither has any in-tree module callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mm-drop-un=
used-exports-v1-0-2b0dde337b57@kernel.org?part=3D29

