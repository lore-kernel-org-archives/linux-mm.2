Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C768606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpWVZ5ZS
Received: by kanga.kvack.org (Postfix)
	id EE2DF6B05B1; Sun,  6 Dec 2026 09:11:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E93CF6B05B8; Sun,  6 Dec 2026 09:11:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D82CA6B05B9; Sun,  6 Dec 2026 09:11:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B31A26B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:11:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 482FFA07AD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:11:38 +0000 (UTC)
X-FDA: 85513746276.05.DD86875
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6D721140010
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:11:36 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BpWVZ5ZS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796566296;
	b=589NOUHFY+U/T429WH20qeZpCboIerGxPiTU7HDOdk9xCdmarpzP1NB/4bEvSZHKIvEM1q
	J+Va972B7upgJZvXA8HHOV4ev+gZmG5zRsLD2b0hCdbSt1W007rAFPXZXLX8uoUe1lr2Of
	Fia6PRpKBlGVqTRGXPummcbS5hEav/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796566296;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=72dHDSrO7/maxvh3SZQ1b4+a1GkjQ8JvvTDCk2UVY+k=;
	b=crt1NWA56bfLSS5kcWKXGctufxwrX1IKJCpYzEXFkXd7oL9OI8AYLiATUT70Z84q1kFmKJ
	OMcs+u6F0+dIUiO8ZgIM1ZL+GiENqmKTwMz5HPO7wmTnWietQ/5N04sHsb18zsZe1oQJPk
	K95HvZLGNsqSmmbBa2c0cNeYFvUzdBM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BpWVZ5ZS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52748f6330so235443466b.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 06:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566295; x=1797171095; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72dHDSrO7/maxvh3SZQ1b4+a1GkjQ8JvvTDCk2UVY+k=;
        b=BpWVZ5ZSEi3EJLmv9VjKyoxWfXPpvkR81vErqMBeQCaQnKekJZyAXgEk3XpXvsCRcY
         pfSjb1blyQpJ1S+Dd2gk5Xbqnf2s97cX5XgP8vvSXc6n2r05vc+F6ZPluzjRyaktgHiU
         OqJFn2WEmMbnrf6wT6zLKT3bq9Ln7mz9yz0rUJFzZ+wN6elb3zpVUEve8utfMf1dM2xV
         8VSC7JFwZsLofN3dAO1yuxaaqvtjayxyrAN6tBnkt9H/50AcczsNLpGg9GBdRTTvFKQf
         dSs0KjtBYsQg6F/YK+z4RNFJVWl6EnNI3ZTuOmEznUeEc4F2GIbygS9wrSM74vomx72q
         DRzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566295; x=1797171095;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72dHDSrO7/maxvh3SZQ1b4+a1GkjQ8JvvTDCk2UVY+k=;
        b=dPsV5r5Rps+CxnL/W+nJo/EFYHUc+9LoN/cBFhGUiY1EIgG6oxWRmHuqkvA8OuI40F
         XU7wR4AUELKKl6BY9jlJ2x24p7YalPfMlAVIjRs4iEbeyeNl6JiKPzk5wf4yQdakr4Nd
         XF9u4ItupHXFXsQ5+PpvfW87qf2L+rudCqTPQacJAG4U8b4qPTkRBIz2itw925Jomrwm
         TLCNS7ZzOXuu0ji0OyF71mNTz1yoE1sVqCooYZNZocbUSB4KNXYNgXwcXlVnRwrB8BhM
         acdcWG6L2NrjfXdA2S8tqHLUfDuLK2fW3Kb9uDpMcJe/51Z8IdB4fND4OA0wTv/5weA0
         QZzw==
X-Forwarded-Encrypted: i=1; AL+hErE1USx91vzvUpGV47FUf76sEtda8E/ig5VqR6Hx/bUOFIb65GdF0JXWbY1W+qbk5jC4IqytCMRvbQ==@kvack.org
X-Gm-Message-State: APuU4Z9Izn58p8K0pyZD96vwmHKSBrkJ1QyxgPievZEDIMLjG//adxSF
	Qo9hVPT5+5XC9a4wnSHc2R35XibVkL3Ss5ydQ45bAxo/7DJ7HI5H4A6I
X-Gm-Gg: AZFdTZeh2DnRbI5M0/+mDFov/20lJL4cBUnHhjV6L/er7/SDCdgzV1xPztN3HXxZNjl
	8bA9+Zkn1aYbgzeyXFuFcG4brIhKBSSptd6T+PRZ6WWrraPDDpq+wEIlslptGaUeJNTHoBmCuIf
	PIpeYhYzUwP3a+bAz/YHhEDcZCNMtOsC2Y76y0bmrHw8LwoQ9/u1FcDJ9KExIY5MGKbE9EEbM3I
	SPZS5HjzqLcs28UddsOlwJ/jWokQ2mM4y/PDW3UZILqbuTFg2lRtaccni9rHCy+Pr9zAtdiNyyM
	WM4R82ZoQbRz1949omqHnzS/HMRZKy2sijgPBvBQ/uPhvxxEf6xLhVclTfJGkbIIpsGv5+M9kPj
	Ps6MoEUij1S2/ggaLvdyE4SPvcuPtoJaqamEjrkII47EUwv3SydH6crSVn12jRZzf4y9oK7U+Df
	Q9KE46djQvyFK73bOBCXxLAtr56TG/qhLOIFOKICkeylzFtMHRDJlJIZj/w5fKAdVq2dqGg1L6/
	K3JEnIgvXyQgZeH8cTk37tXfYgPFDVbwSyVh9AsfxWx31ViUdS4RvtTwbtTfokVS4+S
X-Received: by 2002:a17:907:daa:b0:c40:91fb:b76 with SMTP id a640c23a62f3a-c5262477982mr462734466b.33.1796566294772;
        Sun, 06 Dec 2026 06:11:34 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ff9b2sm339289166b.48.2026.12.06.06.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:11:34 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 15:11:32 +0100
To: sashiko-reviews@lists.linux.dev
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axVtFF-iyNmPqRYA@milan>
References: <20261201173727.90526-1-urezki@gmail.com>
 <sashiko-outbox-246347@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-246347@kernel.org>
X-Stat-Signature: 9m7m4j6pfrpzon5foamotefhycgb1w7u
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6D721140010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796566296-108925
X-HE-Meta: U2FsdGVkX1/zMvMogwDTMY19jJOnqyR32K7i82uJa1clNp0M/6GykXBSCYMU66CyDr+nqizt38ZmARdY0engrt4D4i/atZhvWISUXG6KbyyExOpqXLHxF0KZZVdEE8VklT1YCxOvC2AfdsfSi0XU5/cs4WGrEs3wfVnGQ2Sf/DgVIripf+0oIdTceteROyJRoku665rSR80JsLNv3i3dJkgjtuS4htP9MMlXLKDjVUOkidkxizw358RcsGrB23qIHzJcOrGHTrwXmF1IUuNhyz0BQrKfpP8oXc2dcZoOI6ETuzoWCE7nuXgV3KQp8f5CGxczc6K+UXWRci/s3KEXdf/3wR6axgb/n4jEZAzmmNRX/DoNBKkeCXXUCctc64ceVgvyEQSNmDydXEEBx1OiSEb+ADV93ch2/mGjwlDpQ1lvnEeFigqLUqqCz/5j7LWT5utsQEsneDZoVq1ZKiuAQY3t2WVtYcxmYy+0RgVHTebp89zVTstjXN3OBiuarncLbRIxvzH8iQ0yWPnmUHoKV8gI/8dOG7WGNhKbzgNPjfBGW9mac2oniMhvc5+N+aFeFDKJbE/Rqa8eJ4lwfwheJaRN30r36fjiWyofL4Z2VIM77m5qPo8+Isf9swwJiHcl3wqnPk4oabSnqBgDsE8AC9Y7It/qUP/hjul0JpvFXpvLbFwjrXacrWLrU3a6lY4RMLekocoz8tbIeBsFJM3O5JgXlvTKuVgAk+MPqJm45oqBzOC/vhVg6LwNpxNxOgvc1q5tV8kGxaaU5NBlKwitAABNysp7LnuMSNsSSsIQ2zNMceq/nAfgaco23VGvzASwcE+kAJswWcZ3Jjt7CyvOqYLRvGLb6P3s/67tEfQkV9v0W+wgwH/s5QvA/W3skgtk3P/bL/IKus4DPubL2gAzilPNIak0cjOMyWmX581cnu9po1Jq5rEuT38CsETrMQbAqz4pqCVe4++soot+di+
 bNpKUOFC
 GsQzBdOQFXsfxYhCH4AAJL+/5xCg/An2I1TqfEwmreBcd7dm/pQDA0qE9hIkEL/SmnvGky79zdewt9DTDMksxamaGHtIMZj2QP7mvpkmBX05/rvzE2u8B4dP1gyJt+pklac/9quIkMDEgPPCbwkJytftQ1S82NJ5Qvc8h0vS8zZLityvXEPnMEIjkq+C1jMmRVClQvaIljSO8NRDF8gjiOc1VcunwvX1wwdwrH9VMyMYR7wSLtGY2G/HhrRUERERGwXLPxjwEC2dD4npPb8Wx3bKbC8tiEaTbYY1TnFu+TvMev2J59T9R1IQHw5CscYc/W7Z2ZegkWwMmanha5d3RoipVQRdPF+YmHKjdWcGL7yOHIFP4D3sZQMYVXxB49EF0+gmarX7R9Sl5CVyddWofv1qjgsbaXbQ0fWL3oH+2hWRKLUKONQKnUgi2c02e2xpaZWom5mT06gWhEWyCf5S5PEnVSBnHFsbREuOiovkmvv8Iy4t1+cz/QT/FbeOumQ3X3Im2f660PvTz5jUccOE7Zs7sm8sXtcb4FhEsZ/pAm6I7z+pg/jQI65m4N1RY4/GWoPSHd8yhg0GSLfMeFrj/BHPMOZiUDLv6KKvVbRDOcY/3PiFMMdE9iQrFzWzQd9AzObbaPEYs+JshvzmUk8ZtkqWIUNSHJYqQcrpw8vrm8mtl1xl+7PvHg3kFGqdlrOT9L8RPYH7NXGcaT8s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:37:45PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/vmalloc: WARN_ON_ONCE in __get_vm_area_node() on atomic
>   kvmalloc()
> --
> 
> commit b5a4024f17bff0a7c18243c940b773dd42c4d2f1
> Author: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> mm/vmalloc: Bail out if in softirq context
> 
> This commit replaces the BUG_ON(in_nmi() || in_hardirq()) check in
> __get_vm_area_node() with a WARN_ON_ONCE() check that also rejects softirq
> and BH-disabled contexts and returns NULL.
> 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index a4c22c569b1de..fe5bdb4fde52b 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
> >  	struct vm_struct *area;
> >  	unsigned long requested_size = size;
> >  
> > -	BUG_ON(in_nmi() || in_hardirq());
> > +	/*
> > +	 * Reject interrupt contexts, including BH-disabled task context.
> > +	 */
> > +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> > +		return NULL;
> 
> [Severity: Medium]
> Can this trigger a WARN_ON_ONCE() splat on valid atomic kvmalloc() calls in
> softirq or BH-disabled context?
> 
No.

void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
			     gfp_t flags, int node)
{
	bool allow_block;
	void *ret;
	const struct slab_alloc_context ac = {
		.caller_addr = _RET_IP_,
		.orig_size = size,
		.alloc_flags = SLAB_ALLOC_DEFAULT,
	};

	/*
	 * It doesn't really make sense to fallback to vmalloc for sub page
	 * requests
	 */
	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
				kmalloc_gfp_adjust(flags, size),
				node, PASS_TOKEN_PARAM(token), &ac);
	if (ret || size <= PAGE_SIZE)
		return ret;

	/*
	 * vmalloc uses naked spin locks, so it must not be used if
	 * the caller already holds a spin lock that can be used in
	 * a soft or hard IRQ.  Use heuristics to detect this.
	 */
	if (irqs_disabled() || in_interrupt())
		return NULL;

--
Uladzislau Rezki

