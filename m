Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4750A606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHesm+6+
Received: by kanga.kvack.org (Postfix)
	id 3A57F6B05C1; Fri,  4 Dec 2026 10:25:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3564F6B05C2; Fri,  4 Dec 2026 10:25:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2932C6B05C3; Fri,  4 Dec 2026 10:25:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 04EF46B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:25:52 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7F2B54027A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:25:52 +0000 (UTC)
X-FDA: 85506675744.29.EA35D61
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id DD68420004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:25:50 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aHesm+6+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796397951;
	b=Ru6d5FGZMRZSQPRm4s1OdYNL22F2ocpNSp7AVsgh8APTygldaRn0Qtj7CHU5DLcc8R5q9S
	iJkcaM2Q6F3uyb0SBBVMCw4ey74g8yLj//BZAz4g6+6qwW5ACwBfh8oVjUIM8eUUjCg12g
	vC+uKT0LNIRoz0blxP2M8Hj5Ql7LNTI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796397951;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8c9jYzz9LfWnj1N3b4DNNvEMk+wlzxi3DOW+iFhFhs0=;
	b=lZ70DenhIqlqeqFus6swbqBkEV7YyihKogiIukyTdr0mJC97YbwfOqSUVnt9GBcYg+BGfA
	kOqbt2lFGWTqkTIFut4D4nomNVifb/Jl/RbdwLvZobGMjWl3SghtQ56UXmPmtZcgxfRn9y
	Vl8RkqkaHHrxdxl20Wsc68UxzAOWiqg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aHesm+6+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6FEBE620EF;
	Fri,  4 Dec 2026 15:25:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7401F00935;
	Fri,  4 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397950;
	bh=8c9jYzz9LfWnj1N3b4DNNvEMk+wlzxi3DOW+iFhFhs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aHesm+6+c5CqeOFSAQiLQ6dCj3tXsekT/NcsbRInUI9d/pFyFMPVj+bmRuNOA9HBv
	 Gao44T0tspR+sGYmFFgUTjUE4FwybuYKWrFnG3WQ2fb9qoP08bV7Ozf2j2KXoAYSoN
	 XyIT1LnXhaky+LJONoidaYVmsg9mIcqF8lcoVwLxhAD5FDp+d7oLx7oDw+mYX/fQE0
	 0SLThr6cGyFziEABaG6cn6ubW/Eizsn4dz6FJoNPrIfINjfc5Yt6DeUlN6uuJX+gWc
	 maW4+LVs9Ku5Z4VMqN+Bk4WW80hTMr4NVE5tA45ceXU3s8Fi7Q5/CFsKC4lP3EoLV0
	 B4unFnUAAXBUw==
Message-ID: <sashiko-outbox-250094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] mm: kmemleak: take kmemleak_lock in the
 disable-time object cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Catalin Marinas" <catalin.marinas@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Weilin Tong" <tongweilin@linux.alibaba.com>, "Breno Leitao" <leitao@debian.org>, "David
 Hildenbrand" <david@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261203152515.2270778-2-catalin.marinas@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
 <20261203152515.2270778-2-catalin.marinas@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:25:49 +0000
X-Stat-Signature: 651eunjsucfo4jubs43cu87oqep3mmt7
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DD68420004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796397950-766280
X-HE-Meta: U2FsdGVkX19RHUmOZgZju/US9c4Nl7FYfSA/1R1pJ2Bl9MW0O11SUjijpWZtJoBnKO5+NURQvTlEUhsPEoPcEWo1ECywVf+tC3f4vLDsA2qXedY7WS5TQdi+dme8xx9CCYGEQPLSAIs+r9AZJeuNnIEMiIABP04ksghsADgNLrc/mVw0mQK9I9QUo5BQqocUF1+i3PWaMnSQoCDy6I4q/0tCl67VV5E0+Oky4dPV7QgKaN+MWkZcKHXXh/mcW9SognYfG0VOc1wkJOx23BuMDPQHlplXgky0kZHQVauPhhavzc8bQB/vo15CuGgthQ28Dfd2XrWGTIpExX4Iwc3bvVs44Xsd1uGG0roGzYJbbhWSCgZlvWDZFHLlXKOGVj4s9XysCufETK49mDMjjtfKXjzamwDLI0Kyvf50M3WAjvYKSYlyadNRflDsMFnhShE429NYJYqPsofdcBOCp7SP/gU8W+frVNu+argfJcGfoKRIJssOz9pSmmMRhaEjfEa9HkTpo5PofdPN2UIZM4MKnG3py6y3IlGGWfQ833bPb1z6WE4+ecp9cVoV3NuU+lzEpdj1jEXm2ffh3hkF8pU67R7gOuCEoYkL9hE0krylzI/XKU9STH7hmct+TOtAe4J9IHt8Z0S5ozPv9lwZ7q+pvrm/QmQgKHNzg4anaAJ0ad/e+WlUBM/z9Igz6MmVhzjvt9GKlVQxbK70391/jagMtn9O+/5ycvDPpPkefdwCebMUI+VZZ/FgJVMHhAnthSjAIcUMcXcfFhX5k90Ay4T6lTgY102jREHDk2S40xrLVXbkPVKAvLBAGPTuQMw/B5bMuWdoth8NhvAl+9tm4uXLAQR0LLiEdNN4jPl0W7eT6IBMgr3Z76cGBwrYz2sJwWbAyys6r5kLF4eaSFT9ka8CUcV1kzcoeXYvw1OKuq2i9nwpwfqKikqofbkihJXcc4c5CF/XD81iSc2yP1EmaR1
 2RC5VK38
 N4YxubxOR86PHzyZnjsZ+fFTzvOHIJJLPPeqZc2B8KvhQWmqyXywnUH0BJI+CHN0Ln2EglI3JWbtdr1xu+ndpxmGRpSJt+YpV3meq2P3rqmPdmeNIP7fA+pIUxTqzLpMAACK5NtAP730DN5bwHYG9DIGUmUvrc6rsGTzELAMMTeiLWYzArvZtLELykFDQoN9VjFmWlz4GkDBc7cPlrPklFQdUY1lcBsoS0WzUnvDahKKulskPvg8AMNIGSQoDPyHG3YBtDZbDL4Cfkl6RvpCzXntYqeawP8Aa/BRp4U/UnfC0s8rvDygFsI3Asn8TcFnNVixH3Iee5+yAgOcLk7ID5TqLlXA0xvcnwq8YOHJvMX0OvcIKPRudbvs5pKx6SA9csKLWCkv+EV8mlwHX9pRoJTNQFP2jWciWyq3PtEC6YdC+Kv0Oyf3AFjIqUkPaMGUmynyJQwIeMRyWN1We9fL89ZAtCIGNoN4lyihFWuTvptjqUELXOV2/QvFJ7myuxMmHqOHA85rVZS/l+6YbMu/t6ZGkhdZByFU8R2L3OetjGrl6jNfdJMlQDKm/3pCwYPTTeftdkOCPTGotmJM2jsBbf5TY9CsJXL9pGv4BhCVkjppkNpQUQxWXEv9y3kwFUTY3agzQwNxOIjQQh2g3XzZH6mjZxU99ylLPX2bcROREYOo+OJjTFTReosp0V/zBOM2wOfTGrKN9crycbea4JttCB8E4oWT3+HQgX8q8gf8Hk3XSLomp/sFm2I9Emz6+CpXEzHTtPtTeqc2vQEYyo4hRRX1jc1g5A2ZnIB2PgeTEHbPrI1ik82QzEZ8JxNnCenV6vpyd1kfjGWY3F1FWITesCyk4kP4o1Z+5gzsbCoJ30i+veCQYyyfPCnA//J+/1iMFCxCkJR/+jZFbYwB5rs7aPwV/HlZAoPdnyPgqffqoBu2AsmSV5c4ivkkYFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: kmemleak: double remove and UAF in
  __kmemleak_do_cleanup()
--

commit 48955aa5e1c8f3cd5cbd6cee7646e58ca94dc439
Author: Catalin Marinas <catalin.marinas@arm.com>

mm: kmemleak: take kmemleak_lock in the disable-time object cleanup

This commit takes kmemleak_lock around removing each object from
object_list in __kmemleak_do_cleanup() by repeatedly popping the first
entry instead of traversing the list unlocked with
list_for_each_entry_safe().

Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.17=
93871596.git.tongweilin@linux.alibaba.com

> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index 20c0eb41c8730..9c2d01fd41134 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c

[ ... ]

> @@ -2473,15 +2473,25 @@ static const struct file_operations kmemleak_fops=
 =3D {
> =20
>  static void __kmemleak_do_cleanup(void)
>  {
> -	struct kmemleak_object *object, *tmp;
> +	struct kmemleak_object *object;
> +	unsigned long flags;
>  	unsigned int cnt =3D 0;
> =20
>  	/*
> -	 * Kmemleak has already been disabled, no need for RCU list traversal
> -	 * or kmemleak_lock held.
> +	 * Callbacks that passed their enabled checks before kmemleak was
> +	 * disabled may still be adding or removing objects.
>  	 */
> -	list_for_each_entry_safe(object, tmp, &object_list, object_list) {
> -		__remove_object(object);
> +	while (true) {
> +		raw_spin_lock_irqsave(&kmemleak_lock, flags);
> +		object =3D list_first_entry_or_null(&object_list,
> +						  struct kmemleak_object,
> +						  object_list);
> +		if (object)
> +			__remove_object(object);
> +		raw_spin_unlock_irqrestore(&kmemleak_lock, flags);
> +
> +		if (!object)
> +			break;
>  		__delete_object(object);

[Severity: Medium]
Can this loop remove and delete the same kmemleak_object twice when
DELSTATE_NO_DELETE is set?

__remove_object() skips list_del_rcu(&object->object_list) when
DELSTATE_NO_DELETE is set, leaving the object at the head of object_list
while still erasing its rb_node and setting DELSTATE_REMOVED.

A concurrent scan thread can set DELSTATE_NO_DELETE in
kmemleak_cond_resched() because kmemleak_do_cleanup() calls
stop_scan_thread() before scan_mutex and drops scan_mutex before
cleanup, while start_scan_thread() does not check kmemleak_enabled:

CPU0                     kworker                   scan_thread
kmemleak_write()
  lock(&scan_mutex)
                         kmemleak_do_cleanup()
                           stop_scan_thread()
                           lock(&scan_mutex)
  start_scan_thread()
  unlock(&scan_mutex)
                           kmemleak_free_enabled=3D0
                           unlock(&scan_mutex)
                           __kmemleak_do_cleanup()
                                                   kmemleak_scan()
                                                     kmemleak_cond_resched()
                                                       DELSTATE_NO_DELETE
                                                       rcu_read_unlock()
                                                       cond_resched_...()
                           __remove_object(obj)
                           /* kept on list */
                           __delete_object(obj)
                           __remove_object(obj)
                             <-- double rb_erase()
                           __delete_object(obj)
                             <-- frees obj
                                                   /* use-after-free */

Once that pinned object reaches the head of object_list, the next
iteration pops it again, calling rb_erase() on an already-erased node
and corrupting the rb-tree.

The repeated __delete_object() also drops use_count to zero while
kmemleak_cond_resched() holds a pointer to the object outside
rcu_read_lock(), causing a use-after-free.

Checking kmemleak_enabled in start_scan_thread() and stopping
scan_thread under scan_mutex (or skipping entries with
DELSTATE_NO_DELETE in __kmemleak_do_cleanup()) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203152515.2270=
778-1-catalin.marinas@arm.com?part=3D1

