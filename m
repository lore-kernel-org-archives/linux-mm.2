Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87F02606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MEESLDzu
Received: by kanga.kvack.org (Postfix)
	id 942E36B05DA; Fri, 11 Dec 2026 11:04:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91AD06B05DB; Fri, 11 Dec 2026 11:04:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 857A86B05DC; Fri, 11 Dec 2026 11:04:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5B44E6B05DA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:04:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E9E1FC0A9C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:04:25 +0000 (UTC)
X-FDA: 85532174490.30.1D3EAD1
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf24.hostedemail.com (Postfix) with ESMTP id DB6BA180010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:04:23 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=MEESLDzu;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf24.hostedemail.com: domain of BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005064;
	b=jokxfN/c7fodtNef8/4TCH9OK+jk2EAqnx7VhqUae5kKNlwYU7jKMtjxAQPgKy4+FOTgng
	5SDDz5+wXQ0147u9em6SkFJYksx9T8s2E+z4BngtNx+PXChCcCONHFLejdISf4+MCStU5a
	SWQRaLosEWCNGIj+NpX8ON4samgbnYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005064;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EFuHLE2f/ph70AD/RUFE5uQDAUUXrwxWptM5rMk9oWg=;
	b=j0E1oS/rKToIGFjkihYa8L14hr/7PFC6IxWu/TMb1jbDtLWt/VdH7JPMALmcKnzLYDbSlD
	Fk+wJVupf/EIhjiEMU13hOL3EFJxYgHbQlT5pxg+bqmsJ1NfgWK84g+BYLX0yIxTLSlq7Y
	r242zAoNVcey+W5PP0HNfl2MvB3HLBs=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=MEESLDzu;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf24.hostedemail.com: domain of BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+929c23150a642d01eefd+8510+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=EFuHLE2f/ph70AD/RUFE5uQDAUUXrwxWptM5rMk9oWg=; b=MEESLDzuJfj2iqFxcDhY0skxIJ
	kieTPtioF1CQUhGoMhcFuBeFA+Uu8dkGM9j+qxhquLPS3L71x9aKfY06Lu8iTepdedqC9UNkBOCic
	+jwy57dNkIg37+qhtdcw0F/68A35pjOf4QoRhFOtf1vSewvOeo79WN3rtZSeFbX6Dkh24fOTHXHQ6
	OHGAzfTgBacHxtR/9Z3gLURm6+bSUzTRQw0q/c4QvkSe5q0WMej1zg5BerKFcb5Ro2FnP9Iy2/37y
	1ufaML97zy/SnAofXqxH8jzBDcYX0qFg66S2ZMWYmFKk8xEnACL+gOk1fa2GRd6CrJxpz6HHJY36z
	wEvkI8tg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc36X-00000001Fi7-16xp;
	Fri, 11 Dec 2026 16:04:17 +0000
Date: Fri, 11 Dec 2026 08:04:17 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	linux-bcache@vger.kernel.org, linux-block@vger.kernel.org
Subject: Re: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing
 sequential_io
Message-ID: <axwfAVYd3DMM483Z@infradead.org>
References: <179635128328.74470.8992894868872270442@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DB6BA180010
X-Stat-Signature: 8hzr3ni434a7ja61z4uw58x8i4fhkez6
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797005063-465785
X-HE-Meta: U2FsdGVkX1+e1qHOEKQulNdBLNIKRlIwpIb7W9A2moeckezASjwq1xC22u7p6jfCupIrJLhgNc3CEoDz6qRQBmjH0pIUMnBnvII+rXXLRRYrPimr9wjdq6EhFOggO/n5LwcYkJ1qPSwHL+UZXec1yviodb81gnhH/wujWZds/746afcLaEVG+WVjBlQzwxLYlyW2rtd1kM/7rwoDYvMLDBKg3/MMXsnWr/275PJF3BwerVs+u6nUy5Gnu04CsCWGFajUkE5m+K38WQP3HrVLjdoMMYNxSHE+iEzFYXVIxwzD6/tBjM85KRS+t/TPfVBXCfbaFsuEa/ExsFNJyeoYk2vjc7SJNASgqaYLQ35Fjcp/xZFqnv+n6OanfHJrzjZLoqNShMEE3JYsoQhSg2TEIHFrOLszyukSM6YHtoxmAprPzMnqrL1XH4WVXu09UNZNSDhvlMXexwkcVg5AeMnclVN9Heo4l/Oqh9w1FES8SF0BbIYK6kFlVgeRKdbrPnEcu1wobmNpS6XbIxLj9+3mxOpKnQRc6I/Kgf4rIelmDqvwAZpbAk3VedUciVH8bVipSHfvzNfU/WdeYosVNHe66BaLLrEWa3z8pUYpmA4BwAzb4FufBn0ZZkmtRn7Dlr2ZrX2xV3tkTpDSVTAIy2WVrYN+bvOg1S7wBhIyIwjT72qnWxzxo1Pbq/sOlvLwjqSgdING1DIR0vEi7ub3Lm6bPQ1BG3w+jTsSeNrNmjMEY9LttdbEYUKigKb4WpRhOq17awqI1MMir1Kk2hYby4VYrh7RTSWHHErMNuc9K4KbKu44DLBkd54ffHU2TIwR1VmP/sjCivRAZi5uz288w3QcQCqeK3XI/sw25366EKsiPVApIhBLT+p5EqKVVBKMtFeouCwtry6kcV3FoBWLEq/qHzTJaacdeyKfFDdSkJsY0ZhwpVxxXfu3aI2KqgNJPOmgiAnIzx1Zc02QO6Ldo8f
 QiXw66g5
 G1Om44OeY3sMZzoS01YSo2kwSwe49tcoyYIW/tOM5Yq7DiD6qKwZf6xhkIiHdH5y3oFnuaO08CnPi/9Ls6wWQMNScoTmUgdjbqe8O5ctAI0OuVhydy+hGvpSSz5nZA8N8VOMtd5ctC/COlyB0Gs6+uMPjaQULXuhdFku+AhpVi3vzVONOd9MI5DAk5R212UmxUwmt5A/VG25poKuaO5FR3qwAQlQzmm8eGOX/vJPUR4jaiQHVYUAODkWG7gkJcHFwdSMH+M3XAQUr46UgrX9Ck/lExUl89OIO2fcmfsTJJsJbQ2IJayqmT++yW5/E5v4Mu8Xm6k/VQap0XpXcnl4CVJglynuPouzh8vUbgHnGiw0Icvvtin92+u5oSKtBPA0Swi/ptOrKkC2pM1bdzcHW0rRm7i44Q86OrlG8gweP60B1Jx7L34kZNHDQmVBQCxZD71D0zkpsepmXcul1gjrzSl4IMD8zjJjkN4gv6/krd2LnqJVILJKWGvu9RpTYclTFR+G/PE5EMQU+xjLCuVSMNtzYF08xlrdlE8c2p72ZeUo1xqToQFCzTm69nPdV7SkOrAT8lP9QFeYzKW+TYTtZIjCLWqGvzQ64jn9TbidkMB+HaY7VA4fwoIGMGcZqA1H58+hH9iQ0iSTIpPa2HqStL8awoHYLsNdK6T0FuGJIrhYnYIB5ytdhtg7EYDy5Ykbh0k+ar4AfqOL3p42H7+rXGt23ISqEglx0j7M9w7t2SRIy+F5Nqgnee5vJDCd9evvtPpCHsBMplmwwaq2M88ihG9RzBn5pFyQVKLeA6JLE6dPrFhiRaiWPRApK7Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:28:03AM +0800, Pengpeng Hou wrote:
> @@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
>  	p->blocked_on = NULL; /* not blocked yet */
>  	p->blocked_donor = NULL; /* nobody is boosting p yet */
>  
> -#ifdef CONFIG_BCACHE
> +#if IS_ENABLED(CONFIG_BCACHE)
>  	p->sequential_io	= 0;
>  	p->sequential_io_avg	= 0;
>  #endif

The real problem is the existence of these fields.  As seen by the
module-aware ifdef they are for a specific driver, and actually rather
broken, as they are used the calculate the I/O sequentiality, which is
always bound to a specific device and just a task - task can and often
do drive I/O to lots of different devices.

So the proper, although much more invasive, fix is to have a
[per-device, per-task] object to track this which would then need a
LRU infrastructure to time it out, etc.

Or just rip it out and see if the functionality is needed badly enough
that someone implements the above.


