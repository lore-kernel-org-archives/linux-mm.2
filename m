Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 629DC606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IPcl3hLg
Received: by kanga.kvack.org (Postfix)
	id 6CA5F6B00EF; Thu,  3 Dec 2026 21:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67DD96B05B1; Thu,  3 Dec 2026 21:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 592E36B05B8; Thu,  3 Dec 2026 21:53:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7A1C16B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:53:26 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A9AF3C021B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:53:25 +0000 (UTC)
X-FDA: 85504779570.04.8E0C797
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf09.hostedemail.com (Postfix) with ESMTP id DB2F7140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:53:23 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=IPcl3hLg;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796352804;
	b=k02xjaJG6Q0SUAIozTKtog1C5I8ELWDctWBLeAiyn86OZ2ntsNkekkKIpxy51cDvc3mdbX
	9wvEBM+WvgBvYVAfzNpojZF01wTE90Skf+guFq8K4uLEvYhKVLpVd1AyF2I0oaZvuAJElH
	oRR9aQQ40eZVRcbmg1y43FfRB+PX78E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796352804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wW3U/kpH0y+9MlgSOlvK1vE2P6HJpRpWkjDOXR/0uxQ=;
	b=1QBVU2ZTUigfGaViyWJdSYnSd+Iv55cOJU8mLJBDyKNNc0uIB9XBLC1Hs5e6eYx3Pguf6m
	XxeJRxQtUzcA4WPwTaCXaZVGLgtBbqzcPZvhFupTfFmGu2r3XtRsTqR/02JmSfhz+CWn7p
	PEJWUZN60WklGk97+yJdLMhuJFz6UyY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=IPcl3hLg;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=wW3U/kpH0y+9MlgSOlvK1vE2P6HJpRpWkjDOXR/0uxQ=; b=IPcl3hLgo5Tojp3yJ/NGU4YNNv
	pwXAjDLeoq/CV15idnGD6H5yVd6FNIhZNLLhcaC775XJJqVKf/cM0faNxpYnTsY7C36nn2xTxEqG5
	5SRQnbroWujvDiYHzVn+PfYk22TD0lmmscOAkKTY8q4zLQXqHEXDW0PtqLQy86Drsp696Ywuwm2Yj
	4dtrFixE/hu9F1aGwm4ysEyOx+KnnJ2wVw8vZhtTSyb1wa3cB6JPYncFo1vHWro5vKMv2kVMrH4d2
	Fm8cHPzb56xWFhPjtpVaGqbFb8JCIGinAAqCiLKAVKChRJq3+oyvJ2yE9S6kEhZCmtzBmlJexwfS1
	NApLyA+A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJQ6-0000000GSkP-2RIm;
	Fri, 04 Dec 2026 02:53:12 +0000
Date: Thu, 3 Dec 2026 21:53:07 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Coly Li <colyli@fygo.io>, 
	Kent Overstreet <kent.overstreet@linux.dev>, linux-bcache@vger.kernel.org
Subject: Re: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing
 sequential_io
Message-ID: <ktchozzy4adew3ru6yget52esvnq5itdajpeovikqmfhhxwvu4@hakpkzmvfm4w>
References: <179635128328.74470.8992894868872270442@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
X-Stat-Signature: s4df5puqu45k181tf1837uyajb9z4byf
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DB2F7140003
X-HE-Tag: 1796352803-787050
X-HE-Meta: U2FsdGVkX1+o2eBBKOVScXSp0GRCosvBetsxZwFe8/qIofzzfOapFrQHwZ706TAEh5E2X+15lI6sdg9ffOzZqa8yeV3SctkMMIdjupvY0yL12QUyvktkakfOoRbaCKfC1ABPx4A+qLzOACePyleqdZbM+pIZm/wvM0ogy3AgQ/LfhowB4rjFu8dHXdiyepK7zL8x3hpcjx4/CACrr0/t6IU1+mFjTqw7lUNd4urESakYhyZWkro8bu/7+YsbLKhCGS4S9LeO+e6XPCpPbGYEOMMt07imT/6d+5Ieo1F8qoXlN/7pi/o/iPyk9ixX0NDG4iU1XMWzhThaPggKplwv/OXhEMHFyITDp+996ThjbOkeEp809inqEGNVyVFkpqCyoVyNyFX/5jnNdfAArpDoID3upv6nmh3eZZxE//fRcQI6n8T3jyItxtm2Th5/NnJkyP5MeNS7ozZhM78/dwFVVrN7pHK7fxX8rJZDgFemCNRwWRdG8Fhu0uk7hH21L2CbMnpcGbs2ZD/oKJKAFB5A6zLBtiSD+nWctb/L6u9ULZQjO8TrFG7xsejvLJ+btspkXpL9XnC5tIFvcHv1ym9RBxiD2alWpf+/+Qn4gcTtz8Zess0Lx1cYJFTaVtDucW/3q3FDf3t3EF+l3lSsoj5w8X9SSP+uY05wuwZtjCvXUUsxTQ42b8PlV5ENHACoTDTrNpj3OESegbE1dbgODB49rSp2KLCHopO0uYbzKbUXAZOhrjZomyRsVrvbC3BhhUKBMq7DR2p5hJKlCAGlqfu83ENo0NrOBjSX81FZxwzzE1brYSjMO58cbEpAfMRj1c59pXJ9nqmADDRQYEQtjiD4WlBk+7rX9PV1mRf991lHsrCkAgkVApjzdqOsNdZwOfonlc2U8f/SIgYR1SnH7yD7Qvxm4JYUXZAvxF0+15wNzzhFFYH0/4tG2H1FNaxMkrjQh+yPrbxb5FDWEPxU0vN
 IxwaG01w
 moAIZic0VyvXHW0RbTwFK/2Uw+SOOJ286czD12QeF2AW5VWoIPm9E0+MzdSytXnsRhAb9msa2lo6zc5O+kOZIIj61nXpV3gnVLnEQObYs0YvKlRyrphFclj7VCm3vuldD/UCOeb4gKeTSpemVMqGe90TFTlIx6MSebjn8sK8332XCstHSt9+5SwKep9kyjNIFLgJvAHd5udiIjv4I9E4QUfPNx7wKp0f+LJSoSp4wt8k2IzNSMMZMkkdv/AbtwP0+X7ux4EjT+p6Xk5rZOjW5Ik8Nx9HczV4LS4/mk/6qvmC+bGkvXcbgqEowNdWokxyRxaVGOBs/7LC/VXkifUiswVUWZVIb1PRgxsbyST62ellzcdZ4Rnm4t8XmcDG1ac34hphSWn+KT2NcCDsdxqe9sBdicQhG4gVPUZ6rixd50Hr+gX+bNzf2XSk5awsUqZWfTZTbCbgq8Kw0E9OtHEc9Qv/bYB7vDswC6sHFiNyjd4zpK4FrtNtrXzga/coReEgMDr6WQlRtGPJDOrhmROZq6eRrUdz0h8FCUKNOEWP2pOli5KQzOWfm22DLOnaqgnWRACS8xzpHKgG1qqSLXcn/0jnWkJqZ8JKDFkFAktmyLv9xwYjVgMsHV4YZf08C01yvMaiQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/04 10:28AM, Pengpeng Hou wrote:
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

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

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
> 

