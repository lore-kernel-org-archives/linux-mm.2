Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F295606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=igTTFkGi
Received: by kanga.kvack.org (Postfix)
	id 0EBB96B05C0; Thu,  3 Dec 2026 23:46:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09BC16B05C1; Thu,  3 Dec 2026 23:46:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECDEA6B05C2; Thu,  3 Dec 2026 23:46:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C30DF6B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:46:40 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4DFDEA0255
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:46:40 +0000 (UTC)
X-FDA: 85505064960.28.BD46A5F
Received: from va-2-18.ptr.blmpb.com (va-2-18.ptr.blmpb.com [209.127.231.18])
	by imf21.hostedemail.com (Postfix) with ESMTP id 972EC1C0006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:46:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.s=s1 header.b=igTTFkGi;
	dmarc=pass (policy=quarantine) header.from=fygo.io;
	spf=pass (imf21.hostedemail.com: domain of colyli@fygo.io designates 209.127.231.18 as permitted sender) smtp.mailfrom=colyli@fygo.io
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796359598;
	b=Fvyf6u05/XQEC5zTqfllPMLjFxUgQSspQyPSKwMGpicVQ8FmkSOinNPlQS7rUpyFN+oZql
	fEibBqvkA3GGpZcAUq270dxC2a9Z6ZDJBsGHkqRe40GIuh90xLEzkUSyjU1i4l1EU58I4Y
	PfdMBiFeQ5Z6K5+sF+IB1x7RvADrlqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796359598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=27nzPceHJL00QVCp059CgSyMJ4yvMS15O2tgMia38H8=;
	b=pwVmuzupJ13Z2ovGf9cTjIlI9USkRvBFAoPLgYfPsiPFDAT2yKfaerybDHlXzjvVL3E5Ox
	uwXpHScP8RnrG/NXgiAWr5PGOZ9eXvMW0zYksZ46gSARiVfARFYeRBUYea+kWfJk4YoDT3
	KURwshrE22liyNHy2Ejk5C2P7Seili0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.s=s1 header.b=igTTFkGi;
	dmarc=pass (policy=quarantine) header.from=fygo.io;
	spf=pass (imf21.hostedemail.com: domain of colyli@fygo.io designates 209.127.231.18 as permitted sender) smtp.mailfrom=colyli@fygo.io
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796359589;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=27nzPceHJL00QVCp059CgSyMJ4yvMS15O2tgMia38H8=;
 b=igTTFkGiVNy/qP1xq+3sDXoeMw5kZTyuNOAcnpIJ1FDGLrG2ZYEvJ4KmyexRtTA1aWoqT9
 Da8BhiDi07MZbi+eNYUOsnesAS2kfzFcpgRTICzcl8ReHg1V5zPT6OUtmsdRrYKZHHrXak
 RBK0d4Pqed2/0TYPsF7HYZt8ChPLYg8hq0JpC5t0U/2K0MAxoj8kUiSvltF2yHndUnbSdY
 q/nXR24akBGt2V7n70VAqEjhOG2KQxMAOQ5B6BcNg4GwgyBn6ipLpiR6kGgPc0lfNZrZR6
 AEyqeoL9R5FKdPEvPCCh4VoGVdvqk3Ovags5x6LvVzt86Y9RbQQCDJSgduZN+A==
Content-Transfer-Encoding: 7bit
From: "Coly Li" <colyli@fygo.io>
X-Original-From: Coly Li <colyli@fygo.io>
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
Subject: Re: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing sequential_io
Date: Fri, 4 Dec 2026 12:46:23 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <179635128328.74470.8992894868872270442@163.com>
Content-Disposition: inline
To: "Pengpeng Hou" <hppiscas@163.com>
Message-Id: <axJFiukG45Rga_Hs@studio.local>
Received: from studio.local ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Fri, 04 Dec 2026 04:46:27 +0000
Cc: "Kees Cook" <kees@kernel.org>, "David Hildenbrand" <david@kernel.org>, 
	"Ingo Molnar" <mingo@redhat.com>, 
	"Peter Zijlstra" <peterz@infradead.org>, 
	"Juri Lelli" <juri.lelli@redhat.com>, 
	"Vincent Guittot" <vincent.guittot@linaro.org>, 
	"Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, 
	"Michal Hocko" <mhocko@suse.com>, 
	"Dietmar Eggemann" <dietmar.eggemann@arm.com>, 
	"Steven Rostedt" <rostedt@goodmis.org>, 
	"Ben Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, 
	"Valentin Schneider" <vschneid@redhat.com>, 
	"K Prateek Nayak" <kprateek.nayak@amd.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Kent Overstreet" <kent.overstreet@linux.dev>, 
	<linux-bcache@vger.kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b1245a4+52d5b3+kvack.org+colyli@fygo.io>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 972EC1C0006
X-Stat-Signature: eb4c1qoqoygdq9986qdd4pj1o3ema9z3
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MSGID_FROM_MTA_HEADER,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796359597-558871
X-HE-Meta: U2FsdGVkX1/J02lvNiN0kpX0aWd0W/KWtzK5ZZ5f1L3WAGHlUu40FtB32lTgDrosPcWwrech5b2dYDkAP9GgEm+mbBW1gPZZAMW6sV60W0Fm5pNp/xELpAXx1XTZl1sIk/bBManejvEgN0m5z8UvffpEVuGcrOjGqE8dsMEBwG9h2HKqs+Ca2uZmJzf9Q/+aMIfv7fDqNBtf/dYpvCePPbfKpPx6fBZileQFmwr50b9MVN2pGv7jTxUH7jR4+YMccupjn1Hf+KgFb1Q8puuGvQ3wNPjqyWCarZovHNYtAyT0bwYUngJ5jqc0mZsyDLQVPvmPdR+vtjcS6tDFub57FiSrccMuY/yL9hHXg1QsONoYC6TbTtvYRvgq/YRhEY9ClfqouSkMD+F+nHNIWZ34G41CS/bg8fiRX6s+EfGAoWMMOR/XMtvqqXcOv/WVIMlC2WV2dAEupnvjsfFaMDbO4lczsHSMkMaMdPh6Xo9J3HHwyLsehYXhlEGdpXCKoudgfISGXFV68KfMUctBjniUP1dqML22WwX2Y+M4sYTVt0y0dkUtn1zq6og7he8EhsOx9n4W38xWxRok2Hxz3ri/bqk7cvdlFGSj0LImissFaZ0f0FwxN0lRQIVz0kAE9InRLnRS8kNvOr7F11Opndxw2L7+dvq+8utgz4Vks4zqjYY3aLYPe+rEEwrEHBDLRXyuW7lN0IuTKnLF3j3SHZx2IyZaNpAnpMHa/lZIU3UTe2M20HB4d2zI2ZmfAs2a2Nfj3odfwHq+SMgY8NzMZ6zZzW6gt+QLR2MdLtqydUtUzXaXmieJWE4EEA94lNacEv3Vbv9zNU1fQ9Jm50fxM+n+uBPDl+2iNSQeGMXBn2uyp/GbZgdFEfeQ+Z1gaB0shT0tG3MMCTjWXfCBqT4CUY4qyKjGc8Vzyg3P5kOgxsTyogYYqk/wB2BdudjEEAJrcj9ShSRNpTsb52Y4VBnpxa2
 E/uaS8m9
 hWJBpAN1c4iLmOV7Ac2ebHW1nmNrEW0wqSY5ksIJLoajM8bzY+lVHqvT3yQHlbvxhe8VH5ePxGXMx/93gl0CEjyS+pcVXV6vrrEK0ZL4Y6PTPt4s1DF/rXcEEigrUmASZaWARDwHRv3Y/D6kgym5nkxDZNyGXI02Zb9EjLMNAbpltUMwp4Ggw+DQOM6MorbBp1QXTS5OsoGNjQ0iOC0O8JQTEjYxWsY8sY4ieP+PwJcTcvhi8lV54W20mxOOivPQasT0aBxw6v0GTQk7QGw33F9t4zecd6JDl5EY4vB4KmQFTzVvZlAPp5eMZQF/+P0bJ0KRMtezZ+TaVzqn8eXn5U5HXu8w1A+0BnaJKqm3LER2EuHYrXuwYrCGIG36mABxNPq95gTcUB09prm7QXsQl/waiRsnl7lTkOaLoZsb1CLY+vXbmuJV8j587y7k0HN4GF7v1SYBec3XFbpnqbni1/q7XZKtAUUa5DePa8L2s40krXTerDD2D0jVPhOJ0D1wEY57fr1jBc5Hf/JlakW6tva6YJ/J/5p3K1LLOcOA5SOxHR/y/iQYyMlE0KYM+vqJCxVvpYPHRD7jYApTSHcPSOXnru16sV6NBK/DBAZ+kBC+95pfbfC8XPx2VJIlelUVtNXQ2Ga0ZbIDHoJk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:28:03AM +0800, Pengpeng Hou wrote:
> When bcache is modular, fork copies the parent's sequential I/O counters
> but skips the code that resets them for the child. On a miss in the
> recent-I/O table, bcache folds the inherited count into the average
> before updating the current count. The average is used to decide whether
> to bypass the cache.
> 
> Reset both counters for modular bcache as well as for built-in bcache.
> Leave the bypass algorithm unchanged.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: cafe56359144 ("bcache: A block layer cache")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Acked-by: Coly Li <colyli@fygo.io>

Thanks.

Coly Li

> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built fork.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BCACHE=m). No
> runtime or hardware test was performed.
> 
>  kernel/fork.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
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
>  	p->sequential_io	= 0;
>  	p->sequential_io_avg	= 0;
>  #endif
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

