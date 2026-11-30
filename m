Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 789B3606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHq2IrFo
Received: by kanga.kvack.org (Postfix)
	id 826736B05B4; Mon, 30 Nov 2026 07:20:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D6636B05B5; Mon, 30 Nov 2026 07:20:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EC046B05B6; Mon, 30 Nov 2026 07:20:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 535B46B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:20:17 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D9BC21209EA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:16 +0000 (UTC)
X-FDA: 85491692832.02.7F57711
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3AC5D40002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dHq2IrFo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041215;
	b=XSLSG0Rp4/v/hzUTDYiDonLxkqR6CS0xj3LeDy8aJKw3Ua1NIZcawCsCHVb9brFC2zN6jO
	SbARGKAygCowm+8pD8IYqytO73tdZNEbm+2fr1c//DVogCf9XlNbZUOJo7olDuBMZjYcYi
	71JKFylTem520t9ltw/0898ot9SQKAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ttb93U2rdoPKLTcwUl32mSjuQiM8G+oL6gin97nWw24=;
	b=FTX6c62EgGOlgthxbA8SE92dcJiKuAuGp62ZJsaRDKhy7O/U2jaTgxQ1ybL42fizSKF/s2
	Y494n5AE/jv3eXJ1cZl30odjj0XhbV+T3zdosj6cn30ACcNil5pvJHMEbDKm+nLBREE0Bo
	yF/0MK/0P4I0bMqpgjYduUq7rgf+UoQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dHq2IrFo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9E8741123;
	Mon, 30 Nov 2026 12:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F1E1F00A25;
	Mon, 30 Nov 2026 12:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041213;
	bh=ttb93U2rdoPKLTcwUl32mSjuQiM8G+oL6gin97nWw24=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dHq2IrFoushrHwSjUlUXj3xMO9SWeeI7S63wrGtH22LtppsUfKcSHTWgE0qFVukC8
	 r+qkFFp+AMdE8I5dnzd6ol+NKYG8pOt4F3moL184ORdkphnaeRzvue6GTXyaUqyLAB
	 TVFtePhh8q//j7MgUsflmH8NxUw0Kizujlhq6jPo/5zlpSAGviPrRshpRUF9YbBXm/
	 mqcfvEH0qOlio587HgtiXzmDYv+83H5s1gohKbxDzPS+JGdn82vWhNdBsN2S35F8U8
	 0m4ZZxBt0lcHOzKCFZcWUSeIpyQ3KfUFEK7FaJfbB5B6aLHetyelW+VH4hkczQOquD
	 xV4RaCUj+RQHw==
Date: Mon, 30 Nov 2026 12:20:00 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw1lKtNfLdFQpm9b@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw1i4o4RrVpUg3L4@gremlin>
X-Rspam-User:
X-Stat-Signature: gqhhw718cp6a8emxw5rkts5kfhzqc9do
X-Rspamd-Queue-Id: 3AC5D40002
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796041215-668948
X-HE-Meta: U2FsdGVkX1+WZHvP5nJ2hI9ZHWrpyRnOYv6lm7Y1X1An1iOlp0V2FF0qzzgaruMh8HxzCXjr7qd1SlC3zRiqeNman0Qerwiv4kZtuPL4p1/Kv/6vziy34pYZN8ObS7UqJ2BcaWQVTbJ2O0I+Ts95LfvT6mBRbTOMMbX72sUiD1AQUULsWsf0voB5PtSUwskGXyh4H8lPolDz+rAC7sJIzYF/ncsdhaj+88AXl12rAvUvSRn5KZsvsWbzcNEcFjInaSX570jd985c4FoA+NdGKOIW8J7u+E7zqGqkwQ86We5MClX5tO/esA55mS7kmtqbWaD7ztHyxLLUBKjZiH50taKmNU1hiXNZcwKkCbbyLk4RN1ORrBfMAImW5UQSP/LMK+gNnxVOEFlGVg/Pw+BudjX6r2XcAIwQXoM+re8NFXMqzVd5FrDrVlospRpiqopUtCVl3l5IP3ArqRoJhsSJpZ/GYPxHsH+4Pyh+8/ITeI1CEuxom4KXj0VATA4kQ5zPUheonnOuv20R1zePHIe5lZddTmxV3cH30aOV/b3O7JfQsZIvXR1p6udUvVLF6rgISJVLDnonPWDudDCDfDy5SW+Ebf+lOXtnGbKR/TsKvLTdgg4kaisMGxofHs+xg8xZfNEfRW6rh3Rw/G7KBpU+kwawgUuiRtAWY8V3yhfxGRwu5w2dur3jVBzQK69LJVXluIMY6+d8AyaTEMm4n0FbGUhY4RTBSDmnh5eGZx6/xZvrUeKv922L97ZjpYp09D+rDkZGwO6AnlSzQJeFdMUN3fYakXmJp1LITLNqsTzqe/TK9W4/0WN75uClG4xFK0nYiaMrJ7c5xTyOZRvjneaPJTmbB1eD2UBfLwBPvGW73t+SehyADrqwdhAxmn92ga7z719WI1LnkElSgrOTPJjycCzc7z+EsrF8/a44sHlANxBHDsmPelxmwQO+t28lh5V3y5A4ww3eLsV2ORiiNWr
 4OioBbuW
 xfQaDOGEITdK98EnMMDjzSsEXBhqHneLaomMvizBjYl1VPMJVKtLt90Bd5/H0l7bN0at3NyeC9xcSV1zpu/ZJJn9F4fHh8r8NlR27eO7zNglciEKVJDN7DDCdKQxwGuEEMeMvRiJc4Ja1UqaB9qiJupnM0IqudGzZYvWwVGBRLMlbpLDNMJg8R6V4dgjw+dhQBbk26wV7i4zX3GbOxZagejPVshvWn0si+Qi/zbvXU1QemGWHPzhP/t5UP9XMZoAiqNhzTnvM9W0yQ1LNR+1j2UaCM2053XKRQZ7nC+F+oTCocidaxbhzo8w874kP/Oc5v9rjYQcMIa6mXkseXGbNuZ9nHRYfdE53qdv55HkEXQMHqR9pDpbxga8ZJ1jDqU0usLYB0Tgk2q+uQbsD5kuIGpIgtxx4XdlIpTKEA9S6oATb/eQgfit+ewYJNVzsjDa3VXxkZdb5lmngXMwKfOlcsxE8y9/EPnqXJAaRAfsOI0xMHLOECbPQIPmkGsuB6Wq0Hpw/MM6vjwNcrO5cEftCPyEQikbSEzNG4nrqvMX+wLrWK0503ydpPb4IL19X8KiVAA6yQmQNiyuq/WePgNmMF1rS8Uf8VN+OKTBP3YvobIDpe+iZJd59ubdoBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:51:02AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > nr_node_ids describes the runtime node ID usage.
> >
> > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > actual number of nodes is typically smaller. All nodemask functions
> > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > on every traversing operation.
> >
> > This series switches the kernel to runtime length of nodemasks, which
> > also saves up to 8K of .text for minimal config, and accelerates basic
> > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.

Also, in general, this cover letter is pretty incomplete.

What is the motivation here? Is it purely cleanup? I mean I don't think
anybody's hitting perf hot paths because of this? Or did you encounter something
in a real workload that was impacted somehow?

8K of .text being saved is also surely neither here nor there also? I think if
it's a cleanup it should say so because 'saves 8K and speeds up operations
nobody cares about' isn't hugely motivating.

What are the user-visible changes?

Is MAX_NUMNODES retained and used for something else? How do the configs change?

What testing did you do? I do worry about somebody somewhere making assumptions
about MAX_NR_NODES that this potentially breaks.

Also can hot-onlining CPUs or weird CXL stuff break anything here? Do the locks
suffice etc.?

Asking claude to dig in it seems like it doesn't touch anything like that, also
probably worth saying that in the cover letter too.

>
> Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> looking to take anything non-fixy further this cycle ([0]).
>
> David, what do you reckon?
>
> --
> Cheers, Lorenzo
>
> [0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

--
Cheers, Lorenzo

