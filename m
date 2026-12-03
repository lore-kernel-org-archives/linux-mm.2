Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E597F606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=biGXOHBj
Received: by kanga.kvack.org (Postfix)
	id F17C56B05BB; Wed,  2 Dec 2026 20:17:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEF6A6B05BC; Wed,  2 Dec 2026 20:17:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E04736B05BD; Wed,  2 Dec 2026 20:17:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B8E386B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:17:31 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 077D1A7D5B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:17:31 +0000 (UTC)
X-FDA: 85500909102.16.566B19D
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	by imf12.hostedemail.com (Postfix) with ESMTP id A50224000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:17:28 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=biGXOHBj;
	dmarc=none;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	spf=pass (imf12.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796260649;
	b=FmBlIkFFDB2w2fi5+zWGAPT/pFQvN8s4zpzvNxEUUScqP3X7WEAhqN8ZSohdBBZmPUFash
	oZXbDp9aeAbWEmciGqoZ7kKWtxKOmNEW59Q0zU1lVX0BbnGTrhCx/IKcnvtvE5MQq+i10E
	E9EyJoo0Rea+EB/uTndeR/AiYMOWy/8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uX/7lejOsHs1DK8otvS27iPzCLb9j0eamWEngzyiyz4=;
	b=Vmwe9SOLQHGR0t/VtItbVNEt6OIgalTZ8Y1vJhlX2+OcNQUcCVoqdQC6gGXAHJaM4OwAQP
	5EVTLzqweUs3syt67fogMpUEJPdYl4rzfQbCz5UgURguBnbclXo2sKHlMZwLQM5mqOh796
	bnyqSwJwSk/hVqx82TJFyrcIy+gVa0c=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=biGXOHBj;
	dmarc=none;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	spf=pass (imf12.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=1; a=rsa-sha256; t=1796260639; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=A4gaFi/7rU6uRSIb+jO5FXVschEcs1wzkQZNI9JaoafPllTOTYUvBHv5+3jH1c3+c1m9lqCJ1xR/XOMt/DuDlHxTk0yEzxG5xhYS+nkkqPzwENP0C2HguTb1/8MS507NH9FqrXxlJeUSj3awnkHY2xDQA+RkRuldnrCH4JKGJLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796260639; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=uX/7lejOsHs1DK8otvS27iPzCLb9j0eamWEngzyiyz4=; 
	b=NlmVKbDM+BguvHdXzbkTw3k5TAcYEsheY4wQ3o/CSy5M7pn4QIqS0PoH9PSeHCZyWp7J1v6EF+A1HPNLArf6vQHmdL/mOqWC8oNYuFyIKho6wlOKpDxceyr0GbGv5YxPXZjvCnE+sns8/j2XqZrkGTb8CxwBSfhxAMH/de/vZRU=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=biGXOHBjPvaFv8ao9OvbQKuwBD8wemHNsxsG92Bw5mgKw1kQziuAdXGv/NBAwLO/w+wkIEjhc37eZeAwFHNmM8DzovTfE9fadh9BWFwN7zWSEBMlbLucgWtUj1XkZKENSSWSki1IAgg9A1krWL3/gFRlu5wmPbZ7WdJyZTnUPWs=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=uX/7lejOsHs1DK8otvS27iPzCLb9j0eamWEngzyiyz4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796260636804531.3011633421801; Thu, 3 Dec 2026 02:17:16 +0100 (CET)
Date: Thu, 03 Dec 2026 02:17:16 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "Florian Westphal" <fw@strlen.de>
Cc: "netfilter-devel" <netfilter-devel@vger.kernel.org>,
	"linux-mm" <linux-mm@kvack.org>,
	"Johannes Weiner" <hannes@cmpxchg.org>,
	"Michal Hocko" <mhocko@kernel.org>,
	"Roman Gushchin" <roman.gushchin@linux.dev>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Muchun Song" <muchun.song@linux.dev>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"David Hildenbrand" <david@kernel.org>,
	"Pablo Neira Ayuso" <pablo@netfilter.org>,
	"Phil Sutter" <phil@nwl.cc>, "Shuah Khan" <shuah@kernel.org>,
	"Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a2397a2879.65ff3e1a693887.7059125950252366825@asgari.net>
In-Reply-To: <avuO9UUriolRoRg8@strlen.de>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-7-b9cc30819997@asgari.net> <avuO9UUriolRoRg8@strlen.de>
Subject: Re: [PATCH RFC nf-next 7/9] netfilter: nfqueue: reserve capacity
 against the bound owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Stat-Signature: ni8pjwu18mjro57eipix4yjkd3dzx4rb
X-Rspamd-Queue-Id: A50224000A
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796260648-824390
X-HE-Meta: U2FsdGVkX1/8K7fZlt/07eLq9WLyoyfG/9TBUZtNU1NFGIyHYACl0aubVPwiUFdyrLIxD9ZlirxabuLaiDyjg+V+s0MHxUKbpa0QcBhkwmMwRU7QHvuMSl1TBVd3G7YasgjDihubI2E3GERg+YwryX9++I15Srs6BQRynRs+tmBSaJCJDHajZ1IKUIeLOLFtyAUs81hi0IpxI29C/smY20D5BvasLfajmNvBmnPxg7oKR/MICseS762YnVEg6UW6Qvd+N3cS64uDC8MFnPCngFxmtd2iwDccKLrxU/o4wi0YegfJ6mJ7w8cg4TuJ1SHz83YIU0nwSUZaCo/x5bh3GIe/iaEsNySokNYWmUIXAdirjANrXA5pTgrTZ+BLOzkpVOyPsDRYvLjGUf6LYEMN6bMJi//3YRG7F5qxYRXYVnxn0aGwAXQdlMHsY7UpmNokIdWKpb1kgZ4tgyvp6q+caFN4cUxRvLCZMBdcNm18eHu+LfU8j974Gz/z3jQHVC1UaW/T3oCmD4ziqR6FHHlwRS9hGCRty9wG/IA/2UsKRd1hiWtsglz/YeKQNjs9Zx1ZiYz1gWUx1/wGy+mdfuSbmBJAoBJDNcBGKLNLg1Ux+l8jVK13RvBgYoSJa8zKRylhS7EQDXdgU1pPK9LADFbtZhEBtpJ0J1UpP3B6YO44Y3Jwkw2yMIKk4PdmKQhIWse9I6pPuTH0akWjLDR/nJ5lmU0SXUzoOD2M6eOQ0OiqmCmVoytZSemk2OaOAcwLyaLeOyx2KHZ0PRYeWNHowYGWcJjdpqgoFcbOFs+9N0MRyRw6dMVOSUj9akq9Ufv22gSps0/J2Auq0HkBZ+Rp8Pi++c+y967yaR5q2tEd/b7F/E4LSYj5s34jV/CULnzSjK9YKx1cXU1VdlKY81TNiM+uPdOn3QBV2SQW6306FuACyrtlFzdJtdm2NQFFeXiKkVjp5pxI4betngqnvmzvobJ
 H/8kSyTV
 82xYkxyB/LLWpxISdzl0/ijEJ1DebMKRVputoglQ24cN1XyXbj6EeYgccku5FXTfr0BWRtboN6cc9MGDDtGp2uC2uB15FD4vNs82jiNpnUj8aPVzQrCkZ8qsjYNAN43Rb7lf8aN5SaNrYzXnFLIw/wVYWJ1GHBJPb95NBlb35r+ACMHjQ4pm0Sy5bju0ZX5BTgW0Y+uOFVZVWStt47bexVVcIW2NX9NTEncomqu4Ocs5SFK9tX6BTtytLMx6r1U3pjnzrmTbOgDfMG7SBS2T6xxTeUgZFTZXnkHYL6p7iFC4JQAzz1KLVDj4lKCh2UySbznp5nVnoI/JABXfNc4LWTwJGO58ohWhBPXViVVtKY4TvuFVO+LvsjJu757gG/Z0qzLSUYI9yuEQKiLYwFh8ad1P+UhnTuGDg2M4LMA/CeXTyY8zwGYWgw06NkZ3ctubyaeZuzxmtbCOM8cTh/THy/+Qt4xMdgjfYoOar9mpbEvUs4rFlQhw4PYkstDF5ce387q8lupisYVq3wG6NRBW+fXH03zGgJnlIVQ5DWOLQMBXdYDxKkKB/Nc5vGhJXO7CQioRdhZaaepETA0b0hzQUuPjLDFT0nDqDeODGiACg3i24+Q6bkCnALE5svcoGFqFCpnjiP/NB41wfbYHbatdkwyuRILjr3sw200z5wZo93fyH1ta2AGa1hECR0EKQfLM9Q4lNfK18p8m/XkVZh90sUclIqxlKgtVEQ2V+SrtV6S5AuyJXRYcCIlL1hiF0V/f5ye4s3srFuh06NjHvkMcV/Zyk3bCVDpQMnPGBcm+qPrmjrx702Fce+SEGgabxXNBUKBuFykL1XqbnqPUPvxBmDCZ4NemuppG+VrkGZq0F+z3pTV7PaAkskhDqRvBfV/HTdaAZ7/FXNQ3cPLPTwDDDRlqO+6C52eRb4dbn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

> This is rather complex, do we really need all of this extra machinery?

I added the worker so a queue that was shrunk while full could return
the excess charge as its packets drained. I agree with Chris that the
refund can wait until the next configuration change or queue teardown.
That would let me drop the refund worker and its mutex. Verdicts would
just update the queue's byte count.

I'd keep v1's choice to capture the owner at BIND and take the first
charge when the queue is enabled. That lets userspace bind a queue
and set a smaller limit before it has to pay for the default size.
Does that fit the lifecycle you had in mind?

Thanks,
Alireza




From: Florian Westphal <fw@strlen.de>
To: <alireza@asgari.net>
Cc: <netfilter-devel@vger.kernel.org>, <linux-mm@kvack.org>, "Johannes Weiner"<hannes@cmpxchg.org>, "Michal Hocko"<mhocko@kernel.org>, "Roman Gushchin"<roman.gushchin@linux.dev>, "Shakeel Butt"<shakeel.butt@linux.dev>, "Muchun Song"<muchun.song@linux.dev>, "Andrew Morton"<akpm@linux-foundation.org>, "David Hildenbrand"<david@kernel.org>, "Pablo Neira Ayuso"<pablo@netfilter.org>, "Phil Sutter"<phil@nwl.cc>, "Shuah Khan"<shuah@kernel.org>, "Tejun Heo"<tj@kernel.org>, "Vladimir Davydov"<vdavydov.dev@gmail.com>, "Chris Down"<chris@chrisdown.name>, "Zhang Jiao"<zhangjiao2@cmss.chinamobile.com>, "Song Hu"<husong@kylinos.cn>, <cgroups@vger.kernel.org>, <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Date: Tue, 17 Nov 2026 00:17:09 +0100
Subject: Re: [PATCH RFC nf-next 7/9] netfilter: nfqueue: reserve capacity against the bound owner

 > Alireza Asgari via B4 Relay <devnull+alireza.asgari.net@kernel.org> wrote: 
 > > +static void nfqnl_mem_refund(struct nfqnl_instance *queue) 
 > > +{ 
 > > +    u64 pages; 
 > > + 
 > > +    lockdep_assert_held(&queue->mem_mutex); 
 > > +    spin_lock_bh(&queue->lock); 
 > > +    pages = nfqnl_mem_pages(max(queue->mem_limit, queue->mem_used)); 
 > > +    spin_unlock_bh(&queue->lock); 
 > > + 
 > > +    if (pages >= queue->memcg.pages) 
 > > +        return; 
 > > + 
 > > +    /* Shrinking cannot fail. Keep the packet-path copy conservative meanwhile. */ 
 > > +    mem_cgroup_reservation_resize(&queue->memcg, pages); 
 > > +    spin_lock_bh(&queue->lock); 
 > > +    queue->mem_reserved = pages; 
 > > +    /* A final drain may have happened while the refund was in progress. */ 
 > > +    if (!queue->mem_stopping && 
 > > +        pages > nfqnl_mem_pages(max(queue->mem_limit, queue->mem_used))) 
 > > +        queue_work(nfq_cleanup_wq, &queue->mem_work); 
 > > +    spin_unlock_bh(&queue->lock); 
 > > +} 
 > > + 
 > > +static void nfqnl_mem_work(struct work_struct *work) 
 > > +{ 
 > > +    struct nfqnl_instance *queue = 
 > > +        container_of(work, struct nfqnl_instance, mem_work); 
 > > + 
 > > +    mutex_lock(&queue->mem_mutex); 
 > > +    nfqnl_mem_refund(queue); 
 > > +    mutex_unlock(&queue->mem_mutex); 
 > > +} 
 >  
 > This is rather complex, do we really need all of this extra machinery? 
 >  
 > I had hoped we could do the memcg equivalent of 
 >  
 > vmalloc(4 * 1024 * 1024, GFP_KERNEL_ACCOUNT); 
 > on queue creation / instantiation, and vfree() on instance destruction. 
 >  
 > The only minor inconvenience is queue limit reconfiguration.  But that 
 > also happens from process context, so it should be enough to just 
 > do the equivalent of vrealloc; or, if memcg precharge cannot easily 
 > support that, just vmalloc, then vfree(old). 
 > 



