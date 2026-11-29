Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DCC2606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 14:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K03XQGMq
Received: by kanga.kvack.org (Postfix)
	id 5D91E6B05B1; Sun, 29 Nov 2026 09:33:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 589B26B05B2; Sun, 29 Nov 2026 09:33:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 450C76B05B3; Sun, 29 Nov 2026 09:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1E3956B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:33:11 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9C4F040818
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:33:10 +0000 (UTC)
X-FDA: 85488398940.14.FA7AA31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id DE99B40002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:33:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K03XQGMq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795962789;
	b=mgyytv1iHjHXR5JroEjWiF8A8/yt0VltC2lAo85bOTG6kTFf73fA7wIGTsPO6P9iDvIQ3w
	ksDlxu6hnhIKky68jboo/hVBc/jLu+/JEnjSXhl/llFLQLCrT8gpOob19iPW5Www+CidHo
	QBZa3vjs6wB8Upc4SbolzWN/AFm6ajM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795962789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rqu1yjVo+RKyJRr6Th0O/pO/uooxGGL1KiNraXIJT+8=;
	b=URyvX9niIBGPhYNLImbHY6r402yZHTmH5fUtEcue80Yw3bOLx6jqJrke8g3Rnk6eecfqqp
	Dp9Yn38mHrneOrN5MpFjwYc4bgEIGmmZu2n54+2pUKxwmPrky8zg+ULsceSF1e8vvzcD/n
	WEOIM/vwyqJ/RApOuhnuPPlSTpT/Pjo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K03XQGMq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4F0A3413F0;
	Sun, 29 Nov 2026 14:33:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7F4C81F000C1;
	Sun, 29 Nov 2026 14:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795962787;
	bh=rqu1yjVo+RKyJRr6Th0O/pO/uooxGGL1KiNraXIJT+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K03XQGMqmDOFPzQoVgQ9dNesy1HJYyDdsakUf2dfpmBmHcVmFB8YiuFNQFtN6N+Rm
	 +CquhOI+TwccSoKS+3Xa2ME51P9HQxpfdpAvvs0WGmaY2TuRBU12lYGn9vJz/qAUe+
	 z2mW6EZV7xF+WYM6aiKuO2zQg5nMYlLYqi1YLM+MCsAmJgD3cG35th+z9OzCXULURH
	 VaukK95Uj9IiB+ay06FDmfMRc+w6Un23HiSn3RxH3PrGbbPp5N0DAWNrlwTe8qlOVM
	 3l8ySLOPIIdnMJ3L6ZH9OtPLXJL6r6XBJbCLHrogvNtksvz+VExulMHpqSj3qwhxRV
	 VvvTFCH6VBqLQ==
Date: Sun, 29 Nov 2026 16:33:03 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v8 12/29] userland: Add core infrastructure
Message-ID: <aww3nz0ZRlcO-YvY@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-13-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128235808.2369970-13-jarkko@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DE99B40002
X-Rspam-User:
X-Stat-Signature: 9e6qn4nkstaane5u5ntqsmh8si3kwnz3
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795962788-64127
X-HE-Meta: U2FsdGVkX18Z+yGDXLe/lSZvdjTWAzPyfBk2xCvwkErcPKzvxdkzpDjiOXNnQ23SBzRS2yetepKJIWJUVQ9BILYxYmNn1pq/aot16VrpxOSdPSYrOkKmz3gCpxeFpm5qUGYs7XCe31iFyxCmCd3cUhZvGbPKYMYOj90HcEgZAm74cevYWz5+sUoJx3VlgpGIuhSFY6uXBbYhVwig8jOugD0JAGDexuULuVv8tVGf5EeIAouEhvpzoQH6MNBNdZhHuiplgJp+yJ1E6b3lzLxjYcyxbnujDxg23sNnl9pqMduzsFrp6GWn7z9yWYcIjRo7XGkaBrEF50QYXUAGBI1nRQfKGg2HiASOjf6gPRSnjhxFP2MlXHHej2gj5Gr71xkOkYQz01e400Do0WnG+UvHYrYSeeu1gFCNJYfVLDRZfTzNcekYE9mcrrstfM7KARCJ83ltmXfanHtOQivxVzK7kzzSx4eYaod/BA1FPw7ICbYGKIywbBqPvwxnbEqg2REYHgRnPtgCOTsSIDWzro/gcil+Cj90IdQ2JAAuFN1wypRKL5DmMZnxUlx5CQVjRw15kyBChUuvffcfrnD5cyDpx27JJeM1JaUdKr0gqCxBikX6c6kuTZ+gseLA+n6qNehJ38zl3/MiaBB19GRYxwbXCOi/HHxZ7i7bH88iWhlDAWMRcgTg3GiQ4y5pIdxF+5YVWYPvK6FARJvVfQy/cySIy5mqd5odPFNgvVSML31MKHXmOEvcFdhw9bEJzXX2D6ddEomqB99zHhIYAqG2SrBb7hPiaoIBn5GLzCJhK1lBNq1xNC/74WkkOMhw4tvsTP/M8w0A8/FvhB2scS+ZvN+TiNq/dULeDfM9lHeO1EjE0Tpo+HerCUm2aO6ub02aBbYcCpqASVT+WrN5AaocS2Dly+pVrVaAdz7j5OoPtwvCzF6klLClkEBLrW/hrTlfgLohpQFU2rWC5QoMZ6s0YyI
 9l+ArFnX
 uQSLbAI6yxwKc413e/BhPUqAGWRbBiUm6Ms+yqj4xFa+4lZppQQUCTgXkzcSby8tORdTyz1d5TMWsb38NGyz/CrAIf7hhEGatSslTc1/L4Mkk9B9tT6y6BPP/NAiDXPtXH+O24poyA8nZTeam28nKB2jez5vrh9qV8sp8MEg+U/FPXmTTc7DmhjCEcaKdikmQm6tRhsP9mul8LEmCEOPS5wo379uh5FH8BPgZNLO+6RazgKDhmvv1tKZCbn4p0P6CvvUq9iNsHTe/T1mtBl6oXjMP5lx9VkjAsbeDK0Psxr4H1+PDti1gM1P6S/00dzmlAWJ2Juc9CGR40/84lF6fH6a2vDNmqSVN4qwtdf9eIbaOYxxfQ40/1Nk0eO8dPUgeT0aenO89h0ZE/LuJNu/gxuqB9dQ6ICpRQ1lgeiQeJ99+Tx5FA8RHqL+GN7dn+13V191bOZ7zGiO6CPWMX8VLTRo1do/pHKZXbDAg/CYF9K3uzCrqiWHj5y54ilke24wSMUfkpayPzcuiIvy3e9fShqK1CNQeOCNj8CNbjKc48wOJMTZzDvahv8Oqj1qV+MrfXaNYMVuNpaNcQnNlN+SxeIq39g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 01:57:51AM +0200, Jarkko Sakkinen wrote:
> Linux namespaces can be created and entered individually, but userspace
> orchestrators lack a single control object that binds a full detached
> namespace set and an init process lifecycle behind a pollable file
> descriptor. Because this object manages process lifecycle, wait and
> signal delivery, VFS mount delegation, and LSM state rather than
> representing an nsfs namespace entity, model it as a distinct userland
> abstraction.
> 
> Add struct userland, its lifecycle states, reference counting, uAPI
> flags, and anonymous inode file operations under CONFIG_USERLAND. Drop
> active and passive namespace references on final release, send SIGKILL
> to the userland init thread group on close when USERLAND_KILL_ON_CLOSE
> is set, and report EPOLLHUP from poll() once the userland reaches
> USERLAND_DEAD.
> 
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

This follows the Golden Standard of kernel development i.e.,

1. Do as little as possible at ring-0.
2. Offload as much as possible to ring-3.

This patch and the patch that follows are the most complex part of the
patch set. The majority of the patch set  is merely consequential wiring
for the most part.

The overall patch set complexity is 2K insertions of which this few
hundred lines is essential review material to grasp the gist (and
USERLAND_SHARE_NSFD perhaps).

> ---
>  include/linux/userland.h      | 83 +++++++++++++++++++++++++++++++
>  include/uapi/linux/userland.h | 24 +++++++++
>  init/Kconfig                  | 10 ++++
>  kernel/Makefile               |  2 +
>  kernel/userland.c             | 94 +++++++++++++++++++++++++++++++++++
>  5 files changed, 213 insertions(+)
>  create mode 100644 include/linux/userland.h
>  create mode 100644 include/uapi/linux/userland.h
>  create mode 100644 kernel/userland.c
> 
> diff --git a/include/linux/userland.h b/include/linux/userland.h
> new file mode 100644
> index 000000000000..364dd27f0eb0
> --- /dev/null
> +++ b/include/linux/userland.h
> @@ -0,0 +1,83 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
> + * Copyright (C) 2026 Opinsys Oy
> + */
> +
> +#ifndef _LINUX_USERLAND_H
> +#define _LINUX_USERLAND_H
> +
> +#include <linux/refcount.h>
> +#include <linux/spinlock.h>
> +#include <linux/wait.h>
> +#include <uapi/linux/userland.h>
> +
> +#define USERLAND_ALL_FLAGS	(USERLAND_KILL_ON_CLOSE | USERLAND_CLOEXEC)
> +
> +struct file;
> +struct nsproxy;
> +struct pid;
> +struct user_namespace;
> +
> +/**
> + * enum userland_state - Userland lifecycle states
> + * @USERLAND_INIT:	Build phase after ``userland_open()`` before any
> + *			process has entered. ``USERLAND_SHARE_NSFD`` is
> + *			permitted, ID mappings may be configured on the owning
> + *			user namespace, and ``"/"`` must be mounted in the
> + *			mount namespace before entry.
> + * @USERLAND_FORKING:	Bootstrap phase while the first
> + *			``clone3(CLONE_INTO_USERLAND)`` call creates PID 1.
> + *			Concurrent callers wait killably; reverts to
> + *			%USERLAND_INIT if ``copy_process()`` fails, or advances
> + *			to %USERLAND_RUNNING once PID 1 is attached.

This could be "STAGING" instead. It's just a name that I used a year
ago, and has not been updated since.

> + * @USERLAND_RUNNING:	Live phase while PID 1 is attached. Subsequent
> + *			``clone3(CLONE_INTO_USERLAND)`` calls join the PID
> + *			namespace until teardown begins,
> + *			``USERLAND_GET_NSFD(CLONE_NEWPID)`` and
> + *			``pidfd_send_signal()`` are enabled, and
> + *			``USERLAND_SHARE_NSFD`` returns ``-EBUSY``.
> + * @USERLAND_DEAD:	Terminal phase entered after PID 1 exits and the PID
> + *			namespace has killed and reaped all member processes.
> + *			``poll()`` reports ``EPOLLHUP`` and
> + *			``waitid(P_USERLAND, ...)`` reports PID 1's exit status
> + *			without consuming it.
> + *
> + * State transitions advance from %USERLAND_INIT through %USERLAND_FORKING and
> + * %USERLAND_RUNNING to %USERLAND_DEAD, reverting from %USERLAND_FORKING to
> + * %USERLAND_INIT only if the initial bootstrap fork fails.
> + */
> +enum userland_state {
> +	USERLAND_INIT		= 0,
> +	USERLAND_FORKING	= 1,
> +	USERLAND_RUNNING	= 2,
> +	USERLAND_DEAD		= 3,
> +};
> +
> +struct userland {
> +	refcount_t		usage;
> +	int			exit_code;
> +	struct user_namespace	*user_ns;
> +	struct nsproxy		*ns;
> +	struct pid		*init_pid;
> +	spinlock_t		lock;		/* Guards userland lifecycle state */
> +	wait_queue_head_t	waitq;
> +	unsigned int		flags;
> +	enum userland_state	state;
> +};
> +
> +#ifdef CONFIG_USERLAND
> +void userland_put(struct userland *c);
> +bool userland_is_file(struct file *file);
> +#else
> +static inline void userland_put(struct userland *c)
> +{
> +}
> +
> +static inline bool userland_is_file(struct file *file)
> +{
> +	return false;
> +}
> +#endif /* CONFIG_USERLAND */
> +
> +#endif /* _LINUX_USERLAND_H */
> diff --git a/include/uapi/linux/userland.h b/include/uapi/linux/userland.h
> new file mode 100644
> index 000000000000..ecc9cc3fb539
> --- /dev/null
> +++ b/include/uapi/linux/userland.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> +/*
> + * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
> + * Copyright (C) 2026 Opinsys Oy
> + */
> +
> +#ifndef _UAPI_LINUX_USERLAND_H
> +#define _UAPI_LINUX_USERLAND_H
> +
> +/**
> + * enum userland_flags - Flags for userland_open()
> + * @USERLAND_KILL_ON_CLOSE:	Send %SIGKILL to userland init on final fd
> + *				release.
> + * @USERLAND_CLOEXEC:		Set %O_CLOEXEC on the returned control fd.
> + *
> + * Every userland created by userland_open() allocates a full set of
> + * detached namespaces owned by a fresh user namespace.
> + */
> +enum userland_flags {
> +	USERLAND_KILL_ON_CLOSE	= 0x00000001,
> +	USERLAND_CLOEXEC	= 0x00000002,
> +};
> +
> +#endif /* _UAPI_LINUX_USERLAND_H */
> diff --git a/init/Kconfig b/init/Kconfig
> index c8a7cfa60a6e..0c5fada1ba88 100644
> --- a/init/Kconfig
> +++ b/init/Kconfig
> @@ -1283,6 +1283,16 @@ config NET_NS
>  
>  endif # NAMESPACES
>  
> +config USERLAND
> +	bool "Userland support"
> +	depends on NAMESPACES && USER_NS && PID_NS && UTS_NS && IPC_NS && NET_NS && CGROUPS
> +	help
> +	  Allow user space to open and manage isolated userlands and their init
> +	  process lifecycle through an anonymous-inode control file descriptor
> +	  via userland_open(), waitid(P_USERLAND), pidfd_send_signal(),
> +	  USERLAND_GET_NSFD, USERLAND_SHARE_NSFD, FSCONFIG_SET_USERLAND, and
> +	  clone3() with CLONE_INTO_USERLAND.
> +
>  config CHECKPOINT_RESTORE
>  	bool "Checkpoint/restore support"
>  	depends on PROC_FS
> diff --git a/kernel/Makefile b/kernel/Makefile
> index 4ff92e24680c..80eb26639776 100644
> --- a/kernel/Makefile
> +++ b/kernel/Makefile
> @@ -152,6 +152,8 @@ KCOV_INSTRUMENT_kstack_erase.o := n
>  
>  obj-$(CONFIG_SCF_TORTURE_TEST) += scftorture.o
>  
> +obj-$(CONFIG_USERLAND) += userland.o
> +
>  $(obj)/configs.o: $(obj)/config_data.gz
>  
>  # .config is small, so it is compressed with gzip rather than the image compressor.
> diff --git a/kernel/userland.c b/kernel/userland.c
> new file mode 100644
> index 000000000000..7be0c4b5385b
> --- /dev/null
> +++ b/kernel/userland.c
> @@ -0,0 +1,94 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
> + * Copyright (C) 2026 Opinsys Oy
> + */
> +
> +/**
> + * DOC: Overview
> + *
> + * A userland is an anonymous-inode control object opened by ``userland_open()``
> + * that binds a detached namespace set, an initially empty mount namespace, an
> + * owning user namespace, and an init process lifecycle.
> + */
> +#include <linux/poll.h>
> +#include <linux/wait.h>
> +#include <uapi/linux/wait.h>
> +#include <linux/file.h>
> +#include <linux/fs.h>
> +#include <linux/anon_inodes.h>
> +#include <linux/userland.h>
> +#include <linux/sched/signal.h>
> +#include <linux/sched/task.h>
> +#include <linux/slab.h>
> +#include <linux/syscalls.h>
> +#include <linux/uaccess.h>
> +#include <linux/mnt_namespace.h>
> +#include <linux/nsproxy.h>
> +#include <linux/ns_common.h>
> +#include <linux/nsfs.h>
> +#include <linux/pid.h>
> +#include <linux/pid_namespace.h>
> +#include <linux/time_namespace.h>
> +#include <linux/user_namespace.h>
> +#include <linux/idr.h>
> +#include <uapi/linux/userland.h>
> +
> +void userland_put(struct userland *c)
> +{
> +	if (!c || !refcount_dec_and_test(&c->usage))
> +		return;
> +
> +	if (c->ns)
> +		put_nsproxy(c->ns);
> +	if (c->init_pid)
> +		put_pid(c->init_pid);
> +	if (c->user_ns) {
> +		ns_ref_active_put(c->user_ns);
> +		put_user_ns(c->user_ns);
> +	}
> +	kfree(c);
> +}
> +
> +static __poll_t userland_poll(struct file *file, poll_table *wait)
> +{
> +	struct userland *userland = file->private_data;
> +	__poll_t mask = 0;
> +
> +	poll_wait(file, &userland->waitq, wait);
> +
> +	if (READ_ONCE(userland->state) == USERLAND_DEAD)
> +		mask |= EPOLLHUP;
> +
> +	return mask;
> +}
> +
> +static int userland_release(struct inode *inode, struct file *file)
> +{
> +	struct userland *userland = file->private_data;
> +
> +	if (userland->flags & USERLAND_KILL_ON_CLOSE) {
> +		struct pid *pid = NULL;
> +
> +		scoped_guard(spinlock, &userland->lock) {
> +			if (userland->state == USERLAND_RUNNING)
> +				pid = get_pid(userland->init_pid);
> +		}
> +		if (pid) {
> +			kill_pid(pid, SIGKILL, true);
> +			put_pid(pid);
> +		}
> +	}
> +	userland_put(userland);
> +	return 0;
> +}
> +
> +static const struct file_operations userland_fops = {
> +	.poll		= userland_poll,
> +	.release	= userland_release,
> +};
> +
> +bool userland_is_file(struct file *file)
> +{
> +	return file->f_op == &userland_fops;
> +}
> -- 
> 2.47.3
> 
> 

Br, Jarkko

