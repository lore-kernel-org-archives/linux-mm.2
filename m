Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CB86606A33B
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nsa3BvG7
Received: by kanga.kvack.org (Postfix)
	id 7B4526B05B2; Sat,  5 Dec 2026 07:59:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73E076B05B5; Sat,  5 Dec 2026 07:59:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 605DA6B05B6; Sat,  5 Dec 2026 07:59:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E24B36B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:59:57 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8CC8B80508
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:59:57 +0000 (UTC)
X-FDA: 85509936834.07.91A8212
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id DBA56100004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:59:55 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nsa3BvG7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796475596;
	b=yMh8lppMoHcaRCFDflR4GyLygJ9b7NqQxoigKFEgaalTwD9O+MFQ3ybI4cgXLXSHK4hj65
	lT9qjvv1n8xpkMxu4BDqWyXAEhB3Uud9xFHJfm21K/Ds6kLwXxt/yQPxEHgVo+SRLgx5t4
	2XLQXUSSiLcvuFWy/74fUrn2BBSAHFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796475596;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ixSirrskRAoBqfYcCTm4t285j23mSZgo372i8ZPuPYA=;
	b=4+JpGxwbdg2t0cMhwy7VoG3onARoVJTsEr3l6eZs+AjlSbOzKFgiZV0NfLEl8+7/YHHlNY
	hNtXxg5yivvM941dBIbTB3vuGe3bNOeEnniKX9YehNhpbo/AbSWBqrmxlFfN/eHnemQVWI
	1idoGB0N/Q09nMGl2T0hJPVUehAb5D0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nsa3BvG7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 01A7042448;
	Sat,  5 Dec 2026 12:59:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201801F00936;
	Sat,  5 Dec 2026 12:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475594;
	bh=ixSirrskRAoBqfYcCTm4t285j23mSZgo372i8ZPuPYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nsa3BvG7Fve0Jx/i7Whbi2wr9RobmJJCAPdga+ROcnef6WPldcmfDx3d3oNAXjIyd
	 Pv5Lvnb1Dnv5C+6p7NIhJOeRuRTu0BMh8ATmZHUfwiAflVFdKXdhKQgnqESBTF1/9d
	 jwKT1wnHigJrysjcp/4vg6EH8tivxX+U21bz491ALisrkvWfNqRRDZBSwhIV+ZW8Yl
	 8GpE3zcGsfwl/J9WXQe0htBsV7mAU4nRoIEf4bUVTdjL6Mg1D2TuBGWn/i3ntnxBH/
	 J2U7Far0Uedx7r6d/hebCZQoggYyeX1lPICv1zoCe4aglGBGhqJ+rUULEyuxpgVcU1
	 3HEGyY0spgjuw==
Message-ID: <sashiko-outbox-251536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 23/31] mm/mempolicy: check access under
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>, "Peter
 Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl Shutsemau" <kas@kernel.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill
 Gorcunov" <gorcunov@gmail.com>, "Zi Yan" <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik van
 Riel" <riel@surriel.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>,
 =?utf-8?b?WmFjaCBPJ0tlZWZl?= <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David
 Stevens" <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Matthew Wilcox" <willy@infradead.org>, "Miaohe
 Lin" <linmiaohe@huawei.com>, "David Rientjes" <rientjes@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Dave
 Airlie" <airlied@redhat.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>, "Gregory
 Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling" <Felix.Kuehling@amd.com>, "Alex
 Sierra" <alex.sierra@amd.com>, "Balbir Singh" <balbirs@nvidia.com>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Muchun Song" <muchun.song@linux.dev>, "Dan
 Williams" <djbw@kernel.org>, "Rakie Kim" <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Alexei Starovoitov" <ast@kernel.org>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Shivank
 Garg" <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev, "SJ
 Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, "Oleg Nesterov" <oleg@redhat.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 12:59:51 +0000
X-Rspamd-Queue-Id: DBA56100004
X-Stat-Signature: 4ocgsbr7ry1ttnxomaxgkye7dfnbpyqk
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796475595-984135
X-HE-Meta: U2FsdGVkX1/aPvwQEqli9vUCVlAOk4J2B819qiy8u82BXqtavAhx9hUqW6PCsOHZ3g+YMm6MNUOCx1TKjoZAxJDKua1bKjmnI5hjTtrE1/WcmlcErJ5SZcUAxGgxuJe+Hxlp8dfh1ix9KcplogoYr/7vHlEGSKRvnalj9AavV12vg9O0VUIw4uamqisJNxwXXn72h1PU3cSOZazLA//TY5oTF86BdEchESE6hA0qwRhnF1lIm6RwAQsGt7hUj89NdtfoMiN9mBovH60djB9c863EdN3FJVQJvfGNd7EpTc8JEiPmDfsUItOZlu0nVueL1LbPdQtqb4XyePHKp3wwrjISkpKa9XqyjCvk4tLY+3Slw1jVSAGX9DebLG6Ss+kwkbXY7JVYqEdeU3XPfFzxoq+IBrXTyycQ8c1LfSsA4VdnTuBCt11gsY00qCTb0ROc6on0yn1qNNHyKIP3cKhH4yCaerHOf9+cjiK1D1jEI6y3D51AklxEd3GSOizismNNPjELVNdd3LI6tC7xNR3sGE3qnyUw3v2bYG2AWRFE4wpp4nYqIXUqosu0iJp63yZKl/tXN2AR0ZjBxM+buYcqEV5hdo4xxmVSSgabU/CcA4qbIOsvM60f1Oq0s8GZ0CSi5j6seanmXNEcAhcsL+lTUUTa0SxXWRFekrMcHz89Wl5NenKQo5KDQ9Pi46+yuQ0KCXI6st4cn7/0cV/ADeZ3Thm81MZa6CmGhSU/r3MdStOSvCZrw8MwPkXPwF1/peaUjzNqSulndrUR5AMwVzktNrwam/cNLJoK7whb+I1jH793YKwdhvIIX9wbBqmW03jJKf1YShXmzqKM9HlM+Lv0X2vt1lH/W7Y/bP3ri3ooazvJQNz6jlFKQjEJxt4yE4Sx4pOUhZ3gdMBS0Se5Q7y1JeVyubSQosYDFFo9GKPAt8RpCir1JckiJuqa6n4HQPWcy8yaqDqDuW1flphSxHT
 NJSAPyFm
 5ZsHwStikBf0wNIHXsv129EBKRYEGUIroa9kvVdwPDTPdSn5GoLyXSZh9QAZSC/r/w55WmfxSIHnOYsVQlWnwH5xCeLMoqlEdLTEbKmOUHbbzoZMwCXxKcfLxpiGy8AwBgC0WPODHQSH5RzoeRL5F1XwLSVyhXG9v4C8DN1iKgK2rZ5myI25xSlfmp+qDyRNVfRbTY1SRe6XMN4UmgYLpyYOXG34C+c358lGF08F69L8m+8QVAlX6pGSz0G6Iz/SbnD6jf0XMh6LuZ/ih9J7l++k342JpSmgy+5SykjEUoLRAlZBlYr/hBV0GhmIwTmL83objsijP0nYsqyLyXOtmEWj8hnykYUUE7e88PLtD1C3gs0Gvv4PRH/sB/Eydt+xxZNARfjzqipolwwek+ssKDiDlUiNLbFxcJrXQiWS7uFxCiMi6pXg38GRxJzYDaY3qvvzT19exuVvZ75MXTEgkK9GX5GhQR89XdHoKsSph+/zQ+hlUC7ZBAlO4g/tdnqWXWm9S0mWZD5TodYwYCBeu1hZFC1bBkWf2dk8iE0gRpOOXUyYVeYbVrs2viCieTmjrgJrPa7Ij315ZpXsfjqDvlU7djIgIkf03NNGZ7Bqup8hih1dxh98As4yvXBg40HziiWCC8sImRabgoE1Gr/zziT1XtKavTDao62tnOMYy5QySR32ilqQMlzZiAd/WEQHWijh0dNnllzpfD2WONuuNjgmyuYQSJMDO3SyF671r9tT3qOZUc+n/YPupEvTR6oZ3eGxpwiYUZxtQ+ujACKbwQZMDyG3rmhxZkT0tMQdU/yDKcDwBG8u6kt+tn50zst6k/jZ9xbo4+564L7RpADmxI730IiSKgxmJ/PYESDgcUDRZOAGb32QrzccU5ceoJkAx5vs8lNCgFGBbdDSq8VfBergwymrVmyNGpKGKzojT+G6I5AX8e0JNGRD0Q/tuRli0kO4NG/ZZsuvNmi6s0X3EsRBBlZHf
 7LlT10Ev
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
- [High] mm: deadlock with Landlock TSYNC in kernel_migrate_pages()
--

commit 9d12c1219637a5ef3eb648287c67efff3c7d9dff
Author: Chris Mason <mason@kernel.org>

mm/mempolicy: check access under exec_update_lock

This commit acquires task->signal->exec_update_lock for reading in
kernel_migrate_pages() across the access checks until get_task_mm()
completes, and drops the RCU read lock right after get_task_struct().

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 9e4e8ecd7e69a..8c1fe94a08971 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1981,6 +1981,12 @@ static int kernel_migrate_pages(pid_t pid, unsigne=
d long maxnode,
>  		goto out;
>  	}
>  	get_task_struct(task);
> +	rcu_read_unlock();
> +
> +	/* Exclude execve() until we have grabbed the MM from this task. */
> +	err =3D down_read_killable(&task->signal->exec_update_lock);
> +	if (err)
> +		goto out_put;

[Severity: High]
Can taking task->signal->exec_update_lock unconditionally here deadlock with
Landlock thread synchronization when migrating the calling process or a
sibling thread?

When pid is 0 or refers to a sibling in the same thread group, task->signal
is current->signal.  A sibling calling landlock_restrict_self() with
LANDLOCK_RESTRICT_SELF_TSYNC holds exec_update_lock for writing while queui=
ng
TWA_SIGNAL task_work on every other thread and waiting for them to run it:

CPU0                                  CPU1
landlock_restrict_sibling_threads()
  down_write_trylock(
    &signal->exec_update_lock)
                                      kernel_migrate_pages(0, ...)
                                        down_read_killable(
                                          &signal->exec_update_lock)
  task_work_add(CPU1, ..., TWA_SIGNAL)
  wait_for_completion_interruptible(
    &shared_ctx.all_prepared)
    <-- waits for CPU1's task_work

TWA_SIGNAL only wakes TASK_INTERRUPTIBLE tasks in __set_notify_signal(), and
signal_pending_state() does not treat TIF_NOTIFY_SIGNAL as pending for
TASK_KILLABLE waits.  CPU1 stays blocked in down_read_killable() instead of
returning to run its task_work, while CPU0 holds exec_update_lock waiting.

An unprivileged multithreaded process can wedge both threads until killed.
Any third sibling already in restrict_one_thread()'s uninterruptible
wait_for_completion(&ctx->ready_to_commit) stays stuck in
TASK_UNINTERRUPTIBLE, tripping hung-task warnings or hung_task_panic.

Skipping exec_update_lock when same_thread_group(task, current) is true
(similar to how find_mm_struct() fast-paths !pid for move_pages()) avoids
this deadlock, since a sibling execve() reaps other threads in de_thread()
before exec_mmap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fixes_core=
_3-v2-0-9aad65727632@kernel.org?part=3D23

