Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0074606A32E
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOuh49XC
Received: by kanga.kvack.org (Postfix)
	id 222306B00EF; Sun, 13 Dec 2026 06:28:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C9DE6B05B1; Sun, 13 Dec 2026 06:28:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B9B96B05B2; Sun, 13 Dec 2026 06:28:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D68A86B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:28:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4F214160D9B
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:13 +0000 (UTC)
X-FDA: 85538736066.17.5EB363D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 90FEB140003
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:11 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fOuh49XC;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161291;
	b=vVQp+UMeyf70aGsl1uBKNAGesXE5zmcbFq5nhFSbP3xPNjWgClqMdOCOaM1oVl8A6LNe7u
	+Y5yZoORBHY+HrcuzYyXtsqDl0I3pE/J9NSNtkvR9PJjSAIg6svzO+lBesQVVWamQ1XH0L
	7vxk9roKe9RMpK3fcpdqDjwf7DZIpFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161291;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MlJSXEUh2Q0okx+eLb+19i53SocPLmFu8oUxW+IKq8Y=;
	b=siHWqBswqHhmxnYakGAYfjyaB9/g+69+gsx4CexFTdbVWsWqXzYkRzqekOQsZNJ9npq8aG
	uFqEmT/ro+8cgcL86dqTSb/HuVCWAEPsB1yHRAOAQ81A0p25r342UexQCCuZ6ox7PKUKvj
	umoqkmOQPR4+NZusY2jTN1H3icHkxZM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fOuh49XC;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2572601C9;
	Sun, 13 Dec 2026 11:28:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B691F00936;
	Sun, 13 Dec 2026 11:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161290;
	bh=MlJSXEUh2Q0okx+eLb+19i53SocPLmFu8oUxW+IKq8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fOuh49XCmAaM7YAO9bMxzZ01a40MHFZJeIRh1HDNKxEJfNlJs68NljpXySx3yWrr7
	 0h8py1kO1hZiROek3zHHiLj0K9BURJdzuDAfuCjldWXUMDesSHHhHNiUIONQklx/l8
	 4o9F2soXhevMCfNsRQFsGbwiD2/VXPEy+6gATcEQTNmtgNqMqpSSfnxkZvak3anIxQ
	 fQw2FuXs8nGPyWoizq+fu71noveAriCMwIlwAwOus0RHOFxZ3W3pbsbFl1fvh3K3Hr
	 YLvC3HsdjjlC/qETW8okFoy8zOg2z9cjgyqJHyajwoVOuvcyLHzZvljns21rjvUe5Z
	 ofSNZMpfT2ipg==
Message-ID: <sashiko-outbox-266674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/23] nitro_enclaves: Retry a command the device
 asks us to retry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <151597e7910d1d64e75b219f9ad2b651efebc3cf.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <151597e7910d1d64e75b219f9ad2b651efebc3cf.1797067714.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:08 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 90FEB140003
X-Stat-Signature: 6uhww4m3i7dsoembncrp99ngx6gfwr8t
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797161291-407314
X-HE-Meta: U2FsdGVkX1+gXqP7c5r47gqnPuPNONenlHqd1cN1SY8F+X7UwNIB5HyCZT7vSwe5m0IkGRpryWvl3+c8VyibYe1y1JCKAROMVmL/3+aQQc+hgc7KVJapK6BmwUYpCKuaBSNgHKeL+dytfI9JlLwBZMM13U26ICCImfHOCI05dE1nABkDUho7VLTIKOgaTGaC7bUBgTzonRqqjeK6CXVjtZrD3qzhKn6UIVwM+p0aWRDshEmMIaE8P/H9+LT/Lp5Pf4MXS8W7moORWh8KD7VlToZO7XAru6OdiXzkEyoorzWdrLKzwCzh3plT3K3bPt2YgVbPFxCed7vQb+qYnpUeX/O1E+mhLpp/qczzJ0YUEinVdhswS2FhAvs3obXDnH0mia7378fTDVIPcpUM9Ge0ge6fYUkN0EGuaRahFE7wiAIOXFRCsflfg5mLtEHrj43Xp1fMBj92a+aAsRB9r1xoy040Wo8tA00YDuUqqrBB3NpWGlxdJUc/RSD8OqYUrjcy5DDsHd+Y51Rt/dcYqXmrbZxwT52LLj5MIrDQ9Ph4S6MRxeyPMQ3JASZneUmub0N0psYrWgRJrM76pgRSerBkAF43OhwsWptYcp0hwwoS/5hJpbqiywLtHtGW05VzzHAb0+k9v4JL0AjZWdAhXdlKK1XB0pirZYGT9UVLoGG/lIhatVFECtjeQb57pgkJQ1gVa9jpHhB+DxOBPRjhLC/ZSnBH7hX0d6KKzbf0wg1sgQshZKcp9ncelMAyIYKBUzyyrGyEjFRkDqh4HeZDPQFDyKGZugirDUbeo3KoxFwYVz4iAe1wpZJ5jNg88s5GMRosyD1UvYNV2ZpMifu/fTqThMgncNUb5sdLSd37i4tyBfmDFymZ2ld/WpnISsWwWRKtiGf5uVHlnt+GgLdgBWrFs1/m/1N8xvObRIyOOk/H5DbvYw6lekskVqFK3VCqosuvU7beUQf5cNKWz9FYOTk
 xPzXn6Vk
 IqXo8V1XFdxnT2e9knP2R30JD55zxZ5OD7M+hBrqpDgXLniF37Gev20eak5YJsd33mcW3+umLJ4kocKO6yrF7aw7y9ciIZMltKU1IN9dFIp11Nj5YZ1ty9Y2+HhoAWmlA9PwHh4ZaRrTsnQulvjjpwLAZMxV5aC8y5xG7h38ertuny2ejk8R5jqqeOrXSW3Einqez6v9dtbjDEpxtvDCk7rQ7vuG/4Ew6XboIZb74wLmqqr158tOpUafyGseXlEn57I4O9NAUlCOMIL4jrSf5IZzFwcwE7+lvRAc1AhFAKvJFhFVXIi4J0be7od5r1i3THEVe/SctufPH1gdTl0eEY42+/77hVcsY/6oNjWAICFu8Jf9oG+ordSagI16chgZf5jiZowaQjKV45rl3DYrjG9dZP2cecBqHp9dgXyyj1ZLBQYaD+44HkUCWGtcKe16qe78Hj+2JiE3ZAD3a8FUYY3rVq8H/JFBC4N5loVBmXCTVMnLc/CsMtm6cUXko0Ptmw9yNWNqHcnJMaD0a3YITE5hRqOG8RlFNeeiwAaxeBwBPlBVvNDCAl21fCu06lJyQsrJrK0ew8A2NkF1uQct+QvYOyWfN80jjXaXPq/N8OkxseVJ3HQGRgeqmauNpkijxfELNzpvaZdmUtR/oPRKpKntQp8Ad3BJAaGKOHVaBe0Mg+1SwKZErYKjX2c+mbY7wRavSh1b3L4eIX0aQSmd3U6zVQLZMIL2SckltfMc+vGmr/uuFNGihXxpqXyROGV5MQD0fHiypy7pcqsWylTtWUVDFcT+s1OrEbWHxZ+FpU8FniGqGP7rN0Xirl2cvbnxLfAMf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] nitro_enclaves: holding enclaves_list_mutex across slot-free
  retries
- [Medium] nitro_enclaves: ne_check_enclaves_created() stalls
  KPARAM_MUTEX
- [Medium] nitro_enclaves: ne_mutex_lock_idle() polling can starve
  ne_enclave_release()
- [Medium] nitro_enclaves: 10 ms polling in ne_mutex_lock_idle() causes
  wakeup storm
- [Medium] nitro_enclaves: uninterruptible msleep() in ne_do_request()
  retry loop
- [Low] nitro_enclaves: missing __acquires and might_sleep() in
  ne_mutex_lock_idle()
- [Low] nitro_enclaves: ne_do_request() uses 0 as jiffies deadline
  sentinel
--

commit 310dab697ae7019e09ee972ab334275dedbe1b4e
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Retry a command the device asks us to retry

This commit retries Nitro Enclaves PCI commands when the device replies
with -EAGAIN, using a 40-second budget for most commands and 10 minutes
for ENCLAVE_STOP and SLOT_FREE.  To keep user space responsive during
long waits, it converts several mutex acquisitions to killable or idle
waits.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 1dd77134e3ccc..04eeea57d3d42 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
> @@ -142,25 +142,28 @@ struct ne_phys_contig_mem_regions {

[ ... ]

> -static bool ne_check_enclaves_created(void)
> +static int ne_check_enclaves_created(void)
>  {
>  	struct ne_pci_dev *ne_pci_dev =3D ne_devs.ne_pci_dev;
> -	bool ret =3D false;
> +	int rc;
> =20
>  	if (!ne_pci_dev)
> -		return ret;
> +		return 0;
> =20
> -	mutex_lock(&ne_pci_dev->enclaves_list_mutex);
> +	/* A release can hold the list mutex for as long as a slot free takes. =
*/
> +	rc =3D mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
> +	if (rc)
> +		return rc;

[Severity: Medium]
Can waiting on enclaves_list_mutex here stall KPARAM_MUTEX and trigger
hung-task warnings?

ne_set_kernel_param() calls ne_check_enclaves_created() while
param_attr_store() holds kernel_param_lock(mk->mod), which uses an
uninterruptible mutex_lock().  While a ne_cpus write waits up to 20
minutes behind a releasing enclave, any concurrent reader or writer of
/sys/module/nitro_enclaves/parameters/ne_cpus (or of any built-in module
parameter when CONFIG_NITRO_ENCLAVES=3Dy, where KPARAM_MUTEX(NULL) is the
global param_lock) blocks in TASK_UNINTERRUPTIBLE in kernel_param_lock()
beyond hung_task_timeout_secs.

[ ... ]

> @@ -1561,8 +1577,10 @@ static int ne_enclave_release(struct inode *inode,=
 struct file *file)
>  	/*
>  	 * Acquire the enclave list mutex before the enclave mutex
>  	 * in order to avoid deadlocks with @ref ne_event_work_handler.
> +	 * Another release holds the list mutex while the device frees its
> +	 * slot, which can take minutes.
>  	 */
> -	mutex_lock(&ne_pci_dev->enclaves_list_mutex);
> +	ne_mutex_lock_idle(&ne_pci_dev->enclaves_list_mutex);
>  	mutex_lock(&ne_enclave->enclave_info_mutex);

[Severity: Medium]
Does holding enclaves_list_mutex across ne_enclave_free_slot() defeat
dropping pci_dev_mutex between -EAGAIN retries in ne_do_request()?

ENCLAVE_STOP and SLOT_FREE can each retry for up to 10 minutes (20 minutes
total) while enclaves_list_mutex stays held.  During that window,
ne_event_work_handler() blocks on enclaves_list_mutex and cannot deliver
out-of-band crash or state-change events for any other running enclave,
NE_CREATE_VM blocks, concurrent releases serialize, and PCI removal or
shutdown blocks uninterruptibly in ne_teardown_msix() at
flush_work(&ne_pci_dev->notify_work).

The commit message also says it reworks some of the locking ordering so
user space still reacts to events during long timeouts, but no lock order
changed and out-of-band event delivery is blocked.  Marking the enclave
non-running under enclaves_list_mutex and enclave_info_mutex, dropping
both locks across ne_enclave_free_slot(), and reacquiring
enclaves_list_mutex on success to unlink and free it would avoid the
global stall and remove the need for ne_mutex_lock_idle() and the
mutex_lock_killable() workaround in ne_event_work_handler().

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index c37777bb95b49..199c3c7f8c42e 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -96,11 +122,24 @@ static int ne_wait_for_reply(struct pci_dev *pdev)

[ ... ]

>  int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_typ=
e,
>  		  void *cmd_request, size_t cmd_request_size,
>  		  struct ne_pci_dev_cmd_reply *cmd_reply, size_t cmd_reply_size)
>  {
> +	unsigned int delay_msecs =3D NE_CMD_RETRY_INITIAL_MSECS;
>  	struct ne_pci_dev *ne_pci_dev =3D pci_get_drvdata(pdev);
> +	unsigned long deadline =3D 0;
>  	int rc =3D -EINVAL;

[ ... ]

> @@ -137,12 +176,23 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci=
_dev_cmd_type cmd_type,
>  		return -EINVAL;
>  	}
> =20
> +retry:
>  	/*
>  	 * Use this mutex so that the PCI device handles one command request at
>  	 * a time.
>  	 */
>  	mutex_lock(&ne_pci_dev->pci_dev_mutex);
> =20
> +	if (deadline && time_after_eq(jiffies, deadline)) {
> +		dev_err_ratelimited(&pdev->dev,
> +				    "Device asked to retry cmd type=3D%u, giving up\n",
> +				    cmd_type);
> +
> +		rc =3D -EAGAIN;
> +
> +		goto unlock_mutex;
> +	}

[ ... ]

> @@ -159,6 +209,27 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_=
dev_cmd_type cmd_type,
> =20
>  	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
> =20
> +	if (cmd_reply->rc =3D=3D -EAGAIN) {
> +		/*
> +		 * The device answered, so nothing is in flight and another
> +		 * command may go out while this one waits to be sent again.
> +		 */
> +		mutex_unlock(&ne_pci_dev->pci_dev_mutex);
> +
> +		if (!deadline) {
> +			unsigned int budget_msecs =3D ne_cmd_frees_slot(cmd_type) ?
> +						    NE_FREE_TIMEOUT_MSECS :
> +						    NE_CMD_RETRY_TOTAL_MSECS;
> +
> +			deadline =3D jiffies + msecs_to_jiffies(budget_msecs);
> +		}

[Severity: Low]
Can using 0 as the unset sentinel for deadline fail when jiffies wraps on
32-bit x86?

NITRO_ENCLAVES allows 32-bit x86 builds where unsigned long jiffies wraps
through 0 five minutes after boot and every ~49.7 days at HZ=3D1000.  If
jiffies + msecs_to_jiffies(budget_msecs) wraps to 0, the next retry skips
the deadline check and a subsequent -EAGAIN grants a fresh full 40-second
or 600-second retry budget.  Tracking initialization with a separate bool
(or forcing a 0 deadline to 1) avoids the sentinel collision.

> +
> +		msleep(delay_msecs);
> +		delay_msecs =3D min(delay_msecs * 2, NE_CMD_RETRY_MAX_MSECS);
> +
> +		goto retry;
> +	}

[Severity: Medium]
Does msleep() leave user ioctls unkillable across the 40-second retry
window?

msleep() calls schedule_timeout_uninterruptible() without checking
fatal_signal_pending(current), so a process in NE_CREATE_VM, NE_ADD_VCPU,
NE_SET_USER_MEMORY_REGION (which loops over contiguous memory regions), or
NE_START_ENCLAVE ignores SIGKILL for up to 40 seconds per command while
holding enclaves_list_mutex or enclave_info_mutex.  Even when pci_dev_mutex
is changed to mutex_lock_killable(), an uncontended retry acquires it via
the trylock fastpath without checking pending fatal signals.

For ENCLAVE_STOP and SLOT_FREE, sleeping in TASK_UNINTERRUPTIBLE also
inflates the system load average by +1 per releasing enclave for up to 10
minutes per command.  Using schedule_timeout_killable() with a
fatal_signal_pending(current) check returning -EINTR for non-slot-free
commands and schedule_timeout_idle() for ENCLAVE_STOP and SLOT_FREE would
fix both.

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.h
> index 6e9f28971a4e0..4a81b324d3a00 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h

[ ... ]

> @@ -304,6 +305,32 @@ struct ne_pci_dev {

[ ... ]

> +static inline void ne_mutex_lock_idle(struct mutex *lock)
> +{
> +	might_lock(lock);
> +
> +	while (!mutex_trylock(lock))
> +		schedule_timeout_idle(msecs_to_jiffies(NE_LOCK_IDLE_POLL_MSECS));
> +}

[Severity: Medium]
Can polling mutex_trylock() here starve ne_enclave_release() indefinitely?

Because ne_mutex_lock_idle() never joins lock->wait_list or requests
MUTEX_FLAG_HANDOFF, concurrent NE_CREATE_VM callers using
mutex_lock_killable() can keep passing enclaves_list_mutex among
themselves via optimistic spinning and MUTEX_FLAG_PICKUP so
mutex_trylock() fails on every 10 ms wake-up, stalling slot release, CPU
return, and memory unpinning.  On CONFIG_PREEMPT_RT, mutex_trylock() also
bypasses rt_mutex priority inheritance.

[Severity: Medium]
Will this fixed 10 ms polling loop cause a wakeup storm when multiple
enclaves release concurrently?

While one release holds enclaves_list_mutex across a 10 to 20 minute slot
free, each waiting release task wakes 100 times per second to attempt
mutex_trylock(), scaling to O(N^2) wakeups across N concurrent releases,
bouncing the mutex cacheline, and keeping CPUs out of deep idle states.

[Severity: Low]
Is ne_mutex_lock_idle() missing __acquires(lock) and might_sleep()?

Without __acquires(lock), Clang context analysis (under
CONFIG_WARN_CONTEXT_ANALYSIS_ALL) and Sparse report a lock imbalance here
and at the paired mutex_unlock() in ne_enclave_release().  Because
might_lock() does not call might_sleep(), CONFIG_DEBUG_ATOMIC_SLEEP also
misses atomic-context calls when the mutex is uncontended.  ne_pci_dev.h
also calls msecs_to_jiffies() here without directly including
linux/jiffies.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D6

