Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AC30606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=OoSyUpEM
Received: by kanga.kvack.org (Postfix)
	id 90B586B05B1; Wed,  2 Dec 2026 20:24:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E2D86B05B4; Wed,  2 Dec 2026 20:24:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81F896B05C4; Wed,  2 Dec 2026 20:24:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 23C186B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:24:15 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AD8171C3CA6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:24:14 +0000 (UTC)
X-FDA: 85500926028.17.B0E8B32
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	by imf31.hostedemail.com (Postfix) with ESMTP id 11FC620002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:24:11 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=OoSyUpEM;
	dmarc=none;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	spf=pass (imf31.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796261053;
	b=eWVJP2vZlXzH5RKp0hQTgmI64I7qikoY7l780mObx/Lz2WWVfIX09kxgZ90fkBraZat+gA
	823EPqFWijWIbLDcvjysWnMGIvjB51AzCe6XTI+R4fvzqW0tkPw5YdfObWIk35nn7RZ36P
	PYDvKsEITT34I5BqxihQ94StaHVxYR4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=stOpbKJR9rvvJYXmo7eGoixQS75g8r1c4iRt5WfX2SU=;
	b=SeCJLqXwGudP4eZDfyj9LV2P5cyhoanJhrOS7a3T0VDYwIXUpPlS/3O7zZZzJwTEk1iod/
	U0t9quGYqgF6Da4rJIlVq+Dhdi29tII6vXP6BXQKxDM6Dv8vWKZ3p4Ak8VyWdT0SCwZkWv
	Pww0PO2TVEPUU0cYrp8CPglJgl9fzqU=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=OoSyUpEM;
	dmarc=none;
	arc=pass ("zohomail.eu:s=zohoarc:i=1");
	spf=pass (imf31.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net
ARC-Seal: i=1; a=rsa-sha256; t=1796261041; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=BQAuN1EZOOLnatxn5I++rM3sU2WQoSNQwsvpoVvoQ/p05IyenJSNN052B96krmQ1NJFjYqUKw8PgU7SPC+qS+Ufp1OTnKDUm8gB9pG7cbabfFi5Ag94kPpxYJLuHca+k4DRlcqKXAFwIIjC1vQtSy/yO/BFuVS7csPT62y+yqV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796261041; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=stOpbKJR9rvvJYXmo7eGoixQS75g8r1c4iRt5WfX2SU=; 
	b=Cg/saayvuTsBWDeM/auHC7vqc6Slekmgjco9vWiMnIQiQRysac3a1VXO5fmUelKEeNFKOTfG2Ud91eoMtSvQvudC8LEYLPbbZnySxUNlN61sZEicGWMiwDV5F1wos4Ft+23tfefuqV25v9LnTyvVC2hpN2DtqANvw1/jESF2BKI=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=OoSyUpEMoU9sr6x9q3oUU1tEpfL+7v73kwnWrBbogmRrkTc7nx6DFZgynEf5pQ/lvA4aybnRdLSw6EEk/1uPRmAO/pkd93heba/RYq48huTIcwzzaAvOpxFPE/QqI0etHyLsTtQSviz/JO907J0biUJytIk6HMD1jRZ8phtxqJg=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=stOpbKJR9rvvJYXmo7eGoixQS75g8r1c4iRt5WfX2SU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796261040407239.82189989196013; Thu, 3 Dec 2026 02:24:00 +0100 (CET)
Date: Thu, 03 Dec 2026 02:24:00 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "Chris Down" <chris@chrisdown.name>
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
	"Florian Westphal" <fw@strlen.de>, "Phil Sutter" <phil@nwl.cc>,
	"Shuah Khan" <shuah@kernel.org>, "Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a23980510b.3d4752d5694007.6472714936139772114@asgari.net>
In-Reply-To: <av0dwzvTBXXLqWCa@chrisdown.name>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <av0dwzvTBXXLqWCa@chrisdown.name>
Subject: Re: [PATCH RFC nf-next 0/9] netfilter: nfqueue: account queued
 memory and reserve capacity
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Stat-Signature: jc46fjfubf1rkqq786uays43kfegnigg
X-Rspamd-Queue-Id: 11FC620002
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796261051-593303
X-HE-Meta: U2FsdGVkX1++AKwtkU/ACVqCInFR+hR1IlugbJZZsWw/Ki9T3O1R+KmCD4F7dcM+Zva+WOiAWyvZflJh4yx7dj9XbSjLuaKLMlsNUdgUeR/DNfvmB/aeKDmGRenwSxg0ksrEFfPRyBCAfNDEbzhpbXORLVvWQR9spf3GqpturWfU2o/SLJhjc+Ipp78L414O9fcXn636h4T7ycORO3kgT7psvkHleyIr8UMZOJ0M3DL8i88mdzqVonrIZ0iVXVaxxkE+huvNmkCbH1F9jl6oIFH6BpiVWEWriuStP7ajQvy19C2Al5IIbg3Y2jOoj8Pm5gqnsadEzOAVrrKHtwtoYqwN8QvvOjvbiHDYRT5SfhB1KO1YZSAhEDCdaNabOlvwskEJoossn5xmHKavrPZrEizoWjMBNez368PVjUp1fUf2+W5mRDZU+O6nXO93FyMOVrCHhq8D89UszAnQWf46tI81Jq9g6NGELmENl+kPIgPFDrQuNe0Ps/ZRv09hSgHeJr/Yng0LMWCpkPTSKFzM2LefZ946UH77iO9tKlXCaZ1Wj5MECvdRhqy4/jKGkZhsjo4mXED6Oil4Ya0NyJc2bDQ9/LKcZ2sQEgNHKbIE5QCnuETPkAVwcQ/Qvz0tLdEcqE1tZkGi6wWVIx2LnPWFSlZv7VzxEy10BgfWRn+MJIkD5eDUX85j4A957VnQ4u4CCu/TCrCjKh3xFrnvXHHIW9clNOdWsj26w+aQO6j31dzBSomj6eXc4HEMhBB4ST7/6FxuCT9GwHjZ0oioUMVnTP5l40DBCquMI2ikVRr1pELPP6Q9caw7cjntRzp7hYWqqAStV6PVBus763lfLQCCQmWv3KxuMunBCMWjoglMDm2WCwGolu9HGoPSLK1NEwIzDU62VK/zYdLXWDBWeQAKZj8Io4alzpEBaeb+Wiw40RMto2bJDxtP7EH0X2Byklhrj3as9trS0eUT4eWpkJj
 pmbnwi2z
 ew6cGKQHmtxs/Mbv7A4GbXfaPXl2owTtRH181nm/Uhn88rrpgTezRmTz3ZngDlseSJwLQW9SmSOCi1K6pKjDjuozeqpU40d23vuJUzRLMrQYV597EI3UAfGp9aJAYKR68yvP7QSfCRaQBrJDHlhq3poSE5KP1Yz0vaYLLoc/421LPNnRa5vrH9DKoIrw+bKlwTmIX6EhlFTCtF/TvQ2tYaF0WN9sL5HNly02DT3ST4MEHb/xAz01Fs5ODeYsRKbGSfvYKlP4OXbTfoIZIphpFI3CdrVHH5NZPHQDM1fwdWECW/Grwi3gLDC5vSJQd9p9t3gtYgUcxUhc+JhiScBtHB6KaS6qd9ZZ1Ulbrm73GXl7+pvnPF+CHh3mmx8/cjSEXKfXr3axniLIXBXrq2icXx09eRK3K6UpXhbej5UohSaS51OpT8d4LzTjqyEPEGVxXs4CEkCGjCsp0XPJqMFfrLvzK/3Asne9c7JtEyYC830tZtcDY/sNKoUEt2aHw63zEQssrovq3+t+aR6Fo5NtBUCm6qpnapO/teZ7RLpYtWqoxxcomnBydXOj/B4gKM2uDRAxzrs2o9rlfjom0OickEGhA5z3FRhNSxRhasIK/T3dIrvJ/y+1AZkAhL/oc/qw20YRoQ0yFBJ6DIESoJyMXMAJsQC0/z5j+jDXzuIW+GBa/mBmQ7WYRyujntqrxFbw95YCi8RnDGZPOBlAp/Aq7zX9n/BDUHQcKoM2RXJtLBrCz9Fx+mdkCUm+Hs50Af6qUeSTyZxRnnGKByawIn4Y1I2DSFIM5+XKrxOurs/FAiJ6hqLIiEzCM3ko3nK1RpNEUs3O1OqYWiQIJ2qHg2o0mtf8pTnzl4ar4P40k+D+yFJbQUx8Pl2/msAaiuygURcOJ0OCoOZtAoydZWIUVBUJyiQSmC9aC4MoG/aS1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thanks for looking at this, and sorry for the slow reply.

> They would just need exporting.

I'll try obj_cgroup_charge() and obj_cgroup_uncharge() on the objcg
captured at BIND. On my base, the helpers take a size_t but use
unsigned int for byte counts in the per-CPU stock. I'll check the
largest charge and refund, and what happens if the owner cgroup is
removed while the queue still holds a charge.

> most of that memory could be reclaimed.

Agreed. I'll try allowing reclaim during queue configuration and check
that a failed resize leaves the previous configuration usable.

> the excess doesn't have to come back as the queue drains.

Yes. On shrink I'll keep enough charged for the larger of the new limit
and the bytes still held. If those packets drain, the surplus can stay
charged until the next configuration change or queue destruction. That
lets me drop the refund worker.

Thanks,
Alireza




From: Chris Down <chris@chrisdown.name>
To: "Alireza Asgari via B4 Relay"<devnull+alireza.asgari.net@kernel.org>
Cc: <netfilter-devel@vger.kernel.org>, <linux-mm@kvack.org>, "Johannes Weiner"<hannes@cmpxchg.org>, "Michal Hocko"<mhocko@kernel.org>, "Roman Gushchin"<roman.gushchin@linux.dev>, "Shakeel Butt"<shakeel.butt@linux.dev>, "Muchun Song"<muchun.song@linux.dev>, "Andrew Morton"<akpm@linux-foundation.org>, "David Hildenbrand"<david@kernel.org>, "Pablo Neira Ayuso"<pablo@netfilter.org>, "Florian Westphal"<fw@strlen.de>, "Phil Sutter"<phil@nwl.cc>, "Shuah Khan"<shuah@kernel.org>, "Tejun Heo"<tj@kernel.org>, "Vladimir Davydov"<vdavydov.dev@gmail.com>, "Zhang Jiao"<zhangjiao2@cmss.chinamobile.com>, "Song Hu"<husong@kylinos.cn>, <cgroups@vger.kernel.org>, <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>, "Alireza Asgari"<alireza@asgari.net>
Date: Wed, 18 Nov 2026 04:38:43 +0100
Subject: Re: [PATCH RFC nf-next 0/9] netfilter: nfqueue: account queued memory and reserve capacity

 > Hi Alireza, 
 >  
 > Alireza Asgari via B4 Relay writes: 
 > >3. Whether the proposed bulk reservation interface is an appropriate MM 
 > >   interface for this use, including the explicit restriction of charged 
 > >   growth to 64-bit kernels. Is this compatibility tradeoff acceptable for 
 > >   the initial interface? 
 >  
 > Hmm, I don't think this needs a new interface. obj_cgroup_charge() and 
 > obj_cgroup_uncharge() on the objcg you take at BIND already deal with root 
 > ownership, reparenting and the kmem statistics, which is most of what patch 
 > 4 reimplements. They would just need exporting. 
 >  
 > >4. Whether non-reclaiming reservation growth is the desired failure policy. 
 >  
 > I don't think so. A long-running cgroup usually sits at memory.max, mostly 
 > with page cache, so resizing the queue would fail with ENOMEM even though 
 > most of that memory could be reclaimed. 
 >  
 > >Increasing capacity obtains the additional reservation before publishing 
 > >the new limit. Failure leaves the existing configuration intact. Shrinking 
 > >preserves queued packets and retains page-rounded backing for the greater 
 > >of the configured allowance and outstanding saved charges. Excess capacity 
 > >is refunded as entries drain, with refund work serialized against resizing 
 > >and coordinated with queue destruction. Refunds settle the actual memory 
 >  
 > Keeping the charge at the larger of the limit and the bytes still queued 
 > makes sense. Otherwise one could shrink a full queue, charge the refund to 
 > another queue, and leave the old packets uncharged. But, unless I'm 
 > mistaken, the excess doesn't have to come back as the queue drains. 
 > Configuration already runs under the nfnl subsystem mutex, so if the excess 
 > is released at the next configuration change or when the queue is 
 > destroyed, it looks like mem_work, mem_mutex and mem_stopping can all go. 
 >  
 > Thanks! 
 >  
 > Chris 
 > 



