Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 345D6606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMeBrr4s
Received: by kanga.kvack.org (Postfix)
	id 00B586B0935; Thu, 10 Dec 2026 14:23:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F23966B0937; Thu, 10 Dec 2026 14:23:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E617E6B0938; Thu, 10 Dec 2026 14:23:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B13886B0935
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:23:17 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 39C678083E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:23:17 +0000 (UTC)
X-FDA: 85529046834.04.5C2A358
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id E074E120013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:23:13 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMeBrr4s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796930594;
	b=2Lfmpmn2MWe2SnS3YVC1vCWtFQ+4PHg0uhZf1CniC0SMv4M7IDkqzB8vkOTnFOCgANyjov
	VRHQtL5P+d6VgEAzl+dcINZuVj7Ve5xqHfkPkscA/TxPRW+KGNrt3WaE2CYiIVfu9lOtt/
	ucftPpuDhlf+jP1rdpH3EgKy15MZkyA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796930594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kjH7OBac5mq8/DK0DyME+mYb3r2uJM218R8sWwuTLus=;
	b=j6mjitAVxlrMVU7bbTGRAHsfd+tQU7IkMOUjcAKTvc8cnMr0TcROAVNbtv/LBH7X67L41h
	ZYxykc+LWWPPDHnXoHNT+8W605XPjXxHmRoQ5YU3L/2CnRW80Ns8LFtUvKD7AzIKJHoEwX
	+4Vmt4QKrbwUbcXV9c6JrPEXjvtzoUg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMeBrr4s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08F7A61140;
	Thu, 10 Dec 2026 19:23:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB07F1F00936;
	Thu, 10 Dec 2026 19:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930592;
	bh=kjH7OBac5mq8/DK0DyME+mYb3r2uJM218R8sWwuTLus=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JMeBrr4suR4fd8c2srgyl5HG2QyzWnNApSpE+ESJp7LDFIvin+2ss2cd8r20wRpbd
	 +HOjB2iGujivuCDMG+pZ865CYolLr2lMyS5k0566SeHkUsUZl2CzToeQouudJbv9rs
	 c/8t5jbcL2lkSazBIssStbdBmIC3ojZQn6qC857Tn7h4OIj/SGk+KfpM4g7DnP+UR8
	 BQE9YmGkLkD4ZZHRMEywwA7lrvaw1uW+JWlZL2stv3PxVYGMq6rkEpkDUfdG+mXOZY
	 iHp+8QF+ffQeEKZlWXxsSZTM5yMDQqzI0jdtKOeMuf+VOKBGPTSdU5Difv1DUQz6p1
	 wRv2ceFzPs9/Q==
From: Roman Gushchin <roman@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>,  Shakeel Butt <shakeel.butt@linux.dev>,
  Andrew Morton <akpm@linux-foundation.org>,  Miaohe Lin
 <linmiaohe@huawei.com>,  Naoya Horiguchi <nao.horiguchi@gmail.com>,  Mike
 Rapoport <rppt@kernel.org>,  Pasha Tatashin <pasha.tatashin@soleen.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,
  David Hildenbrand <david@kernel.org>,  John Hubbard
 <jhubbard@nvidia.com>,  Peter Xu <peterx@redhat.com>,  Xu Xin
 <xu.xin@linux.dev>,  Chengming Zhou <chengming.zhou@linux.dev>,  Kairui
 Song <kasong@tencent.com>,  Barry Song <baohua@kernel.org>,  Qi Zheng
 <qi.zheng@linux.dev>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,  Zi
 Yan <ziy@nvidia.com>,  Matthew Brost <matthew.brost@intel.com>,  Joshua
 Hahn <joshua.hahnjy@gmail.com>,  Byungchul Park <byungchul@sk.com>,
  Gregory Price <gourry@gourry.net>,  Ying Huang
 <ying.huang@linux.alibaba.com>,  Alistair Popple <apopple@nvidia.com>,
  David Rientjes <rientjes@google.com>,  Vlastimil Babka
 <vbabka@kernel.org>,  Harry Yoo <harry@kernel.org>,  Hao Li
 <hao.li@linux.dev>,  Christoph Lameter <cl@gentwo.org>,  Roman Gushchin
 <roman.gushchin@linux.dev>,  Chris Li <chrisl@kernel.org>,  Kemeng Shi
 <shikemeng@huaweicloud.com>,  Nhat Pham <nphamcs@gmail.com>,  Youngjun
 Park <youngjun.park@lge.com>,  "Liam R. Howlett" <liam@infradead.org>,
  Nico Pache <nico.pache@linux.dev>,  Ryan Roberts <ryan.roberts@arm.com>,
  Dev Jain <dev.jain@arm.com>,  Lance Yang <lance.yang@linux.dev>,  Usama
 Arif <usama.arif@linux.dev>,  Kiryl Shutsemau <kas@kernel.org>,  Dennis
 Zhou <dennis@kernel.org>,  Tejun Heo <tj@kernel.org>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Yosry Ahmed <yosry@kernel.org>,  Muchun Song
 <muchun.song@linux.dev>,  Suren Baghdasaryan <surenb@google.com>,  Pedro
 Falcato <pfalcato@suse.de>,  Jann Horn <jannh@google.com>,  Rik van Riel
 <riel@surriel.com>,  Jason Gunthorpe <jgg@ziepe.ca>,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
In-Reply-To: <axrlo3Bt1EnMX7gN@gremlin> (Lorenzo Stoakes's message of "Thu, 10
	Dec 2026 18:17:49 +0000")
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
	<20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
	<axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
	<7ia4cxrcizu4.fsf@castle.c.googlers.com> <axrj5JJbBDtYRdjU@tiehlicka>
	<axrlo3Bt1EnMX7gN@gremlin>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 10 Dec 2026 19:23:11 +0000
Message-ID: <7ia4wlph6iu8.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: jo54rsc3mwcor1tbs476j9wmuugxywkd
X-Rspamd-Queue-Id: E074E120013
X-HE-Tag: 1796930593-807060
X-HE-Meta: U2FsdGVkX1/1o1D3UZkyvfadO6hiftjJOBUKGybNT3bR055HIg5Hj07UzAjCPTEHn3KBhp6org9YYLVCpESUPSnXCUfhDXICGdleZTo1r0HVPhT0fQJHfN5FST07/+DGLgrupOH+b5M02RwHgoI2vKA3r59l0TPYDzxp/QLWy6MK0uxnJu/Zxw3TvE+4Pj7bn/dgIEkAQ4T8ZtN/DIEk8OXz/sl4lIuctwPGRWoGAQkdgvD430Nqr8g1g4lj84+BtL+iDtjgHFZeUssR3wOF3uQpzay6EDzM0EKtap2ItY3VnBMUg6xu4b6n40oCJSbVeI5fZGhTgkqFX5C2pnfP/XGZmPMvRgM4bLF3Lz8wGFTFPVE1J6M1hLpIsTmTtqwfn8lnoYASAncygIA0KYO7Er84JGwgZSdmqCpoIC+4j+mOs1D43Cdd350hPNDIcMA0VSZtr+Wwirz+E8WSbOFx1unUcPBbPEKfgbvPm2rVrdiq9G66OaVfeZUI0NwZ6pLRJ+sjSlEAY6WlRwNzVxlfOuM9wYcbxfOpmI58on3p3kXbRm3bbtkKDufTQ3saOFCryZY888PjXf8EJbDg60QLS+eZ7lOVtvkAV3boH3DCWqWa8gZVv3KAcltt4RbfGjJg2oIdz1Woi8Zrl1yBUJE/pIWJM219pAyHFSAFGKPw2wfE5ceU7Js9RSogVScpwA7MgPHNVgnxinNCT4YbFvYexsw9zwn1LJ/XWTzyICVi22XVgG3NdI3zv4mIaJQmloeWE74nVLdUlbOmVTMD8DtISMzm27jg6SIUqRw0gefRiRXgTJLSGjJZ5Z+WV4V3W+bIbTaDSWcecr2fUkRsQuTvZ2UE7hn/6l4CldyNj4AyGLT9fAgpObqw4RT5fN2HPHcgwV/tILsSkvrUMll2gatwXWKL7yszUz9AaBkVVADWIfT3EBAiG797Q8mcSir4XTDSQOsOFF0PKup3jisk3ER
 EAinpA4p
 Fb6/VldKg7zhXm737FUoLaw1k1jEEl+qXs2HzR8d7CxDaBpvyQvzr80yWsEBn7mHn+uHXq+1rHQlb55XyVJpp4vyWvK35I0MArBYQ5LdwXHpplkhS6eeidPyrtcic6S7xfHpt9VM0ftcWL6U84wJNCVomA6GLrRYSjeFIQzYxtMMyPVyuHyvnUU5uf1eOAttmkUb724MiUqjxIGfsasi+gsZC2Nd3Myd3ZfRsqnbwGMUOAlGUxPsbYCZlpY1tEdJGW7LQxXqwbREwatYMWCLu1v4aABtGCAl45iPnm9ZgZ6LC4tR5OiRfSmSKoyStoD8jw9b0CpDz+6dQbq36Y1ZPpBATDVc5ZdlDWqAx2jH9IcFYuQhHCk+Sswr8WSPjNA0F2yaS8cK1ufPz4Fdug1YkFcIVViD27A30RhTPm8d8cDeWXvuhusxtYSDuZ0Z2SVvWoKVK8pK11ZHtWG8wDk60XBd1ZxiWIkUAZ/nTwE4I/qEOO4OePxWz1vgyiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Thu, Dec 10, 2026 at 06:39:48PM +0100, Michal Hocko wrote:
>> I do agree it is hard to predict anything at this stage. I can say just
>> one thing. It is better to have a committed (even if not active
>> recently) maintainer than not having one.
>>
>> Now that memcg is moving to a dedicated git tree we will see how things
>> work out. If we are not keeping up we might need to reconsider our M
>> entries on our own.
>
> As David said, this is about expectations both within mm and outside of mm
> as to what maintainership means.
>
> It's a serious commitment, and the purpose of the stats was to assess
> whether somebody really has any bandwidth at all to do the job, a.k.a. "Am
> I likely to get a response from this person if I send a series or ask a
> question".
>
> To be clear, this is not a comment on Roman's suitability for the role,
> and I have the utmost respect for him. It is purely about bandwidth.
>
>>
>> That being said, I do back up Roman as a co-maintainer and I am not a
>> huge fan of stats based nominations and more imporatantly
>> de-nominations. Stats might be good to start discussion but it should be
>> a personal decision of anybody involved.
>
> The problem is, if it comes down to personal decision only, that's the same
> as saying an M: entry is for life, and at that point it stops being
> meaningful.
>
> I think establishing that maintainers are at least minimally active during
> a year is a sensible minimum, and stats are the fairest way of doing that.

I feel a bit uncomfortable to comment here, but 2c from me:
1) I agree in theory with the statement above; but the way it was
handled wasn't great. You very publicly kicking out a lot of very respectable
developers who literally authored corresponding subsystems (I don't mean
myself). Without any prior private communication, without touching
CREDITS. And it's based on expectations, which were never explicitly
stated or communicated before. This *feels* disrespectful no matter if
it's "just bookkeeping".

2) Entries in the text file are free, so are cc in emails. I guess there
are no doubts that we need more people reviewing patches, not less. So
setting certain expectations upfront makes sense - it creates a pressure
to people to review more. Kicking out people retroactively has an
opposite effect.

3) I really appreciate support from Shakeel, Harry and Michal. But as I
said previously, if David and you feel strongly about this new policy,
I'm totally fine with this personally - I'll have less work to do.

