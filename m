Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D859606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CckUeAS8
Received: by kanga.kvack.org (Postfix)
	id 251406B05BA; Fri, 18 Dec 2026 15:55:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 228016B05BC; Fri, 18 Dec 2026 15:55:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 164176B05BE; Fri, 18 Dec 2026 15:55:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EA8196B05BA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:55:36 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 72771A09BD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:55:36 +0000 (UTC)
X-FDA: 85558309872.04.CCAE6F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9382E80005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:55:34 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=CckUeAS8;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797627334;
	b=I+xgTTyQX9+XyoVbzMA0CmC8DifGWyqL354Ffa23OgAIVgoSgGTQecKTR0R7pYKLWqsbnm
	1IkWD4BiEI7GWxTC7s1wTFWnpYnAoR1SfR2e22PDBz+JdKVe1VUwN+iSG49Tbf8DW/KW9M
	3O0STLDyjx8vSXHB3WNEVoAX2dErnAw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797627334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IQpOu9Ze21EFVBwAIa4MfKzpg8XW8ZLpMo/ESbHghDo=;
	b=cM+7QFZv2RTUZSeFpfHBwhXrQAqX4BUwTJ20+b/A2UidGUEQ/+NNNqqq5Ov6ovMQT1wsGg
	vjTUKfA59yYoglM51nuxKaDgIbmWz9IpQG13sMc2aNWqwYr6tsJa/uXAkEkgg+M9gI/wBH
	je39ToyWbmPSucf2QySVCsUDJGzhfyc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=CckUeAS8;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FE3C44879;
	Fri, 18 Dec 2026 20:55:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9EC21F000DA;
	Fri, 18 Dec 2026 20:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797627333;
	bh=IQpOu9Ze21EFVBwAIa4MfKzpg8XW8ZLpMo/ESbHghDo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CckUeAS8l37H7CtmHztQQrk4vgcQtOnjrocGnQD2yKow6+rWvpkpDKtS/+6jRo1P+
	 GSz9CHCYkLvxJgjZz2ir0BKFtbd5sVdPOO41DW8GfwEMgv5hhzT1YztmSfbEplYdVB
	 zUuI7/XHjv921jaVSkvVMQtly6FoNi9veWT1hOd4=
Date: Fri, 18 Dec 2026 12:55:32 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Kurt Lin <lylin1023@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Shuah Khan
 <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, Sayali Patil
 <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, Song Hu
 <husong@kylinos.cn>, Li Wang <li.wang@linux.dev>, Guilherme Pinto Barros
 <bxrrosbusiness@gmail.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation
 tests
Message-Id: <20261218125532.d90b9d06120efbfc33937988@linux-foundation.org>
In-Reply-To: <20261218193010.1244446-1-lylin1023@gmail.com>
References: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
	<20261218193010.1244446-1-lylin1023@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9382E80005
X-Rspamd-Server: rspam03
X-Stat-Signature: xu864gga1mrsbwgzx688hnttpjpa3ryu
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797627334-77932
X-HE-Meta: U2FsdGVkX1+Symky0cDAN7HlWPxtrJc/GqqjfE9Sc3vlg9yuTPVgwJQjoH2O8AIBAwzuE1j7ymqs/+mNd1KvsFixXXMgzkqAGAVIv+N3XchFH3qwVHn/qUAEz+uHyi+L3Wh5zZXokWSy511ylZna85lPH+VGJoS3XwEARmS3BkBVit5tlcxxMrpEl1IbgzLSb0CJoHLG+DBB3XB8bF/Ygoc5n/PfFGWnyf9ET9T7cSLs1EIqqhof9OAUQjuDGbYiTbrPfvPqf0dDFUy+W6uosM82M5YOj2B4ZIuwwVn4ilYoqwcIv6B2mmXfeiIP8j9DksWRqxzPCdiDJCTTc32FN9NQ0cbM4fxSd9GYPVXjHOuIQYHKtKqtikLmrSrBXh627G/eMMKszKT3AyQY0ZwpXltRs/d2B68Bd3pwjS5LwgO7tgEzYZwto6TqIqGoGiJ6fImqjMu+mR14m0ImOoLSdB7lDPrOBWTXzXuH+9Z3vMOEzRKP+heHos+/Og4DVFOpmV3J1/z8K0mp0h/DdiCUY1RtEmm0lfBz1bjFKR8u2z7iPUBnLtaGmn5VzqJE+NUc/YLEdL3I5mnQm13UpUl83++mOpkRvnQH0+VHPeyvALz2C9s8XZXtiPDuaA6E+iP5x+AcSwj5qHFwGaIvVYlW5T3yNikmv3xgWvxlq1JDD28n2yRMeOGm44fp7c3siPTTq5y+67czRGkOfFiDfKLDdLH4BtsJupW6pBPhVPC9a0YCSfVtqKYH1GZ/S6P0AcAcbMr8si3i78BdxDER20n2TH04hnX615Cf9Pj9CYUQ1rir2s7Exh+DaoHWJ42ZBf6kt1Yl7Gmjgbq+gh9ZAi4b+2Px06AL4QKDjF7o5rYnSeWpyddK8oS2DUrSoVPwtb9IT/lRTWcI66XcgYXxKGMCPwwTTmvhGNj4pF4HCviURJbyJ7GFCN8KOUn6IWCU83BT8jLGhJGUxtDxNT38ZsZ
 TsBEZ1jb
 ygi9YAHG1zNKOcbeSUD0OOuPqnMAMv7NYHMKj+BkOD37qkjquUzn1qemn0DlJEkW5KoaVMBOWg8LP/F8LUUd65uuWRHUWK/1FU+05maao9VdFwlHsLbnyG5X5ItkQP8yC5gHzhAkYDbfq0YxuIeuMkzrz90n3EuNloxnqNvDXo/MjtNTB632zZ41yEK406F/lp3qcrdK1HRhsIa1wirMjDP0mn7y8Y0J1QAQpZgPorVH4V5jrDCR0otQB037ZiPXucbatiK6tfks6cyKUThCU214PQqDT7G/irBm6ywz0uvzgBUMtyGm8vH/oemFzBBh2OAvmTp7bnOdxuNhUKve7YS1SqLxa0tlMCw1C497u/npZdjVlsnJN0ann5PaZdBDif5HyzZe0s0EYwEoCL01xH5Z6CPYrJReRR7fMwrhLHgxUsMZ9NC41KPNpJftj+DZOZjLEK/IWsHzzcr+5Zb27U38zMumJs2nE98ji
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 03:30:10 +0800 Kurt Lin <lylin1023@gmail.com> wrote:

> Hi Andrew,
> 
> On Sat, Dec 05, 2026 at 12:33:59AM -0800, Andrew Morton wrote:
> > I'll grab these 4 on the grounds that they take the situation from
> > "utterly awful" to merely "really bad", but tokenbot tells me that all
> > this functionality (plus the functionality which the script fails to
> > check) can be tested in about 1 second.
> 
> I'd like to take on rewriting charge_reserved_hugetlb.sh in C.

Cool.

> To keep review small and avoid mixing a rewrite with new assertions, I'm
> planning to split the work into two parts:
> 
> 1. A C replacement for the existing scenarios, removing
>    charge_reserved_hugetlb.sh and write_hugetlb_memory.sh. No sleeps or
>    polling: counters are checked right after each syscall, and SIGBUS is
>    observed via waitpid(). It covers cgroup v1 and v2 and each huge page
>    size with enough pages (growing the pool when needed, via
>    tools/lib/mm/hugepage_settings.h). v1 is skipped when the hugetlb
>    controller is in use on v2 and cannot be mounted.
>    write_to_hugetlbfs.c stays, as hugetlb_reparenting_test.sh still uses
>    it.

Sounds good.

> 2. Follow-up patches for documented behaviour the script doesn't check
>    (e.g. MAP_HUGETLB|MAP_SHARED|MAP_ANONYMOUS, SHM fault-limit SIGBUS,
>    shared memory staying charged to its first user after that task
>    exits, hierarchical limits, and the failcnt/events counters).

Ditto

> Two questions first:
> 
> - Keep it in tools/testing/selftests/mm/ with a small self-contained
>   v1/v2 cgroup helper, or reuse tools/testing/selftests/cgroup/lib/?

Let's keep it in selftests/mm - it's an mm selftest.

Can we use things tools/testing/selftests/cgroup/lib/ anyway?  Some
preparatory refactoring/moving might help in this.  If that doesn't
make sense then I'd say just duplicate some functionality - selftests
already does a lot of that :(

> - Is it okay to leave hugetlb_reparenting_test.sh alone for now and
>   handle it separately later?

Yup.

> Until this lands, the pgrep fixup [1] and Guilherme's /mnt/huge
> patch [2] still fix the script as it is.

I grabbed [2].

I have the [1] series parked while I scratch my head over all the
Sashiko things.

> If there are no objections, I'll go ahead with part 1 and post it once
> tested on cgroup v1 and v2 and multiple huge page sizes where
> available.

Cool.  I wonder it it makes sense to leave the existing test unaltered
while the new test is under development - that's harmless as long as
the new test isn't also horridly slow!  Then when everything's settled
we can zap the old test.


> [1] https://lore.kernel.org/all/20261213105029.4146866-1-lylin1023@gmail.com/
> [2] https://lore.kernel.org/all/20261208173952.565813-1-bxrrosbusiness@gmail.com/
> 
> Thanks,
> Kurt

