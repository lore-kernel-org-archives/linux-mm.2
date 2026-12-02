Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0A93606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hp6jQ3An
Received: by kanga.kvack.org (Postfix)
	id A8BD46B0641; Wed,  2 Dec 2026 09:36:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3CAB6B0645; Wed,  2 Dec 2026 09:36:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92BC96B0646; Wed,  2 Dec 2026 09:36:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6139C6B0641
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:43 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BE078C0387
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:42 +0000 (UTC)
X-FDA: 85499294244.12.DE62BF7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2F379180013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:40 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hp6jQ3An;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222201;
	b=0Pw6hz2K+UtwG8oznsY1Unk4EXnpZrxdjW70jv5TsxnpyVUmPdNdqlr9Y8ot0IrQ0V9ohB
	9agmng4sr0TDB0nnqRw94UvxUBNeVOMfo2+Weh0NWPCbFlSXn7X5LyDO1wqX76rRkWWvkG
	hdvYxAd2dC36CvzA1ilRy3CurPPvW+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222201;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SkSrT2RaU01CAWdgRWkAYn5+fF+8LdFARgj2fnfNdIk=;
	b=kc8rQMAzhIxCLLqMXR71qDqAC+HpbYubmwgT9pLmhV8xNh7dhT73X7DBKtJJhXJYYsrSoC
	6yWXu048YqO+bDf2ppTjM3hp2NPtl+EPT9JiKOcFS5AmiFnA/dCDouRoUWNXqSMgnNvib8
	cTU9jmS2TmukajQkELVnYV/VamrGL4I=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hp6jQ3An;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B7501628A6;
	Wed,  2 Dec 2026 14:36:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40E841F000C1;
	Wed,  2 Dec 2026 14:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222200;
	bh=SkSrT2RaU01CAWdgRWkAYn5+fF+8LdFARgj2fnfNdIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hp6jQ3An9NteZQOEnXph74m5ylK2wI/fNZnmuXVaPjjrpI/jaY9ts70mY01NfZjHz
	 1hDx1+8tpT/ujHwVuA2786OknDjs/EozxHV5xWvj+zEqxjjLM01ycMMg/XWdHQE90Z
	 Sutx49mYK3yrVp8dTxIF0h5fzW1DdhoUC1nAQb4JWThyM2CkcgRyyg2Sw/2krds2N2
	 oghWVK2o/vGmz97H/iwzqFdwNBkhIXTk1bl2VdkThEv0OBqfe9iw6qBxLtNA5+K9rW
	 YRnaI7XZYzo/82ORT6RptnzatttlbX0gn/p6Q0+JvmsEyIT3NdUCO6yf3qdw929oAo
	 TJbsinwEV4rEg==
Message-ID: <sashiko-outbox-245970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/8] fs: Basic infrastructure for offloading inode
 reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>, "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, "Mikhail
 Rudenko" <xyzzy@yandex-team.ru>, "Andreas Gruenbacher" <agruenba@redhat.com>
In-Reply-To: <20261201143522.483168-12-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
 <20261201143522.483168-12-jack@suse.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:36:39 +0000
X-Stat-Signature: 4k3hhuseczcdqd5if1zdx7szhr5qt9a4
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 2F379180013
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796222200-340741
X-HE-Meta: U2FsdGVkX1/YpIGCMAz9UY/hpfS3tCcuhhZGy2UQF4YqN1rIuU+zFffFvnUerHP5kCW8jdsEim3SGuLWdR4lg2qNMqr8w2x5by62O8N5X3iGJhJa8msbXzhhX4qtWmXVyiDSNJvWmqSEgGGWRGu3JCBxPJSuhIZumCDSfb2PX6x+gNXEANuG6vXQU8nu2+sgVBKEklPnVHUg90qVun6AsJQTpR84rjzPt/qd2p7s/iLetXvS86byHLpe0PudMmb7JlM/SgOzOSpeUxMHL0jIMfCWh0RgZig/liBiFNOsyhDi9wM4TrG/mkjz/eM555/xwCAyFmSjKqFa1nrMVwoReQ6alIduv5tPKj/Rr6c2Y5GraHVksuAh+W+s27MYeQoqVFwm9Xz1OQqH9sk/p8kR77OBgZYBItwtGolq3WIGuDvdRcIv6FzlXUXcaiQjridOnQusbJGulqU/pt3KvZ0iVsc0JTBA5Icr9iICu+sp/V6Q1BVyDpuga/9ksdQYEAqwCWCVFSf8hRqHIyup0nnNXjCiQMKvKvzt9TFI7hTMvhud/v2r87jKO1KZDCxQMrX+WQxxhIQ4x0w0IStM5zbgAUPdzQ3dHxNIJzgmIoXuvJ7LQJss4vy7dvLqRX29PnIzX4gMIpWQjeccmJmXnV7QR5yAYZxceXIgflGh+COv8xojMWa2MUofwxt4ng+XnsXEH6ZxVevL3lotWav2yccRRQIMJG9A/qjzB5yuf+zQXS2xgYnfLflFE9AMBzHAYqKnSSMUOgNwmEagzKIY5Ni+ikGwl5PgXlkSRSrlEnAcZG5pPQuVkyTLsEhzMZjdJb5xrIAxND3buFA9q1mfhkbYHIm+5HnXQZzf2Qji5YNNOCVxTB4oqTb9RRx1ogklpqmPIws1Y+g0TwD/e5quhTaejhx/9FNnPwnjKNQ/y3iy47zhxmRRYGduNATyd1YSdTPeWEfew10d6tn6/I8eLHC
 ekNsG2rQ
 MrMQaMquDC/W1TLw7gLUbMuru38GUTt91cjeuK04yp1NKM3y4Z14r5XOtsGXskLrgXtuSbRN3UJKneLDOcUsfreDfzgFDf2+C+9SHdUQvR4cIu290p9sjIC2aynkv10oLE0ru6qFsCbHvZgIbzVwEsXd908taExmevZ02VGGChcC8XpmFLycFH9ivsPv//0OmNrfghCUDIRkn6hrgwu5FPItodD3q3tj/F/4PBDcOuBRX/eeu9vgv/l7IjioqeSNuCUK90P/QfBEHgMeMnhcovMGrG19xnsxZFwRxN/j/k2Z7Wx5hnp/58pefTXZy9ERPVJf4JZ7FzUUQmAUG0g0mJHE4a4y6Gd0yhWFD027ytTMfCQwqor2uc3Wi9MF7fRxyAvwhj88KHRM7bRWgOMN9Q6I5w8StWwGeGSu0V3400RPsaIq95XBnwndCVcSpQKo9Yk1IP8gvWau6JO8pG7mW5pinw6zWicfClAwfo/rVg37jCokV52u8e9RB66io3fV6UzHbbvQNFm82GwhI1i/hs29k3/2y5OKG6HX3Rm7x0+Flf7q1Uj/1NvzaAy+yz4YCO32hu5DxE6Q9eO6VBTOdkWsGZO8TIiguMYGPemY5b8blVgHkC3up5HcangRdG5qpX1stcJ6PYQUoTnPuV1sMe5U+SdAPNUzUf7QcPiwdpTyhPdQd+8GgehGnONqreIqVSmFsMfh0sU1qFpMOSDrYo4qvQAyT9Ka2osNCO4YjTiHuel0q+lvrZAG1IUFmvhK29kPYt3ier3dq78/XkSaNUf8mp+yNTzy6htPz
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
- [Medium] fs: max_active in deferred_reclaim_init() halves reclaim
  worker concurrency
--

commit 78588b33f83dd121e8205d253bf4506e512f1879
Author: Jan Kara <jack@suse.cz>

fs: Basic infrastructure for offloading inode reclaim

This commit adds infrastructure to mark inodes with I_DEFER_RECLAIM and
offload their eviction from prune_icache_sb() to a dedicated unbound
workqueue with parallel workers.

> diff --git a/fs/inode.c b/fs/inode.c
> index 4b13125f0678c..1f2f31d0f055c 100644
> --- a/fs/inode.c
> +++ b/fs/inode.c

[ ... ]

> @@ -1017,6 +1036,39 @@ static enum lru_status inode_lru_isolate(struct li=
st_head *item,
>  	return LRU_REMOVED;
>  }
> =20
> +/* Number of inodes to process in one reclaim batch */
> +#define INODE_RECLAIM_BATCH_SIZE 16
> +
> +static int get_deferred_sb_id(struct super_block *sb)
> +{
> +	return hash_ptr(sb, 32) % deferred_reclaim.workers;
> +}
> +
> +static void queue_deferred_reclaim(struct super_block *sb, int count,
> +				   struct list_head *list)
> +{
> +	int id =3D get_deferred_sb_id(sb);
> +	struct deferred_reclaim_queue *queue =3D
> +					&deferred_reclaim.queues[id];
> +	int i, wake_count;
> +
> +	spin_lock(&queue->lock);
> +	list_splice_tail(list, &queue->list);
> +	atomic_add(count, &sb->s_deferred_reclaim_count);
> +	spin_unlock(&queue->lock);
> +
> +	/* Make sure enough workers are woken for queued inodes of this sb */
> +	wake_count =3D DIV_ROUND_UP(atomic_read(&sb->s_deferred_reclaim_count),
> +				  INODE_RECLAIM_BATCH_SIZE);
> +	if (wake_count > deferred_reclaim.workers)
> +		wake_count =3D deferred_reclaim.workers;
> +	for (i =3D 0; i < wake_count; i++) {
> +		queue_work(deferred_reclaim.wq,
> +			   &deferred_reclaim.work[id]);
> +		id =3D (id + 1) % deferred_reclaim.workers;
> +	}
> +}

[ ... ]

> +/* Maximum number of inode reclaim workers */
> +#define MAX_RECLAIM_WORKERS 16
> +
> +static void __init deferred_reclaim_init(void)
> +{
> +	int workers =3D MAX_RECLAIM_WORKERS;
> +	int i;
> +
> +	/* Scale down the number of workers for small systems */
> +	if (workers > num_possible_cpus())
> +		workers =3D num_possible_cpus();
> +
> +	deferred_reclaim.workers =3D workers;
> +	deferred_reclaim.work =3D kmalloc_objs(struct work_struct, workers);
> +	deferred_reclaim.queues =3D
> +			kmalloc_objs(struct deferred_reclaim_queue, workers);
> +	if (!deferred_reclaim.work || !deferred_reclaim.queues)
> +		panic("Failed to allocate deferred inode reclaim queues");
> +
> +	deferred_reclaim.wq =3D alloc_workqueue("deferred-inode-reclaim",
> +			WQ_FREEZABLE | WQ_MEM_RECLAIM | WQ_UNBOUND,
> +			workers);

[Severity: Medium]
Can setting max_active to workers cap the workqueue at half of its
intended concurrency during a sustained reclaim backlog?

When deferred_reclaim.work[id] starts executing in process_one_work(),
WORK_STRUCT_PENDING_BIT is cleared while the work item retains its
nr_active slot until inode_reclaim_deferred() returns.  Because
queue_deferred_reclaim() always starts queuing from the same base id for a
superblock, any subsequent call while work[id] is still running in
inode_reclaim_deferred() re-queues that executing work_struct.
__queue_work() then acquires a second nr_active slot for the same
work[id] and wakes an idle kworker, which detects the execution collision
in assign_work(), moves work[id] to collision->scheduled, and goes back to
sleep while keeping the second nr_active slot pinned.

Once workers / 2 work items are running and have been re-queued once, all
max_active slots are consumed (or even earlier per node on NUMA systems
where max_active is distributed across nodes).  The remaining idle
work[(id + i) % workers] items are placed on pwq->inactive_works and
cannot start because running workers do not exit inode_reclaim_deferred()
until all queues are completely empty.  Since the number of concurrent
workers is already bounded by the deferred_reclaim.work array of size
workers, passing 0 (or WQ_MAX_ACTIVE) as max_active to alloc_workqueue()
would avoid the nr_active exhaustion, though re-queuing active work items
will still cause extra kworker wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201105733.1899=
7-1-jack@suse.cz?part=3D4

