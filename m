Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15FF3606A336
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZQXjGjW3
Received: by kanga.kvack.org (Postfix)
	id 35C326B05B2; Mon, 14 Dec 2026 03:41:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30C916B05B3; Mon, 14 Dec 2026 03:41:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2496F6B05B6; Mon, 14 Dec 2026 03:41:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 006116B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:41:17 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 08EC3802C8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:41:17 +0000 (UTC)
X-FDA: 85541944194.03.E85845F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 32CF440007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:41:15 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ZQXjGjW3;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237675;
	b=IwXWbSw0C9kpZa7cg1u3pmD/CMnaPD3D/opgz+yeXXYjMn9q/cals3ExEnU2NJt8nQQ8tq
	eO1+C9j3X2BBM+P2Eo0BspeNNdgNCOgr3VMc0CSxT4OvHGKA+hyy9bePjkCw7ZKHjbTFZk
	pI6E2uWpgROHvdi0/FLl8ERU/XaBzws=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FcoLlgcaQ6fJOwmvvEFwuxqPjsbWM0cTenEXmPlpipA=;
	b=wjkCLeEdz2+ycat2OtXSOCkqR926eeq5rfTpohMS3e8cBgHO1Bdqxo9Gpz71vC9z473k5K
	ZJWf6dW/R8oIIsiATSZYGISTX+m+UIKp8sAiaAIV/ljgeWPrH4TxmJhNJkRko+7CM08XKf
	W3sMBaMt5ssF92iID58QraKtDeLj17U=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ZQXjGjW3;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9962B61D4A;
	Mon, 14 Dec 2026 08:41:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6CB1F00936;
	Mon, 14 Dec 2026 08:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237674;
	bh=FcoLlgcaQ6fJOwmvvEFwuxqPjsbWM0cTenEXmPlpipA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZQXjGjW3ePg0k23K97vd1hvYuerrPyUDojh+WHUztwy7GhDZyG5toGyRfMxcRRZIg
	 ttx+KZT9hE8houhkJvDm3BXXM3f+2D+0zUUjjBdux38f+xGW36DvKds82MtMoRL6gK
	 LrlIBr/60FgYCqp0CEBAYbeTqBt4qieAOI1OniGU=
Date: Mon, 14 Dec 2026 00:41:13 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, Peter Xu <peterx@redhat.com>, David Hildenbrand
 <david@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes
 <ljs@kernel.org>, "Pavel V. Panteleev" <panteleev_p@mcst.ru>, Shuah Khan
 <shuah@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 5/5] userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp
 marker
Message-Id: <20261214004113.5c061188834cc70ac5f18661@linux-foundation.org>
In-Reply-To: <ax-lkTE08MmYm8Mm@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
	<0fc41fa96449475ba93e5606298fa1a9.5@linux-foundation.org>
	<ax-lkTE08MmYm8Mm@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 32CF440007
X-Stat-Signature: qacb63hzhgz53idw8sy6d8t6oyqhwegy
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797237675-948427
X-HE-Meta: U2FsdGVkX19pmy/CRu1FlK19GN04YvQNX0YhGB2zrsVAYh46a4kISHcG4PrdGYNmMdBQAfcdoJZ+Auf/EcQPfmordq+uLLRO4WG32x2s39PzJOyh0xdoMSFfWbCXixosQF7G0L5xzxgf0CgxFBQ4kU002jikHu6F9xUxA/osEYDCv6gbC3fu001uspRzxLWwcxexLUiIgQi6orP05/MUJtkk+dh/JBg3NNsq9NDU2XadpWgKdFJV6AqFJomSdBVo3MmNTbdzUJJfTmXW6ycNIrgCDZ8JEP2iZTluP8+m3Gg03cL3QO5jLozJJxYyMKHEHKDm50YjKEcwrBvtWNxaeJY+kShbAnxLESToTA+sr7TZ/mQzzEZlqbBrem6qoOVS/qEKrQ4XszlHeTlMepK7Dy8lU/76TUopCP92LUKGqzBq1DEo9m4S7OMIt/l/EfBd4Qo6PC0nYvJ6Hplbm4oJdXzp7wQNu4IRTd+r+nDU0R2SRYoqsBo8pbWH/WjzxnPmGojSRtG1Ee2gzRO0roY6dvqm1T5NRfvIktqJp7BbsKS9HDXjcNmfd9ky19doQHzU6T9pxpobcFLKfLTCGF90xugccirSsnAQ4jHmj0ftkCQq8pttvLiMImC11zUhXNv3whDR3UKJHr9W2tWJsNqNuRzwIsk+dgpy8et3LghFvnFg612G3FG4qNdhDniKfpk/M8HQPzjHWp3ASON/1YYX/64mrUJTZDx47LIaK/sC4I6eQvDnlCXpBE/3S/1Gz48tJf0cBSUJVMdW7sMrCwFl6Gil3pPI88FW6QT0thQxjqB2NGzG+M8wmFeKX21UrJHHksKcnYek29OuN2eZfaJE/5Slura822nzMvwCcu2Ffu2OPxGMUDwiW3RaAtaZN7kMqkPNksOBMA+c8suZggf5OOmOR3aN0KkxUGM0TldF+7SRLksDy51eB5wJnlcVyKgS2Q+QXoB9IrERYJYkYuy
 Ag52hbvD
 SGsPzvQXDKsZcaMpRXJ7cp5K1lRqSHz565Gygha+W6JH9Qa/HwXq4xyDiX2N+vIa6lfMPkv+JBrjoW25sclj4uUi5q7dMciHJhd3iAqUFQJhp7/2hSPTClQaTnWlStu5gDE0BaciYGcu/zW1kFQJMjEoHZKQ/ToD1phCq/9UM6OrWaifzYWHRKD4/hF03bEo2QZhBpgVXZ2Ul4qFjaNI3oil+RmnPsSQf14AQNGZAG8jFQTAhMWHVUYY6hpLSFIqoQbXpeWOaiAnWfRh2DCkjrMod6f1UAPz+cVEU9lX/mKksP/wuDiPkVWCOfgcvzR5mg2EEm/px11rn1MARH9KGMHzFoVjDal3E8dZUSV5exAFxhvcriV2+JCdEHYarDHIiJM4h2o+1upteSvDU0O7fwcmijnMYw3oSOHYD3wcKpnnDChIpq9aNMu5nIapfIHjXXTYgpuF6cO1ortlQQYEAQtmA+RMVEZ1spSMFYacjqI/OsYFJSGCmnrbZcK16CqN6NAZQeYIMsN5Qp3VLHX0nLbrmyx9NQdq1mO4E5qGkYFjShb51YegIMBYXpw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 10:15:13 +0200 Mike Rapoport <rppt@kernel.org> wrote:

> > does, so a later write is still reported.  Test pte_none() first, so
> > the common case does not pay for decoding a marker.
> > 
> > Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> 
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

thanks.

> with a nit below
> 
> >  mm/userfaultfd.c |   12 +++++++++---
> >  1 file changed, 9 insertions(+), 3 deletions(-)
> > 
> > --- a/mm/userfaultfd.c~userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker
> > +++ a/mm/userfaultfd.c
> > @@ -618,7 +618,7 @@ static int mfill_atomic_pte_zeropage(str
> >  	struct vm_area_struct *dst_vma = state->vma;
> >  	unsigned long dst_addr = state->dst_addr;
> >  	pmd_t *dst_pmd = state->pmd;
> > -	pte_t _dst_pte, *dst_pte;
> > +	pte_t _dst_pte, *dst_pte, dst_ptep;
> 
> ptep usually means a pointer to a PTE and here it's the old value.
> Maybe just name it so: old_dst_pte?

np.

--- a/mm/userfaultfd.c~userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix
+++ a/mm/userfaultfd.c
@@ -618,7 +618,7 @@ static int mfill_atomic_pte_zeropage(str
 	struct vm_area_struct *dst_vma = state->vma;
 	unsigned long dst_addr = state->dst_addr;
 	pmd_t *dst_pmd = state->pmd;
-	pte_t _dst_pte, *dst_pte, dst_ptep;
+	pte_t _dst_pte, *dst_pte, old_dst_pte;
 	spinlock_t *ptl;
 	int ret;
 
@@ -637,10 +637,10 @@ static int mfill_atomic_pte_zeropage(str
 		goto out_unlock;
 	}
 	ret = -EEXIST;
-	dst_ptep = ptep_get(dst_pte);
+	old_dst_pte = ptep_get(dst_pte);
 	/* A uffd-wp marker holds no data, only the protection: keep that */
-	if (unlikely(!pte_none(dst_ptep))) {
-		if (pte_is_uffd_wp_marker(dst_ptep))
+	if (unlikely(!pte_none(old_dst_pte))) {
+		if (pte_is_uffd_wp_marker(old_dst_pte))
 			_dst_pte = pte_mkuffd(_dst_pte);
 		else
 			goto out_unlock;
_


