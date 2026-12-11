Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 460F0606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 04:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LZ13FT5h
Received: by kanga.kvack.org (Postfix)
	id 078AD6B05B0; Thu, 10 Dec 2026 23:57:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 050D56B05B1; Thu, 10 Dec 2026 23:57:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E811A6B05B2; Thu, 10 Dec 2026 23:56:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C643F6B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:56:59 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 36A4AA840F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:56:59 +0000 (UTC)
X-FDA: 85530492558.16.A41CB23
Received: from mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	by imf14.hostedemail.com (Postfix) with ESMTP id 09D97100011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:56:56 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LZ13FT5h;
	spf=pass (imf14.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796965017;
	b=KEWOW6ZwS1lXzeruCJzktZ1WTyw4f+E2ywmabDpRjD+6D8hW+PyI/n95vMxVz/vGfxV3rD
	3LauckW9sPNBENXDgHnLfTcrNqfyINJ+QYJDkAPUEdRGG7SvAsiD+2NnCVluCh7i8onQP9
	UBe+5HSZaQu9bIPNBCWd5eB1eO61GVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796965017;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yv8TO78jSGHLo4OXF8e1lpHPOwF0ReNfsqAC3a4CwY8=;
	b=n07Sc2EDz5f4McAwMTGEVapyxvtqyFwJKFmTetKiuOS1YqyVdtvlfgVxMbnY9fUQrhoVL8
	9ecPRf6nvK5I8qCYCBfGdUExZ0d0r5lOSKKwNDLQz//C90qm3MhdwxXd6LUcyhVunt4eRn
	dGMMVESM36ExXCsajuxc7HfsH2ABzBg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LZ13FT5h;
	spf=pass (imf14.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hnUFy5XGp2m7ZIXyWtPJVZoJzUndisvYsaWHv12VQTA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796965014; v=1; x=1797569814;
 b=LZ13FT5hxboSha1uPCtjQw8ncIMyeBSk8Z9DplFH4iAdZzXt79ZAb95I4b5lBh8RBkKboDFP
 GzX92MkFB/3CbflRotUG/sRFtvMnxdIp2s2GB+JKAdElvFcx6SWi3Kwm6NfxS/U8VEwWdLM2UH4
 1dQdvh+S2H7/1JGz1z7gtjoE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 78a90ad6e32e61ef;
	Fri, 11 Dec 2026 04:56:53 +0000
X-Mizu-Trace-ID: 78a90ad6e32e61ef
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org,
	ljs@kernel.org
Cc: yosry@kernel.org,
	mhocko@suse.com,
	roman@kernel.org,
	shakeel.butt@linux.dev,
	akpm@linux-foundation.org,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	graf@amazon.com,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	xu.xin@linux.dev,
	chengming.zhou@linux.dev,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	rientjes@google.com,
	vbabka@kernel.org,
	harry@kernel.org,
	hao.li@linux.dev,
	cl@gentwo.org,
	roman.gushchin@linux.dev,
	chrisl@kernel.org,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	youngjun.park@lge.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	hannes@cmpxchg.org,
	muchun.song@linux.dev,
	surenb@google.com,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	jgg@ziepe.ca,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Date: Fri, 11 Dec 2026 12:56:43 +0800
Message-ID: <20261211045643.54047-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <85eb6580-a1da-498e-a554-5e91e33267f6@kernel.org>
References: <85eb6580-a1da-498e-a554-5e91e33267f6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 09D97100011
X-Stat-Signature: jpy1d13rbd8ard3he119hehx5p7jjzpj
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796965016-365571
X-HE-Meta: U2FsdGVkX1/+K1+yLs6pt8Hsapdfux7bAqya5St4hmIalow6FivOWFHag1Znk52bIYzM38bznqAnPgUd1LOQQ5D/IuArjB+n2TPYRJZo2fpK/h/F9ytp6HCQkbGO36XuwmPjDve05fiqTDdgRPx8mKR5Q1vxDF7drqr6dXUxO+EI5Pb85kDX2vCyLeQZQICPiS/XClaaaie1QFmjEYq22e5NWYtheK+JRBQpGD+UWbOuKTRgiTjj3nMJNHMz/o7W0jdRtHiLmaz0Mzh+nO7CdrkDuj7rIFpatgzBMq+VUnTAHG2aQ26I2/2ZNZJABnVQAt+0Bm7MZZjNgLnT3jjoJsYvbY6z8HyNlRc2MN/6em2bV377U0s1KwqR63t+9L59O0ick0xDggpFXhb9teTGDS0aSsV3TxY85PQ0wK0o7QtQeLCGUHAjOfTItYWipMZ3ZBeQTj2VKTJkGE7b5WT1Jh9JFeedBA3keW7pOnkiLqEnJItigsMWhjImsUSkbnZRcbToo3pVLvT9GnAw7ITQBGNqBOljXlWqWg1JcnagZKsHcVZFsgBDKWkDlmepgrTy2soEVRj6rCK9k6ufoYcHon461mPM7pPGUW7793qD7rervDeboq0uZapWqhwNxz++GEcCFULsu9AJrYUiGmDnDriL47M0HPmAPe6qucCHMT4RiLeejf6l4eqV2BOLl15WOaUqHE3h5yuNdcI4UIGRUWQg7hoxk8L5XZJogZ1IX0INJckNkKtntKjaiWT274NoboS117CarsxaA0jip4cONbkZvEpQwJXKCDgKmH8ot5IF9D9k8B2RZd6CF4dmIZvIpbNJ88fMQS4H1QoBM1Wpy5W9/fXTfH0PXevbpptvNZx3Pgz3MSRAJxCPFYnn1oa9gEt/Q7raSuBUSj82g4DKRw9jHWHdOuFtvNlRc/PHHT2pnRR9HOxnlpU3PlcQsAU9JGLI52W2AZZuGNDbbw9
 CupruKIz
 FRFtjYY/xdRtE2qBaFfW6zc3ZAaqBSozsbpmuyfC9tGM9Aj9FocbeSOObJOq7eTxj2gqC5ZkuTlD3xxKUSVujG0vB09ZYl2XJ1xlG5vCyDHJzHgDb/PO58nt6FevkZ9FABPv17fMPUFD/2N8iNrBHZgK6lJNjm2ZXMc2wudrjKAAJ/jbu/LAz9ly3t2zoWIBX6PJYUUeP9IddKxE9W8aRfXy5hjnQC+KBALncX6di5C6pZQzyDU7zCHZ/96cfTAlXZAnNg8Py/R8i8TZsnNTIje4/AgAP0O4j7MGBuwsPzWdikzT7unVKgXfdOoRHm7hc4hoFddoGTf9F7iGS0pZo7sUzo4azRoIcWFLBUWTJEcVMjqhV37+lHvhmI4vbh2+gMpAvJ8b27w4PdEJlj2YzBgmmtcHnSP2Yq+ORCss1I89BmrGTdX6DblyJzz40bnTyRl3xh717TDqHWFHVOwUVJhabwu2sllU4onLqOvQK9CL2bdhywc5wqa2k3OzGF5dChBmr7gaNfuHMwE4k1Ao+kQOrLkqKMBaU9a2/iF/IItAJcT0E5siwKjK7JsP0V2zT1UsG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, Dec 10, 2026 at 09:09:56PM +0100, David Hildenbrand (Arm) wrote:
>On 12/10/26 20:57, Yosry Ahmed wrote:
>> On Thu, Dec 10, 2026 at 11:52 AM David Hildenbrand (Arm)
>> <david@kernel.org> wrote:
>>>
>>> On 12/10/26 20:33, Yosry Ahmed wrote:
>>>>
>>>> Thanks for reconsidering, but please see Roman's other response (which
>>>> I also whole-heartedly agree with). It's not just about the time
>>>> window.
>>>
>>> Well, to a big degree it is.
>>>
>>> As I wrote in my other reply:
>>>
>>> "
>>> Maintainers that are permanently inactive are not maintainers anymore, I think
>>> that's clear. I'd consider 6 months already borderline ... but life is full of
>>> surprises so there can be valid cases where that's not the case.
>>> "
>>>
>>> So sure, if we expect people to actually maintain again soon, there are
>>> certainly cases where we should have exactly this discussion.
>>>
>>> If this whole discussion encourages people to actually maintain again or review
>>> more, that is *great success*. Lorenzo's push then actually helped remind people
>>> what they signed up for.
>>>
>>> You say "that people should talk about it and decide, not solely based on the
>>> stats." -- and that's precisely what we are doing here I would say?
>>>
>>> I mean, this is patch review. This stuff is not committed upstream yet.
>> 
>> Some comments on the series made it seem like this was a data-driven
>> decision that was kinda already made, not a discussion. Maybe I
>> misread the room :)
>
>People took it very personal, and I can understand why that happened (and it's a
>shame that it happened) :) That's why we hear statements like "kicking people
>out", when that's really not the goal of this.
>
>You have to start somewhere. No/little upstream engagement is a clear sign that
>something is very off. So coming up with the list certainly is data driven (I
>don't know how else one could find stale entries really).

Fully agree with David here, and genuinely appreciate Lorenzo taking on
such a thankless cleanup. Nobody enjoys sending patches like this, yet
mm really needs it.

Stale M/R entries in MAINTAINERS aren't harmless. Contributors send
patches expecting reviews that never come, while a handful of active folks
end up doing all the heavy lifting with everyone still wearing the same
M/R hat.

Keeping a role without the responsibility isn't healthy anywhere, whether
in a community, a company, or a family.

>(a lot of upstream engagement is not necessarily a good metric whether somebody
>should keep being a maintainer ... but that's a different discussion)
>
>I expect the same discussion we would have on any other patch review. (note that
>I didn't ack the patches for exactly that reason)
>
>"I was very busy with other community work throughout the last year, but I
>expect to be more active again soon, so let's keep me listed to see how the next
>moths go" to me would be a perfectly reasonable reply.
>
>But so would be "Yes, I really don't have the capacity, but I would love to
>help. being CCed on mails (Reviewer) is sufficient for that."
>
>But I would want people to be honest with themselves.

+1. Far better to step off MAINTAINERS when review bandwidth isn't there.
Stepping back doesn't take away from anyone's past work or care for mm.
Once bandwidth returns, showing up with reviews and patches comes first,
and re-adding an entry takes one patch.

>
>Side note: If we have reviewer/maintainers that each review 0.5% of the patches,
>we only need 200 of them to get each patch reviewed on average ;)
>
>-- 
>Cheers,
>
>David
>

