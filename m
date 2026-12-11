Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A67606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uziN462L
Received: by kanga.kvack.org (Postfix)
	id BBB896B05B5; Fri, 11 Dec 2026 15:10:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B92A76B05B7; Fri, 11 Dec 2026 15:10:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A80FB6B05B8; Fri, 11 Dec 2026 15:10:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7BCFF6B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:10:28 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CE9EBA0BDC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:10:27 +0000 (UTC)
X-FDA: 85532794494.11.8FC1B13
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf04.hostedemail.com (Postfix) with ESMTP id E5B2140011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:10:25 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=uziN462L;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797019826;
	b=0LxV6c8/sPz0MWYHkaamQIagkySgZFF1gwPPTjrbdf499nihjWfRl4COzweytkv9yyQYgb
	KIc8Jj5vT+eoCwx4QgwLZML/jIfmIWkui63/UfRqSttYY7xM8pMubltmA+KotEE3kTxlEn
	krCGU9zYkip1BGy17wmjGx2BMLUcmT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797019826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hwoLTWWFPSEGtQJ4lANJOPBYIinDEVb83tvMhbVPW+U=;
	b=J2qjiMaq6oOVT7lo/txOwiLtrGkzCjOLu0uejKAvXKiBP7jOxx2uMG5GpMCpLOJi/KITPK
	54nYbMhgUOUahn2MVay3X8xe477ZHhDJz1mOFrRTOa+frKka4RY/FmpNBIZdEhVXQQ3CGO
	PaLRZ4pflaYdDPeq8YbsVcvUyqiPWCQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=uziN462L;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hwoLTWWFPSEGtQJ4lANJOPBYIinDEVb83tvMhbVPW+U=; b=uziN462LwJIPTyZuZcnxF2c2+f
	d8xBpxsTn2Gb4iM4KCsoDYytmZ/aJiOZmSe/enZs/dJmEhm8C4yR4iLddtEDr+87MCKXxejWL0b+B
	TAmVjbVskpi7CO6AzxVoqXvggSZOPoS44F9lus6pC8g/nURQVMPnVXFwiGSzb2klJM8CW58TdJSrH
	yKRliD5DGB4IRf7umSZ8AXQTBeWMMZWjXwZjjY7yzuohUlUmceesRIRWibzqC4gc48YZASMbbmaoG
	k0N2RWOVO0sFjhEZU8up+pcg4fCwquNl/rHrk3YMoxKGf2vSu1M/zqR0C3DQ0PAlyJZaeflZlO7pd
	5MqEp2Ow==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6wc-00000001syk-2koZ;
	Fri, 11 Dec 2026 20:10:18 +0000
Date: Fri, 11 Dec 2026 15:10:14 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, kasong@tencent.com, 
	rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, cgroups@vger.kernel.org, 
	jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
Message-ID: <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
 <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
X-Stat-Signature: diwfuh4iscxr8t6z5tpokquob89s9ykh
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E5B2140011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797019825-628207
X-HE-Meta: U2FsdGVkX1+o7/ZMkuLoLEfurO6fEVU2wgkIR9afQEZYucvsrBDQw6fT4pKGsq58gAXW7CGDoV3wY0MKTR+lTd+q/jaspVfJ5ouBsUYlIdwAWttCqIoxfPnn+tDCajrTo8hvPbt4gzwIvOhDyQ/rAk/WsW/tIIk/kKZghe3SUErEPkUP63rtlGx4Zf8dtsrTqwTX6E6nceTIIi/RIsbYBueqpn91FoT8nnBx65mx2FGcIqiZOPUSh4QkII3/zPbSxThazGHUD6GMy1jCXVNTKZBqbQiumh+RJXTDgkPqRwTU1IixRP+GBP1MkRB2WdI7rlHcdxJHQTan5jSxLGJ7c629EaAHsZ3Xv1+vU4beL9lrGFzyxGyioegHiNtK2E6cMga9E8yrEPGmw5PNp6xDxGpVyGUuq9vsL3EWJ/029FO80/1nbIpLsjK5n2lp1IMQvzwOpkKIrJuIvk7TWk7ye2OKnz7c2sHw5BK7oB5+sZuUfPr4VUbS5ORiuR6VoVb7rfB58jzh0FuwZlhGgSe28g6pTmaxblxYzrnNL1AeOUVMghL8zmPX8mXoGvahcC8ROIryWgLRpVDG+AuDbYev5V8T3/VtvVx7rwlp46tEyu0uVQR4FNcDvqqAfXb8+Hfl0lj903Xm8BmTN3bMAKh+rXUw8JkaxHYxoR3Yv7THO1lSPwYhURma1Cp6Y69w663/ji+aJ8SwZHqwyV7KjXOtsLxCXtfjbV6kje6FQvADBKFCyyigLruy/g28WXOepCtdj+jHz1mSDvZWh+x8GErYxBKJAIH6OgG1E/K6iQ0car1906BkOZ/UaOWzH8hyhKtC3Pcc/GuY2XnnO594svG8y3hzdE1bNxCG+Vw9EWOlE/31AEvFEW8A4jn3POIlnx07LT/6dqC0MfGh7Cm6tt5wqKaCoo9nfVYHCMTqqmeSV42SiZ3Ph9aHW7p4newCm1GOk/q6cgto6FvpEfKAnYK
 PSnaOg2b
 vqQzWB5mJ10S5P8o17Odec41a75QNXfjTxE9WNjusQi8CREiMXBo6q9kIhzU3U43rTtwugoMB40qFPm85eTRuQ7vdtd6ts9Q0L6c4yUG+sRTUhBW14gGe+lLsv+bEdtabnoGGPoCu8mXvba3JL4G15VQGA4WYHt5hvXcsU8Y7xNEEtrXvh3QgGXecMM+ueflQZ4kgfXXVd3CmarF3jwWbMFYPzIuxEY1o2ZBXYh3BiClEJpBxvBtwPNnBiC4uEgrHBEyPPVfUBFTX3reHGKyaMnVfx6hW4Tly2ZhYBwoiXZn5NoIFuIB+W5nJnDxOStlT3L5l2kzDBKWCwQbmxiKKH1tNVgEDtO119nf1rAvGQQ6hLddFFawliiVHv0qXlKoe9wUVEVk+4pCOfXYs7jdJh9RtoPDjt0+mRFmlW5rDX2y2IXZdGz1/nNvupzkOZCSL3skQwFi/8V8k3dkozheL7vb0crm0dmVnp3rCwgK4GMcmbsE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/10 05:58PM, David Hildenbrand (Arm) wrote:
> On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
> > On 26/12/10 01:02PM, David Hildenbrand (Arm) wrote:
> >>> index 66600e82605c2..35f2c7f2693c6 100644> --- a/mm/madvise.c
> >>> +++ b/mm/madvise.c
> >>> @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
> >>>  		return -EINVAL;
> >>>  }
> >>>  
> >>> +/*
> >>> + * madvise_unfree_folio() - Mark an anonymous folio dirty so reclaim keeps it.
> >>> + * @folio: The folio
> >>> + *
> >>> + * Note: MADV_FREE may still have the folio in a per-CPU batch, so it is
> >>> + * marked even if it is not lazyfree yet.
> >>> + */
> >>> +static void madvise_unfree_folio(struct folio *folio)
> >>> +{
> >>> +	if (!folio_test_anon(folio))
> >>> +		return;
> >>> +
> >>> +	if (!folio_test_dirty(folio))
> >>> +		folio_mark_dirty(folio);
> >>
> >> Marking the PTE dirty might be cheaper. Any reason we go straight to the folio?
> >>
> > 
> > It is, sometimes, but not with threads.  As ASCII tables are awesome, I
> > will now use one.
> > 
> >                                pte dirty   folio dirty   folio dirty
> >                                                           + patch 5
> >     64K                              922           683           490
> >     1M                              2902          6493          4089
> >     16M                            38996        102127         62346
> >     64K, 3 other threads           10303          1377          1003
> >     1M,  3 other threads           12191         11341          7440
> >     16M, 3 other threads           65322        139170         87777
> > 
> > 
> > 
> > The pte is cheaper for a large buffer in a single threaded task, but it
> > costs a TLB flush on the next MADV_FREE. 
> 
> You'd assume that if you unfree that you actually want to use it and write to it? :)

I guess if you want to use it instead of make better numbers for ASCII
tables.. ;)

Thanks!

