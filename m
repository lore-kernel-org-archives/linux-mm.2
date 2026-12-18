Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C025F606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mjYuMPyy
Received: by kanga.kvack.org (Postfix)
	id AE02D6B05C3; Fri, 18 Dec 2026 12:13:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8F0E6B05C5; Fri, 18 Dec 2026 12:13:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97DDE6B05C6; Fri, 18 Dec 2026 12:13:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7806A6B05C3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:13:54 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 89D0E1C420D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:13:53 +0000 (UTC)
X-FDA: 85557751146.30.A9D7714
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id A1AF1A000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:13:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mjYuMPyy;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797614032;
	b=hUkIDYIY6UX/81r4v//CwpltqSakHnqy/jAgSA0bdVEOI8GYMTkgFRrJsHCIvdYd0v/sFf
	EvM1I8L3uWW/NKQFW4wEEfcj1QZ8xxEi89iF6eKN/vuYKzo6AmebDaC66GQPAv3eFrHqbo
	293dUaniN3Yr5h53bY7ZQn0zcY8ol6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797614032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gWU89ppgR/0ECpnS2XYtL76YGIFZwm5qG0N2iRRH4Fo=;
	b=6dvbvh5lbDjZB35I3Di/KsUv6sskxk2piJ7L2e2q1+IlyWOvVkM+LPXmiL5UIs8/erwoAJ
	7eV+8apy9F7WOkAQAGyuqrAT4AfeTVJQT8/Nsw1NgPwlSKtrLiM+6Z+QvuinxRjtNC5xjQ
	ELaFIOiJmJqYucdpRN9kAIwaPYdVhNQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mjYuMPyy;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 57B971476;
	Fri, 18 Dec 2026 09:13:47 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 47F3B3F628;
	Fri, 18 Dec 2026 09:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797614030; bh=/g4xs1k4H2x6k9/Ad7Kdcl0w5C+N8fgQ9jUK8aPdjoY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mjYuMPyy3RmnqDLY1gYJ+J0cUI7BHFmNp50UmfjydsWRIS+wt0yjOfk7Ry6b36w4t
	 Bw4BSAYYNCJjtmjybSAZTrwc8WttFN+DXIS63C5pEpo27bs7G5a8j2TB4Nb+azAFLW
	 wku00hGln9FaOwiZfVHhPXUrU65ogZoQOkxk5w1Q=
Date: Fri, 18 Dec 2026 17:13:42 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	media-ci@linuxtv.org
Subject: Re: [PATCH v12 20/37] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <ayVpxvxMt-yKoMfZ@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-274546@kernel.org>
X-Stat-Signature: 1mdigqmfko4b51m9uawkofsr41njgpe6
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A1AF1A000E
X-HE-Tag: 1797614031-888859
X-HE-Meta: U2FsdGVkX187cRA5WlkeSioQKYPmFwZdVO5qAcdlSIlKNK4Stc+V7W7iRnz5INKUGC+u+2s76GdgtwvZQVE+SVw+lPlZF76LmLioMFesN+KrHYQH3yVnETOoqVoqZegqCeP5lOcu8+kdKEFchRk483hGa29tONn6MUZBPKFlpKKV5Jg0utAIBVrnnA1YJW1QkqE5TpZMmz+TBAkxZ7U3O/C+he8/mIjKxivNpU4KbTS7qTf2yS/aLPP3uSQaCyT63WPyFrWu2gYZ3MbBbVZdi4V0PqSzyiJ0gRec8/I0ka4PiIhrhvBb/EVklLU01nLcyY3rLVL0xhR4KyWp6A9fl6ccJzz717JDebmbz0lbkHEQp6p9eEvjH8NjggGHZKHOkW80qm0+NTCTuYfKdPioHYouCRgsdscv2WQoYCCm9XYGHdHxZh1gx6p9oxYPNCb4wZXTRFXXSKUITaOmVS+ziY813hDcldwOui0aClo2KsRey+Mm0yLPHZlkay/ONAmBpY8QVuxE30WdMc9QDcm34LN5uIpmxFJWENMQyHuo7JfzuKESzL03zEAS1c0D1NTx8q2BMbKBjyL6phzW+xSOPfs8MbXmRzvcjVWPGE49v5P2PU2SLah9JT+Ctb/5kmE/MvllO0+3cdC+6siWXY0ulsYFTz8bKFsN/d1VtJV9fjdQyFlTEUQYsh1f3Bu9pdYHF2v+EFC8BdfMWZ1F9ZwSvbdbt7m8bWRLNTfIQZKJT72wEm4D4Z+C/qfon7vUxnQ4+pOALa9DMzNh1FqSXEo0WgiAeVRUuqWqphOMrpdF4ijIlnS12AxWZXztF1cAGV56AJNo8jSRsd5JIWEATPDOvEJL27Wse6lazcGKewRhXaDAeq2YHUtx3fR5SqroTOfzeoGueO/w7/1gNY7HmnIHkczTEZIM9aomx6VfWCRRb+YvLt+lSglFxkqz8+euJE8aADL0Dm/ER5aGOYkB24e
 XHqmk03a
 GqfFPi7BJDEeCTTIdPutn46mte2hBtzwj0BohrnPyY/Zbk4RVRDSxJHfdUOaQHS+Qy6dNY7PWOYROXW9teNVEYM37fMDlMlJ3Qobl0K8XFRNdGjPUdVSu4aIx5N7fitxO9nHSP1/xorX7F+4/UrffJs1lfquTAgijUoHO4anbuG6o1S8aTrPrPStRM0YdIdB3QCzARRuFWxB3ZuKBRkqqnaLerbYq02L8EJelZdteAqwnlWthG8p6bf7qt2ZTPVRmlnB4iYbwZ1dWl5oXf5pkTQwlSYn7arM5W0rxiOrXigpwaJFN4h2uP+jYDK9Qi+j2jBFBKekvW9MyTVhzLOzJM53Jyxndy6fSclu0KqRI9PIu+yV4GA2erbxFS5Q2ojnpcPCvU3Br2qXp+LqQEooy6Ce0V+VFUT/26tq0A/iAA71JSg/rm4YNwhBXzbRt9OkhqXUP0qUdTw1EjCSK7AwDJjhSwMbJWGE1zyAgo0rGohRPOMQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:47:56AM +0000, sashiko-bot@kernel.org wrote:
> > +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
> >  {
> > -	struct page *page;
> > -	int ret = 0;
> > -
> >  	if (node == NUMA_NO_NODE)
> >  		node = numa_mem_id();
> >  
> > -	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> > -
> > -	if (!page)
> > -		return NULL;
> > -
> > -	ret = set_memory_decrypted((unsigned long)page_address(page),
> > -				   1 << order);
> > -	/*
> > -	 * If set_memory_decrypted() fails then we don't know what state the
> > -	 * page is in, so we can't free it. Instead we leak it.
> > -	 * set_memory_decrypted() will already have WARNed.
> > -	 */
> > -	if (ret)
> > -		return NULL;
> > -
> > -	return page;
> > -}
> > -
> > -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> > -{
> > -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> > +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> > +				    PAGE_SIZE << order);
> >  }
> 
> [Severity: High]
> Can its_alloc_node() be called from atomic context here?
> 
> alloc_cc_shared_node() unconditionally calls might_sleep(), but
> allocate_vpe_l1_table() invokes its_alloc(GFP_ATOMIC | __GFP_ZERO, ...)
> from the CPUHP_AP_IRQ_GIC_STARTING callback with interrupts disabled:
> 
>   gic_starting_cpu() -> its_cpu_init() -> its_cpu_init_lpis() ->
>     allocate_vpe_l1_table()

Sashiko has a valid point here. In patch 2, adding might_sleep(), was
the intention to make the API sleepable even without memory encryption?
That means allocate_vpe_l1_table() can't use it. If not, you can move
the might_sleep() to cc_make_shared/private(). I don't think we can get
to set_memory_*() on the VPE L1 allocation path.

-- 
Catalin

