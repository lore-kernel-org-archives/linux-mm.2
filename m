Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D23B606A331
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzvbP6m+
Received: by kanga.kvack.org (Postfix)
	id 70D5C6B062F; Wed,  2 Dec 2026 09:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E4F06B0630; Wed,  2 Dec 2026 09:20:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FB4F6B0632; Wed,  2 Dec 2026 09:20:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 24ABA6B062F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B248880334
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:20:01 +0000 (UTC)
X-FDA: 85499252202.17.A3A33C7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0362A140007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:19:59 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IzvbP6m+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221200;
	b=7d9T4vyhzoEIFyMs5TMh8e3tOcuqWiBIqmZR4Q5MY/xBDQVJUNJ4JKPnhrgOb7mcV89Kth
	y26g5BXIPlZzSeMNQVQQ2z2xaeP4sH8WeMNBkxeKPaGj4xwfATGgTcBXk7/R31nsMJSTEX
	E+0RkUvSjNzTA3yQlzS+LnSBwXYt0yM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221200;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lit+/XKQNZImHC+ONu0vaOGgmqurhU7Xz2ps6OYmDS8=;
	b=SYMS60VhWC0D8vNoHxFhIO5EkEyI2cua/fm54PSES9Klk2YhagcQfcfp/ykhDPq840wI1i
	4/PWNaEAaXGpTZJXUJ1WfTpgVCnJe9X4hTXsbQ/t2Td22F8T3ckBBIwoiRTLyL9NgBYy4Q
	mnYEEfa1Io4ihdoiXtt+GSpbFo/M7GY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IzvbP6m+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D8DE424CC;
	Wed,  2 Dec 2026 14:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8CBB1F00899;
	Wed,  2 Dec 2026 14:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221199;
	bh=Lit+/XKQNZImHC+ONu0vaOGgmqurhU7Xz2ps6OYmDS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IzvbP6m+qTgr7xUycPsZYtKwBoPnjVm51Skx+v3WHGJzIT/yOCosyPYKMNFZJWKz5
	 szA8gDKC4XKE5eiJgNE15ni/RBi7SXtHKd+JPZNwtu4cayhJrEiTZSPsTKUvwvVTD0
	 99VEKQn5wO0LXTF1bYZPqC+yCqpdFryHI0SwMmzMyLTSo6+e4Wq9JrFLmRD7GmDVcu
	 +XqFKcaiJJQYjLAvy1ewZ+9L+DniplsQWQp5w1IWwf3HPo03p/3tyJctXIQ1zpeM9J
	 jy8T+3y4aWUDdo9Aw7Jcy5q3wVgTc3AbrRN8Jnnkpp0djhGX1LkW1I5mQ0s4CaaTu+
	 4wUmHHrsNhHZQ==
Message-ID: <sashiko-outbox-245945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 10/10] drivers/migrate_offload: make dcbm correct on
 shared, out-of-order engines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Byrne" <daniel1.byrne@intel.com>, "Shivank Garg" <shivankg@amd.com>, "Ravi
 Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Karim Manaouil" <kmanaouil.dev@gmail.com>, "Frank
 van der Linden" <fvdl@google.com>, "Teja Vojjala" <tejavojjala@google.com>, "Pravin
 Tamkhane" <pravintamkhane@google.com>, "Kinsey Ho" <kinseyho@google.com>, "Wei
 Xu" <weixugc@google.com>, "Matthew Wilcox" <willy@infradead.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Vinod Koul" <vkoul@kernel.org>, "Bharata B Rao" <bharata@amd.com>, "SeongJae
 Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Xuezheng
 Chu" <xuezhengchu@huawei.com>, "Yiannis Nikolakopoulos" <yiannis@zptcorp.com>, "Dave
 Hansen" <dave.hansen@intel.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Rik van
 Riel" <riel@surriel.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, "Fan Ni" <nifan.cxl@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Nathan Lynch" <nathan.lynch@amd.com>, "Frank
 Li" <Frank.li@nxp.com>, "Dan Williams" <djbw@kernel.org>, linux-mm@kvack.org, "Mike
 Day" <michael.day@amd.com>, dmaengine@vger.kernel.org, "Vinicius Costa
 Gomes" <vinicius.gomes@intel.com>, "Frank Li" <Frank.Li@kernel.org>, "Dave
 Jiang" <dave.jiang@intel.com>
In-Reply-To: <20261201141259.2124188-11-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-11-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:19:56 +0000
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 0362A140007
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 86i9bw4ugiferi86ymam8rki9c48iaxx
X-HE-Tag: 1796221199-104389
X-HE-Meta: U2FsdGVkX1+rYGJZ0w8OC6T2SvCc3996MT2FwmVd+eJlJEEzlQunZK+72HuSttyF3sKO4heCTwvYqBfPRLiBOo290o0ZXG/3ZQqCJC/Z54auiPNcwp67WLmqgT4My79T5uRKNyfXOylJoYnogpIsaoCdjoscZ/efTuWfv01WjlUATRmTFty98ATiUgnMc8R+wiI9pZwWPnLDkU8vZw2P03+BAG6bz2ysvSgy4cK4n6Yy2ZXcxlkuE49fI4gt5A3Gap5+Pn/RQi30HLJJ5V57hl4O8b1XR0tCOBNwfur5GBCviBlFsfWkeTguy2U3eTRV/c6gG9ZbfPmBj4NQD18f9eUwGqTusI/Ur4bQsbdGw8xNwHqLHRqsYrYzaq+/DJ2UvBrtO43WHCy9rOi8P51u/PW8PbueMM1oXNoAusvCLnWeh1RsPawTXMBL8Xih+aBycgV2tj5uYLlaneydNQOUuZK2XeWcXpq4Kkaovb5IQj8zlXLh6nMpRYT/viHxz1RXwV62vMwXFqBFvzHN3Rc1uQyiU543vtGPJtjSMXxvhsanMXo+nlDUCvUKOy2b67qHMj+ZSjsGaPYmdcaEAcbrqi2nx3f71Wg6kG9uKnsSfEwjEuR8jpMJU0mSi/WzuTmJSsZsTUlBCiNhdbXWAKuOge3J7ItWhJdlyylrCj0Ilf005VXUBZAdmIU/iJByOVEQM7Uw0aSSwAWvJTzci5NKYERkcX888rhwnxs8LIjbD70T0TZVScu8FYBLHPLg1zDrEYvKeIgqzWHkBTxitfJ0r/qQare+xTv54Qc/WFKXGTNvrV70qOEZnaHd4A5GTNIKh78xMSkM7bLpk0jQ8OQ8IKIa4q7uLSjK0e3zo/lACFwDs/e5+YZgz1yXj7wXAw/KViGZLQu/jiX4fIaaZUrivEG1Ko0KulVnkIHzfpeWOjJPAFUIeDCGeSfWLNh80k72kvg8/wWdL/G4Er3KWax
 hLLXclkt
 vlLdIqpKSwYlGyAcPc8I98J18RPI7U5sJ3m5XaTabFKlNrJ060zVrB4auo9VpWKunQ3uPyvFnnDoPAVN67XIvIS7bByYTOrHNV+ZdsO7hr3F4yxiJ7KppN8wWwPVCzvlwXUtjLNsxZIcQKbN5lGdg6tDnau768b1lB6itnfYgjlX3ql6w+rnu9K03tu6NgKjDk9EgaucKV4MAvkmED9qQ27MIMn0w6pahVgX8065humZwNdgodyzY3aApvYpNFNJJvlFtTxXWwx+TdOkNMF9XzBENDbLWz7DIQXUlLbmilq0lJEE+N8xrC2mwXh5tE22xFEeEYdBEeDIMBeUPDOS8USNG2fjleglc6Lz83FWOc/308z0+wkJ3navEOmorRJTfXPEpuEAFebZwkEwmLlgJvge2kPL5OJBe1wJF75Vt5tsrFPQma9/kGIQT0IXoRXGoL56RIhXliHRHdOE82GQJoBIY2k0SU0GvuEOhLq7lUJ6PhxL1wsAgJcogzsR0hpvjRv3FQwjkUs/UXKpBKDQGMXDLjBYLSMVkBR2U+cye+bsfKIteQnPb/3QXiMLtrjwr9uZ70R90LZjtf07W444sr4fHHHAgCuUgiSpvpZCKjZgqLgJ9bpmZtWrt+T/e2u9tp/qLogYm79jYN7FICUJTTRnykaowInTLGvUfYeKBlf6g81ilZH+8Bb97/HDb/FvEv+MqyMmxMXLqXNmC7gofea0ZL0xczH4xKxPZ+wh27S4QcLWHmiJBOSX15klqZOt09gmwpO3kbKpI7TSIST2xSIaykfrSnCFDArY1bnAj0Gv+4xjfnh4MX967NbLRTTVItiw7bjym5sEhzo0aNxJQDmtO4eKKjasMpZPFyhgqBxmJhm+XVDu9XyxodLhvu07Q8gA/zCK80fI1z7bYQOU6r9k2rSwOIcdbq9peQYCkVdzfyWLyQ429edq8nrkSQHpXtNJnS7WAFmZO/TU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drivers/migrate_offload: UAF on work->waitq in
  dma_completion_callback()
- [Medium] drivers/migrate_offload: deadlock in dma_work_throttle() on
  bad max_inflight
- [Medium] drivers/migrate_offload: OOB write in submit_sg_transfers()
  on bad sg_elems
- [Medium] drivers/migrate_offload: UAF and channel leak on module param
  parse failure
- [Medium] drivers/migrate_offload: folios_copy_dma() stalls claimed
  channels on throttle
--

commit 3a2193077cc84a75579aba88a063d111f5f2b975
Author: Daniel Byrne <daniel1.byrne@intel.com>

drivers/migrate_offload: make dcbm correct on shared, out-of-order engines

This commit reworks DCBM to track completion per descriptor, pool and
group DMA channels by NUMA node, map folios individually with optional
DMA_MEMCPY_SG batching, and throttle in-flight descriptors per channel.

Link: https://lore.kernel.org/linux-mm/20260619160725.lfcxrbj5go67qy6u@wran=
gler/

> diff --git a/drivers/migrate_offload/dcbm/dcbm.c b/drivers/migrate_offloa=
d/dcbm/dcbm.c
> index 3df9232586ff2..03785a8221610 100644
> --- a/drivers/migrate_offload/dcbm/dcbm.c
> +++ b/drivers/migrate_offload/dcbm/dcbm.c

[ ... ]

> @@ -9,127 +9,290 @@
> +static void dma_completion_callback(void *data,
> +				    const struct dmaengine_result *result)
>  {
>  	struct dma_work *work =3D data;
> =20
> -	if (atomic_dec_and_test(&work->pending))
> -		complete(&work->done);
> +	if (!result || result->result !=3D DMA_TRANS_NOERROR)
> +		atomic_set(&work->error, -EIO);
> +
> +	atomic_dec(&work->pending);
> +	wake_up(&work->waitq);
>  }
> =20
> -static int setup_sg_tables(struct dma_work *work, struct list_head **src=
_pos,
> -			   struct list_head **dst_pos, int nr)
> +static void dma_work_init(struct dma_work *work)
>  {
> -	struct scatterlist *sg_src, *sg_dst;
> -	struct device *dev;
> -	int i, ret;
> +	init_waitqueue_head(&work->waitq);
> +	/* Submission reference, dropped by dma_work_done_submitting(). */
> +	atomic_set(&work->pending, 1);
> +	atomic_set(&work->error, 0);
> +}
> =20
> -	work->src_sgt =3D kmalloc_obj(*work->src_sgt, GFP_KERNEL);
> -	if (!work->src_sgt)
> -		return -ENOMEM;
> -	work->dst_sgt =3D kmalloc_obj(*work->dst_sgt, GFP_KERNEL);
> -	if (!work->dst_sgt) {
> -		ret =3D -ENOMEM;
> -		goto err_free_src;
> +static void dma_work_done_submitting(struct dma_work *work)
> +{
> +	atomic_dec(&work->pending);
> +	wake_up(&work->waitq);
> +}
> +
> +/*
> + * Throttle submission to max_inflight descriptors per channel, so a
> + * slice never outruns the channel's descriptor pool.
> + */
> +static void dma_work_throttle(struct dma_work *work)
> +{
> +	unsigned int limit =3D READ_ONCE(max_inflight) + 1;
> +
> +	wait_event(work->waitq, atomic_read(&work->pending) < limit);
> +}

[Severity: High]
Can dma_completion_callback() access work->waitq after cleanup_dma_work()
has freed works?

Unlike complete(), which holds the waitqueue lock across marking the
completion done and waking waiters, dma_completion_callback() decrements
work->pending before acquiring work->waitq.lock in wake_up():

CPU0                                  CPU1
folios_copy_dma()
  ...                                 dma_completion_callback()
                                        atomic_dec(&work->pending)
  dma_work_wait()
    wait_event(work->waitq,
               !atomic_read(&work->pending))
  cleanup_dma_work()
    kfree(works)
                                        wake_up(&work->waitq)
                                          spin_lock_irqsave(&work->waitq.lo=
ck)
                                            <-- use-after-free

[Severity: Medium]
Can dma_work_throttle() hang forever if max_inflight is set to 0 or
UINT_MAX?

max_inflight is exposed as an unvalidated uint module parameter.  Because
dma_work_init() sets work->pending to 1 for the submitter reference until
submit_dma_transfers() returns, setting max_inflight to 0 makes limit 1
before any descriptor is submitted, and setting it to UINT_MAX wraps
limit to 0.  In either case atomic_read(&work->pending) < limit is false
with no descriptors in flight to wake work->waitq, deadlocking the
migrating task with the folio locks and channel mutexes held.

[ ... ]

> @@ -138,71 +301,121 @@ static void cleanup_dma_work(struct dma_work *work=
s, int actual_channels)
> +static int submit_sg_transfers(struct dma_work *work, unsigned long flag=
s)
> +{
> +	struct scatterlist *src_sg, *dst_sg;
> +	unsigned int elems =3D READ_ONCE(sg_elems);
> +	unsigned int done =3D 0;
> +	int ret =3D 0;
> +
> +	src_sg =3D kmalloc_array(2 * elems, sizeof(*src_sg), GFP_KERNEL);
> +	if (!src_sg)
> +		return -ENOMEM;
> +	dst_sg =3D src_sg + elems;
> +
> +	while (done < work->nr_copies) {
> +		unsigned int n =3D min(elems, work->nr_copies - done);
> +		struct dma_async_tx_descriptor *tx;
> +		unsigned int i;
> +
> +		sg_init_table(src_sg, n);
> +		sg_init_table(dst_sg, n);

[Severity: Medium]
Can an invalid sg_elems module parameter cause an out-of-bounds write in
submit_sg_transfers()?

sg_elems is also an unvalidated uint module parameter.  If sg_elems is 0,
kmalloc_array(0, ...) returns ZERO_SIZE_PTR, n is 0, and
sg_init_table(src_sg, 0) writes to src_sg[-1].  If sg_elems is at least
0x80000000, 2 * elems overflows in 32-bit unsigned arithmetic before
kmalloc_array() widens it to size_t, allocating a small buffer that
sg_init_table() and the loop below overrun.

[ ... ]

> @@ -256,34 +470,27 @@ static int folios_copy_dma(struct list_head *dst_li=
st,
>  	for (i =3D 0; i < actual_channels; i++) {
> -		if (!works[i].mapped)
> +		if (!works[i].copies)
>  			continue;
>  		ret =3D submit_dma_transfers(&works[i]);
> +		dma_work_done_submitting(&works[i]);
> +		works[i].submitted =3D true;
>  		if (ret)
> -			goto err_cleanup;
> +			goto err_wait;
>  	}

[Severity: Medium]
Does calling submit_dma_transfers() sequentially across works[] stall the
remaining claimed channels whenever a slice exceeds max_inflight
descriptors?

folios_copy_dma() locks all claimed channels up front, but
submit_dma_transfers(&works[i]) blocks in dma_work_throttle() once
max_inflight descriptors are queued on channel i.  On a 512-folio batch
split across 4 channels without DMA_MEMCPY_SG, channel 0 must complete 96
of its 128 descriptors in hardware before any descriptors are submitted
to channels 1..3, while channels 1..3 sit idle with their locks held and
cause concurrent batches to fail dcbm_claim_channels() with -EBUSY.

[ ... ]

> @@ -330,15 +594,23 @@ static int offloading_param_set(const char *val, co=
nst struct kernel_param *kp)
>  		return 0;
>  	}
>  	if (enable) {
> +		ret =3D dcbm_get_channels();
> +		if (ret) {
> +			mutex_unlock(&dcbm_mutex);
> +			return ret;
> +		}
>  		ret =3D migrate_offload_register(&dma_migrator,
>  					       READ_ONCE(dcbm_reason_mask));
>  		if (ret) {
> +			dcbm_put_channels();
>  			mutex_unlock(&dcbm_mutex);
>  			return ret;
>  		}
>  		WRITE_ONCE(offloading_enabled, true);
>  	} else {
>  		migrate_offload_unregister(&dma_migrator);
> +		/* No batch is in flight past unregister; channels are idle. */
> +		dcbm_put_channels();
>  		WRITE_ONCE(offloading_enabled, false);
>  	}
>  	mutex_unlock(&dcbm_mutex);
> @@ -370,6 +642,10 @@ static int nr_dma_chan_param_set(const char *val, co=
nst struct kernel_param *kp)
>  		return -EINVAL;
> =20
>  	mutex_lock(&dcbm_mutex);
> +	if (offloading_enabled) {
> +		mutex_unlock(&dcbm_mutex);
> +		return -EBUSY;
> +	}
>  	WRITE_ONCE(nr_dma_channels, new_val);
>  	mutex_unlock(&dcbm_mutex);
>  	return 0;

[Severity: Medium]
What happens if the module is loaded with "offloading=3D1 nr_dma_chan=3D4" =
on
the command line?

parse_args() runs module parameter setters in command-line order before
dcbm_init().  offloading_param_set() acquires a channel and registers
dma_migrator, and then nr_dma_chan_param_set() sees offloading_enabled and
returns -EBUSY.  load_module() then aborts and frees the module without
running dcbm_exit(), leaking the DMA channel and leaving dma_migrator
registered in freed module memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201141259.2124=
188-1-daniel1.byrne@intel.com?part=3D10

