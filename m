Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD60C606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 12:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMA/BTbD
Received: by kanga.kvack.org (Postfix)
	id 938796B00EF; Tue, 29 Dec 2026 07:30:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E91E6B05B0; Tue, 29 Dec 2026 07:30:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FF396B05B2; Tue, 29 Dec 2026 07:30:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4423B6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:30:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6EF0112095D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:30:31 +0000 (UTC)
X-FDA: 85596953862.26.6498D0A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id A1A144000E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:30:29 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TMA/BTbD";
	spf=pass (imf01.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798547429;
	b=uyMNHKVBHn5/mBIs+NuJPzGY82WaxA3DYJ04AmWBJZNBikmu6M2nJr5aMCSEdMd8YXjTeb
	PmHQJeijy3lklC2zuwWOxL8xFT8kj2P1LJhXdOX4MX7aiEzKLNYRVGi6OXY7xtecYXmLCd
	8rR146g15NAGMd7CHt3qVMZejJfMYjk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798547429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aOZwdvazzx3gyeKYA8QdLFupylyi+hw0bk7W4rW8Xy8=;
	b=1GBXe9deTM7z3/LO3Ze64S3LHAXcq0SXxCe3C1MAzdXHKB7XzLus1xG3ZumeUIy4el847b
	KtsrQXZdzWHRmVMhvpHugQk6m5/10/YSwF5VtaqDVPDVC4h4fp6gRDrLjUUtg1aj8VWd9V
	JsW5PDouhS9c1K4aZ6UJSZKE3VwTs3E=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TMA/BTbD";
	spf=pass (imf01.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0936413D7;
	Tue, 29 Dec 2026 12:30:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F871F000D9;
	Tue, 29 Dec 2026 12:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547427;
	bh=aOZwdvazzx3gyeKYA8QdLFupylyi+hw0bk7W4rW8Xy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TMA/BTbDHlyCsTohvOnu86VZqVajDijoZLpzu3Fjwvqv/CS8LI3YykJts68OPvVyg
	 OrDE0vJ3njPLBKbBIlJxNvw+UeVPCO8RWj2jgx9vG0/72vI9ahRNH4IaWJobMS1w99
	 ontS65dvb6OF7WbLGkT64sguUgyfOZHU3yBdhuj5tlSf+MXFEl9UB9pypDlqYEeK0f
	 Ao5SKY1NtetEuP0FlT1M2AV3S06l7AxMgZFEH4KmvYrx1w0EFGOqKy9gmAwsAv5Plh
	 /Ma7rt5fwFjHq2PZxWz5RsbPztaBYnzuMse9fRHuebxfsapy0rf8acPk6donM4SFJm
	 k6liB0+sx4oXg==
Date: Tue, 29 Dec 2026 12:30:25 +0000
From: Harry Yoo <harry@kernel.org>
To: dickson.wu@certik.com
Cc: stable@vger.kernel.org, Imre Kaloz <kaloz@kernel.org>, 
	azpijr@gmail.com, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 6.6.y] mm/slab: sample slab_state once in
 kmem_cache_destroy()
Message-ID: <azOmJxDvmbyOFVke@kernel.org>
References: <2026110450-golf-tricolor-c37d@gregkh>
 <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
X-Stat-Signature: bfodp7pekwe8qga3it9cnfgoghqkx7wg
X-Rspam-User:
X-Rspamd-Queue-Id: A1A144000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798547429-915544
X-HE-Meta: U2FsdGVkX18nEwQrDcTQoQrGcz46v29G5KqKymWQIuvC2478xpsJ2a6/uTXOfLpxmckIudxA0wFKVyt9QhZEQZoVrbuxOA+t53rQzxcJOov1r8HrPD+acd4Wq0XihTZa0zdNpdA72hylpVVNuuJxiwdYWkHPvg/Pc2i0+HMFph8OgPl76ISaqibb2ShHz0jUNCvavzZItawhIxTpFECsEZYDYj8t0lem+A+rpMQd+WlhlhOGkocJbMB31QCn/2UQTlDlFDPcfiP7Hnhk3kfw1q5e72QRa0h6yT6A47ApVEVGXjSD9I/bEFakRBtqZ2gyEfi9ENU84OIZFjS0HpxxDO+l0SrPz8Q0yjF6DydPVzzDt647/aw07Mzt0Bt/7qppv57LV8SiDYZZJdpf3J05GteDzaag4m8Z0FSFofYbGxGq4yf/5gTUqX/7bd6+5yBunJWawt6oURJseL0pbDTBc0PGsdGwdX+TNiceUjnEty9K2UfS8SIQM5xH/hcvHRuvuRtwZyBIENS7wGl9Q8zNgvAZlhYzGgq7J040VPuUO/AXB6ceRBHBvwKC5fahtCNJaoyegYOpsG9qtn2N0D7zn/KQcv1WME4zpBojtgwnXylq+mrba4joZnqxN+Ql4iFybzU3ZgwZZGtxrGTIF26CEoG6HVMIzbNSTNWL8k2jTRJP3pvrBtV1Dw8lMEzhR5ueS9fQgVDny4LVHJ0cVyo/gWwT+ZnBEH5o5sgzG+kNR9OJHLIwpQ3KcNJjnGS8Uz8FjfmyJaZp+EB8S3sx4iYwmZzwPuCqst/TFEmZ77dnrN8Ttl4w7hP5w6/PJapFIcwz82Nfmcs/dj/ZOR4ST7YQ9Fa2fQfsVjnqGm6fsZM8fxAAbTGYpUDPn84P3vhtrauB93wGarLPL8Tb340qc62HycVMJDj9RHEU2lVePB9sGsWCQxALyGKeUXp1jCgJfgmA8lXcmX7YGX2S+jQqGCP
 OJ92xVPZ
 SypuVbk3FUioVNz57xTSNnU2AUqxModmLjEriXUXvig5/zeqa5HDAPeAydJTBYyYGPnF6kkZkH4mcxUzt29eI1MkCjtuSKwfUE/wgv6mT8zfR9B/HIl5ta8/N0LK2E5UBQ5fcEnjUu9JY3kXzV8Dx4XV4hLvN0yQsFCU1czjHf6XNigkz7qTooP0GpDa/XnCkREXzEIpyfZMQDHcPFFiIXb04GRuc8LS7j6qyJTy0USuUvZD2Y6qDczuvvrE+OJeUr50Ygb+pTpdqKxaBGZouv0r3tPumXWxWSpylUno8u6C2CxNHSKOP/ZdCWomQXCsLEOqwj3Vx0Us7hJMfI9x452Y2Ehu1G9E7F9Q3ZOdWbVUGb1Y9ea7LizHoWjZlBoO7nbbgVyf46f2otA/XcPJ4NcFWRwa6ilD/amwo0OLCCC3kSGil1813B4FS6XwUUWetf1ahTxFqnuFB51oC2QF1n4cB65kbhws76vIFW1tUxY5lIYkiWk3kdl8IKwRLaanURwPrra2cfy603N/rZQfK5IbfjK0x/vm+47VB5H97RG2e1qKvkT8vhtn1p53PRdND7lORg27e4F6ZDe3D5gIQfc0QusIOHyouMT71wPYaqb3vnfWYSkD8cdXFFEPFa23EG8G6gJEeW0Ceh/9IFNm2GoqJsq7Hbj41tMYROhVXLBlF3Zu3GOpi3qA07mUGJhKO8L7yihV4IiEzTLIoNb9Y+7CcOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 10:00:18PM +0000, Dickson Wu via B4 Relay wrote:
> From: Imre Kaloz <kaloz@kernel.org>
> 
> commit 088bfdc0d7947d623f4899b9011c866e4445074d upstream.
> 
> kmem_cache_release() tests slab_state >= FULL after kmem_cache_destroy()
> has dropped slab_mutex and unlinked the cache, and for a
> SLAB_TYPESAFE_BY_RCU cache after rcu_barrier(). If slab_late_init() runs
> before that test it sets slab_state to FULL but skips the unlinked cache,
> which never got a sysfs entry, so sysfs_slab_release() calls kobject_put()
> on a kobject that was never initialized:
> 
>   WARNING: lib/kobject.c:734 at kobject_put+0x64/0x2c0, CPU#1: kworker/u8:3/55
>   kobject: '(null)' ((____ptrval____)): is not initialized, yet kobject_put() is being called.
>   refcount_t: underflow; use-after-free.
>   kobject_put+0x64/0x2c0
>   sysfs_slab_release+0xc/0x20
>   kmem_cache_destroy+0x104/0x1e0
>   bioset_exit+0x13c/0x1e0
>   disk_release+0x54/0x140
>   put_disk+0x18/0x40
>   floppy_async_init+0xbec/0xd10
> 
> slab_state >= FULL asks whether the cache has a kobject, which cache
> creation skips while slab_state <= UP. UP is the state just below FULL,
> so a false sample cannot skip a kobject_put() that was owed.
> 
> Seen on sparc64 at boot, where the asynchronous floppy init tears down
> its bio slab while the late initcalls are running.
> 
> Sample slab_state once, under slab_mutex which slab_late_init() holds
> when it sets FULL, and use the result for both the unlink and the
> release.
> 
> The history of this problem dates back to v3.2:
> 
>   Commit 69cb8e6b7c29 ("slub: free slabs without holding locks") in
>   v3.2 moved sysfs_slab_remove() outside slub_lock and introduced
>   a race condition between kmem_cache_destroy() and slab_sysfs_init().
> 
>   Commit 945cf2b6199be ("mm/sl[aou]b: Extract a common function for
>   kmem_cache_destroy") in v3.7 accidentally closed the race while
>   extracting a common implementation for kmem_cache_destroy().
> 
>   Commit 5413dfba88d6 ("slub: drop mutex before deleting sysfs entry")
>   in v3.8 re-opened the race by dropping slab_mutex around
>   sysfs_slab_remove() in __kmem_cache_shutdown(), to avoid a lockdep
>   splat between slab_mutex and the sysfs lock.
> 
>   Commit 657dc2f97220 ("slab: remove synchronous rcu_barrier() call in
>   memcg cache release path") in v4.11 shifted from synchronous
>   rcu_barrier() to asynchronous RCU work for SLAB_TYPESAFE_BY_RCU caches.
>   That commit, again, accidentally closed the race by moving
>   sysfs_slab_release() to shutdown_cache(), but only for
>   !SLAB_TYPESAFE_BY_RCU caches because destruction of
>   SLAB_TYPESAFE_BY_RCU caches is done in an RCU work.
> 
>   Commit 0495e337b703 ("mm/slab_common: Deleting kobject in
>   kmem_cache_destroy() without holding slab_mutex/cpu_hotplug_lock") in
>   v6.0 re-introduced the race for !SLAB_TYPESAFE_BY_RCU caches.
> 
> Fixes: 69cb8e6b7c29 ("slub: free slabs without holding locks")
> Fixes: 5413dfba88d6 ("slub: drop mutex before deleting sysfs entry")
> Fixes: 0495e337b703 ("mm/slab_common: Deleting kobject in kmem_cache_destroy() without holding slab_mutex/cpu_hotplug_lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> Link: https://patch.msgid.link/20261014150844.8536-1-kaloz@kernel.org
> Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> [ adapted to 6.6.y: guard sysfs teardown with kobject state bits ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> ---
> 6.6.y still frees SLAB_TYPESAFE_BY_RCU caches from an async worker,
> so a slab_state sample taken in kmem_cache_destroy() cannot follow the
> cache to its release. Instead, the two sysfs helpers check the
> per-cache kobject state, which does not change once the cache is off
> slab_caches. Caches destroyed before FULL keep the 6.6 behaviour.
> 
> Tested on v6.6.164:
> - x86_64 allmodconfig W=1 build of mm/slab_common.o and mm/slub.o,
>   base vs patched, no new warnings
> - booted base and patched kernels under QEMU/KVM: /sys/kernel/slab
>   present and all six slub_test KUnit cases pass on both. The
>   boot-time race with slab_late_init() was not exercised at runtime.
> 
> The backport and the test runs were prepared with AI coding tools
> (OpenAI Codex agents, with review by Claude). I went over the result
> before signing off.

What motivated you to backport this to v6.6, did you encounter
a real issue (without prompting an LLM to reproduce) this backport
will resolve?

The race has been there for decades and I don't think it's worth
backporting this proactively unless we could observe this in the real
world.

> ---
>  mm/slub.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 4ada836b8e972..b900ce7b689c8 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -6239,13 +6239,13 @@ static int sysfs_slab_add(struct kmem_cache *s)
>  
>  void sysfs_slab_unlink(struct kmem_cache *s)
>  {
> -	if (slab_state >= FULL)
> +	if (s->kobj.state_in_sysfs)
>  		kobject_del(&s->kobj);
>  }
>  
>  void sysfs_slab_release(struct kmem_cache *s)
>  {
> -	if (slab_state >= FULL)
> +	if (s->kobj.state_initialized)
>  		kobject_put(&s->kobj);
>  }
>  
> 
> ---
> base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
> change-id: 20261206-slab-66c-bcf9ef38db44
> 
> Best regards,
> --  
> Dickson Wu <dickson.wu@certik.com>
> 
> 

-- 
Cheers,
Harry / Hyeonggon

