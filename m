Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D63D606A330
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I7zz0K93
Received: by kanga.kvack.org (Postfix)
	id EEC146B05B2; Sun,  6 Dec 2026 17:22:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9CF06B05B3; Sun,  6 Dec 2026 17:22:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB29B6B05B4; Sun,  6 Dec 2026 17:22:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AF51D6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:22:40 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 24A461C42A5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:22:40 +0000 (UTC)
X-FDA: 85514983680.20.0013EAB
Received: from mta1.migadu.com (out-17.mta1.migadu.com [95.215.58.17])
	by imf28.hostedemail.com (Postfix) with ESMTP id 077C1C0009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:22:37 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=I7zz0K93;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.17 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796595758;
	b=a6vMWUul1+yQu4noVyMpKdALNZZJ+4ORnlFWBglBtaJRGiJoXs2MCc0sgBAM+cCeVONniJ
	UeX4n0B7MmrnFLtuV/Rav2voaiJhS3KzTuGSonZadSizNULW1AO6mkbHVVkhO8H3ZG/l2m
	ibzxGVcm207eB2OBWQIadGQtY2b5E/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796595758;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kr4Iaj6fhf8v/iTqZEf5zgy0YauKHYdlHuBnJ8+s4X4=;
	b=bVJhAlZj6n8Nz12JT4hLvlYhBvQvT/VrPAZn4fMR+Oe/Ygj1bsTj+58kBkLnYJAIZLPw91
	U2y9Aq/b41qm1ofukoQEnE49prwAMQTSc++E8P/uOK4mXI7LwhINSJ3IVAjcSbD86tn0vj
	oaD461DOeMHCbBz/RaPTcly7TN8IGzA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=I7zz0K93;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.17 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1oqy1rBQ0CP3/Emq3ODMjon0Tz+IzbKcNmGBEeJq3vM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796595756; v=1; x=1797200556;
 b=I7zz0K93RZEzMMsoDNWZhNIext574sLN9E3+5pTRzaZHWH2WK3PqwViucWZYG8AZ3J2w5iqZ
 gcohkH8si01xnCVPv6kZ+c07IGQO63aIqHKssHf69j7b7OJYiRGkkHcR4aluWFbrAa538q4Vy9X
 tAkSZ+Dn6NfufjU56V2HxuBk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e0a9cfb183a1331d;
	Sun, 06 Dec 2026 22:22:36 +0000
X-Mizu-Trace-ID: e0a9cfb183a1331d
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:22:35 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 02/12] cgroup: kill a child forked while cgroup.kill
 runs
Message-ID: <axXfOVnjZMvCOqEH@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-3-shakeel.butt@linux.dev>
 <1ad048b68bbbc3d89b6cc388190e2ed3@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1ad048b68bbbc3d89b6cc388190e2ed3@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 077C1C0009
X-Rspamd-Server: rspam03
X-Stat-Signature: 5c4n7szk6j7brxuuqxhwcrr9nd1mwb5n
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796595757-160200
X-HE-Meta: U2FsdGVkX1+3lqKVAThpsQogM86edkvWDnsMxU1+v7MnUAbcqSwWtWY7LTtDIwo2eoELATQCg3ikolFamwvqszEypevJJUN9bFYnf8Wd4GFtHMcuP5shwqvEZ+Ahk0iI/HtjlvN2AtX6wEPtywX0FeN0aEeOcJ6e2ILSOIsZklV5J9jxcEj5MsxPm8lps/dcnJ+M6aEFDFGVTehcvGY6C9SfKy2RzPMDxmI7zfwYbsYpY5pJWl+UqtKpPBefLwLCcfuoloD5KaSyZZVc845nFlVADU1tAnx3E+tv/9WO7LeZLLczxpds6GJPxougdVNOCalENuzYXY+DpbBrPWton26v26JIyyPe6DOFsXn/63ftw4ZaDkRIQyRfJ5BoV/RukTAbM4tEp1tMeY2fZoyIu7ttUv9j8B3Z0N7EZ7CW/ANb1el+yvIWxvrpf5vkOuxXWNyDK7f3ztEzm65fa8ypbhJxd0fVWuliiaI8hABT866mfnYBj1HW4ewWufXdwrT04z3EGwDV2gqU3xkkEQSCqcT2Tbpg/eWh+Yyup8G82+BdD1UMhsIEsHjkaIB+BUosPlB0SnL/qMmhCMdBJhxIjPbbpoJ+xbWLA20ynl72wEzgSkKkZWtX+HHqRH/gNo7Y7wsE1b8wdH54HbVQpELXeGBF3nia4g7/koCEA98cO9FH+uMmflAGWBRvkAC8rTWCSm5+M1Hytv0Movm9aQ//R1FioEpJiutypkKJjfxjER5B1slktRdTH5nIvwRWTnVjfZMMI+GjIoQWr3F4t9OW1XOnLm7Ptn7WSsoGozYK61JQfVsjCALUnIPh/XjlfFrjuTnYei21gdrYO3PiuUT0o650qAYrF6AOv3+RaBgvUmZ5E5hbfgdnDmtMPRXz5cxnn32GS3gx92IUk+yGktaf6kQuihXEd5DoXXXOAI24ncqC5GChA3fzPjQbTpaTAZ1K2nBRV0dkhU6tsawrpI+
 2TEH8Yvl
 kX/gCu/5cb394X0sR0+70oA7QvyzB0k1xqjkZy7ZM5Jx5uJTJpOG3+dHuKqXx9j9h3Sf4YdHh27au+CX7/QGOXKH7hgqqWKYU2AbFjsvLB9JUKUnz2buSCCVCFiieCtxDCuxq5SxI2jayb3MhJ13KZX8usySzMr9HMSsixjYt0yAL+krkBtzisweZb4xmHbc+yzzaidaxYxf43zu5o+Vals5mitl243YrWIAxG7UThfcr0rAyde1Is59Ut9PoO4MKFI5Se2xbJLfU8/PD/lUMEBYXJ4iKrUnBd960vgJezLHkNDNztOzmhu4+J+Wxs5MyOc2fubS8ysZCmm9f1+bBbLvbylQtR8GzvZBeEIsS0+3m8NcxLPuzbrHis9RJXeeU64pT0iklF9C2OcMVIakOnvh8T+W7VEiGpX7h2R6Y1K9fCKQwM6KUW5XcoqDyHEmPGjPA1JgCWKaiuGhZzcbACZsK00+qOxUYZWpcu6E+s9W+3tk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 04:44:21AM -1000, Tejun Heo wrote:
> Hello,
> 
> On Fri, Dec 04, 2026 at 10:40:31AM -0800, Shakeel Butt wrote:
> ...
> > @@ -7208,7 +7220,8 @@ void cgroup_post_fork(struct task_struct *child,
> >  		 * child down right after we finished preparing it for
> >  		 * userspace.
> >  		 */
> > -		kill = kargs->kill_seq != cgrp_kill_seq;
> > +		kill = kargs->kill_seq != cgrp_kill_seq ||
> > +		       (kargs->kill_seq & 1);
> 
> Odd while the walk is in progress and a reader that fails if it was odd
> or changed is a seqcount. Can this use one instead of open coding it?
> Something like:
> 
> 	/* __cgroup_kill() */
> 	raw_write_seqcount_begin(&cgrp->kill_seq);
> 	/* walk the tasks */
> 	raw_write_seqcount_end(&cgrp->kill_seq);
> 
> 	/* cgroup_css_set_fork() */
> 	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
> 
> 	/* cgroup_post_fork() */
> 	kill = read_seqcount_retry(&cgrp->kill_seq, kargs->kill_seq);
> 

Thanks for taking a look. Will switch to seqcount in next version. I will wait
for your take on remaining fixes before sending out the next version.

Shakeel

