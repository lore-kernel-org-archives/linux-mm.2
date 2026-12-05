Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8408C606A336
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=NLhcFNFh
Received: by kanga.kvack.org (Postfix)
	id 952BF6B05BC; Fri,  4 Dec 2026 23:15:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 904786B05BD; Fri,  4 Dec 2026 23:15:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CA6D6B05BE; Fri,  4 Dec 2026 23:15:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4D2CF6B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:15:58 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E4FD8A0138
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:15:57 +0000 (UTC)
X-FDA: 85508616354.22.2C34E17
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf26.hostedemail.com (Postfix) with ESMTP id 2752B140004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:15:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="NLhcFN F";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf26.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444155;
	b=ClfmXG6IDDW6Ltk+2kXnDJRbNGiJt6tbOkLUo1czrNu7sfFjFTLT5koMmcBihAm+sLoB7L
	OSfcMi6E7160nNC3F1RhAsQqO0QurpHvhuV4tHIwoiITHk2fdxCy4AiXQruJJG+IFfO0ds
	U3sxvqwNSmsHq7mdRVYKiDQ/wlQ6p2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444155;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/P5ZHYIQnsE6FM/gC0SGjuEzm3umHytkfhXitzHlXD8=;
	b=yPnvS0/dqvbMU6S9fZpdWnGTE8VvxC+O3MNMYejqavLGPvglysl3tCWtE6pimVv4Zv+45Y
	WPWpak5CpThLOUhVPnFIYm7+yAi5Iw9f9IEX8RO5DQUMyuZFI/filTn4E5XlYqhttru5AR
	arz/eXkT+lqtiRqdoU9VUlyrMW1dh2w=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="NLhcFN F";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf26.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=/P5ZHYIQnsE6FM/gC0SGjuEzm3umHytkfhXitzHlXD8=; b=NLhcFN
	FhsBjiII2HaTlvjAKk16wksSQExipQTkQuUG+A3PXrOpn+aR2tCANNTuDl2yMoWB8z6vUNQLS4Zon
	jNEJ1r++MVoKA/cCfk39S3zf7+b5sPyEUPwQ26jXfZPfaa23sQyXzoG5OVyF+hBKcr8tArGFE9KLr
	8D6VEUDFWjF13I6dtV3Q4PMm+HwKjZKuKaBmSuQ3CIgagMeOtf7iHoWPxWDofhX2GGXiZTxmgfED/
	xBueyNwbvJ1AaLKcEW2a9ecvF2g1+vH2mrf7nsPzR7busZaMHDexiCng0gkLXS3PVuEXn5VHN77/D
	Js69aabf+qByxe4cXdgENT2UkRmA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZh9v-00000002fim-3qH6;
	Sat, 05 Dec 2026 04:14:03 +0000
Message-ID: <fe0edb109a0a24470896a0e694b64796ac1a5264.camel@surriel.com>
Subject: Re: [PATCH v2 31/31] mm/migrate: use consistent folio locking logic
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>
Date: Fri, 04 Dec 2026 23:14:03 -0500
In-Reply-To: <20261204-fixes_core_3-v2-31-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-31-9aad65727632@kernel.org>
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
X-Stat-Signature: uipu5cey6wobjjqd1qioo8rb9x1yjjzb
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2752B140004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796444155-191715
X-HE-Meta: U2FsdGVkX1+h4xdVURglyIZxGJGFHtznlZC6rT2X8QSkB6bvG6XuO+Y2fXL2pQF3D1vg5B4DkBbewBC48Ja2Zk/LXNyK0R7RF7Cj+GmGegngmBSqsf3KheWt8EE5Bnd7Rrwa0R0MSeOmkgqpaxNrbZU1fXh+BeDwcnQpmzZ1My4fcZNp/ulUAoSp4lFmY/WRsaAVuqNeuuWLz/cJcmfBuTyPX46L3jxG9yuDHm+asnNla/xSUUDBfyqY+CG5b670/F3RXwk9XYhlhG1wH4SYnYW+8mnTaSoLMIx9N41PMjcxJ3on4qAJSakgvgbWz/y/8ZSlzRdIS8Gyl7K2ARwnkfIzPiVOz7SPtYkCCLF4BEiVXIapVWB8cANeaRcRPs2nO/wnJYuNcvwiXZoY+UEOdZSgX1dLRJlGzoqbshsxpA4zLK+Gayd19aHAfaz3y4Kx6f0U+HCNLkohxOrn44tvqi2R1efSSVY20emCyyJQuM691MgC51JWdDjfVw0zMT8EZwYJPbDSqPcFtOce9Y12ojPv6qqRtQNASkg4CAFjd5NufSK0KG6eaebYdZ9cZV6+dvJZwMLK+LeAgoEJvId6+EwUFyprXM1l4RAyFGuD+P0/e6KENDGIttcYF3VNR4LgDJlZ+rlqzQUlNzT259jY0szuQZVYmxN8A/GcJrxiRBm1jkH4eni7wVE2ygmROxCmks0osqNB8NRrlc8u8Y6sHgni3fpg5J/tskQLPPFph1W670GgWbp/6xr/5pxvrqALLRPAUCN20CtFsY30hvOgGMy9a1HW9ZHVXe9YRht78gSwcocdF7jVZpXMAPNJkDmWhCsVKd1pCn+RQW9dZEwye15GYBE0+UCu2J9KMbp5SUbSnMA94TIbhn2K2XMLcCVVjL5rL+8+WdceBu1Rid1b2xdunIg5b9tyKsPMl8BuI51T7GQnTBnHEo5VK5ZhjYgZp0+z1l8g/NH3Dvpn8wH
 kY7O/Ydy
 T/h/3scrvxoT1TzBmxHrq9lCxuFiMWiiZezRouzZVpbg6ewAefRTlKRiSH4gKZ9fhLwHoLPq3fBRkriB6CsGJgkXK2ODkGNttQrJWac42B82vHdMbmXC6YfMap2+frIC0cubJktns70nr11f21yNHFsnz8//mUN4beeIqTnlszNa17dRDvzU1rRHMbF+SvD8RybOHUEElf2vOKNI00tVGlEvCryOzb8GSImbJL9JBw5V57x96ELRkZA1pr+PuuPVnCQU5gbD4MqNhw7M79uSlG0Bkn7MsRCvkA6xH+0DT5ch+MuIGfpYaOycwsIDA5KvjOzW7GpxxUUzATpmxmygZBGMEScNJto3wVKWXRgUwLAGRSdqkuZfEGSS+KYTrJOd1b6nSLB3GsEvy05auc4fuy6VbhP89awmM51y7ClHFaqTsLAMYMMej5bDk6Jm5IYncHigu+ECkAizdXdZAl/gYX5xgkJfAXNh4N0nztHcud0vfykpDvY3sy3hRKP86MxE0faGhlh/H854B6r1O6hpKcyRtYgX2IR3FfB7fR+sHvfAiV5/WtNMxYUdWFF1OdSSKv9UF70o3qkfDdSr3/niYK7bAFmz7fxRsg7kS+UHnFMdKeZnd9R9z9DZTxiUyQOZWOHQUtjBiuRg54aNIJKGZ8Wg8LQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-04 at 13:50 +0100, David Hildenbrand (Arm) wrote:
> migrate_folio_unmap() never blocks on the folio lock during direct
> compaction to prevent deadlocks, as the allocating task might hold
> that
> folio lock itself. Further, in MIGRATE_SYNC_LIGHT mode, it does not
> wait
> for the folio lock of folios that are not uptodate, as that would
> effectively wait for I/O.
>=20
> However, try_split_folio() blocks on the folio lock in any mode
> except
> MIGRATE_ASYNC. Consequently, a task that holds the folio lock of a
> large
> folio while allocating memory could deadlock when direct compaction
> tries
> splitting that very folio:
>=20
> =C2=A0=C2=A0=C2=A0 folio_lock(A)
> =C2=A0=C2=A0=C2=A0 high-order allocation
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 direct compaction
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 migrate_pages_batch()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 try_split_folio(A)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 folio_=
lock(A)
>=20
> For example, shmem_swapin_folio() can call shmem_replace_folio() with
> the folio lock of a large swapcache folio held, where it will try
> allocating a folio of the same order. Some conditions make this
> deadlock
> currently impossible: direct compaction skips folios that are not
> smaller than the requested order.
>=20
> There are no known cases where we could currently deadlock. But it
> should be the right thing to do to make this locking logic consistent
> in
> migration code.
>=20
> Let's make it consistent by factoring the locking logic of
> migrate_folio_unmap() out into migrate_try_lock_folio() and using it
> in
> try_split_folio() as well.
>=20
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

