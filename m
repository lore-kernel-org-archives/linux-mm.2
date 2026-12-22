Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E029606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 14:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsDeuBL3
Received: by kanga.kvack.org (Postfix)
	id E61936B05B7; Tue, 22 Dec 2026 09:41:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E13366B05B8; Tue, 22 Dec 2026 09:41:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D28B56B05B9; Tue, 22 Dec 2026 09:41:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A18D56B05B7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:41:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 328D4121839
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:41:15 +0000 (UTC)
X-FDA: 85571881710.19.D773E9A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7D4E414000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:41:13 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fsDeuBL3;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797950473;
	b=tAGn1ts5HhHuGlF+a1QeSa78Z1mEyEYcaG8nZSuVeh23h5Dw6PSwslY6yxZjFVlHTEe0SI
	yut1QgfskmtQ15abGyLTBdwK4Pkey8ZFLe/0SxJA4zxlp+4G+n3FQTsD5CQFT3G5lfjvs+
	Pebe8SXjLRv5y+6PX0H3C4Yn5k4EIlE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797950473;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8s2YqT35iSIeMXxVi7KGg7SjuRHYc/POM6LP3RtUCTU=;
	b=KeOAQiS3zEqw4ObakRMVSylj3GpASHq9K1qqcliqa1WiFaURPIIFcMh3JsnSSkpVKhkpWc
	YcShfeLLgBe9tfBqYmWvMbt2Ci0A7E81byb9WaNVSyAuFYAf3haxWemLLPHRM+iTKKko+R
	zdwINhqisQC1QsBnjy+7hrlrfI9r6TA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fsDeuBL3;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 715B742277;
	Tue, 22 Dec 2026 14:41:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0080F1F000DA;
	Tue, 22 Dec 2026 14:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950472;
	bh=8s2YqT35iSIeMXxVi7KGg7SjuRHYc/POM6LP3RtUCTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsDeuBL3WR9E3epUpGVP7K8Q/PqTTtC8lqQXrnyU0TP/rxUJXkBTfJai/XlX7TLV3
	 JjAo0J60vbPmtqmd+BzrZlIQm9AUzFezuqxLVm8SrYLyhbZqmTuP+ixzWw/0jwkUW5
	 RxZ8GBlvuElcEzlPlJUIwcqF7xEJiZHDcdBs9sT16+cEzHP3HXU+VGf6yg/pK5Lq3G
	 cf+hZgaDb8dLF/Mq0ye9MS2SUNYByr7hcpPI9/zAZeEykHiUj3HYXreDEnXJFzu+PI
	 z1knYYn9IcER1cTal6dAHO6BXPMbOMG9hJvLAjn7TAciVQM8OxwSKuL3sfTqSbqJpd
	 tLPAkGraD5vqg==
Message-ID: <sashiko-outbox-284478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] writeback: wake queued completion waiters on writeback
 progress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>, "Jan Kara" <jack@suse.cz>, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Tejun Heo" <tj@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Julian
 Sun" <sunjunchao@bytedance.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261221144045.20429-1-zhujia.zj@bytedance.com>
References: <20261221144045.20429-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:41:11 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7D4E414000E
X-Stat-Signature: b4ib4fswosztfbzbtfx7bknks4grokk1
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797950473-840275
X-HE-Meta: U2FsdGVkX1/ELEnuzjandGy+KUtk15dYXCXnYN5/j6POgAx8vM7vlMxE4JAm/nt7W6RDrEEyEj72zee2jcdO+lbwtLH5fBPOUg6baD4SmqKqWLNtra3vpFhD/pbSU93Hq4NYUPMDRhwVArP5P6P1SBb1uQPvCs+EEmsB9/EMOn89+6GnN0M0dO5FhyyeRjWg9xKToSdEr4DGSLEYwBqYGaItTnH/KAkacJISmROZfuodMjUjpOPFHWbrVCB1gpX2dKhOZlJshyLn9b1fqXVH2Jzh9JSQb8rUhUaAkE6H9fZFqDkYBwX5ZpK41xxAPleA3ThcJePVLBB3U+ZxaMSlVeZ6CUe6078lg9XrMI2aHtxn/TLJeHUx5Lc+qBuouo/pH0z/qUVwCUTnzkcD20tY4kK4bjft0ixu6kLuQLiTNQ/4d3TXwYihgRVedbPN9aKPn6SS+EjD4A+dTddlyTKyeBxXG/0BRWv+s4Wh5REA21aiDIi5aiL/4NTCXMH04qQza8r9irEu2hFxZilbitPkBWeFOr+nxDK471bWHLTqHHseJroHr8qRF/MPgIzqIIgfS6n6qD2oWh05Uht30jCqcHzqNEvBMrWoodgY0Ap/JOJ/GkAcH/tLkcqkLDXLUBoM+bLfXBykM42AYrRWSnuMLga1NFaeEpN1Tg+fjLXpo7oJPTgIqhyfZRFxa4ffpHeqaWCPwYCbFzzAK7sXPQOKoXpydP2Y/elPvSFVwA2OM0yH6hpdbuoiMUxQiIYvRr3SBGgaymzwsCCoRcXmuQKe8SwwK1IEcGI/Dsgs8CUhe122sSyTOo+Z2alX9DrpdrvYVJ4yBjPGQlSl9MNGbjGaGM1CSrorcXpE5BLJlxdejpKXo65UnQWWIrZy3IikbFhQBL3vV/h4lfJnDYfsB4P8EMsx0ej0CXeIiddQgbkIRvW0F0NMyUjfzc3rL5xcTHDBoingbr1OoRl7ALII1pZ
 dvpLAWfA
 Tmpj90l16v+Tt0EWmr7rrroQv/tGEzpO/h8vv9YgV5/u3LLx4CqzQVxSVwpkmXP++YgZD3ZtQP20yWlhwOaP6x7arphHv6h6m7qp1mCXFkTWP1FH6HMWSTxhqlCOlVeqec6CPquGkVm3Kq86cMxQqf/su+XVccC3OOHTApCe4J4H6Iyq8YifpPyOwHwoi/16+OoPT/wT/bOXtX7uFXqHiaqqjfN9FZIozPqP3t47HqUPrcPIY3KTx1Bq9rMVGbNRMiCbF/fhg7QM9Os8+PetbuyLnt3wzxBZ1CFpyG9H3P/lC7PMnk39Q+cPFUUSpmdDR9JeJrdSBH/HmsLxZiaYN7lJh0nRuv38gNoRBodR0XTA8ILq8BVswQv+NxdmC1hFbygDeSGdW2ovclaVwWYnHev8aVXbBC6AJFo7qaZ1nHkuHHBuN9cJoD/1WY0sefhmPv53aOehzWYP1ERYML4Q8cOGncfb5SW9iLfzkE/TH4TMxo22V5KcRzZlJfAlPSb4DeXH+RFzleVrUG7NjdRX/6p2D1QjX2uwU1A00gIuDqSKZbgNrDPXG5xn5a7otlBEfVHqGCIUX329OSwFUaoC/LmbsfUwH3VU1VhgMDcP09DFXYgYf/md+K1uDjQ9bae14+8FAPt3WR/iU3WFOXE3bTil9DBuCp0h+qqecn1W/gppe9oAUVZSD5sK7CimMXjxLuAP0xZebKgtPGlVvWFyKQxMutRVoRi35ezh24b2HJnS/t677dApLeV1WPmi/LilTgyYrdsy2LFj28UQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] writeback: wb_wakeup_queued_progress() repeats wake_up_all()
  under work_lock
- [Medium] writeback: per-inode work_list read in writeback_sb_inodes()
  bounces work_lock
--

commit ddef6df0d5e0e6e22fc51afc72787166f28253ee
Author: Jia Zhu <zhujia.zj@bytedance.com>

writeback: wake queued completion waiters on writeback progress

This commit tracks the earliest enqueue timestamp on wb->work_list in
wb->work_list_stamp and scans queued work items in writeback_sb_inodes()
to wake aged completion waiters during slow writeback.

> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a29b0..d610989cfb44d 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c

[ ... ]

> +static void wb_wakeup_queued_progress(struct bdi_writeback *wb,
> +				      unsigned long now, unsigned long timeout)
> +{
> +	unsigned long wake_thresh =3D now - HZ * timeout / 4;
> +	unsigned long next_stamp =3D now;
> +	struct wb_writeback_work *qwork;
> +
> +	spin_lock_irq(&wb->work_lock);
> +	list_for_each_entry(qwork, &wb->work_list, list) {
> +		unsigned long stamp =3D qwork->done ?
> +			READ_ONCE(qwork->done->progress_stamp) : 0;
> +
> +		if (!stamp)
> +			continue;
> +		if (time_before(stamp, wake_thresh))
> +			wake_up_all(qwork->done->waitq);
> +		else if (time_before(stamp, next_stamp))
> +			next_stamp =3D stamp;
> +	}
> +	WRITE_ONCE(wb->work_list_stamp, next_stamp);
> +	spin_unlock_irq(&wb->work_lock);
> +}

[Severity: High]
Can this loop call wake_up_all() repeatedly on the same waitqueue while
holding wb->work_lock with IRQs disabled?

Every wb_completion shares either &bdi->wb_waitq or the global
memcg_cgwb_frn_waitq.  Unprivileged threads calling syncfs() during slow
writeback can queue N work items onto wb->work_list all waiting on
&bdi->wb_waitq via __writeback_inodes_sb_nr().

Because wake_up_all() does not synchronously update other items'
progress_stamp, the loop wakes the same waitqueue up to N times.  On SMP,
tasks woken by earlier iterations can resume, emit the unratelimited
pr_info() in wb_wait_for_completion_cb(), and re-queue before the loop
finishes, leading to O(N^2) wakeups and log flooding.

Holding spin_lock_irq(&wb->work_lock) across the list scan and repeated
wakeups also stalls I/O completion IRQ/softirq handlers in
__folio_end_writeback() -> wb_inode_writeback_end(), which acquires
wb->work_lock while holding mapping->i_pages xa_lock.

Deduplicating the waitqueues to wake and calling wake_up_all() after
releasing wb->work_lock would avoid both the redundant wakeups and the
extended IRQ-off lock hold time.

[ ... ]

> @@ -2120,9 +2153,15 @@ static long writeback_sb_inodes(struct super_block=
 *sb,
>  		__writeback_single_inode(inode, &wbc);
> =20
>  		/* Report progress to inform the hung task detector of the progress. */
> -		if (work->done && work->done->progress_stamp && timeout &&
> -		   (jiffies - work->done->progress_stamp) > HZ * timeout / 2)
> -			wake_up_all(work->done->waitq);
> +		if (timeout) {
> +			unsigned long now =3D jiffies;
> +			unsigned long thresh =3D now - HZ * timeout / 2;
> +
> +			wb_wakeup_progress(work->done, thresh);
> +			if (!list_empty(&wb->work_list) &&
> +			    time_before(READ_ONCE(wb->work_list_stamp), thresh))
> +				wb_wakeup_queued_progress(wb, now, timeout);
> +		}
> =20
>  		wbc_detach_inode(&wbc);
>  		work->nr_pages -=3D write_chunk - wbc.nr_to_write;

[Severity: Medium]
Will checking list_empty(&wb->work_list) after every inode bounce the
wb->work_lock cacheline?

In struct bdi_writeback, work_lock, work_list, and work_list_stamp share
the same cacheline.  Previously, background and kupdate writeback had
work->done =3D=3D NULL and never touched this cacheline per inode.

On high-IOPS small-file writeback with sysctl_hung_task_timeout_secs
enabled, I/O completion handlers on other CPUs acquire wb->work_lock in
__folio_end_writeback() -> wb_inode_writeback_end() while holding
mapping->i_pages xa_lock.  Reading wb->work_list on every inode pulls that
cacheline into Shared state on the flusher CPU and causes repeated
cacheline invalidations on completion CPUs.

Gating the wb->work_list check on elapsed time since start_time would keep
wb->work_lock off the per-inode hot path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221144045.2042=
9-1-zhujia.zj@bytedance.com?part=3D1

