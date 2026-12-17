Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB076606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tku1XEWi
Received: by kanga.kvack.org (Postfix)
	id 18E516B05BA; Thu, 17 Dec 2026 11:52:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13DF16B05BB; Thu, 17 Dec 2026 11:52:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 045246B05BC; Thu, 17 Dec 2026 11:52:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 930596B05BA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:52:17 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2E2234036C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:52:17 +0000 (UTC)
X-FDA: 85554067914.10.87F9592
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	by imf17.hostedemail.com (Postfix) with ESMTP id 39CB440013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:52:15 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tku1XEWi;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797526335;
	b=VyrYE9TWhBF/mZaQdfFDvjts9qSXroUr5LPwlWBdYSWXR9eTeWd7VywKkc2zZib90t9Ebf
	VRUFyF4BoZvX9t9OxpwmgpzDIL2XwQZWa91zLzo1tKy3/9VPOuJ3jxAveEACDUEyGXPwKI
	5WR4XggjW96b4sueB2dhXld30JgjP2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797526335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
	b=7DVXUW/MpGExcBsf/Anue4DHaPxwlJv58ChbkfQMKpeJvYq665WidV+wbzwQMgwQmXFArX
	L05ArmIhtHWFI8tK9K2CAn5993x8YGwe8gdD8ZsRk159+XVBs9GBld7QO/GjeMiuhBsiAi
	QRJfP36wRf9lqKbAUnKpegBKGyt4BJ8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tku1XEWi;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94a08e4f95eso94861085a.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526334; x=1798131134; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=tku1XEWiqiHs+N6yAWDsyHmn1Ju3BQ8FJqp4xuGxlkFs/J270AFR7IXdzbdc7lH+Ug
         EQd0aIFRmafXxP1ZzvHlXNWzKPCrbnAZzbF4GWSki5/LYU70F4doLrSiNhoyjKjyWYBA
         VNEp3tCEFYkR3kbK+CdouBt9FvfO4BA3/bOc91tus30EbYvyzFW+XjkfI7hqi9L68aKC
         mgpVddBO+2r7shoddhiFoPHxIjJLYGBllAhTLqvgXNmk4bri1hiF52y46bkF9awqiu1l
         qAexGONZDrBRK0wFoso0QNf77ViqbLHm0lmZvAFY2gvDKP3dITh9I08PtgoSRi6UlmBX
         7VxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526334; x=1798131134;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=NbSFd6OpFrJPjWi9hy7XOXLSyzYA456vMer71kfEX1b+WZpcMS3h0A+etcjhGtuPze
         uU/hBQKbWJ3Q8pejkZOID1aCvv0y+AMHplMFbtFriMXIId2OcmqQpjHDJw46NJLapQMD
         GMG+Yaf6Snrp4YFMW7lC108/c7GuACDMTvSPPj7A4y7I9EJdQXkQSOynFPwmOzz1tKpn
         hCmOLFkmlWkh7+QVkWM4BD/fAZ3Z7EmGWmQaXqrBHpKoHX17pfj8jU2XrPIe7/d4Rtsy
         4bBJLNWrw35h8qqhRscz//7mzaOdzNeVN9Tw12hDKzIjV/msxXUPIDICDlGZqGsNw5bU
         tgFg==
X-Forwarded-Encrypted: i=1; AL+hErHPRHY6kUNGVNC/1xzDJmNQMj2UexTQm2drErlx8qZBUS1sCzJlgXSSjAkYcmZv9ufI3i+wAA5wug==@kvack.org
X-Gm-Message-State: AB4q+uEOmrK24Lh3Kmi8PifdPiSn7pXeYyEAJqYTrV7Iu7BJaFWdsJ80
	ETZAInqNJeI6AwYREWndc46Cay3QtzEsWj8Ozz/4faxguBk5T0NqlFGW136kIIfr+dk=
X-Gm-Gg: AZFdTZdjjHaGIl5l/CTqchhQ0eOOIAu799MAJLFKhamwAhFZdVAXxYCBgkqSqxTVnxT
	JeEizMoTovl2b0y1WDNHKJAgYm5uFLVotHQ6rtmwHz55GpVrkO6Dhb/f26VMeHdLklTGBdx7cPA
	zsf+RbrIA9BEQ9CUNwHP5Oa1Xszv1CoHpwOnBxYP7gdKsNL10+81eQUOZBtS1sCI9cOlCr3L9y4
	N8b6SdxDW2aH9zuw8akgkEU6ojDASjbj0Yy3GEgifX7QxrgvaWcb5u2r0ImqEKAc58Q2EUfBx9L
	el9nP27Jd4eZ20crFkNyCzgb3qNAMOUpCEOGG0GJUIKzdfiWgMAQwPm7qc4/BYojZu8SgUrqXmC
	IEUfOeHtn2c/sxle635h2uuzYdxbhBP4xcvE8fCFj+i/18I0D94lhQ835sr00uMmUGyVX+w7U7X
	e22VJml6aUvbleqTASMNPY/GH6poF0+cwoHSmlcul7Q8J8Kxmy9ODPthYorM7RCQ2u9H3ZTJ8ri
	fg3JCuoIDKYWiKT+cV9oQkBLxm5oMav7eV6mFaok2SdLZy24jw8t6rxtPqb1hN9cG1Go3un3GVo
	mG9XMpiluys/i3jC/zxb9+dVQby68f4KfKDTxNC6+d+DKem9e4XP3hu2MOfafRJJfCOLRjYOWO7
	kyeoYmjlcDaUgJYOS2Er653R6l80=
X-Received: by 2002:a05:620a:ac08:b0:94c:bf77:50d9 with SMTP id af79cd13be357-94f11d04f38mr322248285a.18.1797526334225;
        Thu, 17 Dec 2026 08:52:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f269e10sm449920085a.40.2026.12.17.08.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124627.500509-13-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
 <20261217124627.500509-13-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 11:52:13 -0500
Message-Id: <179752633302.2329398.3391106635218851222.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 39CB440013
X-Rspam-User:
X-Stat-Signature: uo3osogan5rpptojcrnzsiomhgy6r35y
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797526335-272428
X-HE-Meta: U2FsdGVkX182GdCM4r7U9/bRE6xUZ5BJ4r6iqIktr6eNQESGFY/1sR/icxX3vV2iKMTFIJSDrEXZ7sBQisFhgre4TYV9cLbsTFLYvNDLFcAGuIPPDpHuu1p0Zw7+ab7mGCf0Qq4dOdXEBuUEt71r8hn+DCR8BjoLRgw30dfSXey3LIh5BRGb/lc1iRhYwlCZvRV5WHJVGLxuv7jnPo8qvBgx7/fIMy/mNU46o1eWGYPXGMkSFEWT73D2JhlgX6tmTwlYzyzkPh5QrNcSGIIf/prNunS4a+7XIgwksRYhBlX/pMzyshHccn+0sZYf7xg76CX1vlBM0qc4C/nTRIbTpFTjcMqsG546841Az6A2naK5cLCQOpe5/zulijnj1s/EWLh/3EJm89ED6ZbimAIlKa5AH+K5u4kW/Kfnq5l7Z7RnQEN6moWner8N/QUz9XcQizmsWKwOpy2AsFlJEMq0AH8CH4C0koKStOgZH5kRqMoFYdmFVaoek8mrX0wmrSF41UFdqACH5tZ6n4jS9FOYDi8JdePmUrYyqjFlEvxhG5ps7/YLt+LdKZg2it6HEoX6c7LkhNM711wmBT8ZL0vx2Mg62Ia9NZ93aZ8TGgqNBbV2Z3y6AjL4k8Ghu7h55Fz3/iyXZPcxk433GjSotZnmKmlrFQC5+dswvzi3jWBXIe8ljMv5P7QzNcWnNhpO5UoQHg94RWdqZUxOqIMiAlrULtSw7lCzTj1UD2S6/KLKqocrQlwJPiNz2jORbNuZmaONJXBW9V5+9pWs7IzoLnAT/cPN6eOQQ4j7LjmYhzCqBROQbhmHwcF5h9ZY9sBHnewBvwjLn0BAGe+J9cXsGns5W9eClNCrVt3tIqEMqb47aVhzjN04/DO+y7rzyx6p6yT/MOG9PKzimrNSjVOxC4BYoNHoBhERck92CJbs7H+BVXZxqDiITDLkG+a3CNFsg34VxqWi+33snGeK8hhqmzQ
 LpS/nE6Y
 f0+xMaMXYoXljOKCdhWN7vrPQ9p2f+owtovfi6NkKgJturdD3UU2JW6X/B8FaxjH3aTEoqbR0IifDZiBC+3uGBRYjFWJagD9LT4fa5jYnyfu5OT8Yb/mWh1qzFW6gqKTDx+ZOlYxdnzHBdGauctOqGXPxJAtvB1gD53UsIc6PCfemMRolKsGqnj05/AzjC82Ebrc2dXXmQ+WhUT7zdexWlLbLo9Enb2k8nvvD1nj7vTbaW8H9YRSLnEtFtaI2MIOD3lyNMEFvizZ2BWGC/7HAtXfHncJMau6prFIf+35uoad4Gb/bqLhAYDvePTXnEJqA/NKvi6ZI/iKRfldORnUk2SHKDJ1ycoJQluM6E63yaYxWz0qqEY50IjWLE5aFEMiq5Q8Xx0p59wKnd6iKdY/MWLCxzi66C/oajA6v/skBVF3nxJvddV6QBfHPjFo4T8AZzIr5YhRFycyeOq6opn3SE/wZGBj9HrpniOCNngV1Y8Ltxq7B7sBpNTz4FTXPjEtoWnwxigXH3NwEMUf8mWxBujcKBEzzFcElhMo0HV3YzS2+QqwzWuAY/zXdSQOMnOuN1z9G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> >  static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
> >  			      nodemask_t *nodes)
> >  {
> > -	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
> > +	unsigned long copy;
> >  	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
> >  	bool compat = in_compat_syscall();
> >  
> > +	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
> > +		return -EINVAL;
> > +	copy = ALIGN(maxnode - 1, 64) / 8;
> 
> Nit: Not sure this move was necessary but I guess we can skip some
> unnecessary calculations? (But maybe same for nbytes?)
> 

it's just code cleanliness.  compiler should produce basically the same
code tbh.

-- 
Gregory Price (Meta) <gourry@gourry.net>

