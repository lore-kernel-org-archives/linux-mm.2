Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85B0A606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAxv/KRe
Received: by kanga.kvack.org (Postfix)
	id 161776B05B3; Mon, 30 Nov 2026 13:18:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 111CC6B05B4; Mon, 30 Nov 2026 13:18:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04F5F6B05B5; Mon, 30 Nov 2026 13:18:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CFA516B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:18:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4584FC0BC1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:18:30 +0000 (UTC)
X-FDA: 85492595580.06.1E508A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9B209A001D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:18:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DAxv/KRe";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796062708;
	b=CfOUpAFSMxZjkrClzgyi7YJL1M3fXr5SWNMmDtUiiH34qrTpf0M1RuvijWI+v7Q/5omzBT
	aHP0rExJOpVbjm5X/IuhwcqytMQK38O8FRuxAJnyKftulv4jo6t0I66VYflU8o7mGXjFtk
	V69cP7cfuQquA4b0UwFfB9sgOYWIkCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796062708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=llQ1sd654RRQfImaiGrcCtwSdBoJdJfoFSrPyR4wYo8=;
	b=KbAH4MRGYLlbjhdDwbq+E6KrSxF2hjj5oX+W6rhcZ14YU0NPwa0bawFNsdLhCxaHZ7nrp3
	Od3jVPUMxgETMBsLxBeM1c69COtNxFwGgbvB7i8hg5yfIzuUhLVO0dtaIaPlJ4aQOcGngG
	jG6hxNxqFCjGO/gPrMs+3jDAlTr4+9Y=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DAxv/KRe";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 655D1621AE;
	Mon, 30 Nov 2026 18:18:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E0851F000C1;
	Mon, 30 Nov 2026 18:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062707;
	bh=llQ1sd654RRQfImaiGrcCtwSdBoJdJfoFSrPyR4wYo8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DAxv/KReleaSC5KKgTdNIujRevYsumcCuC87Bme56Z4EEInoCn8goP2ZEy4gWh7JJ
	 M8CuBcjK9LU8COvyshPnxhsbydNOHAryaDiQKYd6ymlbMxHgQEkxsKbFj+Bff9ZotT
	 gTirvJqQVsTUpSKRWeslWr/GFxFTBCfivGEG+ohNBFtR81gpuArIja8ZbADxRY2AVA
	 fjAwkmjEE+nlmItnZdXEDTyXb+edOXBxw/a/lC07XsWeY9VMTHThWLQITXFHWpVH39
	 lX02zshpjtMQSmu5jzcQ9kg9KTAhlqLjuhuGmZkGXf7yg5axwucknV2vtkTx3jW8YS
	 oW12zxmT3uolw==
Date: Mon, 30 Nov 2026 18:18:18 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-api@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	cgroups@vger.kernel.org, John Stultz <jstultz@google.com>, 
	Minchan Kim <minchan@kernel.org>, Alexandre Marciano Gimenez <raging@google.com>, 
	Tatsuyuki Ishi <ishitatsuyuki@google.com>
Subject: Re: [RFC PATCH v1 0/4] mm: port MADV_VOLATILE and MADV_NONVOLATILE
 to v7.3-rc1
Message-ID: <aw2h55kj_h0uC7UA@gremlin>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <fe03a116-276d-4871-9a0e-fa4e47f4ff53@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fe03a116-276d-4871-9a0e-fa4e47f4ff53@kernel.org>
X-Rspam-User:
X-Stat-Signature: 9acf7t6eyy5647nmfju185kozyo9t8fs
X-Rspamd-Queue-Id: 9B209A001D
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796062708-791830
X-HE-Meta: U2FsdGVkX1+Fsx9bsJ4APU1V5GYhJRbADbIu1JNRnN77jVkJnpNn6ofo3ZBkIut4xP1UICQ17DkwYdRyMANcM77XcwOrmiMAXEbqf3VJPK+mODtE+qx6RpQLLNRK+KmkPWmYXQ5MKe9BBXtbu7whZIv6QJEhThBaPLI7FkKgykaoyqEFPp7S77fm90a9ylYOqAmAXoFMEZKn7fiGh+oGP+ye10ndaN16wRxUZE9R/tIz8p2oAPN1uHLG3INYwSZHcHfyJ77/b5A8PhdV03QUZojigixkP0DfIV/qbjKvtzLQ6UjLDYYL2ICzhMcYhVrkm3oE0xIUOOeqdmNIFKFLoBHSgysOQEg6mocWM7YnNlDzGcjY6zv6OZxYGoqzEk722KwlBlD8AO8XTWSb4Sk2VlY5Yxor14ydgpi+5SzUuDHfIEAiEQiCjlEIwLZZD8DwXF/ohAlXCQSzff49G/Z0bBQ0Yn9J9OJyshDXtC0EcmVLHHDyUoWRddw9YMYCFnenxETy1b5FV1NLmWk7WjjoRvTlF7tFTGnWmF5lGfsrZpdIl6ZRhbuT3IsSZAfn/ZoAvQAgnUUZhwhjsgflJbepi8AF6wg5TFNvPG3ol/Ea6ZhVfg/FBtW+ZdJRM1+FQABTvPY8Pobuve7978P3Uly+5obAyl7HOoEKiRwjXSVZiYL42PAxS4gHCj3w/YTmFZI1VVVFC3P7YfSpb/vW89byQlzPldI7roPQbyjzDHYqEA4zbJvQwnF+TJpEqNkAUKWmfwNVB4elNcYgX03T3li9yWmvfnLtlT/MxgP3veoJv4n3ohvKKC38hwpoZ7XrDYhNwjq+3VWW0hcc0jZ2LIeCw1J8zmRUH4UUrt5png/qJBjkVsOjrIVbkSo8dyPbyILWdMLCMVFz9H2nW+2X8zNjU/jQbe7rCU9WE9gzEiwUFfTq9FiAEqjpHw4xOjfGV4UPkSJJuJs6K38Pa3yZz6+
 986Ue/kA
 FWtlGMWLHy3niM5/x+3fJ6k8AoxApcvjpCPlLrEOYl8ilwK+DuOeQzkH4ukWu2FqqMjyNPfLMsE3myRklEyKe/E8rkA0sK7r1ujhCVU1Uw0NbjlCNT5+4skJ5SA8233hbdtFa9Frzke9AIYaubpuOlltzJ9I65rPCAoU3nXKka3EaEOvQiJVovmaHr7ddoDJnDCzHdW1EBr68hwmRgrBGN8mQivxubDwf3PLHnRnq0UOjk2FE2ZGiS5ABOPGIW15sRIHYDd6x2152BRBgrfdcbS60XJAkuj2fLP5kan7IojPPF9SFwzcNFHIWNhPGlKV74vHonadWb0G6qqUnCW/XNil8z+A0jn4wbx++jFO7X18CfzKD+t6SWXsc62VYp+XXTJ7k03bASYpRkyTX566BPJpER4tRbkMz64e4LEw4D2ijeupV9tBBf6VbmJ+/xa6VPZRe/D2PztJfyvsJ6fbuqvhRgf7H4LnvDmlIuEI/KDeC4QCObOVh9zWOzCfXnHAkr2TuU0S2AdzVTybFg8/IL4zDwg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:39:45AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 09:34, Hirotaka Yamagata wrote:
>
> Hi,
>
> > This RFC series revives and modernizes the volatile ranges patchset
> > originally proposed by John Stultz and Minchan Kim [1].
> >
> > Volatile ranges allow userspace caches holding regenerable data (such as
> > decoded image bitmaps or other private caches) to mark private anonymous
> > memory as safe for the kernel to discard under memory pressure,
> > bypassing swap. Such ranges are marked via madvise(MADV_VOLATILE).
> > Before reusing the buffer, userspace calls madvise(MADV_NONVOLATILE),
> > which unmarks the range and returns 1 if any pages in the range were
> > purged while volatile (or 0 if all pages remained intact).
>
> We have MAP_DROPPABLE nowadays, I don't think we want more of that.

Yes exactly.

And also absolutely no to this pattern of:

1. Create an unnecessary new file for something
2. Redirect an MADV_xxx to that file, maybe some hooks
3. ???
4. the control of what the MADV_xxx does sits outside of madvise now.

>
> >
> > Unlike MADV_FREE, which silently zero-fills dropped pages on re-access,
> > calling MADV_NONVOLATILE before reuse gives userspace deterministic
> > notification of whether cached data was lost without having to touch
> > every page.
>
> We do have userfaultfd missing faults + rwp (read-write-protection). Can't we
> build something based on that instead?
>
> We currently disable uffd with MAP_DROPPABLE, but maybe there could be a use
> case for it. Of course, you can also build it based on MADV_FREE instead.

Well we'd need to have a compelling reason to combine the two I think :P

But in general agree with - check to see what tooling there is already before
making a big, invasive change to mm.

--
Cheers, Lorenzo

