Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57DB2606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ayxEvi2y
Received: by kanga.kvack.org (Postfix)
	id AFD4F6B05B8; Mon, 14 Dec 2026 22:15:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD6036B05BD; Mon, 14 Dec 2026 22:15:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EA556B05C0; Mon, 14 Dec 2026 22:15:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D0466B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:15:10 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 68BB9805BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:15:08 +0000 (UTC)
X-FDA: 85544751096.09.88960EE
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf26.hostedemail.com (Postfix) with ESMTP id 00924140004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:15:05 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=clyso.com header.s=google header.b=ayxEvi2y;
	spf=pass (imf26.hostedemail.com: domain of xiubo.li@clyso.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=xiubo.li@clyso.com;
	dmarc=pass (policy=quarantine) header.from=clyso.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797304506;
	b=2OZIPbTFNSVlr/xlUAQPgWWldkh8A0+wDlF8tdlvgYEJh9EbDTuAElqXft9GbI3piY5yQT
	z516B7dJ+vygezlPif7e3wnBbr1MTSCTlCB+bdfJIX10ET/aXocOEDMof7eyX6cFHvQh4e
	Ymi+eEblQKF0j8HPU6gqqqRZgrfb754=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797304506;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rr/WpCGgEFtYjaAd+T4WvUmie4NiDKo4RWRcUM/q2eY=;
	b=HzbkFa56xnQVjl+vVi174y8eif+piD4Eid4DUPIdZTcX47S2XuHdUxxedSgnhFA/aXa2iR
	zmeAWKtiuL8QhM2FbgzKzPXREgKEFiatvzPUcPEZpk4D5DscNqHMdBOnWOf7ClbjXKm4jV
	vMoxxpDTer25AApYBf1K6eBhhCG+IlA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=clyso.com header.s=google header.b=ayxEvi2y;
	spf=pass (imf26.hostedemail.com: domain of xiubo.li@clyso.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=xiubo.li@clyso.com;
	dmarc=pass (policy=quarantine) header.from=clyso.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so2220735e9.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797304504; x=1797909304; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rr/WpCGgEFtYjaAd+T4WvUmie4NiDKo4RWRcUM/q2eY=;
        b=ayxEvi2ykiTbOZyTKrQ7AYSJID7DdiUxSzvdouPCzX5vKst9SiWTOLlhNZoGWPQGSy
         S9a9z7Qmyv1lV+bibMgiz67SJAWFw2dQ9bCVLmMugc1IasrH4nBhQ7aL1BnZliqDuF5z
         mfTElNO718geU2hTHpKYUxq2k6zusgwTFA+RojwM+2qTLzAXDB5KHzP1T6wB2VNMMoF3
         qMhYujeOAUnuOxzGjJx5Mse0cvf53w9Lxce3IDoiF1yTCw5nd+pAvs6czFLfWFvtBPuo
         HxIlUNEe4mOgN1OjM3BTOuP+D7Co5RU+9mz6Qs6Itb51ONIKowTrNK4MHpAgtM25Da1q
         8FQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304504; x=1797909304;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rr/WpCGgEFtYjaAd+T4WvUmie4NiDKo4RWRcUM/q2eY=;
        b=Pf53WY1Ddr3lQg9SNQLuSItZL3v77jSk008oLVtaS4R3oCHyeqeLi1rpowmqhshEmW
         OBUReeXB/J4iGFiwRv1YSrJOJ6TMionlFaW4sNrC7EIaN91/MqDF9084CK90Aw560sNy
         grD6wlIoAU9Ioit1YeXRAHIC8B/TH8z5/sj3qvq2qR0ShjyRzckUdAg/5UATPe13z53b
         X51pV016FHp/2X+55OMVFD2xLD/2K2wpcbjFSkOvfcgZ27OIjCZ4LGxJU5Vej/S57f53
         z0NSUjCPj8lTnGWAA8H3dgkYykKojJ3EVhxVjPmT81n5WGF4rvGKvqWSXI1eYRrmh/Io
         faiQ==
X-Forwarded-Encrypted: i=1; AL+hErHTvnCNweC7IejLH+I2zgyKC6FNtUDVvFw79Q+IbnkuO82b3bCdaaW9VAnqQZEbibkZDQXPKPMWPA==@kvack.org
X-Gm-Message-State: APuU4Z8XcioNNTSTfPfgFsBz1FBZ+TNTXx0keb3oKfZFjAOhqyaoySd8
	CfNG5xCAIaQ8zZJvA/MGBUomnd09UufcnyelGmjhTmPNWU9jK74dt7VqngJi6Px7U0s=
X-Gm-Gg: AZFdTZdbJDl+GV63oSioISqPPfWLsr6EOymHQATKsrDXByLTbj4Zc9D7ybxcJb0EvdK
	cAy9m37+TD+rN9cvdWH4AtfwslXtDXs4ZSIBNv+/Jcv0JKGwVR6YlszxYvOqcQ7oOmnden1XKeT
	85flU6ATvkDATKQqEoemTry1GyP1yWrn5Q2rafZSQk5++6l6jcM8RPTP9ADt/R4O7i4hUxGcni7
	MRlfoAlPXrYgcmKN0S+/2z5IEYha98Ij1/JJamMvJj7O2yauB10PAwaR0gcmFFI/IUgHfraN/BR
	ybYrh7PefSQUSfokoXjnynwLV+M5NtrARvvMYfZIjSrFKDIgmb7s3q5sq1Y4VsuYgWchq0Zm4qY
	qYh8bO9goSrQqV7ZDAAQvmzBzwJw5BeL4wNThFuDQzhip8cdaoTEMV1dqxt483aE7pHd+PZQ9TW
	Bj7ed3AFsL05trJQk7ljwyPJP+H8fooyU+wOGvHmcwuDTy3acQ09GSH4Tia6dNGSbJ1W8Zo71rU
	l3VV19DVLvbSBNXRezSdR1nUYFwL3cxSr070cpyiYdvxlsTE7jRbzTZdXVCKEAQ+Rz0oqt73KKZ
	S2mezn0dwmFMmke4RlzEEYDDUeJOGkzTGIzAp3nLtiksGXy+YIjH9JLFcGPiLTMYQDDwp+cPr3P
	POwZoMFXtQ4Vdpcsa2gM5hp0spgjaAyWbd5EQJN+TDJDZlMQ9t6SL5+1QW0T9wA==
X-Received: by 2002:a05:600c:6387:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd84eef79fmr65685185e9.29.1797304503919;
        Mon, 14 Dec 2026 19:15:03 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm711847a91.2.2026.12.14.19.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:15:03 -0800 (PST)
Message-ID: <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
Date: Tue, 15 Dec 2026 04:14:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 00924140004
X-Rspam-User:
X-Stat-Signature: zn1ju9z1i5hk8iozk7xum3nwrbcw6wrp
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797304505-120628
X-HE-Meta: U2FsdGVkX18AuDlxe5yJhk6OD13++mCJcI46du+sICR4weloejQ+ua2jWlCV6W/z7E9NBqVlQdg1eROQ0uTXXIYWCjRmnrHkEMd/+b79wbO26NNIWCjRrXb5WsgfBppJeS0QRwdtb56LNvxwDUGL481MDF//kpxpAWR4mBnkzbWPTBXY0gzBUyukwJOjzhZB2/3dLaode/lQSV9aDZPzl7lQUdPZDtbcfY1PvsJXEKs268kFSdcRb+1VHVt2Iipl176C1xsVgiTCTzvJTAPaYu3ELqXSWLKj55ydMcA19fW8ycwxICiDamcgRO573xWccZJyXXzhnG78KqfvWjRYwUnu8Nc1sXstXF5yI1Ab5YMlmE/ck7MT90t6SOWBNJxKwnNp7lIcfmBBt96eTYlBeejpm3ES6xzIhsywYs+c0wryKt9m2koAsIyrBfX5thoqaiNcK9i6N0+j9jglC5qgbjEu0y8kmabXbFmj8Msl1X6NiixPSXI6Rc8QHXQg3Z7dWTS2Ueo4J5ef8xnhlN6BP4oZamcFz9Ex4M/bKzm6+S8Iqpo2OQs9e6KWnRLTtfLLp4Je4di1+W4DBqDz0GJAo6dH1w+IIOvfdxWNihThPfuQNTtNdYBm7yctvoGYrEE1U3lsXqD837bdgbcxUIsONTTST7bUjNpUFH7M6WKIvM0INXryzkEh5d6sFcnflySKtjwAAk6JxVKde8bApSfFFJ0MXH19dYU0ORhOjaPfkd9td0E1l9Hw6/as1pACb4Mpryly7KCVUv8lZseiItmCbgpEm1Ii6j/HP1gpBOw1IV7qUo9llPxD1rPQZBr5p69XL6PbgavgxTEGmk2Okg/HZEAcaWptK8UtbY0mf8K7kJtlQ5L5SjmvgDzBqLqL2y/dzx8I2OgvZ39RflxH7b1Gm+ARHNsJXHk13biLGd1A5DZ5YOpiS6TySOmSq+IMl0UJPnO4CTm69S7wo/Ymaz8
 x5cXIeo3
 CGf3fTKPcP73g5q9teuOb9pEOa+cALjlRNhUxv8aVlah/V21c78l8JbSCGV2ifVL+jyEWjGYX9lbh2ztrDGMXv5Gb0MS2pxni3gsvmQe3cy74Won7D4aihUAdoz9EyqGR6pgAu3ORqcLjQBsdqEEcOqqpjhbXPHLD1KjF3AktiqckBN2ZAaHpPXraCMUBTVqFhw44Z0EOniH6GMkv6d0KtkOxe4debKA8MuCwEgGgQ/h7tqBIhuXfbJBT9lUA2GQBiwuFaZkkg5+XD+qLZkwa5uXtymxpqpUAAnOVvEI57BD5ximkv5tHyC0wILN8CExzYZ2t6ObqyOYCaVoaJwq+AV9Xvj5+JqRwDrkBSMor7xMfXallTrEtmRUDIjYmwt5K62SPFlRZW5J91VUianq02x3VMnZZu+0Exk6Qsfuw3QusjrxZJ8BfNdGRmh6mKTPV338tsy8V3nMjaYYAvSSoyx5PG9RHVwmLPuMz9YZNAPnbPXXX9xdCgQPRYBjsc8V/daanjg46ws4OElTqhnlTLUhvSznTg+CR1NomyaG6EcDW60u4BBnFJJoTrTDd+YIerl5ODfuuxniyRRih1ncti5kAXjpBwWYwhK1cVaWLLBM42ML3yGoADrpGNMvBaO0s3CEUBllTY2vPyEZQ9ToaT9UKtw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

On Mon, Dec 14, 2026 at 09:49:15AM +0530, Aditya Merchant wrote:
 > Not tested: a Ceph cluster, other architectures, a whole allmodconfig
 > build.

Thanks for your patches, I tested it against a cluster.

The series applies cleanly to the ceph-client testing branch
(27102e1331bc). I built that base and the base plus this series as
x86_64 kernels with KASAN, MEM_ALLOC_PROFILING (with _DEBUG) and
KMEMLEAK. I booted each in a VM against a vstart cluster (Ceph 20.2.3,
1 MDS, 2 OSDs) with two kernel CephFS clients. To catch the pagelist
pages while they are live, I stopped the MDS with SIGSTOP so the
request stayed pending, then read /proc/allocinfo:

- synchronous setxattr of a 45000-byte value (a setxattr from the
   other client first took Xx away), which goes through
   ceph_pagelist_addpage():

   base:     49152  12 include/linux/pagemap.h:664 [libceph] 
func:__page_cache_alloc
   patched:  49152  12 net/ceph/pagelist.c:59 [libceph] 
func:ceph_pagelist_addpage

- create in a directory with a default POSIX ACL, which goes through
   ceph_pre_init_acls() -> ceph_pagelist_reserve():

   base:      4096   1 include/linux/pagemap.h:664 [libceph] 
func:__page_cache_alloc
   patched:   4096   1 net/ceph/pagelist.c:110 [libceph] 
func:ceph_pagelist_reserve

The counters were back to 0 at the next check point (a request can
be put a little after its reply) and were 0 after umount. The patched
kernel has no __page_cache_alloc line in /proc/allocinfo at all. I also 
restarted the MDS while the client held
200+ caps, a flock lock and a POSIX lock: the client reconnected, both
locks were still held afterwards, and the data was intact. 300 xattr
set/get round trips of up to 30000 bytes all returned the right
lengths. KASAN, kmemleak and MEM_ALLOC_PROFILING_DEBUG reported nothing
on either kernel.

For rbd I used a vstart cluster of the Fedora 20.2.5 packages (1 MON,
2 OSDs) and mapped a 256M image with exclusive-lock, object-map,
fast-diff and deep-flatten through add_single_major:

- map while both OSDs were stopped with SIGSTOP, so the cls calls of
   the image probe (osd_req_op_cls_init() pagelists) stayed pending:

   base:      4096   1 include/linux/pagemap.h:664 [libceph] 
func:__page_cache_alloc
   patched:   4096   1 net/ceph/pagelist.c:59 [libceph] 
func:ceph_pagelist_addpage

- a write while a userspace librbd client held the exclusive lock and
   was stopped with SIGSTOP: the kernel kept sending RequestLock
   notifies (ceph_osdc_notify() request pagelist), and sampling
   /proc/allocinfo for 15 seconds showed the same one page, at the same
   line as above on each kernel. Once the owner's watch expired, the
   kernel broke the header and object map locks, the write completed and
   the data read back was intact.

On both kernels the map completed after SIGCONT, a 32M direct write
read back intact, and the mapped device picked up an "rbd resize" (to
512M) and an "rbd snap create" done from userspace. rmmod of rbd and
libceph after the unmap printed no "allocated at module unload" line,
and KASAN and kmemleak were clean.

An x86_64 allmodconfig build of the series also completes with no
errors. The series also applies to next-20261214, which has no other
__page_cache_alloc() user, and an x86_64 defconfig build of it (with
CEPH_LIB, CEPH_FS and BLK_DEV_RBD as modules) completes; net/ceph/,
fs/ceph/, rbd.o, mm/filemap.o and mm/readahead.o build without
warnings with W=1.

One optional nit for patch 1: net/ceph/pagelist.c includes
<linux/pagemap.h> only for __page_cache_alloc(); the include came
with the function in 3d14c5d2b6e1 ("ceph: factor out libceph from
Ceph file system"). With this patch nothing in the file needs it
any more, and pagelist.o builds without it with W=1 (x86_64, and
i386 with HIGHMEM). You could drop it in the same patch, but I am fine
either way.

For the series:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo


