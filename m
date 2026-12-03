Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60FCF606BCF9
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmhNkEgT
Received: by kanga.kvack.org (Postfix)
	id 667EE6B05B4; Thu,  3 Dec 2026 07:14:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63FA66B05B5; Thu,  3 Dec 2026 07:14:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 556266B05B6; Thu,  3 Dec 2026 07:14:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2ADC66B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:14:11 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 639E11201E2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:14:11 +0000 (UTC)
X-FDA: 85502563902.11.497EA2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id B91C01C0011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:14:09 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mmhNkEgT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300049;
	b=pTDfcoWgPwjCAStEA6x/5R6dNSMIm/09kWxIjU3sYyLfGt0HcaNaDBqvnkNu8WYUZQCklq
	fWs2b8uorqGH6AN/z27oCkRxWc/V/knyAEwVih28h8DbB7Pz26UmWSIICQvLAVBj8RKmWp
	GN6MzeDZKLqezc+nbW/AoT1MkKXyUY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NiWLE7E3bd5qTA2K2Fd6tJtV648/Udkeas6y44B/LXg=;
	b=q9lmixWWY5CWQuXiILEcZ44d1sCj0pEpjVc0UidKP0g/1ZpvoEhLqcHSrTJVGmrTh+QuAb
	YKV8PsbJenbVvXcrQ2zYojaPP+NGFTtRg3Y8zHNg1vmAcyNCqq8qZMbSu2xqomcOamNFVA
	yi20iknvZGFp0mGEYVJnzNLwvrfeuj0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mmhNkEgT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDF1D440CF;
	Thu,  3 Dec 2026 12:14:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A451F00935;
	Thu,  3 Dec 2026 12:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300048;
	bh=NiWLE7E3bd5qTA2K2Fd6tJtV648/Udkeas6y44B/LXg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mmhNkEgTHc32z164HIYkQ844wONP+ztUrmp32sAiDz0M1DqTcZ2jEPiGLNe5ISR/D
	 9BBsoD63dXGLeT/9DO1sfNMpO1uBxXOf4IjYHbf1XgvQJJ7ZbMX5wan+4B7SS4lrCB
	 Rj1+N4ybyngZWpktw+Rwsfn8lRMb3QM6kJ320IxeHuu/UBdvYSfUb4ydTGnpNDs0UW
	 RzSB6GX4ndlL800mVV3OY/P6GO0H6S6DkSP5fEvqMTmzPl/BdRulg26B9BWDzV5i34
	 fwZ8EXTT5hf27UnGi/4dw4R0JrxPrHaBMeT9hNEcTdC4PI9QzsAyL0dC9UzjJKW+oE
	 I7oco0Xcf+C+w==
Date: Thu, 3 Dec 2026 12:14:02 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Dominik Maier <dmnk@google.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R . Howlett" <liam@infradead.org>, linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-mm@kvack.org, dmnk+artist@google.com
Subject: Re: [PATCH] backing-file: enforce write seals and writable mapping
 in mmap
Message-ID: <axFcxdl_PG4kGvWG@gremlin>
References: <20261203020416.3569911-1-dmnk@google.com>
 <e983d54f-bb4e-44ad-8aff-eb2c350082a6@kernel.org>
 <axEy7hfKP7glNo9X@gremlin>
 <CAOQ4uxgYLa1=HB2kM9L_6eMNARrqp53eRZ4=m+kJdgYbw3ObKQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOQ4uxgYLa1=HB2kM9L_6eMNARrqp53eRZ4=m+kJdgYbw3ObKQ@mail.gmail.com>
X-Rspam-User:
X-Stat-Signature: k5hpi6gw9t86j8jhqucijdm9obwn5cxc
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B91C01C0011
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796300049-191699
X-HE-Meta: U2FsdGVkX1/rUhAIFB4yip9EOeamx8xGf8MR0wxtgyVsMER8SouqOR2AJFHuUzwCJp9bo7Du3sEwckxF7/fRilPMRR6djwCkUbHHottiQ3BCAkKF58rb7gaoMMAGWQH5eaPXRWinbuXUiCaBsXW69vp5Njr7OuPoyLx+4TzT2uKxciFzdROXpxgPqkDsxThcwnoH0ihuz7cDmbtNKGsaLipzsG5+wUgUnyzHd224OD8CXMqDvmGFFWf3N60Jb41RL9FqEquK4t5oBzYD1vXErneFuJf8n1mnQYjp7dB4tyrnRgvRShkGmQnAkM87az8ObfwjDVFy+WuJonjxTrVnmldIvcc2iJsMnziHZAVcE4R0dXU1+kIlpCp+EwjPB9NFXt5IuRa4JmJN19gaJ4dR4Zgf9wbm5Z23EqHH1PQ5YK1bdEb3yA/zKkZLQkeaPJiXVarFxKC43brJ0UsTWUUdPQxWC4dbgbYpa3+1TAcX/2fE7LTjQmTNWT0zGyVlaavhskbOVjrk7+AsUaP7ROMNOZbltITzV3tOrw8IOm3Wq1exfpSk/oo+ZG7I4IV+YvXKL2Xc39gZCDbq/GNd4gwShIdYquHHLP1SZ8ec0dnH1RevEIbqeFiWJ64Wsmrrc+SbyN8CmU6674Xh8iyEHgtlNA/vN1QrcpSL+IFM++C2JyqLVhrctVXvb5k/akb2Iu4c9GESa3pYoy68M1RcE+EHEyxE3yhuTgbJo9i45ND9PmdumARTpekMcUChzcnHd6O447zkVPaCgKI325+DMyOFgCXdSr/1IxDmfG6KnuG3+fFWG3Q9ysz4SWYqZQiElpbiTZUwzAdHu8ElvfX0Nd2fA7+qLKHyVnCsJARyhLfUlNJSRTwytxpTpQcp5BPLvdfnSYwPXoYLno/AINSfy2ev5HkMTNIGBmR7e23+RbPxE4KuqzXJVAjgwtsgWeN2a7/inyX3P3cl3/DncfbEVWY
 Bpw2UPs5
 feAoVsUag7d1A7/UyT/Gz9oDyPHA2lP90FpiaUb9KH7h7jlGdGEIaZPSGgcPnEeHOqkORaGlW7M0qO+Jy5RXAwK9NQ4Z/pU0nKtSbftk9XUXNNUAzDQYVWHNzfvEt+/M+6hdgU2+IGB9xK3FWF/Ey2zYE/ftAoEwORVSGAB4TQ19PP7ixRyZ+rMjYr/b/IdV+FC++zsHpD4ZAbupDVYBip4J3hF6WfC7qCVqZSQCetYdIh97bHsjGbSVZPDCWrX01r0LuGMFtMWGK/BVySvgk1b67AzrNaSwiBJqWOt12LA2STLkgMzMvmC3HKoJHT4dnUyYQ8GPpH7K58mhY29ncihOIZuCbRKqJC11zbgSIsV2RPtfEZST4VV0aiMch+Q3U+H2WDIsC2KS/VPM03dcg4WSIIXJ8xJvv3yQETxg5u42wc0U6KvBwkxUY2+VWmlBG56NxoXaA4EbUBnuUPre/vn/ynpbv8bzvKvNOtW2TyQiSAM4+O7Uw1fD0PVSi34VgYOW8yGgrWZ/4WXQLrEXllRLzzu/DTGZTSp/G1dLWWXAvpyTU5mHyoheoGqEi2qSdmKM2lM2zKL8J3xG+pEso7+iRleoDHrliSDwZJNhfxBaYdJvKFQVZ1UdEN0eX9c8wbGKGEIV9fsAU2oE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:16:45AM +0100, Amir Goldstein wrote:
> On Thu, Dec 3, 2026 at 10:16 AM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> >
> > On Thu, Dec 03, 2026 at 09:33:34AM +0100, David Hildenbrand (Arm) wrote:
> > > On 12/3/26 03:04, Dominik Maier wrote:
> > > > do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
> > > > mapping_map_writable() on the outer file before calling ->mmap(). When
> > > > backing_file_mmap() switches vma->vm_file onto a backing file,
> > >
> > > Ehm, what?
> > >
> > > Lorenzo am I daydreaming or is that completely shaky?
> >
> > Yeah sorry Dominik, this is making changes to core incorrectly, mixing and
> > matching a bunch of things.
> >
> > The problem does seem genuine and local claude confirms that, but it needs a
> > significant rework.
> >
> > Given workload the simplest thing is for me to take this over and address all
>
> Lorenzo,
>
> Do feel free to address anything you feel like in mm, but fwiw,
> I believe the simplest thing is to not allow this from the start.
> Dominic, please verify the attached patch.

Oh perfect, this would be far more preferable thanks!

This patch did strike me as fixing the issue in the wrong place.

So if we could just get fuse to not even possibly do the wrong thing then this
resolves things beautifully :)

>
> Note that Christian has already queued a similar patch for banning
> pseudo fs passthrough files [1].

Lovely!

>
> Miklos, do you concur?
>
> Thanks,
> Amir.
>
> P.S. I intentionally placed the gate outside the S_IFMT switch
> to future-proof non-regular passthrough file types.
>
> [1] https://lore.kernel.org/linux-fsdevel/20261110-work-loop-pseudo-v1-38-4c998976c6c7@kernel.org/


--
Cheers, Lorenzo

