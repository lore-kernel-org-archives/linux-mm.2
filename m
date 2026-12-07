Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD450606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UaSoQ4aj
Received: by kanga.kvack.org (Postfix)
	id 089436B05B7; Sun,  6 Dec 2026 21:54:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 013C16B05B8; Sun,  6 Dec 2026 21:54:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1E106B05B9; Sun,  6 Dec 2026 21:54:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BC41D6B05B7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:54:08 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4F9371A07F4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:54:08 +0000 (UTC)
X-FDA: 85515667776.19.FFFC48E
Received: from mta1.migadu.com (out-18.mta1.migadu.com [95.215.58.18])
	by imf31.hostedemail.com (Postfix) with ESMTP id E95CB20005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:54:05 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UaSoQ4aj;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.18 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612046;
	b=SYM91TAfSIg64xvaDCDSTurhQWNpQ8DuPWOnW3ZT6f6k20jbk1hWBH/nGPrKrnj0Qdik+g
	Ew6edbtxmjxXUUjZRP7DHN9avUlAbb1hPIhN+E73LfErEAOj1IKtm3rJJXUdiWzXFUpC1v
	ZREg/a/Zdiz8i63MGnwp6TnVRZ3XuOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=21fdaDU83/3vSEvor5Tf6JRqfe2yUk+JF7aYoR30K4Q=;
	b=Mzzec0HlJQIGsO1YCmTdNx++PafE5Jg7wohBiE1NyUBvEJXOk4SUxCfRxKQbUJGjuKuC92
	hlfoQWtdsAqLs+HXKw4tEGw9yTx8Wmi4kVaf5kPF+Ukhj+B8IRFPo1nSyN8RgX9RZPjxZA
	CXyJm0KpZ4wR8qOChaiMfgYint6Xysg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UaSoQ4aj;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.18 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=sWjb7EkkdO16ROCsNJOKyQwP6IcscKkG5qRWs/K7598=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612044; v=1; x=1797216844;
 b=UaSoQ4aj7vb6D+ffY233RAIWOwCKQvag51ZBu9PuRh8O+/pQI6uL7f6FK9hET9SGyjp6zTIU
 u+zQg+2dF4eC/3nrCx3FX4KPLuTBmku5UhydgCcbXCg9ZyCBrHwOpC+o8BbSmUxJYNWzx/ho4mO
 5336Dkt7A4D9dNOCen0UuWTE=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 145f92f92f3ed35c;
	Mon, 07 Dec 2026 02:54:04 +0000
X-Mizu-Trace-ID: 145f92f92f3ed35c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 10:54:01 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axYfyZUwZaZFgukJ@fedora>
References: <20261201173727.90526-1-urezki@gmail.com>
 <aw-CGePR8R5CkNA9@fedora>
 <axVwNK7amCufumCq@milan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axVwNK7amCufumCq@milan>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E95CB20005
X-Rspam-User:
X-Stat-Signature: w6r4zidxj5zs8f8ta8ffcjw6zwws1ig8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796612045-981815
X-HE-Meta: U2FsdGVkX18Szfn+qVuZ9R7qjQKo86p2Ts0+LbqkaE/ggF2hr9znQkl2Z3e3zOfR2R9laFqAFg7GlPs+9ogWkQIIhnVtjQZUlh3gGTQzrOAJQQ7zR6ymTsgoTjpPPPcnhug/0l0oOOG2c4cHavJompPEsT7x8D33BzXsme+YFSDsI3rGMq0o8P4SavYM1t413pYQ38c2xGr8uE9D4uKXmUbEXjTVXi1IRqdjGzYDLNHuMZBHC2HgsYoEInEbezCbLZknnPaehQGkE1Ggx4hn9HKxz51yv6QwZ0OgnT6V6NL6lBAEZOPnIkfAEO+Rpz4D6BgK5htoTdKOkRYQXeMi49KPDDnHQ7Fm7m6vFiiUwAqRN0EQddsSmfWeWKIT+AHn4TQ2ah1vUMyqzPbLfNkx/W1N8aop35lXhRpdUitQxyAUiM482ZsZKvG7Uk9iIPq0y83sTpa8+AtMaQWbqE9kHLySXEdjUjfmGwD1rARdFgy/THfTErPjyp0uwSsEIaqOEVyIYq+M6vKwfVQs12806Pi5WPe7VCUu5+undjgOdDnutx6xYi0pbroCxgAlKbxJCBvz8tSLUaLC8jKtcy7PRABIlTnphC2ZYNS/9rVsZDSp8pjU1xuGkbWks8WHHhh/crhhPFH5Kf/gz8BEaR1/FxSnTbjFcnVLuQjzB9Ui9cIrV8+vPZrdXrDWC1cZrpUZ4wNWNCVBbftPBLPAA72h5F01Cd9fS26QldeMvDPf7ybLkwp7YypF6ZiKm2w5iMYEHKR0spD3kuxa7MlDQyxtRTbVev4qXr1bXIm4wDZg9KvE3eircgfDPEG2pNPF56+QyTaLZjpkxWW974dgf/T/eMm5lb7d/fG6rh1GlsEp7Dw8L0MPuhjQcsS0gKpTMIBCvV8k/aiiPS6a27LQbIbNNNGtunwFAHP7Z1HsbO34fqZktAWUxonxI+QI3IGlGk4vqC08VvkcYyHEQVf0BrG
 CXLN5KSl
 VhzLl+RHqOKdu58DtoqDO1IVXHmy65Zrad1FF51juDEjV9Pdz+dJubUl7ccHyhOTBFr4Q6pvKETX+gAmuMa+EaDa5adWT05ZegwmtN1MNYgp68IPsVqAOxJmezELYH1kYUuasylNBjGN6GY61kLaEQWe+ovMFHbj04qe0JQ5iCd9niW/HaBfElMiay1J0zCt3U0jf9rKaLC587ULujSm9QLvyPTY8YONl0vJTY16qSdOebGezuW5+oERObM7pMKqEeLEnIDMTlhZSnm0CQCje+Z0k2LqkoTg/0N46vpzYhm6S1wmNUmKwmP8z41YvgacrwCIRR2KHCBMRKsjQmiDCRH1uDxTBCmaipqHKb6HGvvmd11OowlC1MGIlHa92tOuqAugA3TiCS0Whc/DyIngCqrK95LGAtFx1GXEf0iu286+wC8GcCzQII/6q32nRqLe5JmQNY+/6oM6XIPkfLMXp5qMZBJc6divym+pLiVbImepgyL2MjChJ3M8//9KQatSkqZ65eELD2MwhMdzhLo7plBGWJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/06/26 at 03:24pm, Uladzislau Rezki wrote:
> On Wed, Dec 02, 2026 at 10:31:47AM +0800, Baoquan He wrote:
> > On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> > > vmalloc() is not allowed to be invoked from the NMI,
> > > hard-irq and softirq contexts because doing so may
> > > deadlock on internal locks.
> > > 
> > > Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> > > on BH disabled context") replaced the deprecated in_interrupt()
> > > macro with explicit in_nmi() and in_hardirq() checks, but
> > > unintentionally dropped the softirq context check.
> > > 
> > > Example:
> > > 
> > > <snip>
> > > vzalloc() in a task
> > >  spin_lock(&vn->busy.lock)
> > >   <------ Hard irq
> > >    irq_exit()
> > >     process softirq on the same CPU
> > >      vmalloc()
> > >       spin_lock(&vn->busy.lock)
> > >        spins forever
> > > <snip>
> > > 
> > > Restore the original context restriction including BH-disabled
> > > task context.
> > > 
> > > Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> > > invalid callers are reported without triggering a BUG.
> > > 
> > > Cc: David Hildenbrand (Arm) <david@kernel.org>
> > > Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> > > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > > ---
> > >  mm/vmalloc.c | 7 ++++++-
> > >  1 file changed, 6 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > > index a4c22c569b1d..fe5bdb4fde52 100644
> > > --- a/mm/vmalloc.c
> > > +++ b/mm/vmalloc.c
> > > @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
> > >  	struct vm_struct *area;
> > >  	unsigned long requested_size = size;
> > >  
> > > -	BUG_ON(in_nmi() || in_hardirq());
> > > +	/*
> > > +	 * Reject interrupt contexts, including BH-disabled task context.
> > > +	 */
> > > +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> > > +		return NULL;
> > 
> > 
> > Do we need bail out for irqs_disabled() case? I saw kvmalloc() made
> > this:
> > commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard IRQs disabled")
> > 
> We can't just bail out if irq_disabled() because we will break the
> Linux boot. There is a vmalloc() call during the boot where IRQs are
> disabled.

Ah, I didn't realize that part. Anyway, the gap is tiny.

> 
> This patch restores the original behaviour with one exception it does
> not stop the kernel.

Yeah, it makes sense to me. Thanks.

