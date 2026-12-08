Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C281606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=SVJuDpva
Received: by kanga.kvack.org (Postfix)
	id 84A706B05B1; Tue,  8 Dec 2026 03:05:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FB6B6B05B2; Tue,  8 Dec 2026 03:05:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E9996B05B3; Tue,  8 Dec 2026 03:05:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 482AE6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:05:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D44BD40C09
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:05:01 +0000 (UTC)
X-FDA: 85520080002.23.666C8EF
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	by imf10.hostedemail.com (Postfix) with ESMTP id EAC66C0010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:04:59 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=outgoing.csail.mit.edu header.s=test20231205 header.b=SVJuDpva;
	spf=pass (imf10.hostedemail.com: domain of srivatsa@csail.mit.edu designates 128.30.2.78 as permitted sender) smtp.mailfrom=srivatsa@csail.mit.edu;
	dmarc=pass (policy=none) header.from=mit.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796717100;
	b=mPu8xMtlW1iVRpalpUJc2M2qHgFdmoKdcWLl1QFk+mKuepD6jHI/HdabeGnvpoZnqoGsq4
	V28Btx0bTSJOJ3HpsyUJEFj3sulOurUK/h/XVNHRtA9giUcClql7O2WjJhqn5osnJLLkmr
	RNK+lGQx8fELsdVS86TH9S307bExnBg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796717100;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jLhJ8r5qA9aeD45XOGzJYYw+Bl7nxrVnUciHhw8bjJk=;
	b=uFnLk9fANAdWbPknE+MhcAbiSvQkHo+q6qcKEojtoWdhdipoEGxrYqv03DYKzok8GL+CA0
	kIrHHk0yC+oiGC37FN9ASffK9CRNiUP6XG/iocjQNTk8uAaf6s4cOdIWmDr/SiV/v+Y26J
	5QvFurPJU434UA6f4iuD6PGwkrVj49c=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=outgoing.csail.mit.edu header.s=test20231205 header.b=SVJuDpva;
	spf=pass (imf10.hostedemail.com: domain of srivatsa@csail.mit.edu designates 128.30.2.78 as permitted sender) smtp.mailfrom=srivatsa@csail.mit.edu;
	dmarc=pass (policy=none) header.from=mit.edu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jLhJ8r5qA9aeD45XOGzJYYw+Bl7nxrVnUciHhw8bjJk=; t=1796717099; x=1797581099; 
	b=SVJuDpvaKWSIa+vO9yCN2eHtNCN6Siy060ol5M1iE3uzcX+DRQpkcRMXahJVwGTNPatjMAvGXbc
	nziZjeDKt1C2wbZC+obnqiP7B/PJOb1EhaIqYLlxhrXBfJ1S5v6K4kxy6kwABZCRQV+wYMPEgDbYO
	FZGYnS20s2W+VhdboZrG8FiXiqB3F++NUS1Bs9B3eTd2zjh6CSJp/FiLkTSSahhB2rhX81poH11uH
	WCMxXjKLkiFtpvN0EhpeWtft2l64v94vrAkpCRuP7JeiVIKonMSBYT0djClIYlEiNJXFJ1emm+Xna
	19xLL5xmpjbsyEF6HvBW3nnlgJJiQKjOXq7Q==;
Received: from [167.220.238.219] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xaqBy-005rPu-K6;
	Tue, 08 Dec 2026 03:04:55 -0500
Date: Tue, 8 Dec 2026 13:34:45 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Saurabh Singh Sengar <ssengar@microsoft.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
	"dennis@kernel.org" <dennis@kernel.org>,
	"tj@kernel.org" <tj@kernel.org>, "cl@gentwo.org" <cl@gentwo.org>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Srivatsa Bhat <srivatsabhat@microsoft.com>,
	"Jork Loeser (he/him)" <Jork.Loeser@microsoft.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"ptsm@linux.microsoft.com" <ptsm@linux.microsoft.com>
Subject: Re: [EXTERNAL] Re: [PATCH] percpu_counter: Compute the batch value
 only once at boot
Message-ID: <axe6HUdvfMjVbxFH@csail.mit.edu>
References: <20261207191309.625624-1-ssengar@linux.microsoft.com>
 <axeoPj_AgWMY0FHc@csail.mit.edu>
 <SE3P153MB1824E6F8FE38C77536E4D141BE562@SE3P153MB1824.APCP153.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SE3P153MB1824E6F8FE38C77536E4D141BE562@SE3P153MB1824.APCP153.PROD.OUTLOOK.COM>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EAC66C0010
X-Rspam-User:
X-Stat-Signature: xu3sahf4paozohto3o1efjtq39akjj5p
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796717099-763783
X-HE-Meta: U2FsdGVkX19V0oofJG72kxJqbKSpZlR7j/OmG1lBJT6GUZRFpFslSaU1oFeo8r1eeTDhcCbEMUXISU6vNU5t6vaYWovo1gcWbvroNwTPu7k8z04SQhaqVSGqKvU6S8iLM7ZTFRiU3l0hrzkVB/0sbsGATzrtZi97kqd+Z7vZsemq7gteRpXKnuGRrNYWJ4B2XuJ0msi2Efml3hXYtzk7KZgtRBMOca/y0QkLgkFvNvEryvqwiDQpsMZue8t3h0YGO6jwQ1dGwvINuel8ZmMrbduPFhXPV/EZDYgIXks19XheK40e660zU/Dqxv/u+WHuyynwLFwvJ9LTOJFPHVLhVZFEm3aDHA89cP4kUpqyU4+EeI1gWLrulJfHlZjyYepK44KQbTONLxRrPPMwNTGsEQgFn/TsBCavHsBRt1ZHJ80HurgIOwEv4j9YZBtYiF5NVeBCFlZsNLhJ9l5z98+j/SwTnczidsVSgMSDuT/4658l1VnaYUzIfKWJTnQnF4+8AlLdPdgjPLuce5Gm3OC+D5eqdmRSwLS0/y0yCwpFJTtZyl38cCN+1fITEQGAZtlaQPWI8NMcF4RTWoTOgVCXHTGipdI91WDEiGm3/ZJPpjuxLES8oJljhu3zKBI2rgu67jlZZ+hW8EOzulxJQJfLk7hXGIQmh7AH/fmOb8vQfa5ld+BGl/IcYu5Q3eQS0dWPn11RsMw1DvlgnJBoM+8iL5SuBUN5RQDrmMgz0gAC7rI94QnLNvdVyj4YLoxDPPe5Q+T+cCkcBZTfUn+FvVqKukBOcZyZXRyPvNJ1g/nzA6UIoByYhifrrdZx/zVF/Wc4EiIn0jiCTQsyRiPMmSX3e2rxtB+klXOJwpkTlnF76+yL6y1VYotv5k8gPTFJ3IVryLne1snNQWCAjQRkfVfbVGK7ysec6vEI998zH4Qt2N+3SzyWhdt96K/ZTq/mGBGg7ZFeqpDOnZ/EXFcac+r
 RDJBgcRE
 OaZHOMXl0/Td/Gha+21kFRV0eGWTq4CXaptkR6T/Q1vvclnzG9BPN7kjuBTj/3YSz/gkWP0JWfuUqmf6rWnFWWrXfnCjmfWMaq/dhEonNbAXB1RWlPoEH86Qfxf8AD94NkPu9LAGP/oy446xopnu5c2GUoUsZSjqKjKzjel0gzswnigcx+wenBlWV96or+vVfKn30WeK6FkOLhjN29mMTXqa2wk0sH/7XLwiBQdhjiwwXiGdEDxkugZmJdEjejkBcNricJ6Hzd4XgeN0LLJS0cZXqeO2tppzqbDC5fl/5tl2C31L+qvquYLKHAx+OAntIkXjVQdddkU2PevnyGSuON2z5CRcBEMTC92VrxSF4ZzG5eKFZBhfVZNUp2NQGlw8l2rv/+2+7I8SE40odBCBtUnrySKSDUXvKCJ+1TBd1v9vPvb9kmnJCEDfnEZsDMqs/m8TodFmnQYH6fI7zC5a6cu2U5kAofric1K7/5EkVcMA8J/hHMLTVAiBnOMFgVP/A7jo0ozQJ1JoDVsozrDolqqf5bsPjctJT2K7WEkA/C97cS7M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:40:37AM +0000, Saurabh Singh Sengar wrote:
>  
> > Hi Saurabh,
> > 
> > On Mon, Dec 07, 2026 at 11:13:09AM -0800, Saurabh Sengar wrote:
> > > percpu_counter_startup() sets up a hotplug state whose startup
> > > callback recomputes percpu_counter_batch from the number of online
> > > CPUs. Setting up the state runs the callback in the hotplug thread of
> > > each online CPU in turn. Every run stores the same value, but going
> > > through all the CPUs one after the other takes about 40 ms in a VM with 640
> > vCPUs.
> > >
> > > The callback doesn't depend on the CPU it's invoked for, so compute
> > > the batch value once and set up the state without invoking the callback.
> > > Hold the CPU hotplug lock across both, so that no CPU can come online
> > > in between without the batch value being updated.
> > >
> > 
> > That's a good find!
> > 
> > The code changes look good to me, but I'm a bit surprised about the residual
> > time taken.
> > 
> > > In the same VM, percpu_counter_startup() then takes less than 1 ms.
> > >
> > 
> > Even after the optimization that makes it run the compute_batch_value()
> > callback only once, if it still takes ~1 ms, that seems like a lot, isn't it?
> > 
> > percpu_counter_startup() isn't doing a lot of computation, and I'm guessing
> > that the locks that it needs will mostly be uncontended during this stage in the
> > boot-up, so I'm a bit puzzled about what is still taking time.
> > 
> > Just to confirm, the actual callback compute_batch_value() which does:
> > 
> >         int nr = num_online_cpus();
> > 
> >         percpu_counter_batch = max(32, nr*2);
> >         return 0;
> > 
> > should now be taking only a few micro-seconds (us), right?
> 
> Hi Srivatsa,
> 
> That's right. I haven't calculated any delay less than 1 second in my experiment.
> Hence I put "less than 1 sec", exact value should be few microseconds.
> 

Ah, I see, so 1 ms is the granularity of measurement. Got it, thank you!

Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

Regards,
Srivatsa

