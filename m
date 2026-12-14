Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27666606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xVMk2i32
Received: by kanga.kvack.org (Postfix)
	id A08EA6B05B8; Mon, 14 Dec 2026 14:37:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E0996B05B9; Mon, 14 Dec 2026 14:37:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F6A86B05BA; Mon, 14 Dec 2026 14:37:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2515C6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:37:16 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B0172804CC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:37:15 +0000 (UTC)
X-FDA: 85543597230.30.86D91CC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id E29EEC0017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:37:13 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xVMk2i32;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797277034;
	b=t1lhp1gQsFd8+GvrzjD8gLNQVdhRPlCTbWO9ayikE2itFkQC4Xexgu6lD2fJvjAuaAy7Nt
	pJhro82OYER6nYisDMYM7pDIcDx3rbFUrCxVzzv1ONqWcp4OwE+/7/XvnLlyzEI/tRA7Xs
	qeIRXqUmESJT599LMp/3PT8o3nON57o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797277034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XFrLafzJRgGhJVFgbRO+4ZhDxBYYrhOUA+d+RAX2I8g=;
	b=nDJRRXQ0xCAT6vbcH+UVZ0je4afcJd79WzWAUNpNF8w+X16AWwicU/ivqcIEo0Litf0poO
	8gXs7h+it2tnK7nSu1hfVSucLSBQsMLfxWlFGjk1bOLTlNxblJm4alGYpL/zs+YslQm81f
	mMpWSpybPZoKDJ4b9Zla3dQ20G6z3j0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xVMk2i32;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0AB184519E;
	Mon, 14 Dec 2026 19:37:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2F71F01567;
	Mon, 14 Dec 2026 19:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797277032;
	bh=XFrLafzJRgGhJVFgbRO+4ZhDxBYYrhOUA+d+RAX2I8g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=xVMk2i32iBqGMjML4U1OijUXAmI6juBjJbIcpRB7JMwKVUmoRlSyc7BBE47KrpSOf
	 vULJBifl2+xtNWrKR8sNzAdBb35V8E7TanHxZ10uYJ2gDylp2IFn521YvimMO6Zdhe
	 cBFTFLONzUzb7sqFUHuaY19dzN7NKy5gYb4K8I5I=
Date: Mon, 14 Dec 2026 11:37:11 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: ryncsn@gmail.com, axelrasmussen@google.com,
 baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org,
 hannes@cmpxchg.org, kaleshsingh@google.com, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, mason@kernel.org, mhocko@kernel.org,
 qi.zheng@linux.dev, shakeel.butt@linux.dev, stable@vger.kernel.org,
 weixugc@google.com, yuanchu@google.com, yuzhao@google.com
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
Message-Id: <20261214113711.a1d73191ef78d00767b7488a@linux-foundation.org>
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
	<20261214095956.75498-1-baohua@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: bi9ca958u3uxhoj4fbbbeyesxczw453r
X-Rspamd-Queue-Id: E29EEC0017
X-HE-Tag: 1797277033-884266
X-HE-Meta: U2FsdGVkX19sSSEuW2VkDWLZhgr0YOATTpO5J8i1nYnHrClCBQAOJo8R4b3c5VXGI7H9V59tOkvv8Yqx+OMzeDg5/yWUh9pKI/6++bjegChWnAFRBO2Dukb9LDvXN6MsOk45qKCwfcFO3ND8H1HvxAD5vIFyPr5AlN1lOA+wJFeFVBzBhIhvntmD0oKNNE2U8vOm2pcpIhJObMW8y5phzkcNMZ8DIr8teUsTx0I4QN7VAmW+nqoCg2vV2J2czQOoqLm7gSq3bSGMPLGxcvzVlp3qpHaSSLyMs38QyzqpdpRgh2x9+lMkhniVcYUdpTzkdFipOA7nVQxsmUR4+yaJFCaU5rn7ozXC7rrCAUmm8htZBDdfhvNHfAWT0ZZHw8ZaFvCDB7UD4bANtaU9YhR8Wy97SNCp88LjIGu6KA3Rr/YVL4eZ7JjOScDyI8DK1BmwPfTJkxt11DsWkGH1qVSexRQg729uB4pN3hYQw5k8keOLiAVzvbwE/FTp1sm+1reAdkoP3eHEDo7+1zAL1va8MY+2oe/Q+w+HGeG/9XyQFbIIP+hb5SW1LzWfaLPDnpcyxylqxCUzxSX4KowuhtVQO9GWtkwl/g2am51D2WIZ0pxPKTFVMgaCTdY+ICK4ih503RGR6Zr+8sG8n22JakiIU3ZDom3MHyLhNCFfAp9dJVs5Pxw4f+9LdXUS6T7f4CTnkcy1tTdFyrB7hXxp0/QAt8oOdxa4or5pB6lx+qG/deu5oIoGGvyFTQ759Z1ugI8uqnF06nGUIbgPyACXz/itMXFDIpl/CyWHmQFGBJheBendmLyRG02p943U5HwzOIgRJgPtBL5w5mVpaAQVXRYj6HUERHZa6f4t+sFLC9sEqhCTYLztc3o7R+x9m7PEjg0w/rsWyl9yjXSf2wci0lCnTb+1Z2Y3RFqC3TQUCTjuCy0rDZjJ+/+HPxbSJQtQEchYw6yMixiXrrhm2dKQfbb
 l4/HTf1J
 r5IQPpsu41Bzeno8BLObGiQsJaRP/4W9S4Vhk0mLLNRshBugKbrwMVHrEIWHc4UWCJdEWOGRAKb0U3ti374r6kVuR74nznm3ms86HpGdI6tlxbfFGhWl66xJ/OnOQtj3FZDWnaegnuKrzlJZH29LmbHIMz36QG/N9ZgZGnUKWhqWbeLIgIaQsdgsl6Tg7hUEIc3cUZN1KeeqKLq8lM4UQVvftJwQoyhTelPfFHkkGBZo4NDrxS17AIdDXv+WpgU/KKOLQ+X7X52en3BFUvK+cveDEy/UEKTqXyNOHYdYi2pEk6mDsaaWBVaGKE8Jcz8EQjcoXYCoCrRzRYHK2mOkWEyM5x7OUp1mB0y+4eeL6r8p7YVlIeSZm2zFVlkkjG1jJ1mVHMbi5wzYqQmzncxXrribWhBaHVQn633PxkB0HGpwHeK+08KBRq8VfF9VSJqwOYvsSVVkiQOe6B6LeO6bvPH+te+M6UE1t8MMm5GoZEd77ZDbiGqxJgJAmu2rzU6Kd8Cx1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 17:59:56 +0800 "Barry Song (Xiaomi)" <baohua@kernel.org> wrote:

> > So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
> > use cmpxchg() + bitmap_free() for the race instead?
> 
> I actually went back and forth for a while before sending the patch,
> wondering whether to stick with the original code (allocation under
> the lock) or use cmpxchg(). I eventually concluded that `mm && first`
> is rarely true, so the additional spinlock contention should be
> negligible in practice.
> 
> However, the PREEMPT_RT case does seem to be a valid concern.
> 
> So this?
> 
> >From 8a03c2d733abc95a8e9dec2f89506c31b9c260af Mon Sep 17 00:00:00 2001
> From: Chris Mason <mason@kernel.org>
> Date: Wed, 9 Dec 2026 12:35:13 +0100
> Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in
>  reset_bloom_filter()

lgtm (and to $LLM).  I tested a basically-equivalent thing hard and no
probs.

I'll add this for testing but please do a formal send so Sashiko will
check it.

