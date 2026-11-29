Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19B35606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xsOXg1z9
Received: by kanga.kvack.org (Postfix)
	id 23B7D6B05B0; Sat, 28 Nov 2026 23:20:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1ECCF6B05B1; Sat, 28 Nov 2026 23:20:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 102DA6B05B2; Sat, 28 Nov 2026 23:20:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E57286B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:20:15 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6FC81A8000
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:20:15 +0000 (UTC)
X-FDA: 85486854390.30.764F52B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 9720A40004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:20:13 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xsOXg1z9;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795926013;
	b=viXt1H4fanM+iIaqrYREzn2La9TNSmvqLLxjyFplEEeC2xfaXkX6STnh1NsGYccD1rPxgX
	ZTJUYiRGtzG4yHt0hqVFb0PrGMGheRGGDW8iz3kN3YKuS+UtdHV1K0pKirfkzrUHe+nwwH
	/KX0DSj76c7zsbla7H6rNVQ83RsI8M4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795926013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gou8A6ar3VA4AsCPHRAJ5DpJhoXuYzrCKCuvGegg+bY=;
	b=fwIGVglTyLqkknoTuHdXwkrWac3E6AdVcnYrS4zgvJqw/c5TXWRGHGx6Nm/ATHgm5VQ2uO
	xvoumyUVRJ7mYTCZ8qfy3LikWW2T+GIX0canPIAX6C8XwduvlyYowrO7Q7joie42/IZtz9
	R+VjAYrvN9p1g9VEnkuilS5ANhAl1+0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xsOXg1z9;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0FCC408FC;
	Sun, 29 Nov 2026 04:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9112E1F000C1;
	Sun, 29 Nov 2026 04:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795926011;
	bh=Gou8A6ar3VA4AsCPHRAJ5DpJhoXuYzrCKCuvGegg+bY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=xsOXg1z9psBum7nbqMnTuk4k5tm/F+UcI9M/RcwNCTHjkaDz8ZrBUywjVexn6viVs
	 Rx0Onds1gUdG+xFWrPHtTouqUoK4Dy9493177i3qr1JhpIH389jqC9x4kEr6bwLijq
	 qJ751RDDiOI+BJnZ8WnThz9p1o+CNt4r7PuxH/lw=
Date: Sat, 28 Nov 2026 20:20:10 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, Rasmus Villemoes
 <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, Gregory
 Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Joshua Hahn
 <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, Ying Huang
 <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, Oscar
 Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui
 Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens
 Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, Mel Gorman
 <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 "Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen
 <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, Linus
 Torvalds <torvalds@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Suren
 Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei
 Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, Yury Norov
 <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-Id: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
In-Reply-To: <awuVms9ASXmn3Get@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
	<20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
	<awuVms9ASXmn3Get@yury>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 4igsgagq71qfc7httfmuq3f5qscf499x
X-Rspamd-Queue-Id: 9720A40004
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795926013-139010
X-HE-Meta: U2FsdGVkX1+ckv3Vq0ZNBn+JLHMFcVXzZHQCm3up5C9M934WkhFVnCSUsCurNrwQQHdTRe8eGZ37PmMFSDOsfPkm/JFrphxMia0/bPMg5uzCQI7jdeofh3UP3MA0k3mk8qUAzrCqsPHE3IeTW+0en/eeKTboB15ryVBbCRJZrabHZoaJgsd1vQslhAOoClmb9bgIQdHXETQv2HbB3TBGYntm/SGErrWwCo88XEjshuC21ugqTLNTDNw84fIw/zPTeh24XvhqnjqnzVyuBLP3UWxN5k2+KUH/2oGWlIyhDg1VeqACUmRVvG9DekXwiUSdHentJ1cJGwsr7iq5/o/9LfTKkh6nWWvsrisCtk4aN8lrpReJZ+vRbAfA0BK7B2fgCEDU5UnnYmeRTWkO+0pgeW3RIbT2QzadtAij2Dj44ExHkmNLEGnPQq0z6mDluP9x8zv1t/KrKxWza7yRtGASlumV49HOsiFzfxHKFQnbiIVc+/pONSD7I0XSz5YSR7VJ4uc42gMu7qipaeuTG5ojmyt219Whb61j6JKY1vHyKOLRs4q2P1ffvzUkQefmMJUG7piOs8fHu+9KQqVlW8ZO9d8MX5/Iot8ARKpogIZIhPfWUPz/8LQF8Ji27PA5UukbBjsxBCiYYNLkyQK3sU8iCXlQWBodMLiIggSOnzWIRM03v32LQofyPYDx52OS4ufUMI/RZNdtUk1CUYVWpN2QAfw2syaL+sTpuIAtTNxO4C/dqi4nkZzi7mcp8cDNO7m+FZyNrVEJPZlaKq2eq5YeAjXVu2cVUGYcNDaP+grNojQ2oRs2TGBwjDbULlYsYwI2zXd9Vh3xtEEGntPg0fVG+7gXTkecozctD0SK4LZ8pVR2jk+sw8+ebh9lz4b+hN8rj5xch3iP21NY8HsL0MEMD92OAM/xrccvbtlERuAYhdRb663v0V4SeZZ11H5L2Tc33QYJ1qTRM8Vb/hEmRfZ
 WuxIY4KC
 i1EASoFsTsrDqb//yAdCzaH1lfceHHEgPV4nUp4s8SV/sWnVbJnxTf/YOYiKcgLtaVYOj1tec3esvaY00TsjMPZAg4faafmiwePHHGm5YsJzhd0zhbmONLbLsNxC8g2fE6nQXFpffg5Qur6AFGl9IlnKP5xiLAqBH448oqWb13ZRnSZ10UmEil7QcZqgGp/bcgCdN4lZ3LmbQ48mBI1lVGw55daySz6/86dyQcKK2+X1GunM3RcUBGMabiXkZ4vxHRFy6+E9cbCJrwaaj44g2TNE/GgyYO6HWPMl6jk1AJHbqaf9Z5PihoZGWu6Z3Y6A7yHHBcQ9yEz6yzvS2DxHSEItjBNFPHJOOlQz/B4Sob20IXy+ScHJXYqKVrAoVPSXY/V8SMpoTINEPsI5t057mEzHQzDM1TmR0DwDagzBeOnmsTMP+Bqu07w8NQ6xKmd82vwNPkhjHiWEZma8f8GSZTt1p4ttsB9mBMLU5Fg/ewEgxeg678+zVwbgcZIrm1lI3VgLHlqwmAeyIeUkLp5dPjRU4b9oKJttJ3ydeJ5jtGYRtnjAGQxX30/CU+DZP0l1GT3XG1/JmXdBDL/k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 22:01:46 -0500 Yury Norov <ynorov@nvidia.com> wrote:

> I would suggest another experiment. Let's on the system boot print a
> message like:
> 
>     The kernel is configured to support for up to 1024 NUMA nodes, while
>     the actual number of nodes on this system is 2. This leaves 99.8% of
>     the allocated resources unused. Please consider reconfiguring.
> 
> We can show it, say, at 90% rate or higher, and wait until this will start
> showing up in the people's boot logs. :)

I love it - you're a troll after my own heart.

I guess we could try it as a standalone thing with lots of convincing
justifications.  Are you able to estimate the cost of these wasted
resources?

otoh, I'm sure our downstream have considered all this and have good
reasons for these configurations so we should find out what those
reasons are before adding shouty things to dmesg,


ditto NR_CPUS?

Who                         NR_CPUS
Mainline default                  64
RHEL                           8192
SUSE                           8192
Oracle UEK                     8192
Ubuntu                         8192
Debian                         8192
Fedora                         8192
AWS (Amazon Linux)             8192
Google (COS)                    512
Microsoft (Azure Linux)        8192
Meta                        unknown
Tencent (CubeSandbox)           128

Seems that as long as the machine gets nr_cpu_ids reasonably correct,
the main cost here is one bit/cpu in the task_struct: 1k.  Which is not
insignificant.


