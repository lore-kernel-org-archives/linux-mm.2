Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3879B606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OED3nAwD
Received: by kanga.kvack.org (Postfix)
	id 194BA6B05B3; Tue, 15 Dec 2026 14:50:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16C956B05B4; Tue, 15 Dec 2026 14:50:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A9C36B05B6; Tue, 15 Dec 2026 14:50:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9436D6B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:50:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 06EB51C41E6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:50:20 +0000 (UTC)
X-FDA: 85547259000.26.3C08242
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2CBAE40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:50:18 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=OED3nAwD;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797364218;
	b=2AUnZnIUl5b/tLkEA7H0xsrnFDY8FSmGKh5+2scqFkRmBDrse5dbxD/cB1FnPoF0GX2ChK
	Z0HJ7QhwJX1JGtgEy+fuNRukKH68/tfamnVaTPwvbZvguxymAdlzITjf+I/ujYdGkecuZJ
	fwLGPwO3SIcHp2NbxaGTqwCC2a+Ttxg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797364218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M8WSaCOVOxeNNm8SfNBOHvIPTCS7HfIP0G9NCIkJamk=;
	b=p44fWf4lIEEFQxZc7fBfd9oJIh4j61/7u4fODOC0f396djEr5p4LH1hHUb7EjaoLwh0YIf
	AgMKtycGNpw0iRhKQ7lO9lvH1phMqAvsgiw/kPz3yGpokphggR6KnNIo+b4e4pHnvYwU5o
	b1rsSCY+7L7unvpI48ox+2NCeqf5MQg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=OED3nAwD;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4B3FD401AB;
	Tue, 15 Dec 2026 19:50:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9DE1F00936;
	Tue, 15 Dec 2026 19:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797364217;
	bh=M8WSaCOVOxeNNm8SfNBOHvIPTCS7HfIP0G9NCIkJamk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OED3nAwDojhu/GfvAuHpzg4qWcxS+rzaRl5simLeucJCS4qcuCi8ybq0zJHXzRcs6
	 h0nHC2670o/8qx8kdzg4ABr0GD9lKoVOxwXKN3Mp2QQx5y8EL12coo1e7cOb1r0tx6
	 +mr3X4PCr7Lhc0TK+6IZZdYjSbgb68Z+NQSicSKo=
Date: Tue, 15 Dec 2026 11:50:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Tejun Heo <tj@kernel.org>
Cc: Jin Huang <studyjinhuang@gmail.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Michal =?ISO-8859-1?Q?Koutn=FD?=
 <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in
 test_memcg_sock()
Message-Id: <20261215115016.f26b684b3e729cd4c10b2266@linux-foundation.org>
In-Reply-To: <c6ccfcb7f336f17a9567258b36df57f1@kernel.org>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
	<c6ccfcb7f336f17a9567258b36df57f1@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ccznrk3nfupe6uo65fwn7oadqydqyir7
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2CBAE40009
X-HE-Tag: 1797364218-38319
X-HE-Meta: U2FsdGVkX1+HZUrSt5TsHcSRYS1c8v/lXFiDxtSDHG0jRurI+h11VEAglTDHHalauZ++1XFieHraeWTcXTNHpjNuP35OuZ2z4LDb6GnXQkCKvmSvk/bRFOO5TQ1mm+2JXLq5tlddwWzC3O6L4x0cIxf0QTBhmjF60moFl2pNiY1YqJUHbgdHvbhA2VuVBFvth7LnmxJ4+YGEGi+Rplwx4bLHaVtozlD25qa0IdRiAPfJEfv+PHN3zr5hnnZGwKRzhDzFdzD0phfIH40D4dv7UTZfMM5/7cBn5xW45LtSn+31V/wapBFHmSotrvULLpEBtrstphSrNivQnX9WDpaYsb0v3ZPbd+IeXR9SoIpCQoecxPMMv2YpJolXIrBzWvpawQ/xnc6tsMbnFFgpo+5j1tP5O+NP8pM6JJnRvAzG/DPe78fzMe+jinfREFsmNtcKqE4VwhFAiijnABA5t/WHpFKCm8vCUkCH4jghxvJkcFDM03BG50fBkFb48LLbln3sVpdE2Psi8BE6gWLozjRJ5yszyfgJ6oDed4U+VTSd3rgaCuUJ0uJs2HHqfV3OZQo40ayWTHzYGzM1nc/5Vm7HHLRjBjw/i9c3TC1BJcRJ+1dVEmJyvq11RQ9dzR+p3cepKG8Nc9S+760IoAFK6EPvXGcVrSS8NWdJZYQbPmylRM+q7l5nwNODNehfM/TyRSDSWLmCI2uuOpUClPb9P0JLcd7h+g/YbCsUtz67NXx5xvD66h6OdvfqGYLOmJIfzUs/V9d2dx6O1DJOC4IfiJjslWg0G7RvUXeJczq5YcK56jkWdxf9KcvX/BLVhFQyfJDjLyZd6TiaRDfWc66Q8sUhyHsXmm7BXkSd9jdjmhAh1mqDAaSilJK1Ye1HcSa/sr6saawvPE8Oh7uPTiRVGeBzOFSWYP2qoLso/sTLyrfN/mYfAU7jILQeMCo1Dwbn8eRJMNAQ5cxU8O2S42scPpX
 qHz/OMgC
 mA+AzY9yM90yEb9+JjFeGgL0+GWV30zkSLiI+hAUjISAhiZX+QI/64E0kV9oWpS0OdGfSXsdV4oNY80AMkyBkFZDoAXp6S6z8/bcnslvbfsFjh35JHvFjHqkEJr9tEh1ysGcxQz/WtL5TJzYPKnqNxbBtnlgFa9uzudaoLmlICKHy3PjLbtEzgGcRUOC0kmTXVyHl3sgwDn20WCW5HaiTWn6EhMMh8tvlZNyV/ISp9ws3XB5rnonI5Ce3bEe/o9UoR4vKY0KmXONW08MMZw46TGEevThwZfH+p/ss+hptjG1EqADx48uWV/wka8eJWOc95vN+Uqz5JUpPenwou74uYZgKv3h4tBjOk3lA5bvvzDH2VhEFFmzQ5qMvm97v6b99KEw6VntW/OUHqLOJWUT8ObnBWV1L76snCDHa5JA+QiruLnWF7LRNrRKUJzltioCeFVADJFqbVnr2fnDtURFUNgSZjp5SsFgRxGOFe72OOKiz4TDuiKc3ROioymhurxun8ZyTzPA5UxW0BDyJQSuTxgOISyapCAr2N3RaPPBxq6C+2jcZeT4tNSIR6UoeUzCkiPrzIARNUfMILhmMRBnjqAMksg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 09:36:33 -1000 Tejun Heo <tj@kernel.org> wrote:

> On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> > test_memcg_sock() creates a pipe for each tcp_server child it starts,
> > through which the child reports whether it could set up its listening
> > socket. Two error paths jump to cleanup without closing that pipe:
> >
> > - if cg_run_nowait() fails, both ends of the pipe are leaked;
> > - if the report cannot be read, e.g. because the child exited or was
> >   killed before writing it, the read end is leaked.
> >
> > The leaked fds stay open until test_memcontrol exits.
> >
> > Close the remaining pipe ends on both error paths.
> >
> > Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
> 
> Andrew, as we recently had a conflict in this file between -mm and
> cgroup, do you want to take this one? It applies cleanly on mm-stable.

np.  I took this as an Acked-by ;)

