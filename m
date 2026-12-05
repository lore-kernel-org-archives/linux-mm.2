Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96C13606A33F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=c1362pbg
Received: by kanga.kvack.org (Postfix)
	id 80CEB6B05B4; Fri,  4 Dec 2026 22:16:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BEB46B05B5; Fri,  4 Dec 2026 22:16:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 687516B05B6; Fri,  4 Dec 2026 22:16:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1E4986B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:16:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7425B14027F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:16:10 +0000 (UTC)
X-FDA: 85508465700.09.11FBDCC
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9A70C20009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:16:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="c1362p b";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf03.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796440568;
	b=0ikpnjg/Rsd2kEAwQZo/xwZRozOT9OKEpbn6JmUtHw7Zlu7JF3jmNnYLeluHRQRdS0ZPlr
	hBQsRLfAH+kmN2R5+C3Ny/TqkPXekpdWaE22mUYmZ/v45aYuam+XdZM0goF2MazXjF9DI0
	uMsF+l6rn4vqv798uSROkjBtO12NlCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796440568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jlNyttdwZ9CQ9DydSKZJoUNAenTA7mAQoTe3sfFFCPI=;
	b=EkjQVuxhgQtdkm6bXSBLaVO+Fs02RpA4fYN8BbwmfWqNn8JeO05+P6CZ01O7pKxpyEGDnQ
	mynsA5U/bu3q/yBCe0yFW2/8k4cJUv3g2IR4Da0FmEg6J7oPCHxQ939/K9Oth1G5DJBStt
	GeyOvVs00y6I5KvEAuxJNkANef1GzGw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="c1362p b";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf03.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=jlNyttdwZ9CQ9DydSKZJoUNAenTA7mAQoTe3sfFFCPI=; b=c1362p
	bg8Wr3wQvUg0aLwvYk2ZcbhlIMTF6Zgo4tQVuMBl1vaBRkcBLUX/YkwC17Ygqr02AJkfmxvzgE2aH
	/JadwGHVZfbkXVL4PuQJFm1uOkiJ38E+ZmGd+NgnqaQMnPM5n1XJ1ijTLBRq0gYQQgpbaoMa1/SrV
	iuWRCcOi1n3XeEVeoEPbi4WaX/5rqCcYuBbxSEYzeUusZe8AOF0qHwcIy2BvB/YkAX01A5dzkfOGh
	S4fqbI9cM0TMSfUBb5C5yQUAr2L91awtEf4qb/6oU+YQRC/wf6Q+0glvmmkL3Ti+Q3Ailu83fLJjs
	jBSR7FqBugk1eX4P4yJr/sccz5kQ==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZgEC-00000002f8e-2oPw;
	Sat, 05 Dec 2026 03:14:24 +0000
Message-ID: <d17cc18fdda59e8e2e661a16269c58051a7be61e.camel@surriel.com>
Subject: Re: [PATCH v2 25/31] mm/ksm: look up the folio again in
 cmp_and_merge_page()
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
Date: Fri, 04 Dec 2026 22:14:24 -0500
In-Reply-To: <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: zbe49ajs6sqt9jga8wtg3skk4p9nxgkd
X-Rspamd-Queue-Id: 9A70C20009
X-HE-Tag: 1796440568-836194
X-HE-Meta: U2FsdGVkX1/cCs46Iv2k+Y1G/h4yuh0E8slt7vnvJEb9DHimJ8on4+0d344sN9PQ2cJ6JujFPixijRvwgJMJOjPF9YbstC0qByU6B3/lncZWGUZp9b9nsv/maUmtbFNoF2avcojvy1d5TLVi6M1OLMVOjs+1bEprabDhhfdLy26BZJBMrVlo03pvjNQXieaKdrWFSRBgojzDhY2MGx371wFToo6y9aCdrmhaz9W9ABY1ZDLMVp6bYCHrOW0j1KxEsC7HGOpDuMyLdzwMnUNj7CdRGSvPqVT8u3LtOQX0AJkdMd7ghHuEpVNNU/G2NnxfYUN4XX7ltB33zy7pbznDColJhEio8zHnkMcqWXo2HhKtTuiZzrijbAmDTJXDQicehMZNEVvIugz3Sq3r+GKFbW9CmKRS21f7Q0S2u+rujUN+ZTgtARZJJzqeYjDj4yrqUjxRbIKVH8ntBh5+SL4pYutRQVRiZWiEs2SdC2wlMsnVjxSCQ2+hqbpOkqlBTVs8QkoZYOIBQRx+580A785dW+h7M+YQpizNWvAl26cM5Rg6G1pqp27PCOmJI2P7XHyOfwtbzhhhMYlPJ2gdvCEjO56INlhMzQ+oYZg3VC+3u/eZSxokHHM3hBWLlTkJw+g4SmTzA9FYnqELmWI2Bf76U8Q8jJQPP06B18G6nr9S3qWP6I6gERSPviVmQdoEknZW3LUjntlHVNXdhQqeosHAgZ1B0kCS/ogUO32Q4B0cIIiWUKwaGvOuO2Js38jEcTMLt0F/oEQrLRKlWlYci3nBAtqrf6Oghso+SwtxMDCSQeIkA7zywK7/gTXwMSrJZjkGE/GC9dZrNrzbqo7K7IMVdPjCjr8jFvy39HcNKIUAE7IytJyTcywcD4m2bVRNj8FHcQA1Ks6GrFdk3k9skwSHZd56b/VKeWqYMrLAfdjaC53UmoNAhsMq0NSxgOcbX/NCKwkQKTg/LuPPc/kaW90
 IrIgnal+
 8NuIlWoyAlWhcb1NXU9EKuq6qN4+o8Xr3/nkLWczFKEqOpv/b1dw9A1iHT1jwHwuMPA6VvKMr1tr+ZneT65OxM9tyysntjZmGj4K7byHThIV+0g7/sgaF0m9eXsscShwh4XrjBWhTJl4ryILdikXm6TDPPQhryPX3ptiPTsiPJUgmMNS5aNJnv/RJ1bnh5LLYQtrOXLFh5qvE4OT5pGEEsAeaGYidZFiva88SEeeQKuID/jyhnK6M8qpDbpzku/E1BmsM05ePTu9wygrSkct6bor9584/zIbLGdaPWYp10KbY30MhLLo4hoiRMsJ5PXAJhIV6N6bVCXWmCvq83+CgLqYcfvmzC5UzgAFBhBk9/TXsBeTeFnfn9RBCnP8t1OeqJdBecV3G9CoCmVpLFn5Qll6Tjsy2BftSSBWsODuMfEMMzf5XR/g0hdgh7BhakVCVUJN6XaA6iRVg32EbVnXQnFTmO6mchpmG/E+PbDe5CZH9e4yPuEXIKOAMSyYqjMsrtL6FGLBvgQOn8rZUV79aC3jEIiC3pMF8cWDbJ55I3d3MLwdu7rnmC3zlARu04f2mkhrr5OftMi+K3dE5D9LqvboKq+IAj9D4U5t7f+EBsFzTEGd2+2xMWTtFy8azi52tBFm2Tp/Dl24p7/BD6GIaiVauV+iMvRz4fSU9OYI7WnIUiiSimFXb/ZMJKSSbc/UbL18uprRu+SLjUunapUTppB0V/+xnzpOWMwM8B50VR07mroXWQVzVISvF0YUiWoQyeNEd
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
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
>=20
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove
> PageTransCompound()").
>=20
> Consequently, we can end up locking a folio we hold no reference on
> and
> never unlocking it, but unlocking another folio that someone else
> might
> have locked instead.
>=20
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
>=20
> This has medium urgency, as ksmd can leave a folio locked.
>=20
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>
--=20
All Rights Reversed.

