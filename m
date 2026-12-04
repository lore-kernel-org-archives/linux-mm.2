Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67CF3606A33E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=joqAEybT
Received: by kanga.kvack.org (Postfix)
	id 47C326B05B3; Fri,  4 Dec 2026 12:56:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 454F26B05B5; Fri,  4 Dec 2026 12:56:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 344D36B05B7; Fri,  4 Dec 2026 12:56:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F1BB16B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:56:34 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2BEB0140501
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:56:34 +0000 (UTC)
X-FDA: 85507055508.01.3E023A2
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf18.hostedemail.com (Postfix) with ESMTP id 594FD1C000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:56:32 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="joqAEy b";
	spf=pass (imf18.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796406992;
	b=6nyv+B0DUw+UxAypAbxbJpMu5rKS0wLmPqvVip+c0WX8x7xkgh+YIvZ+yUq6itLsPL3icU
	UUNeOyMSSVZ2/I/H7JVT4wn4tbJ5Q9xEvpn+y6Dh89UIM9VLyd/bpryTg4JeCwAS+FE3V4
	W3d187ZWk/6u4UgIj+oUVM6K+7NrSwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796406992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4ShSUKhHn4Us/epsSFE7dt6ddP2SvaRZLhkJ1KiGe6A=;
	b=LANXz1MTiRp4F1eRGf0yfKSg64zT31BK24DVELfsubWdUYk4O6PCmcHbAVAGabs6S4AX33
	waDn7Vph1oOj3wct4gZ9grr/1W7cjX46YzNdD6yv/apFX+lBzTv9ibQjklAlf052qdJ8Ys
	P2MDWHEvswyAs57WbRRgdRw0QBytfMw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="joqAEy b";
	spf=pass (imf18.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=4ShSUKhHn4Us/epsSFE7dt6ddP2SvaRZLhkJ1KiGe6A=; b=joqAEy
	bTfIceTkbE+SNtrNJzazA1acHk4yRCbWk5ZBQroJZe7vckr7lYgsddJ+pJ+ZJzFsktjczhiElIz4m
	oErzhBQ+O7mtZ37IBMgbBg0APIFrxrK0rn46967BPH4cr8ZFBEPS6ifZaUOqFxVMXAhv4SaK4JRjT
	d9uodX58ZsHexxXgUwDm/bSWLPrQOsNluWJrUUuH1ZVQTVKxsQullEHf7cjIEmTtEUi0WGM+sO1GQ
	0CyAuEST6glpKw5CEFM14bc0ooFtVA1em1dtTMXN1m11riqM1R14u6Y8lI8Kghzlk4ohZBkAXMlIz
	blu47nKrdEP5SlYJg6zhDaSi8mHg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZXTr-00000002Vf8-0qvT;
	Fri, 04 Dec 2026 17:53:59 +0000
Message-ID: <b9d38af9de8c0e72c44024bde9934e6af9b81a40.camel@surriel.com>
Subject: Re: [PATCH v2 22/31] mm: taint device sections before setting
 subsections valid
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org,  Chris Mason <mason@kernel.org>
Date: Fri, 04 Dec 2026 12:53:59 -0500
In-Reply-To: <20261204-fixes_core_3-v2-22-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-22-9aad65727632@kernel.org>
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
X-Rspamd-Queue-Id: 594FD1C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: i1c4zunhubmjgqppg7kkdpqzfjtphuji
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796406992-207754
X-HE-Meta: U2FsdGVkX1/ISEQLV7zQLSrlSDxTm+ZmL9v6PFW0hfTp0CErfiNf5gqQa1MHUluk0ynIE7wzzj3e6Z/H09APMVafosHS4DTGSRSkkRqUwOz9C5jIaoK8hi7WCObbhz6ftJ1fHP5u9D7HfKN3kf94URhbPrsZoyIV+ZDrRhnOHaTkHuRby7kbxjY0AM9mpezvGgZRbsgPC+DzzsGLNcN1gMncREahZCdJCH6eQFhrfjHk+mDq+0ft0J0gjx9kXbN48oZkW9gWjADFQzxbGH6Gy1w7JeHb3ryjCXbg1Z4vpXkLsQogIttCY5jk4M9itD5laWMP52q/BEzCJ7vjw0x64Zec0mlX5hINtTs/MgYss1zuShpU1qSwlSDCSJ+dur+4jTi4sBOZ3YdbwnfeGnLYIBg8shLYDh6ftXMv8mee6q4C96J76xSRN40NDNAdlWVc9nsct8u3/mLd1jjPaj/ml6KktwjnLQrw9KEfrSPS9ySwS3jxvW5orqzeJJNQZfFSjVIFW8MNN8W9e06xFiKuQ3SP1JJv3o+KlFhGKI2d+U7N/xHFV04tDbU6ronWR8EwAbPFC5kwjLKVBu3RC8bl4QEmrevcQZwdcHcp7CtnPfnBPrIIIrTBNFWrWcCvu3i/f0tU5kxJt6RKhA7iFMPKFF3BKC//2Iy+tIY7uoD3m6DmjLLOPKZBuS3eSJbv5gdcJrJHvHEedjslEFmU3WXNx3s0qkiUjR/azMqlKFUkWDCC4EVBmvHpVrvxX2JVT79FWgRCZuvVaqA+ChOtS/WXE9Gi6RjqcK7GrgjxnM4Wd748qOOB8SmS87zMrac6gJxlPS6gt1cIIQSzU+iePhEgLHn/bM/VDxftG7EOPqxiWGAMsV/X6Qb4FlMz/HvVxRAGPt9a3D2ZrSoj6UvtGA83NT7deKDk5uzVGwGxz3VEBXgKwU6SPyMAslBISA/kIa0zUrHtEugwVVGvG3PPppa
 JjX61ham
 dnSO4g6+9WWVewe01b8YUI4lVKdioFm7K5fXR0PjoEj6kxdokmRRP22feDuFL06c+PXJiuggaOEUlcD3skMhr+TXukkRDtlC3e+7uui4iKlkcwP5CbjncM7BHZoAd0gzn1tkqK7nfMFirVV/5JQYiOTSb0giEfXsLP0mNBesr5jICEh14viE6xcueqqszsLXMcEbxsAzknYuueljPXb878GjE4hWFp0xI40agxCNoo2qk3Z2iJy8Y3T0cQ72N+klM7oQxWS0SO708dsQ+Hwhg1FiSrdz3udwisW2vkVqJRCDGBEV6IGD1zPPj0mz+zi3trTSLSunv1f9j7/jesNwP8GA31j2xwVpJkQEWpOe3ljuOs0JOHiF5rEsShuXMGs7xLUk0k3cZKOM5/IrtdxaMOSi6CIJ6/dr34RxCqgmwGhF53biTnwqAc9sHQ28K+RxXXn9gA0DiWNNUxusEqp1bhng8MzA4RfpM6cHew3vAYBuc4Xzn4P/d7metsvZ1WpvLXZhdZKJ1s0OVcoVkf0tJsgd/JGGQVZVeXm76DDiR4i8Ccbl5fqF7TB6MJN+o3A1899H8Wbn6tprk9JkXdMpNLTTHO/Oa6HQpUSj4gdBmvKGTvOrHarVnmLnvmV0OKACjS+Lll/9ieh1klU75U+MN7fL14Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-04 at 13:50 +0100, David Hildenbrand (Arm) wrote:
> Adding ZONE_DEVICE memory to an online section can make the new
> subsections valid before the section is tainted.
>=20
> Consequently, a concurrent pfn_to_online_page() can return an
> uninitialized device page, triggering a BUG with CONFIG_DEBUG_VM.
>=20
> Let's fix it by tainting the section in fill_subsection_map() before
> setting the validity bits. Pair the write barrier with
> test_bit_acquire()
> in pfn_to_online_page() by introducing a new
> pfn_section_valid_acquire().
>=20
> This has low urgency, as it requires racing with hotplug of
> ZONE_DEVICE
> memory, which is privileged.
>=20
> Fixes: 1f90a3477df3 ("mm: teach pfn_to_online_page() about
> ZONE_DEVICE section collisions")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>=20

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

