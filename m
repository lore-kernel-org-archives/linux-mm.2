Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05EFA606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tskh39Gn
Received: by kanga.kvack.org (Postfix)
	id 27BFB6B060A; Wed,  2 Dec 2026 12:52:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 257326B060B; Wed,  2 Dec 2026 12:52:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 190B36B060D; Wed,  2 Dec 2026 12:52:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F06286B060A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:52:08 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8CA441C34EB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:52:08 +0000 (UTC)
X-FDA: 85499786736.22.FD820AA
Received: from mta0.migadu.com (out-190.mta0.migadu.com [91.218.175.190])
	by imf28.hostedemail.com (Postfix) with ESMTP id 810FEC0013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:52:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Tskh39Gn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.190 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796233926;
	b=DlhnQ69MCMoXd6aEjrOPtFOkSyN09efruY0EWUyZG9CcXPdw6LZobskyCir28qIr7mwEff
	xeYOn0Oxalyi2/eqNfq/oEekdWHELQqn0K1gUetkTICEBN3HrPy7mmOhJGM6sRVj8FkmeY
	9gXU/3NJkmxx5TnciJP5A5g/Id3Ol34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233926;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Td7bp/YVShqkDlCksouMUVs3CumNTW4gDbLByLqCgu0=;
	b=3UrUxo08IulUK8azlyINwhQLUlmLXUBMZ/n9rR4SVne46k5xV6/ZRAeWTwqnXOb8Nh8L4i
	90YoWGV76ZaRJ0/YvpAAtxLRzWe/4b96c5m40kEKChmPtn2nWuWsbrCKJstH4To4WOaawz
	o/LGylpu2B21CvvNcBJHswm19t4v4H4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Tskh39Gn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.190 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9bR774K3TuSmtwEatgh6VG0xKSQEuu7JIU2gj+8Z/zI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796233925; v=1; x=1796838725;
 b=Tskh39Gnjw5i6Q/TnMBTusSKMMeF6vFTsiGIyQU+MuP60lFZjkb8iJr8JgR0lqIyputDpI2v
 bdbvperu0Sxr9AZI23f/cVW528BwnFjpUUkoJIz7XQ6UWCkkxVJjNNQAP28kMyWUQw+We51ZFid
 B+NkWU6oBnfJzn4K9Rr7zl1I=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 136306b4099eff60;
	Wed, 02 Dec 2026 17:52:04 +0000
X-Mizu-Trace-ID: 136306b4099eff60
X-Migadu-Flow: FLOW_OUT
Message-ID: <97c770b3-877f-47e5-b094-451d10a3c718@linux.dev>
Date: Wed, 2 Dec 2026 17:52:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
To: Christoph Hellwig <hch@lst.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk, hannes@cmpxchg.org,
 jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
 ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
 bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
 <20261202162609.GC4653@lst.de>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261202162609.GC4653@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 810FEC0013
X-Stat-Signature: 4g4afgfdqea3as7yutnjgc7grgbagh7w
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796233926-70198
X-HE-Meta: U2FsdGVkX18zzNyJz1iEFSDoo9Q3Hmx1VlH2o8HVV4ZXxnAbfwajzEafP8jKn2sIxWBQWV9bKkgGWQVEQxQYUNyL4a/uEBhmiLd+WqlypfrlGk5pKHhOI20/t9xZB91HQ0XL4eBH8qQYDnLm9q5/xS4BxMHIn86eYSLtdCdh6HULkj7bW6+Wyb+cToArdtGVyMtBPhhSp5X0Z0d3F8hwDwttEIQJxxOh7JDTKQolOAQb4kej3YCXB/I6M0oHpLpQfcmMs0ovHBPVm2sYNrZPERq6PcvUTKdbqQUwD8M0pchefIrXKVA4T+FMT1jt/FbpgD4AfJhpaa63/do0MVj9TmAbs4Ok+PxknKv9y0i1gglWdB1MHVmxgElBXmqasriADZjdgTd102FDcXCpZeF2vQyviEe6vputFR4q/qLNbHEl6G6FOC9hRhBDvtmxHZ+jZScQnvY1G//YjAhx2F09u/orSAZ3w2Tare8KMjh+8H54wi3oqheIHnFmcQ1QokmqPg8acFeNaEPwOoCMbiQgE+77h/4CxhrCX8lHWq3ijs0QSOazf2p93J4My2+QsQ1I1UaMf0PPKScMOQw+JWeRpMB7ve1lKu65r2gR5cn37xbTaXt3zQwGT5TI3yrhFXk3ChM6z6wIVO4OPOA3qJdK6jtmhboNsNXTTThghgZ3jSYic0PSLgkxYjs1+MamgSwK7XdOrCWj7pus8sIRvrtXEMnPVjOwtWbTS3DB3H4NUb0e7Efk1ISRayM/bS1Tyj4RbQyBoY1gEoUmGNimgeawApcHrWXwjlFKybshi05cN5YI4Y2XfnyRX0Syy/81bdLeVZHSG8FJ4YsmzKnkDT30b5ep2XbIbQVC9vZD0832qNz7hqfSF5YC7MldnPyTn/hZ5LlQhEQjkOys/mlcBH89ZZJxY5p9AFd1WyTkOQlPosh+0gwNAu4eK5/Ofoirzv8KOIJ7T6gCbcBv4GOqQmB
 RML0fqng
 jpj0QnqoXdTbpKdVumfugCP+PVn8GBw3G/uuStpnh8nvgXLX5ZQtWBjd1Tzzx81X2l8RDLUKIn/9HdYkas8XZfUREqzCbv/DPKP9/PNi6XsZE1HgZqgo49zy9We8ooLH9Q49Jf6VNk1UhE4xNGYfH7wvnacLnk2ieSWx7Nh1rHj37oQ1NA0BLHgUIe09cKtIcgFUHJUM7N9/z4QWaQJ0Ga2ZSAe3+nwyeOmIAAqErBYCwHHRQ0zGsx2drLwsQdUh83+0SRmPwjj9PALIVa5lvq73eAwWSZ1UXJp/1nuC0CZYih2kJPde9UwMVDGY4GjfBcP7rTGwFmFM8gnQWkfFgLStH7iLbG2uoWknC77SAC6rFJ3jI9FoU4yKQOGjUwqdPezJBSPG0GCFJPQxdxslIuWO3keMh3jNpLU0igtJcrddGRLNtJYihwpjeJ3D8QzOXovIIJnSNHDO2xREs9CSpeglTyW0B208vdE16yEs2UIT4osVJ6cgD18pWq4yych51eXthud47iCUzq7+OmF59+vWrG8v6H5u9AF8dV75phBVBL5TDGhHvZlsXNzAwrdAlTgnt8K+ZzHNBGkkHmrk1m4c9XMUHt5Q+gzGXAZjIe60hixk353ky2kWyqwS3qlV/L3Es
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02/12/2026 08:26, Christoph Hellwig wrote:
> On Wed, Dec 02, 2026 at 06:24:39AM -0800, Usama Arif wrote:
>> POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
>> under writeback when invalidating. With large folios one writeback bio
>> can hold hundreds of megabytes, none of which leaves writeback until all
>> of it completes, so on XFS DONTNEED right after writing a new 256 MiB
> 
> s/XFS/fadvise/ ?

XFS is the filesystem where we see this. "on XFS DONTNEED" reads
badly. I've changed it to "DONTNEED right after writing a new 256 MiB
file on XFS left all of it cached" if there is a v2.

Thanks for the review!

