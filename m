Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF3CB606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=kq/2i5Ny
Received: by kanga.kvack.org (Postfix)
	id 9188A6B05B5; Fri,  4 Dec 2026 10:02:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CA4F6B05B7; Fri,  4 Dec 2026 10:02:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 806C16B05BC; Fri,  4 Dec 2026 10:02:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5821C6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:02:57 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CAFC51C3C61
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:02:56 +0000 (UTC)
X-FDA: 85506617952.19.EFBEA1A
Received: from relay.hostedemail.com (unirelay01 [10.200.18.64])
	by imf29.hostedemail.com (Postfix) with ESMTP id E747712001C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:02:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796396575;
	b=aFQfUTXHPDAefVTlniJjHfkoc0LxXeQkiDAZr3PIdknqFqtEh8N550nVGNzgQcQK0vJIbN
	EFSp4VAo4vsL6cHn5v2+le+sR0hglDcGBgwLHVS/gh/vpY/JelOJfmRggbusG7uGhBayXl
	QDTbpLW/5UgiBfo07WkWT8RqTQTg87g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796396575;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7jjHz2tlEZjJjOAA7TIJs6TOCy5e3qcalbmb6ByA5+M=;
	b=ns3SMEfM+2augFVy7CHXGbiFBbEscW5o5gvRvuYG0fWqkbRCinD8Ak5OlVP6Hw77YVf80e
	Zz474hhuNxUUPE6B/8fvhV9ohhjmD5+EFrfioH675WQSOIVMGOrt+7pWoQIbKF7cFt4mx3
	lEAu4fGakJMhoSKNZj1imr4qwuQUAxY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	none
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3DE1A1C3896;
	Fri,  4 Dec 2026 15:02:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id B1DDC1B;
	Fri,  4 Dec 2026 15:02:46 +0000 (UTC)
Date: Fri, 4 Dec 2026 10:02:45 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri
 Lelli <juri.lelli@redhat.com>, Vincent Guittot
 <vincent.guittot@linaro.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Coly Li <colyli@fygo.io>, Kent Overstreet
 <kent.overstreet@linux.dev>, linux-bcache@vger.kernel.org
Subject: Re: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing
 sequential_io
Message-ID: <20261204100245.32b842cb@gandalf.local.home>
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
References: <179635128328.74470.8992894868872270442@163.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19yUEXUkSvLyukhEJdGnj7BsqxvXTPi/Fk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=7jjHz2tlEZjJjOAA7TIJs6TOCy5e3qcalbmb6ByA5+M=; b=kq/2i5NyQuFr6CwrLjeLmoMnozZpBE3be/IStFFho+swruWinAGeyRqyFMOH+V+nU0ZJextv2TbIFFjn2lfKjRsBGec2ooKf5BCC9NlQpgdCJMCWADXDKBi3Tgn2OKc4HZBHQ5UZKKe4EhGNLdC/3fVLNBau1g9LEEbAb3U4s9I=
X-HE-Meta: U2FsdGVkX1/tGJzrLBbfy8DJ/5VpAY0WCRuva4UBE7yxtfYUeDWyyYk/6gT1x615tRYp/tGwLa3t5bzTNdMijrWnIjqNS/ILCn62fBNdmYc2UlElVkO3rzhlaS64gJ/gJgbho3gY2CsItr6wlktJf/A3ZkPMWtfx3J341zU6VJmqW091z/8PKJJ+lHBDHixd/95SNbTrhXTxRak+9Hh6o8AtFV5Bc3XTR6gceWM3A2POpo7xrEiwFx0Jh/LOJ4kR7hhh3zPyfn4f2BxmCtXzaCc7UOvZxMCyKyeh4z5PF4QFpARfWUtcqIKsoquDBgLe9F6Uuul3RQKRQmS3BaRPfbkuuVgQDfH7j/M9WOT6zd0u9foGWj06hw==
X-Rspamd-Server: rspam02
X-HE-Tag-Orig: 1796396566-992789
X-Rspamd-Queue-Id: E747712001C
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ny57w9emaacsxixnw5wi88n3n419oykk
X-HE-Tag: 1796396574-958475
X-HE-Meta: U2FsdGVkX1+lWR3eYZDFbHAfVaqRDDv6ZYwF3ge7n6qZ7GDklCNAAnNxccKNVoeI41isEJnLZHizKcAo+oJpDzLfxC7npIFx4doiwVJ0hLibk5WL784MQHVcJq0sfGeLbWWF1mehxgjHGFaKpCaUnvKRmvopLtwJwmuNpX7TNwdo62H+oDN+lgm0MTL/WFERXG6lobYDidPUEgEu/x+5XSQwraf/2h67ig2EwF3hqOrj5GI4SpPRklvcnGFAzCffjaghOnRGljeU0BPxdfzv48yu7eIPTZIBkEagRvazO5LGqP3XOmw5xZV2pwvs4HF6CRtiFzaiTFFNWnwuPPCTTyVz2AloqLIluG8yzja1ND9pBJ/lPM2TmIQ+iwm/CC0uXO/l6NfPsoX0wj/8Egq8OIU65WnkBRsGFgniKDPXC3HW/P9qW7GYjjH4kapk0/GbmedZRe+1DvCdhb4daykO6gqkICEiCM/JhLB1iPOIaFTw4D/8+sCkLI/GuFDi4iOE+8U8XLNn6AnYuZRkn9xxhoAQy4VOgFz6bAhra6YvxqF1P/7vBfDMakpilyy6QvEiI+Y0mClK0eToHmEtRCrXekgPE2KFMEIc+CkzEBFZuyIb+UPfJpReb0HiK4ZcjswiGeFWXQWQJTYQHTAY7RX+qiu8jP33M5COWwGg2k/mj+ulWIz0Wvs3WGV1vkvSla5fGI2VSpSPM2kNHz68OuS0BBEa9bsZGYgL6dtpvAM6bmvAtmeFJhpbLOE09gbewYP0btQUxWFX2qGKzyltCWtjYN9z0JEFP9R733Axcs2/tLRAOp6nFbXYqZAYQ0OF872gJRwRWlAdH9v1i5PHGlcnzh9D4zhBVQEh99ME1GguHhS0XZOaJNPjnjLbPwij+gkpXG/uJsHAEHxQrR0DQA26drk9g9y6IXzOtHzrT++nWQ3QVG+j6pXPrKdfqNcfFUn9bJyE3npWMrMKMam2SPO
 xEXfPNxh
 NxMP386AAg6B6pg2nxtvhovA1mp0OQQ05hlRnnBoyU+47e9DzCpaXGxqwT12a4xaNr/HfGO/C7H/bcR/2ORND8bRs4jQ0SQeqmlBlFhTv4VQt6HyZhnVb5zvJkgdhkaqyoVe3J/aiKiPcM+hrg8fJv2qfF9X+TH10gDcazC65f75+8+jXsefB49O2kg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 10:28:03 +0800
Pengpeng Hou <hppiscas@163.com> wrote:

> diff --git a/kernel/fork.c b/kernel/fork.c
> index d55a7d21a8fb23b908466b0024aab3f917a6eb7b..cefb6e97b83a4bd9b2f5c94c46e31b5b57d5cebc 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
>  	p->blocked_on = NULL; /* not blocked yet */
>  	p->blocked_donor = NULL; /* nobody is boosting p yet */
>  
> -#ifdef CONFIG_BCACHE
> +#if IS_ENABLED(CONFIG_BCACHE)

I would feel more comfortable with using the same line that is in sched.h
here. Either change sched.h to be IS_ENABLED() or use what's in sched.h.

>  	p->sequential_io	= 0;
>  	p->sequential_io_avg	= 0;
>  #endif
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

In sched.h we have:

#if defined(CONFIG_BCACHE) || defined(CONFIG_BCACHE_MODULE)
        unsigned int                    sequential_io;
        unsigned int                    sequential_io_avg;
#endif

-- Steve

