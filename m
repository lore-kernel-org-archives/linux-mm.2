Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC813606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtZyWuwi
Received: by kanga.kvack.org (Postfix)
	id EDB896B05C3; Tue,  1 Dec 2026 05:02:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E91B66B05C4; Tue,  1 Dec 2026 05:02:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7BF86B05C5; Tue,  1 Dec 2026 05:02:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AEFB86B05C3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:02:06 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 479721A0CEF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:06 +0000 (UTC)
X-FDA: 85494973452.04.FD10981
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 82C9F100011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:04 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HtZyWuwi;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119324;
	b=ugGrEHE9hEYMSE2dBaNFnrBt3UiZN2WfLnyFTmzzdUqQUQK7uY/lqBmhcBCdrei6GBo0Zy
	PX8hnNQ+O9Fj79bw5tiq1hSr1u+gwB/mBiXBz0OuMy+rnnVGoDKHhhcnkZawSU1s55mHET
	AhHPl2vY9Dtx0PxJB0y7pRKib6GR+ww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qYdec9qnCqMrcX/M1L9mk5WBpdmXFidvpubAwM2UwM8=;
	b=t3gPteAJ7utboL9KGTlfhQjkpuRCFlWYKtg9g9FdOHF0n3tmHlrkPHToedDGrkPKWXs+I7
	l33/LnMOCHqmEH+w5s/MWZqdXSAR5pHPEm5FQ6FMVz3/LBC8A29G8JINTZ3jgezWF3pFHU
	ar5WIujX7ydsQZHOLJFeZTaYlVsd2es=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HtZyWuwi;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0B4AA61863;
	Tue,  1 Dec 2026 10:02:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D621F00897;
	Tue,  1 Dec 2026 10:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119323;
	bh=qYdec9qnCqMrcX/M1L9mk5WBpdmXFidvpubAwM2UwM8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HtZyWuwiegGyxBxbQxvHnjt786HdTUqYehNS7n6srvB+RRil3Zrzbzum6RhaoS6ri
	 /wqGmpRqZ0tF/7eduxaoeKuNbX8A1N2uamxhByaIaiWSimL5R9ufU1cansTwuj/DSD
	 niGJ8kfEb+VQeG4ltONWK3accLWNzI7fsRMhO1RLDO6lhzNrX1c27BHZCPyz95UNx0
	 Tp5+dBD0o/gm+/Rhsl66IkWX6iT20ewuFLog5AV9JYscUcZbM4ZJYxQELh4bB43SXg
	 pl35PiZi7Am2EBvP2FZvXxg+GOfQMHXpS0RX4PucI2p2g/ACpq3ozUlGxJ3kneHcX6
	 nhVDizFCURnfA==
Message-ID: <1049d541-c5d2-4338-870e-2a2933771f56@kernel.org>
Date: Tue, 1 Dec 2026 11:01:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/11] nodemask: add 'small' and 'large' compile-time
 sizes
To: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>,
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-2-ynorov@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127230128.111933-2-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 82C9F100011
X-Rspam-User:
X-Stat-Signature: fhygpwqnpxck5nqox4xf9uerm3rom4sf
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796119324-220180
X-HE-Meta: U2FsdGVkX1+zJh/+3agCCAnNoMBvFjZPWLLOxvoMy2iLXoRGZA/KKdyVrzPX4B1j6KTTKfVFIDGSM7j8gGB5SLDstN/dDoZcZw7bjq7tNj+NufbR0qmhM4ZRpJp7CDEx99VjK2Hl17PpAjBEdSZK8V4aAf2Q6nwn9KuuVPt7gV2+MiN6/7ZutaNNVleMoEVPlYCIk7mC356E825Bvn1vg/y7KRRxA0J24b0SNiEMfgq9DTd1jSSRwtMG9PZPL64euBr9ziSEf3i9A3yzrawsrrH/qW2llgEHjJMlV2pR9STTiAYN2TIXsz4GvQs2QgHH01SJP9zE21zzg0oORbYylRlzPzyzimeY13cN1y3k36jkuQqjbv2DLes6ZHc2wCi3dm/hsmmep7gNWNehbaclsscRfbq2FawTZJFy55IkbQQlidMuKWd5zhLL4zox6abAA9tnrtpK5EFb6ZT3xZMwKbJwLAwxkNCbm/KZUL0p5B/Ui+CiSYr41kgjyNg01xska3cYQA0815VoM6vLh9MeQE0MolLkag+w0Oe7iNPPz38jtEcqcMOiazFK/SkdaompzEZ4n4mXpnuEzvSfR+Lx7KqRmbDPquvx5KKHw7RkIMghQyuYR+GJGmLgee73rWmQQybiIZxs2CArVkve3p3YfXe79DzFA3l6xqrXIyajR0es0GqNxP/cvdMrc0Qu0F1qGVxRkDHCjKzx2HbHYmcQCphiFk9Ymt2pShMfNnszZ0woo1vdWkFGJpxxkGxNetQa4bkgu8v5mqIJEe3k9kQ5QVuxNzAFsYfsAuvIwkW1dFW7kXt9yzcLUYnHrKSS3wolvT4RMxJhrpmLWnYwHOYEaMP9VcANjC5hZf0C7gsYvVYAqd5/B9jDyHL/3X6D7HyvbrulwiWsM5ewlxJ8Xi8Eh1jRaCvePgNSLS3DO0SLIlQH+WhRMpWst3ztPLvOMrCwkz7KqHmB8ZabVC1JYF+
 tuXSSeBF
 FYUXMFY68FCyPaLLuT0EyLWJg60aUsziO5rBu6cCxXdHcTOw7VYd6loSPcrh+aYYSrzzutbWN2ycawX1TVXEHanbC48wl4bEu7+IffEwbQeNsi+Xu75N/wnNPvtqxfIpH8nfwUEw7jODbToyShHWOiPZI1eTBg7dsvs7mPe9zPDcd0sghWQl7KhS1q8Z87wcEbOXFcGUzDKYxdgskKA1hZS9igfPcckenJ/I2360r9t97gK7wTZoXwx9wfJp0/ZIPCU84D0psHq7li4f+OsD26FJ6mkR0ypCench9KkhmG21N8V8vPX0qotL0IRSOOcOj4JiG9ftCj/pl/jY6WaupVucLL+n9/dfJiBZB0fVY9OVZWNMADGzpEXndsNnifyONLiy7o7lqVX1RMWjTKjDj8eGynhdB9q2AQRJ2UGdK76ZlcgQkPGuYaBaHSq2pluDnklPzsM70hjW82YNwxiZ6rqKC9v/TqkGXDbaduf0KvoTlISXgr3kbH5o0+F/KppJYn1N9HvthhrRaWuUomkIdcCghirICaeT9fKQPmviaypaQRHmb2ID/Ykok6u/DnXK0JNNr6q0Z0cdM9EWeKjDuMw1zU7g6L3023efb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 00:01, Yury Norov wrote:
> Introduce 'small' and 'large' compile-time sizes for nodemask operations,
> similarly to how it works for cpumasks. Small_nodemask_bits is used by
> single nodemask operations and searches, and large_nodemask_bits is used
> by clearing and copying. The nr_node_ids is used where the exact runtime
> length is needed.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  include/linux/nodemask.h | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
> index 607373bd83ee..37fd5ac957c0 100644
> --- a/include/linux/nodemask.h
> +++ b/include/linux/nodemask.h
> @@ -103,6 +103,22 @@ extern unsigned int nr_online_nodes;
>  #define nr_online_nodes		1U
>  #endif
>  
> +/*
> + * Compile-time bounds for optimized nodemask operations. See comments
> + * for small_cpumask_bits and large_cpumask_bits in linux/cpumask.h for
> + * detailed description.
> + */
> +#if MAX_NUMNODES <= BITS_PER_LONG
> +#define small_nodemask_bits ((unsigned int)MAX_NUMNODES)
> +#define large_nodemask_bits ((unsigned int)MAX_NUMNODES)
> +#elif MAX_NUMNODES <= 4 * BITS_PER_LONG
> +#define small_nodemask_bits nr_node_ids
> +#define large_nodemask_bits ((unsigned int)MAX_NUMNODES)
> +#else
> +#define small_nodemask_bits nr_node_ids
> +#define large_nodemask_bits nr_node_ids
> +#endif

Yeah, it's exactly the same thing.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I guess one could turn this into some fancy marcro where one only passes the
name (nodemask vs. cpumask), the static max (MAX_NUMNODES vs. NR_CPUS) and the
variable for the actual number (nr_node_ids vs. nr_cpu_ids) to have a shared logic.

-- 
Cheers,

David

