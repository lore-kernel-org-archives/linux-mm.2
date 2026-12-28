Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC565606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 18:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sMFHVMyf
Received: by kanga.kvack.org (Postfix)
	id C05146B00EF; Mon, 28 Dec 2026 13:40:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDC5B6B05B0; Mon, 28 Dec 2026 13:40:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1AD06B05B2; Mon, 28 Dec 2026 13:40:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 968396B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 13:40:25 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7E6BFA06D6
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:40:23 +0000 (UTC)
X-FDA: 85594257126.10.A2B1DD1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id AB5B2A0008
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:40:21 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=sMFHVMyf;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798483222;
	b=C4CWZAq853z3eeEJca0i2HQzsWiE4+XQzRKS1t46eYj3lSLK9dRWI8hcN1joogCBrXGrzH
	eiy+AyTpGTdnICStM3uVCVyjdyADxmGIr4E5qCuvVhgIttLtXCFL22SRJ3zMIU/cFfKSEJ
	effMMtPkQcgNJfLDij1s/l6h6U6G/1w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798483222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5oRepCJKn6A/OVmW4FGEBbF0HSOKrUhfwynkLSdAUeo=;
	b=mcNex6Aud7RVN31ffPUQmZ8OoVgSoq3egFmymZ9DZU12akIHHkVgxmVXWomyk6xYMwcUf2
	L/FfeY6dqfxMHgpZMhJ7v4gapWlxnrcv70H2nmHt96XSI1CM2xmFVVpkZ9o5rMlD+7REYr
	W1Cm+qdYfT0Dm5SGuC6E6d+wE2DGkzM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=sMFHVMyf;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EB8960FA1;
	Mon, 28 Dec 2026 18:40:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC451F000DA;
	Mon, 28 Dec 2026 18:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798483220;
	bh=5oRepCJKn6A/OVmW4FGEBbF0HSOKrUhfwynkLSdAUeo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=sMFHVMyfZoyz0xDiVblVkEe3biXCbxagqhPE1+DY/jjnc5Wjack0TJX+Wg2MIntwC
	 yTzWzeHuowCqOSdJOmS3nbZZv8Qg9VxVmkfeRKbZe7v0Qux5EFQRwQl2lAjUVGgMWD
	 mzZI/bLX+9LUsaiyybTCLnrU9rKj1FE+7lGJDvC8=
Date: Mon, 28 Dec 2026 10:40:19 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Hui Zhu <hui.zhu@linux.dev>, Kairui Song <kasong@tencent.com>, Barry
 Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Down <chris@chrisdown.name>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Steven Barrett
 <steven@liquorix.net>, Oleksandr Natalenko <oleksandr@natalenko.name>,
 Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, Hui Zhu
 <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm: vmscan: fix overflow in proportional reclaim
 protection
Message-Id: <20261228104019.38383603ba640a05414604bc@linux-foundation.org>
In-Reply-To: <azI5_NXmgDI7EYzj@tiehlicka>
References: <20261224070423.55586-1-hui.zhu@linux.dev>
	<20261224164507.efcfb46663e46483626988e5@linux-foundation.org>
	<azI5_NXmgDI7EYzj@tiehlicka>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ukqfujs6itr9jkup47bsahtt7aze1zag
X-Rspam-User:
X-Rspamd-Queue-Id: AB5B2A0008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798483221-286013
X-HE-Meta: U2FsdGVkX19JNyQCVt6m4wyLuY6ahFtsMu9NnNd+D1s2EgZAPaz647ZVSRgfBDftAcJG3dnY7gIospGbXbjBHumt4RjCtr8vU1RGhLvYrCHHJ1R4Wdk/QXbNBekKeaBvMTywrvmfZmwsF4/t63/MYoLlRCKxpeRWrmkZPCRJlEOGA6M2EKii1PJavyGzQKGwGCpDDRHT6dp4CWvgvWkH54VuuE/ZbN2//6+Ct+vxZD+vx0/aP38qm+F8yPfD2Y6GV4/kTXgyNeyEK17RnEyQFFwlQqiY77HL77PfMZTqGqt9VUFiF1drpwgA7ax5wNwSY2n3MGc38tsIG8pco3LHV96G2QkZfrfjCy2wuYerKwXp5tBnGo6hOe6JAR4if9DjrR9SclaNj7lntQ3hnjTjQRS7U3sJJ5Lm25cM5LUVjftli4tWiso5tsEAQd/32IjZ6u3Fkk9AfEWqOPPhzGWLHqBd6bwL+AsvyOweeJ7ofFPaYLYZL0bT8YEZPszG6KBZqIU5HwVURkP4Jg9fkjvhdgNry7svGncHmM/yRYnmtjZs8ntE4zR8EV7fjEJf5yThuppWGmZP1zgGWE+ELnOqMzj6q5vSYagb+o5MWp+0NRxSzG3/j/dldGPwKIG/M0TYGxN+qSj/kKjN4Sfkwo4ULnOl8WGOjWKXhMTLzWRcEEyGv3+fR7VS2BBkP9rRjf3hWV3vDn8f4apXWODjzqKWfYB5IuFL9i4x7uz3UJNtvxTC9mxnBPrXk4Qp8/h2xMSBr++e9xaaX1+3aygAOYN2+HDT3yhkcsagTHH2mbU03hVJcNjG6/CcKULMgyqtlhDH4EJRkZEtMAePQiK4vGfFLKkH1VJ/AEeiuArq9aEi1NvhoMeI/iMqLrOHuH3ylK98Ug1HqlbXXdwX7vgYXB8r6YhZfEJDsVJBboguUk6crmPznnqTyd+1MXklEkVOiJBMntf2wiknMZAzjU2DFrI
 Za7IViD6
 lnlNaVEEtzhn9ZbdRv9es3K95WjKus1DvzFh37pYtop6eG6k5oOqGQ4pnrDgg+OYemVuKQLITmtgfKiBsXIu+7ieihUpIa68GIC3zjchokKBObR0gq9hsZjEILyi4DL/HQiH9ztiN9lWeDYdbIFf1/PeTlWcYH7OqWrkNOob7oxXyodETcrBTAvTy3f93+n3cfYOEGz+zVCJedC+OJCrkMvXIkFvCUzvHyINtxbS85KSfT8dfktEWPlGSsx5V2Dtp6wtsEqxZsTJte0o5HYFjd8EV8PfpNBIpDi9FL6a79gmQJavax766V0lGEyapqiwS4KVlVOR2zj/ThwHOLa3bqFVqdHS3YQSl7dgMhEDpFPzz/5a2TBJ7ePmAmHvFGEVjtDvngCC0P/Oc3aLROx0CATCXllfevDBlRbzkR86NZgJpyPhM7QO7BAd40iCIiIfqR4V3AN5VOgrBSHH/a9khTjhkS56y+FErT4Q4j7PcXb0obYg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 11:29:16 +0100 Michal Hocko <mhocko@suse.com> wrote:

> On Thu 24-12-26 16:45:07, Andrew Morton wrote:
> > On Thu, 24 Dec 2026 15:04:23 +0800 "Hui Zhu" <hui.zhu@linux.dev> wrote:
> > 
> > > From: Hui Zhu <zhuhui@kylinos.cn>
> > > 
> > > apply_proportional_protection() computes the scan deduction as
> > > scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
> > > product wraps once it reaches 2^32, so raising protection can increase
> > > the scan budget instead of lowering it: with scan and usage both 131072
> > > pages, going from 32767 to 32768 pages of protection jumps the pre-shift
> > > budget from 98306 to 131072, while the correct value is 98305.
> > > 
> > > Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
> > > usage, the deduction never exceeds scan and the result still fits in
> > > unsigned long.
> > 
> > Thanks.  When fixing a bug please always include a description of the
> > worst-case userspace-visible runtime effects of that bug.
> > 
> > $LLM tells me
> > 
> > : The effect is that on 32-bit kernels a cgroup which is above its
> > : memory.low or memory.min can be reclaimed harder than its protection
> > : calls for, up to the pressure an unprotected cgroup gets.
> > 
> > So I'll add that to the changelog.
> 
> Does this have any impact on 64b kernel builds?

It's a 32-bit-only bug, but yes, the change impacts 64-bit builds.

It would be sufficient to do

	scan -= div64_ul((u64)scan * protection, usage + 1);

which then doesn't affect 64-bit code generation.

> Is this even worth fixing? Please tell us more why.

scan * protection wraps at 2^32 - say a 256MB LRU list in a cgroup
which has 256MB of memory.low.  So any 32-bit system which uses
memory.low or memory.min on cgroups of that size will hit it.  The
deduction comes out too small and the cgroup is reclaimed as if it had
less protection, or none.

I doesn't appear that Hui has reproduced this issue at runtime.  I
haven't can do so?

