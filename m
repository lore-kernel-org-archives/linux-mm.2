Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E2A3606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+6Aup8/
Received: by kanga.kvack.org (Postfix)
	id 601E46B05B9; Tue, 15 Dec 2026 09:04:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58B556B05BA; Tue, 15 Dec 2026 09:04:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C9416B05BB; Tue, 15 Dec 2026 09:04:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 252096B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:04:10 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AC2ED120706
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:09 +0000 (UTC)
X-FDA: 85546386618.20.1641738
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id D3AE61C001E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H+6Aup8/";
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343448;
	b=0Lwu8wFYiss8X3xPD1yiZOKhhtEVe3rF8imlIfJEws6Ey4UYgE/17Pyld8lyamQZAyBk05
	MlDohcCzLr/YVnc7qSCLdl4eQZ5336j8N9ybQp7NnkZmS/X9xXOk0AyeP+hBDvDLAcTgOp
	FbyNam6w/ByPM8syXwxCbvhtX/i7gb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343448;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z/mEJz/zC9OmIstKDQVnAt39phv9O+fZSAjZ/Cg8EsA=;
	b=sE6HO0lflYWRZLoHXXyymdoV2J6c0TODV0xF4sXuqv0sz/Hd9nx9xrmvLUtnwa5V1nOWW8
	yiQ93e5GxbsmJ1WkM8NsZehk36HVQo5zj1nBui2wBJbylfGi4bMqbd0Mi8r0c/PBDYusc4
	t6+kIa4FR+1vwR0wXgmcm8PQRW/o0As=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H+6Aup8/";
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A415458A8;
	Tue, 15 Dec 2026 14:04:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41EE1F01566;
	Tue, 15 Dec 2026 14:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343447;
	bh=Z/mEJz/zC9OmIstKDQVnAt39phv9O+fZSAjZ/Cg8EsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+6Aup8/e36HL6h5Bme0iKWTolrI7x3jCjq1tiwLkFwqU3Z5zAEltvYOs/KnAMOYG
	 9D/+p/yZQ4HC4O52lTr05FoTK2xcequg62stAq2ibm/X4fEY3ZzsNJZuRqO0Ti6qvi
	 XCL/tZDYd5kkFN03vsw7VYIy3HHTV/5uTBPmZ3B6lE/00wWkGyHhxjod78wp/mAraq
	 xm9EFefHPKnRqdWP9SwjbLnyxuJIf6/2Z98Bg1bGx2uk8bdXQaums3LfurA8tbVwLk
	 8BI2S4XbfYPrDoMk0c91TK+yqzTMAspDLcGCHe+GWFSgYD6LAV45Y1QaZqHFa205r+
	 TfZe3o07uxV3w==
Message-ID: <sashiko-outbox-270759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/11] mm: page_reporting: add flush parameter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <0c63d47c27e29b21b3511d7c516437a2fda517ab.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <0c63d47c27e29b21b3511d7c516437a2fda517ab.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:04:05 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D3AE61C001E
X-Rspam-User:
X-Stat-Signature: muer5rhxaba3zrxu5d86ct9iht7jxjib
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797343447-403708
X-HE-Meta: U2FsdGVkX1+gaa4jV4eCaVM9RWrUQEiNMJ9V94gmVzeXJiv4GgAg4/amq669fXjcV9Go0oUTa5VLfo6/hqCRJiC9egBi+ZKX9Ri6oa9v8aDNQJcp0AfS6M66gIxK9jx36GS7EgC+S71iKB3/vok5niabRT381OQtT63hX5dTcDxgW1CZ353V2l9UPF4ekHc5X5hX1GHGYyU6nnS6pjyUF9t4l/REJYTBkuA+s5Gr35aDfN6jUduCpMfqi9jqgseQyiCPgdAldpo8coQYmNXsOgVucRHVFd1rsw6mKSrGHJPWatkDEeYRdehW8SSOhB/oValI3SltYG3Oe3l4rQ+ztthSh9VhGW+7Ws7QrL7KcXbFrSRY9+JB4AAT+njwbsBXTxQKV3tBdhFwiBMS+zjSD0deL+0bSkTAiwzcg9RCN2MLMqChzPHw24xfSdVmBWz4Kv8TTjWbYdgEXh5mjrT9iX26RHsrB5ePExSODLQ4oiKMXoskj/8YEgQ0YxVYlShuXKCJcC9/QuZyVXuF9oxSiuw9vWlzCAnAvyXECTsO2m6AiA2ptD7akfa+FA70fkyG4vaqTSWYdif7dW10/CqWBsEcYwCdAHosFHf/haSKUHoBsZQYeXmnhaVZ56CJacsNjF8tvcZGExOk1i5ddWiSxBojMdZOBAlevO+leTCZZqRO8HxKRdDOY5smvVFvgtAMC9yBvl0ZWTOfz2Yf4nMLgkKHtAcLV5IOf1t8+YjUkIEv9Nl+s06q0PjgbLgLXQPhmCXHwOYz+lC94a7C9ofJdDhFl3imVUBUknoQDr8wBZGJ1O6K5Q95uIJ3Aac0ti057edI8kmWZpMbdo2qAf4IzPekpi4Tc8hlJC6YMFbtYvQNh7CsjgwKCo8jcACJ02UPs3x+JdRMe4Z46n+5Fgt7ciJ0VyOehhxoi3qD4I1wA3oyU2x+H0GyqSFH8W9JF4FaW8cVpNuYKJBMUbIqC+6
 NHkJQzEI
 nz1d7A78h9u0ExylxMbVObWjPccKX3gA09EM/F/OVJU1SYw+eiAT5BQcKxftcekfOStg3fX0BWTx0sxW4l6SH0aA07HNFB3QJBIS1oRboE8/WAJLNRU7nby6KLQsyjHrEZp2FGMDYTs0P35zSbqc7nhUgsVVdH7SGf+Fcj5B3OCmswVvbIBSMPE7iwMSkX0O72ALxZLwphuCENeZuBUPc/Xace6uqa9KcUeE8r9VDgWni2QQbwPyqF3i+IsHGFiwVSYrpYnu+G7JKToXtmIC9G+fLwhxT8RRjF+/8qU1ww8gc+33525KHSuf+Z/ODj4sEHZoHsWFexNTTAxMgwHxELVmsHK41g0kirzX5fC9+Zb2XrkAWJJM9ndtqXuchR6mJzPjoAR5kVCppmbg5vrDCg0A6SgYWS7Pej+8skPIVkSIuxGfnIIva1V8IJyCcJc9clerkMbCyDh8+n6sMSgPCWjHx2jvidxHcI0wominA5Vq9IVFRki0pwl/Qg1EYCVVFUxhwYRnvb7iLcsakMaFRR4KzKMULj3OcAEC3Nq6Ou5JDo6CmPYjOs2aOyH1awwM6+KPg3utJZN+4x/pw5PjlQRJaysBA+62sP4eZcYBHhmSBJ+qACepN6ggjkjRDE1zXoedCDWGg36oO/2nXDscQN9XRtZzpZ5Ho+QfBjbMXJGR4MfI7idO8xTjs0m6qwAGiAkbsZOBSwbGIGFTD4Q+xEHaA9kvtEmVqsUrP5/n7yk/U5g6gZIxSYzL8sOEmnEr2TT3NnlfM0vrO6TJNTbl0HpY2uA4ccfGIIfIEBXfvgyfQx7bxnzG/NFbi+mWPjoW98TO/rwFThPG5Eu+m5ZSSxHDd9IcIgT4FCbGsi01xMncy324=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: page_reporting flush can miss or delay requested
  reporting pass
- [Medium] mm: page_reporting: flush holds global param_lock across
  blocking work
- [Low] mm: page_reporting: flush returns 0 without device and lacks
  docs
--

commit cd45fd1de811ae1bc3741c081330f401f6556510
Author: Michael S. Tsirkin <mst@redhat.com>

mm: page_reporting: add flush parameter

This commit adds a write-only "flush" module parameter to mm/page_reporting=
.c
that triggers page reporting and flushes the delayed work when 1 is written.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index 841dcd64777d1..31331df565c44 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c
> @@ -360,6 +360,36 @@ static void page_reporting_process(struct work_struc=
t *work)
>  static DEFINE_MUTEX(page_reporting_mutex);
>  DEFINE_STATIC_KEY_FALSE(page_reporting_enabled);
> =20
> +static int page_reporting_flush_set(const char *val,
> +				    const struct kernel_param *kp)
> +{
> +	struct page_reporting_dev_info *prdev;
> +	unsigned int value;
> +	int err;
> +
> +	err =3D kstrtouint(val, 0, &value);
> +	if (err)
> +		return err;
> +	if (value !=3D 1)
> +		return -EINVAL;
> +
> +	mutex_lock(&page_reporting_mutex);
> +	prdev =3D rcu_dereference_protected(pr_dev_info,
> +				lockdep_is_held(&page_reporting_mutex));
> +	if (prdev) {
> +		__page_reporting_request(prdev);
> +		flush_delayed_work(&prdev->work);
> +	}

[Severity: Medium]
Can this return 0 without running the requested immediate reporting pass?

When page_reporting_process() is already running, __page_reporting_request()
sets prdev->state to PAGE_REPORTING_REQUESTED and returns without queueing
work.  flush_delayed_work() then finds no pending timer and only waits for
the in-flight pass, which re-arms the delay timer right before returning:

CPU0 (flush write)                kworker (page_reporting_process)
                                  state =3D PAGE_REPORTING_ACTIVE
__page_reporting_request()
  atomic_xchg -> REQUESTED
  (returns without queueing)
flush_delayed_work()
  timer_delete_sync() -> false
  flush_work() ... (waits)
                                  atomic_cmpxchg() sees REQUESTED
                                  page_reporting_schedule_work()
                                  (returns)
  flush_work() returns            <-- requested pass still delayed

Userspace gets 0 while the pass it asked for sits on the delay timer for
page_reporting_delay_ms (2 seconds by default).  A concurrent
__page_reporting_notify() can also swap prdev->state to
PAGE_REPORTING_REQUESTED before calling page_reporting_schedule_work(),
allowing flush_delayed_work() to return immediately with zero passes run.

> +	mutex_unlock(&page_reporting_mutex);
> +	return 0;
> +}

[Severity: Low]
Should this return an error such as -ENODEV when prdev is NULL?

Because CONFIG_PAGE_REPORTING is selected by balloon drivers on standard
kernels, the flush parameter exists even when no page reporting device is
registered, and returning 0 leaves userspace unable to distinguish a
completed pass from a no-op.

Exposing flush via module_param_cb() also creates a page_reporting.flush=3D
boot parameter that runs before any balloon driver registers and silently
succeeds as a no-op.  In addition, unlike page_reporting_order and
page_reporting_delay_ms, this parameter is missing from
Documentation/admin-guide/kernel-parameters.txt.

> +
> +static const struct kernel_param_ops flush_ops =3D {
> +	.set =3D page_reporting_flush_set,
> +};
> +module_param_cb(flush, &flush_ops, NULL, 0200);

[Severity: Medium]
Is it safe to block in flush_delayed_work() inside a built-in module
parameter callback?

CONFIG_PAGE_REPORTING is a bool, so param_attr_store() invokes
page_reporting_flush_set() under the single global param_lock shared by all
built-in /sys/module/*/parameters/* files.  While flush_delayed_work() waits
uninterruptibly for prdev->report() to complete with the host (for example,
virtballoon_free_page_report() waiting on vb->acked), every concurrent read
or write of any unrelated built-in parameter stalls on param_lock.

Holding page_reporting_mutex across the same flush also stalls
page_reporting_unregister() during balloon device teardown.  Using a
dedicated sysfs or sysctl interface outside param_lock, or triggering the
work without flushing under these locks, would avoid blocking unrelated
parameters and device removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D11

