Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 744FE606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YQQQru0C
Received: by kanga.kvack.org (Postfix)
	id 946446B087D; Thu, 10 Dec 2026 09:55:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91D946B087F; Thu, 10 Dec 2026 09:55:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 833186B0880; Thu, 10 Dec 2026 09:55:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5C8A46B087D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:55:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3AB2F1405DA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:54:59 +0000 (UTC)
X-FDA: 85528370718.24.B369D37
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf18.hostedemail.com (Postfix) with ESMTP id 330C61C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:54:57 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=YQQQru0C;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796914497;
	b=Aayuxrb5M8NOmg6VPCoBKf1RO7NVIO3//i6jhCbi9630pcc69UaklmHLHbxnN3khpNWHdD
	rxg/vfHjLGyI7blRnxjEnLlyVk2YNPoJ9VMbunlnCMyhD1sNYDnY1NFmDXHRETjbnwA/bT
	LNhIpd5mUE3MmW2BA42WRppGSiabMqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796914497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
	b=EOzyG+/iJ7t4c/+eKml1ecUue4eYnb5sLB5c5BdGyqbJhStIr+gKxNF7uZDWFcfeJONriA
	4KufB8UpQUdKW/Ty8PkaXxyAKf3p9Iuhfy0Qgw0WZSsm6b7AJjC5UzDoiO/rkcs3qfgbyd
	JWXmAjdkXol247cr+DSMHmQFY4EDbaE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=YQQQru0C;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so1383220f8f.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796914496; x=1797519296; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
        b=YQQQru0Cq97p8IhyDHtXEY9XuY6N79ZwxkDB+Rlu5V2cLZkkeVuY6sRRFZkAderCQk
         uIr/bgOlvuMMOrpEGwvH753EL5fVeAiY7zu7WpJgSlT2e7NrGUXMZ2mSe2KlK/rkkJhM
         bjUg9vfyPDnUTFjMZq3FF+glremRy5tDUdR1eUt5RKOkIL4IgpLUZTX21nATKdHVLfYb
         lslVojwjZbQsQOY0lybt4aTctxmK4G4Kl0+5lJl6zWmI0viW7YSbockxCjo8w8OhLiR2
         Da4Ssf3kmiXUggSPatAzH+VjI28+DuQ8Lu8ODYpR7XynwxldFsqy+Lyh5YLwsshM/meA
         vpig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914496; x=1797519296;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
        b=JX2pb22V616VTnNjbKjuD25YyfPdmd1N7yWUwInMZ69zTp3bqPJ3gzeBLqBkOF37/F
         C57hG8eXcLgQQe+tqJzKBcqxh641Jq+PlgPFTp20wFiTy5p5itLYuSMCvBJOas8UgkFh
         5kjHTCuCC7HLhw9WhKECFf2IlmgF/K6LshVRlXC8shfu/+vAYwjsePxVCBIMSyg3spyz
         +Xsd/xdIgkZT66H8apaf/59BNxl2z5rfsZV6mg57MUgINnWVAVz9NJKcrHuvzLdfX20c
         y5RQNiOWovXqMPtgnNfL24fOWnyJPGt92cMeekvbmLx4ZMtkZsxZhdAo2d2KWVlcVyzn
         1tGQ==
X-Gm-Message-State: APuU4Z9oJGWdPW+cEcVf9hx+k3H0BWddCPUCVZeC6uwjzFdtsepqGkHB
	m488+htAfznXL0PhVdmtfmICBNLd2S3exnnh/IkLurQ5vNiIvbs+V2/G0f1eWsjlhV8=
X-Gm-Gg: AZFdTZfU4CJntgsLF3LQSwsbVUJQ0ZkkLw2+SHI1j6j21aItmrzDceFS0WC946Ijwp3
	3BCT6hKQeJKG2bgoMWZ5SoyiSC67pSdnOth+gGqfwAKMeNBg+B351O8afH9GWzZthcfCpeMoK4c
	CJe0fqGJ1wSMW+bARfziBo/u7fzpUtwO1cb8xxZ+cipxFTkiTlsI3V/aYr3FrQMcV7fW7eWp4KX
	9I43YXEtDTcvrDboUe8hUacQQu9g4x/XlLEJlE2BOnKM/J00Kkg0Kr/S0AcYOJ1msnCsyJZWUhP
	YHYlVR09QZzeeNxRIx5FaLc/vkyJWNrPnYIxztCY63v3520nzBOBPiq6tjRJiEmEcICtAgJi99i
	lp0BVMOMQFvKPcWB5ARo9LR6olWaHPbvmOqiplP1PKdJrZlssRmD5gZxAGbjIWxbsIluKi5wUiG
	0RtdtTEDQTcW7FkFn3Vrnk3VCLawSA/MhEEUclVcJCXbuwmJZPm+7batj9VZ3nZz9Wv2758YD+y
	fBjJC6qyRnT2sV0dmk52VhGShy1y3uOx3cohhtmST0xzqB91ba3YfURd5HWfc5p5H/gF/ucJUIk
	awi93VHBCOcQxpDDt154LGRExm6Ibk7LtUbdcB4gC84=
X-Received: by 2002:a05:600c:3b89:b0:4bb:e287:f4ca with SMTP id 5b1f17b1804b1-4bc19d9d88cmr50312775e9.19.1796914495791;
        Thu, 10 Dec 2026 06:54:55 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6bedsm14568174f8f.1.2026.12.10.06.54.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:54:55 -0800 (PST)
Date: Thu, 10 Dec 2026 15:54:54 +0100
From: Michal Hocko <mhocko@suse.com>
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Baoquan He <baoquan.he@linux.dev>,
	kexec@lists.infradead.org
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA
 (no non-CMA -> CMA migration)
Message-ID: <axq9PthA3hlN6G3V@tiehlicka>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 330C61C0004
X-Stat-Signature: 1y1zka5zdw77sng68m1ey9pifiyojgmz
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796914497-239981
X-HE-Meta: U2FsdGVkX1/cUx525uxAZjFGqmIWhQ34L5beN7KjsiOrsVITuYUvRmZVWQOSMP1GMmPMPRCtgP18faJUPXJdIJnsFd6QuxUET8beBZymQaKED2TA286OQCh9N6M2jV4f7OyYhTqhzF5gxyQ9pW0jxkWbGiRVdj9qoZFqRfb73ElA+INOktY/EJmCKNRImrmBjxcJiG9kHk7ttSyYXJSU+MVJRk6VDkVAoObkyKROvBWDYuPPR9h9n3U7i4vhGQJ7vm5M5NJPPa76m8WQgPVjfUMk3+AiPx4+pbuWSd9vl2lR5EtfM1LjMgNUHXDDtMz0YE8IkkCueSfB5ukPWADaHrmFcmzmq6i5TCSi1Y5rtbG15lYLxBJHvtv2nDn9KOgHgxITpU1jXRx0/JVH62n9OB7EE3iGx4GQuS8BtAUqSPTQ70hppmqNDDtVm1j73sZpufkTVZwlKKUUySRvhy3kjWjWfq0AktKY+ikbH5Y0/6dUq+MXclrW0XSWKTm2qnOKFBo1QkXyewHCCovsdOn5f00QTRXjXTC88FQOO/0KKTdWsEyb1gHigOvuo8n5LJIRxfr7D7+OgRR0CsfPp547B4cRHvN2ESi11i+Q7n9J/IQamkASNfrvfw4huKupLyvvagMULtzJDnrNXUsZTys80zfLd5uT0eLCSTyIl8It2PMDgYl0OOJG5eoz2JV31mPjnRqq6jL6CNgYqgPu0f3J/xuhEpI3ClR+PP8hMkKk9Sd3gYxtpywHi3JpayvQb1ngC5HRsznTOv9QmauG9k2tlpqs3G4MyymR7WiZq+HbNoTHu7XVbkB9XBYmCXCoxp4g5Br6vikUpRIfJST4YEUcGrt0gr3YVh+PH29rbTurFvwo/KswmNezZvA1czokRiFfta4UoVXlFoen3kPd3Ftfn8eG/wk7dnVGOHs4uF63yDT9aX71wzjBtQQVyE+zEUcJA+hAk/AyAWQ2/2rreyV
 /dEm+TOx
 znZADc+EKb7cLo/mhD9/ckFmmohJVM5yOk2joSaJbzhYtCzFHUmHIaPV9C9yrmk7Ypb1EeNZpQY1TSg4bYIoK3PthXJXymRgz44Ic6KZMbpwEvPuzlFLFzhBINi8iUCf3gLzRFkIsGQv2F8YpBFAn3QqGllABO/gUWN3GB0fCgHVYYA3w+QSgedQTB6DLzq43EZMxTQiUUwPpO5R5RacfjgW3dw4FScji381m3g86OXhP6v+OfwwoT2r/fviX2G/l4jcrfDDsmd67+VSxPeLgJ/YGYQ1rZnHLJrAfKoPnHEmOwn3NFWwOLIbaxpolO9AEiMQGssN8KcQ/oYQQVwF5DSRCS2Ogtp64QaZA9qPrHVuS3XkYWa6CHSUmylgMpNET1Qz36y1D3AnlM/mJ64jfZ8C2bChMijT9Or7/0bThH3oe1eeBOYqDdkfmsE76jCgeHgrj+A4517joIPZuFzehd9JbwR+IL6WIaDqMdNzas4EpiYKPFXlsFsjUzkDvV/MngQ6wGYFiJKiEu7QEyoVtKGDlCZDcMFZoq0QGa9hHsVOQop2UTXzMx7HhCBklCn8el/tog7dJstwvirGHZVX6QIRSMvBOSCKa16IWCqsZ/Q2p2DoaTBXQ9iB/M92Vn7BYcujLQLrilS8mUd+KRCDcHMHfAXTirdrND+hu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> Michal Hocko <mhocko@suse.com> writes:
> 
> Hi Michal,
> 
> I have tried responding to your both comments in one big comment below.
> Please take a look.
> 
> > Sorry for cutting your message somehow aggressively but I suspect that
> > with the current CMA semantics there is not really much you can do about
> > your problem. You have reservations and expect you size them to your
> > known users. From that POV you are effectively creating a restricted
> > resource (similar to 32b low/high mem situation). You can (ab)use CMA
> > ranges for movable allocations as an optimization but at the end of the
> > day those need to be migrateable away to preserve the original intention
> > for the CMA.
> >
> > On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> >> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
> >>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
> >>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
> >>    swap-out makes progress), the zone is declared all_unreclaimable and
> >>    the OOM killer fires despite large free_cma.
> >
> > So what happens when you have your real CMA user to request the reserved
> > CMA and it is occupied by movable allocation that simply cannot be moved
> > because there is no target to move it.
> >
> > In other words isn't this just moving the problem around?
> 
> Not necessarily.
> 
> Ther is a CMA user that does not need CMA till the end of kernel
> life. They use it only just before kernel performs kexec. This is KHO.
> and KHO reserve CMA at the beginning of the boot and this CMA memory
> remains till the end of the kernel life.

OK, this is similar to crashdump kernel cma reservation.

> CMA area currently anyway are used for movable pages. It is just
> allocated based on some conditional rules. What I am proposing is to
> conditionally enable (which will also be configurable) [0] the migration of
> movable pages to CMA area. This will utilize the memory properly and
> avoid unnecessary OOM caused by non-movable pages when certain CMA area
> never going to be used till the end of the kernel lifetime.

So essentially you would like to consider (some) CMAs as a memory tier
and allow demotion to them, right?

Whether that is a viable plan I cannot tell. It seems that kho and kdump
are mostly piggy backing on CMA just because it is an existing mechanims
to have a reusable memory with some constrains. Anyway I would look into
how/whether memory tiering approach could be leveraged for this purpose
first rather than inventing a copletely new approach.
-- 
Michal Hocko
SUSE Labs

