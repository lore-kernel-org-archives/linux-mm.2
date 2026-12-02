Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36312606A338
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DELafGGW
Received: by kanga.kvack.org (Postfix)
	id 06BB26B05DD; Wed,  2 Dec 2026 07:11:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01C506B05F0; Wed,  2 Dec 2026 07:11:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E75F96B05F2; Wed,  2 Dec 2026 07:11:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A7F356B05DD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:11:42 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 17A961C3362
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:11:42 +0000 (UTC)
X-FDA: 85498928844.26.5F45773
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2A7688000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:11:40 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DELafGGW;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796213500;
	b=FDCRUZ7VZDpKysYPz7NTMHMW2gi0+hadbOLB96Foru+TmuDhiB2qYmJPvWGYRmrrLO0eh+
	2wcTGjxwQuYMwKXg0GuiF22Rvk/DAu9qWNjDrpE4mXxbi/8iOo5sQ8X7vKXiFT/NMRag1a
	9tZOw1+WhpbStThUNvF4Dav3LdweIoM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796213500;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CAT2K7EllCIkGdoFbn91fG2bC9lXbGzmPK5AFzdjw+E=;
	b=iD53+OjHbFpaSNcbJVy2INsnYnxuyFFMd/NW7TfnrfDIqYqusHv7r2XdO2kWX+5dnmYSxO
	Duu/gGMZSbvvTVtNcCpgdihhYEQsRZZYd54rhRj25IsgLxa1QBohUYd2Ejf/5Wukp/L4+C
	8HoWAP+gcolczrnY+vjehmJq2n4hqlI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DELafGGW;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 546B143BCC;
	Wed,  2 Dec 2026 12:11:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499DA1F00893;
	Wed,  2 Dec 2026 12:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213499;
	bh=CAT2K7EllCIkGdoFbn91fG2bC9lXbGzmPK5AFzdjw+E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DELafGGWhXsIeJl8ctwlOjqxSqbJAxV2uX9fLAAorZyKvHehXDAWXNGM92pEiajz8
	 1NhauHGSb9t5MpB1R3NhXQtJr0Zntj4cHEp1h0lxlpBXuFDglxJz2qBeXne42Kp6RS
	 37dVraujzJn+rSaTf6Ci1itswLV9ttCIIdJHJPN9R6Ty1DSFjgmbaJ8J6+W+g1WfzJ
	 X1QzrAyyche2IAQ1hgJdzlmiFjPL+jcTHl7KvtkPCOVUXwhGd3KfYC1a5ZKPBRIdqN
	 wjE0piZoXx48HigGeLVs3oXHqYw1m03hzEi2vJXN2LDLnUDJIl6Pl+64rNq6YVpowb
	 TXO3atyDOQfbQ==
Message-ID: <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
Date: Wed, 2 Dec 2026 13:11:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
Content-Language: en-US
To: David Rientjes <rientjes@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261129212551.1812084-1-rientjes@google.com>
 <20261129212551.1812084-3-rientjes@google.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261129212551.1812084-3-rientjes@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2A7688000F
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: k1jtgpeycp3ciyy3iux56ad3sywbucqz
X-HE-Tag: 1796213500-74068
X-HE-Meta: U2FsdGVkX1+K2WtPSxAnLXyGkxTjqdWHlexxl/Cudj+KoOyoZwsSU8epfs1Npb0WAtNEiiOpGLtwfP30NzPo5zPY0BxAmHHnqm83nA/hQufAim8hp+L80OGx0Iow3sFzUKvD97rcTmj6FfBS+4w+O3YWFoBKkCW9L3mSMqLEZ6FlcrHCynBR11CWBtnsyZkRVOwsNSljXSWIRxR2xE0kwxKziWunzdBE3sxtTKssL4si7NeSWbiT9DvH7OKJUWotrkeajFeSAmLSPSLjHWOWCGiElxpEIMcgjZdF8iUSVQNAOsHBFHxkTcWt/LAw+exjH4xFwUPPo1lZJdKrpjkCZiCdOri/2zw/a4x7ytsiXMdOjB143Mrm171cFGAlardyld/+FQAlepW/75RreH/zaAV3b+WFAGLPkJ/pFsqtCw5/6DXkIAikb2ycaX1mukFcOc+dOSV6Hd/rbUbk3p1JtktxXHd+1uxEm2d+0toJztoH5hmw9TflCZOsf2S3+rPm9NGdbxKdbPT26Ycf0KZoz796mfW3t0GVHh562CRdjnToBP8z7HdjbvJlqdQUTQ1b6/PzYRXmwb2bIYgvz1BClDcvWYKTC7oXDysluSuetMbgz9NJlNC8gpRD1ORugXd/NoWwiG9bCGOHvy0esfT5Ky5bprm/fSbPQ+jXIrmlCX3jnqFWzUk3+ZkEH20FLCyCXDk4kzstnl98QeEasovjuwlOGCC2lQabm1LCMjzeFCvTvGtk7qK+Y/5VyRRnH7n5VqsJmj4lI5VC25aEkOJaDZj2Art5gikjLnr8fLGx8Cw/9FlAk2pE0Vd4kWZY/kPibzYyG9gKeUrrWrw4ILKGqWIu522pWkLCAs+FhLUP5ZwhVpl4xTAvw49B7rxLqvBi3LpOTNGfHPG5aNKOViS414UdwSKOrEoGTiScICruTOE6/vP/9eNuYhgw9mUflopn6pWX589qwNp2Le3kces
 WVWIFPBB
 w0rwpmU1+yClPoRvCR60J3EBDbxlvFikvS8h70sFTNYqsaDMHlRgyQUouHlcW5+AiFfu7W4i0dBEZLk2IIxzxfjYQO2TP2UiknX57Z4a+kgIb3wz2CD0p54N5N879G1ATFaoIMboSu/+U5afKKzr/reFtwewS1YXtgs0sm+0iHkEm/F0pE3iHCoYZEMqEJ8mvHzY8lteOg2uFW3rRt0ucUqzV0OadDhxg7cZ5aYFzpMGgkm0NqocjZlWVP1lQrEt6oCGARpqyKmPfLttJRa94jtiR9gSHyynAOXHY634JcZNHCzLxnLSZSr2PhBl6UkegvQdzNzslhEaR0lp9+D0QpgDSnNig65Sdv4y8i6/A1FNwSWgZ9zhP+BtNwN2RidyxJ19Z9m/vJ5H0SpiUFdMmz+mPFOgISyRKk/vBdHk3rfosjkx23XLbN9U86o2CtuIMOEhD/DjSh9e/AAWSPVfrm7Xh0ZnhLG2U0BCGNc079j4QrH1o8t5N2YZZieVUXFRdqpDW1GjG389O5Awb9kmG9teDxQ5xvR/xeG8ToDqWeHsz0s53KDNLdT2PeT1TzZxmaIM6VFbv4ajidRRcIF0NXLop1Vt78frMdtKiDSbynHxHhaBBSYqDhlS6rzeK9nhWP+eZlTdC38g1B3U1cuyFQPmzAqDS2hbmb4bAbty2k+yBUNI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 22:25, David Rientjes wrote:
> From: Christoph Lameter <cl@gentwo.org>
> 
> Add a synthetic benchmark that can be used to measure performance of the
> slab allocator.  This is used to analyze any improvements or regressions
> in kmalloc() and kfree(), which are used throughout the kernel in hot code
> paths.
> 
> This is the third of three tests that measure the execution times of
> critical MM functions anticipated to be used by developers to measure the
> impact of any core changes that would end up causing workload performance
> issues.  Google has carried these tests internally and kept them updated
> since Christoph posted them back in 2009 for this purpose.
> 
> This can also be used to detect regressions over time, from kernel
> version to kernel version, independent of development use cases.
> 
> The benchmark covers, for kmalloc object sizes that are powers of two:
> 
>  - allocating a batch of objects and then freeing them, from a single
>    thread
>  - allocating and immediately freeing an object, from a single thread
>  - both of the above concurrently on all online CPUs
>  - allocating objects on all CPUs but one and freeing them all from that
>    one CPU (remote free)
>  - allocating objects on one CPU while all other CPUs concurrently free
>    them (1 alloc N free)
> 
> Allocations use __GFP_NORETRY | __GFP_NOWARN so that the benchmark does not
> invoke the oom killer on small systems; if memory runs out, the results
> are reported for the objects that could be allocated.
> 
> This is a performance benchmark and is complementary to the functional
> tests in lib/tests/slub_kunit.c.
> 
> The test is run by KUnit or doing modprobe slab_kunit directly.
> 
> Sample output (abbreviated):
>  KTAP version 1
>  1..1
>      KTAP version 1
>      # Subtest: slab
>      # module: slab_kunit
>      1..6
>      # slab_test_kmalloc_then_kfree: size 8: 10000 ops: kmalloc -> 996 cycles (248 ns/op), kfree -> 449 cycles (111 ns/op)
>      ...
>      ok 1 slab_test_kmalloc_then_kfree
>      # slab_test_kmalloc_kfree_pair: size 8: 10000 ops: kmalloc/kfree pair -> 832 cycles (206 ns/op)
>      ...
>      ok 2 slab_test_kmalloc_kfree_pair
>      # slab_test_concurrent_kmalloc_then_kfree: size 8: 4 cpus, 40000 ops: kmalloc -> 951 cycles (236 ns/op), kfree -> 530 cycles (131 ns/op)
>      ...
>      ok 3 slab_test_concurrent_kmalloc_then_kfree
>      # slab_test_concurrent_kmalloc_kfree_pair: size 8: 4 cpus, 40000 ops: kmalloc/kfree pair -> 1071 cycles (263 ns/op)
>      ...
>      ok 4 slab_test_concurrent_kmalloc_kfree_pair
>      # slab_test_remote_free: size 8: 4 cpus, 30000 ops: kmalloc -> 1118 cycles (280 ns/op), remote kfree -> 420 cycles (103 ns/op)
>      ...
>      ok 5 slab_test_remote_free
>      # slab_test_alloc_n_free: size 8: 4 cpus, 30000 ops: kmalloc -> 902 cycles (223 ns/op), remote wait+kfree -> 2705 cycles (665 ns/op)
>      ...
>      ok 6 slab_test_alloc_n_free
>  # slab: pass:6 fail:0 skip:0 total:6
>  # Totals: pass:6 fail:0 skip:0 total:6
>  ok 1 slab
> 
> Signed-off-by: Christoph Lameter <cl@gentwo.org>
> Signed-off-by: David Rientjes <rientjes@google.com>

In this case the co-developed-by should include Mathieu as well? And then
also S-o-b to be according to the rules?

...

> +
> +MODULE_LICENSE("GPL");
> +MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
> +MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");

^ because this

> +MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
> +MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");


