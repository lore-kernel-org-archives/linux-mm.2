Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AB7F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3zSm4o/
Received: by kanga.kvack.org (Postfix)
	id AE0A56B05B5; Thu, 17 Dec 2026 11:19:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A91576B05B6; Thu, 17 Dec 2026 11:19:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90AE76B05B7; Thu, 17 Dec 2026 11:19:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 67C996B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:19:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EB243160348
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:36 +0000 (UTC)
X-FDA: 85553985552.25.C6875E6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4693F40013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:35 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="g3zSm4o/";
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524375;
	b=OWJ/NS6aWumG7oZbJBqNqLaujrDzzuiFGMpVHwKD4SNtQBNu2aFczTPEyOJjpNvvUi09YE
	pOSUxZ5ODe69Oz/9WGKjJO9giix6LsFnqlWvvJJYmEqhi7ijM08ONnFP/wfRiMq5WDmA8e
	JVooXujdg0rK3yppyg0iQ9Zf4Pwhf74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524375;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RPJL7urNFq4C1aPJWsqTAiCaty6AM1Vm9uoj/Q1Owls=;
	b=A/dIOFGgj2vHRtc7dsdce6SoXUA1uaIMwjD/UuIKUvu+WGjkzh8Su70I6HCdt5231axW48
	9wcWsRHHk53vA9+UZgcdgrdxGMf2Qe/JJGyRHT7FQWWJxAvgC2Uq9DfuhQVF/XpZJ0srGE
	TR24XMaoXLJAZs6QjXx9FcYoeQQIJhU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="g3zSm4o/";
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D09D862808;
	Thu, 17 Dec 2026 16:19:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E077E1F000D9;
	Thu, 17 Dec 2026 16:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524374;
	bh=RPJL7urNFq4C1aPJWsqTAiCaty6AM1Vm9uoj/Q1Owls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g3zSm4o/tsFSazfcApHhmgapt7MItRVvnI1ciKmFX6Xl36cTIyqGbat1qjSbgFe67
	 ujDIOOBSMpz0GumStg7tfFhS4gZT/y2BPLD9VI9fi4Nt2jm0gUR6c3EclkSZBL5wOG
	 PGFY6bhvVLMo3DVWPdHTO0VX6YGNM0rsGle+4IPVq2dc8RFkOMsAuBDltX+CiAxEBH
	 Cbt0v0CtSbO6w65e80SDH9McU6GF5bqaEhXhtEp1H8VFJXoMYyYn6BEY1sz3oze51+
	 vpzw9zGuwDf2xJTPWfk6uBwrnn1DJBFnMnn91Ss4h3X3037/ous+hxpIVHUrBNKU5X
	 F6ZQTfeOud4jw==
Message-ID: <sashiko-outbox-275638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 2/4] devres: use __krealloc_node_track_caller()
 in devm_krealloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johan
 Hovold" <johan@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>
Cc: "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-2-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
 <20261216-devm-krealloc-gfp-zero-v2-2-a0d88554d3ef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:19:33 +0000
X-Stat-Signature: b4jmgbhfujo4rt3or9gcz7rr7at7x9bn
X-Rspam-User:
X-Rspamd-Queue-Id: 4693F40013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797524375-715470
X-HE-Meta: U2FsdGVkX19AZCsHEzpegX1ajmBzb8viMR9VzgZ2oBLNC+b8pd60cZUWKa0pzCL9bmRIpEEo7PEjBBk6mSLuOF3oWQvV4haWXeA8ko6VDHjLSbS+UkIA6eN7EXnMA98tRVisM1LxAKea3JlYjIte1N6LMWriNZwhHwCJktOgWohtSHWTh84qF+Kpeky1HU1sOEv9dO8Yydtl/Ek8co5YEgLqSZWjyMrcEs6a8gKBp66UaWbBjl8rn6luUj9KqNfBoS6+X7Es0Cn8giJh7AQWkzoLRAAV5E+Ngr4bZiaR5GtR+CFh11AljBCDOFAG1KYKYOb2szeqiyKCaLYRUBtEq+2IxAZvjMA8xH49DD89Uuu4QAu5eSnqf5jE7eIn+jX6AKzJtWkZvBKp9osUHRU8wpihDtPsXLHnJ5QZLz0Oy+xaQKZpWE4w+L9owxR6Nw8gMkNpCso94PKLxIndCPia28wbz7UgSEf/3Fr0Sla0eBoHLhK9oFnM0mvi4rZW7l8qU/BytbbEzhUoRspVa32DVefUUrKUyaRjwnkdaKpbkwp4krjIBno8COnerf+cYqrS4DgOmtYh/DruSwwtIxRB6x5EHPyKjwRRjOCKHL/zJvZMVDo45OM/Dg3HOBk7bzPb0xTYmKK268BLbEiVYOo4VfyIg8bOwU73wwIR4T9WivjhQ8NzGYX7iUtVnJRqY0s9dvR/6JpFc449X7O8g+iP8kFKKU+Xfg27qI92tXFrAvOcbgAjxvMqXzOwXjFopTwwCTyu5vXlkzFfyO3AGiEru8za0Pncw041FwXFmZF+TYFnF1rkjsCJtAngPoo/sU6PhdwlSChuEpEfrOq19QNVQTr/wvqZ7aqRHXuODqhq8T4ypMkB9s53DEvAxP4E1i6pLiCu1qp3pwj0VAFIs9aRnSf6E/lqBXOBEUk4I5D6MQjHfvV00pF3M7aC3pq+YngUDd7hz4IECJjFsRDAkxc
 pueZ+UGQ
 KULy1zWZ60GUGeuNyA7JlfGBbOtwghQQpqPTPtG2yF7kIs5rgYjMXOl2o2QLpkmdWaB57RT4Ww/zIDZeBj56rplmMKco1w+SXO+1AvED1x3tVmyLisdUPwMp9dMyp1hTFX/nfR1/U660+NZ39JCSSPeTd4JKF8P8QmWMa0MIxWxOIP6AkC40600qgQ8GTRe+rx64pe1N5KNnFgZ5quJkgU/mdT3WCpiehfR0j0lrYF5f3GDCZBmbCIbGVftFS3AfFfQBrRpGYaLJY9A+9H72jdicZ7yoa4qTkd+AbwhuTf32QNAJuSC6XuUMrYpVTBxWoMZ4gINgaWRfH34J97vEfApNY+T+rexM6fuUqd5FlkvuFidoPgKAEze/dBDIvCpLPDcSK3IYC7VkgR0Wks7CrwzgCelpTmizUd3XBvP11pYo1CF7NcPTLj6dx0KCrr6hJ0Nwq+Md770tqmDGqmGDF3Cr3WRRmmVTGp7joS5LAPAcPyjoX2r4eGWh82NnqEOu3YBts9IsyQuykzyUE1fM32GdviOBdasuZeSF0C02aByuAH+lQHRsFTSeEK1ls3LMNY7XrqbvaemuT6Zutf0gB/8Zyxb6sUfWVx4q6tWKefhzwVnZBwFN+3NhUqvz++oEeQjBF7ujExoAjOm/BtHPO/u7hOKMwn7a0EjzqBlvKM96XWkBMpInyikdMd6cbQ7olj0oTjYvBhjEQLkJKrPG9Wis4t1HLcaStiwuGOErbbDufiijvNy89SRqB2fgtdmH7tzudDBb8xMQsJm5oEQcw0QeJhoqAYD6VFLj9+pyDnkfcvufSuDhWvN6AolxFmwKV+fTW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] devres: check_dr_size() bucket rounding defeats
  devm_krealloc() sizing fix
- [Medium] devres: TOCTOU race across dropped devres_lock in
  devm_krealloc()
- [Low] devres: lockless memcpy() of live devres_node entry in
  devm_krealloc()
--

commit 54ef85d4c84be959cc8ea3693f46434428242836
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

devres: use __krealloc_node_track_caller() in devm_krealloc()

This commit reimplements devm_krealloc() using __krealloc_node_track_caller=
()
so that in-place resizes honor __GFP_ZERO and update KASAN and slub_debug
bookkeeping without calling ksize().

> diff --git a/drivers/base/devres.c b/drivers/base/devres.c
> index 9d9842fc5a19f..7568a8c97fe89 100644
> --- a/drivers/base/devres.c
> +++ b/drivers/base/devres.c

[ ... ]

> @@ -999,64 +1000,56 @@ void *devm_krealloc(struct device *dev, void *ptr,=
 size_t new_size, gfp_t gfp)
>  		 */
>  		return NULL;
> =20
> -	if (!check_dr_size(new_size, &total_new_size))
> -		return NULL;
> -
> -	total_old_size =3D ksize(container_of(ptr, struct devres, data));
> -	if (total_old_size =3D=3D 0) {
> -		WARN(1, "Pointer doesn't point to dynamically allocated memory.");
> +	/*
> +	 * Don't round up to the kmalloc bucket size, let the slab allocator
> +	 * know the exact size so that it can zero the spare memory and set up
> +	 * the KASAN and slub_debug correctly.
> +	 */
> +	if (unlikely(check_add_overflow(sizeof(struct devres), new_size,
> +					&total_new_size)))
>  		return NULL;
> -	}

[Severity: Medium]
Does leaving kmalloc_size_roundup() in check_dr_size() defeat this fix for
initial allocations?

alloc_dr() still calls check_dr_size(), so devm_kmalloc(), devm_kzalloc(),
and devm_krealloc(dev, NULL, ...) pass the full kmalloc bucket size to
kmalloc_node_track_caller().  That keeps the bucket slack unpoisoned in
KASAN and records orig_size as the full bucket size in slub_debug.

When a caller later grows a devm_kmalloc() buffer with __GFP_ZERO under
slub_debug_orig_size(), __do_krealloc() sees orig_size equal to the bucket
size, leaving newly grown bytes unzeroed in place and copying uninitialized
slack over the zeroed tail on relocation.

Commit 6fcd7e702d3d ("devres: Use kmalloc_size_roundup() to match ksize()
usage") added that roundup solely for ksize().  Dropping it from
check_dr_size() and calling check_dr_size() here would fix initial
allocations and avoid duplicating the overflow check.

>  	/*
> -	 * If new size is smaller or equal to the actual number of bytes
> -	 * allocated previously - just return the same pointer.
> +	 * Make sure the chunk is ours before letting the slab allocator touch
> +	 * it, it may be modified in place.
>  	 */
> -	if (total_new_size <=3D total_old_size)
> -		return ptr;
> +	spin_lock_irqsave(&dev->devres_lock, flags);
> +	old_dr =3D find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
> +	spin_unlock_irqrestore(&dev->devres_lock, flags);
> +	if (!old_dr) {
> +		WARN(1, "Memory chunk not managed or managed by a different device.");
> +		return NULL;
> +	}
> =20
>  	/*
> -	 * Otherwise: allocate new, larger chunk. We need to allocate before
> -	 * taking the lock as most probably the caller uses GFP_KERNEL.
> -	 * alloc_dr() will call check_dr_size() to reserve extra memory
> -	 * for struct devres automatically, so size @new_size user request
> -	 * is delivered to it directly as devm_kmalloc() does.
> +	 * This never frees the old chunk: if it needs to be moved, it's still
> +	 * linked into the devres list and we must replace it first.
>  	 */
> -	new_dr =3D alloc_dr(devm_kmalloc_release,
> -			  new_size, gfp, dev_to_node(dev));
> +	new_dr =3D __krealloc_node_track_caller(old_dr, total_new_size, gfp,
> +					      dev_to_node(dev));
>  	if (!new_dr)
>  		return NULL;

[Severity: Low]
Can __krealloc_node_track_caller() race on old_dr->node.entry when the
allocation moves?

dev->devres_lock is dropped while old_dr is still linked on
dev->devres_head, and a moving resize in __do_krealloc() calls memcpy()
from offset 0 of old_dr, reading old_dr->node.entry without the lock.

A concurrent add_dr() or devres_remove() on an adjacent resource of the
same device writes those list pointers under dev->devres_lock, causing a
data race even though INIT_LIST_HEAD() overwrites new_dr->node.entry
afterward.

>  	devres_set_node_dbginfo(&new_dr->node, "devm_krealloc_release", new_siz=
e);
> =20
> +	/* Resized in place, the list links are still valid. */
> +	if (kasan_reset_tag(new_dr) =3D=3D kasan_reset_tag(old_dr))
> +		return new_dr->data;
> +
>  	/*
> -	 * The spinlock protects the linked list against concurrent
> -	 * modifications but not the resource itself.
> +	 * The chunk was moved and its contents copied, including the list
> +	 * links, which are stale. Reinitialize them and replace the old node.
>  	 */
> -	spin_lock_irqsave(&dev->devres_lock, flags);
> -
> -	old_dr =3D find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
> -	if (!old_dr) {
> -		spin_unlock_irqrestore(&dev->devres_lock, flags);
> -		free_dr(new_dr);
> -		WARN(1, "Memory chunk not managed or managed by a different device.");
> -		return NULL;
> -	}
> +	INIT_LIST_HEAD(&new_dr->node.entry);
> =20
> +	spin_lock_irqsave(&dev->devres_lock, flags);
>  	replace_dr(dev, &old_dr->node, &new_dr->node);
> -
>  	spin_unlock_irqrestore(&dev->devres_lock, flags);
> =20
>  	/*
> -	 * We can copy the memory contents after releasing the lock as we're
> -	 * no longer modifying the list links.
> -	 */
> -	memcpy(new_dr->data, old_dr->data,
> -	       total_old_size - offsetof(struct devres, data));
> -	/*
> -	 * Same for releasing the old devres - it's now been removed from the
> -	 * list. This is also the reason why we must not use devm_kfree() - the
> -	 * links are no longer valid.
> +	 * The old devres has now been removed from the list. This is also the
> +	 * reason why we must not use devm_kfree() - the links are no longer
> +	 * valid.
>  	 */
>  	free_dr(old_dr);

[Severity: Medium]
What if old_dr is removed from dev->devres_head while dev->devres_lock is
dropped across __krealloc_node_track_caller()?

Before this patch, dev->devres_lock was held continuously across find_dr()
and replace_dr().  Now, a runtime caller such as xadc_update_scan_mode()
racing with driver unbind can replace a node that remove_nodes() has
already moved to another CPU's stack-local todo list:

CPU0 (runtime callback)           CPU1 (driver unbind)
devm_krealloc()
  lock(&dev->devres_lock)
  old_dr =3D find_dr(...)
  unlock(&dev->devres_lock)
  __krealloc_node_track_caller()
                                  devres_release_all()
                                    lock(&dev->devres_lock)
                                    remove_nodes(..., &todo)
                                    unlock(&dev->devres_lock)
                                    release_nodes(&todo)
                                      tmp =3D old_dr
                                      devm_unreg->release() (waits)
  lock(&dev->devres_lock)
  replace_dr(old_dr, new_dr)  <-- mutates CPU1's stack todo list
  unlock(&dev->devres_lock)
  free_dr(old_dr)
                                      node =3D tmp
                                      free_node(old_dr)  <-- use-after-free

release_nodes() then dereferences and double frees old_dr while leaking
new_dr.  If old_dr was already freed by release_nodes() or devm_kfree(),
replace_dr() also writes through freed list pointers before free_dr()
double frees it.

Re-checking find_dr() under dev->devres_lock before calling replace_dr(),
and freeing new_dr if old_dr is no longer present, would prevent corrupting
a removed node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-devm-kreal=
loc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com?part=3D2

