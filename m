Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D9BB606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFJYr8kC
Received: by kanga.kvack.org (Postfix)
	id 83F956B05B4; Thu, 24 Dec 2026 06:46:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 816AF6B05B5; Thu, 24 Dec 2026 06:46:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DE1D6B05B6; Thu, 24 Dec 2026 06:46:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E3C926B05B4
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:46:27 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3F98E160B56
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:27 +0000 (UTC)
X-FDA: 85578698814.21.6B01C01
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8C4FD20006
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gFJYr8kC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798112785;
	b=UGQzfqgdyFDrN9DPxQMO7Zw0DUAMJRs6dzzxQ7Ly1aw7uZmfFjva2tqmfA/KV+UWtCGyDA
	6ZD3OVCfhlwShQZ8B/Xd0ljiGXCFhFFD0VYfCFL0nzoITWJMZJhciGlzDxJC7jorqdH8Gp
	W3D+p7N8fb6LwG5Aj0iqzG0t2Vten3Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798112785;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5KHJIYXbeBpIRIkHFZYgwNpwuoWlMXZStnbX+oH27jo=;
	b=NKH465lgyHY0ga4x9fB9YSWSiIkyfSTYfuVSTqz3tbc+e68a9kfz84NhueOXFI5XYENfGe
	YfuPsF7iXpAeVCJfu5TvXEXWpFiTCNnpJsJ4SgLezwJbK+7U1+aDWTew5LkNVXZEJmbQpy
	8HPjnlLO4KpA2rnVjJNJ4ON1ONOB9Qw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gFJYr8kC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BE9361200;
	Thu, 24 Dec 2026 11:46:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9DE61F000E8;
	Thu, 24 Dec 2026 11:46:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112784;
	bh=5KHJIYXbeBpIRIkHFZYgwNpwuoWlMXZStnbX+oH27jo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gFJYr8kC2e0g4jvPlwx/4+o9+wtikZBhLIXu/KUf0QXLWTQf25G4gqYIfkZZV97dS
	 mFPY1+LEv4wI42iuSH/vzrZaJzZvizIbxfPtHrE7TjuZTez+ojIgnpXJNNPM6sdioX
	 KBWN5lAWFyFVaYl0MU+mzhhhHL9Hmnle08t/0tpNUVyIoX/xrcxEfNxlBrp2PeyQgb
	 2Ca+f4E3acqsUzgkn+X4/VP+kg7c9A9Podb/HztasSXWZRy1nDcSTqOjUPK7v+wBqn
	 7Sr65skNcoJIEK5Le8pIvlxBxuX9fnJP+F6KDkOAQ+Hxzp/QnWS2w/OU0+ahmhUplJ
	 NK8yrFC955SfA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 11/18] mm/shmem_luo: Retrieve tmpfs files into a
 file created by userspace
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-12-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-12-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275980.3033804.7552870868650191181.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: yqhkr4wpnjyzbeyipmymgdpexu1d1thu
X-Rspamd-Queue-Id: 8C4FD20006
X-HE-Tag: 1798112785-420928
X-HE-Meta: U2FsdGVkX1+hstjMYErl90toJM1t42p62ozNz+qc5YgmmElKgzeBJmmkTYGZAGl6qZWyTSYMJ0dB2mI3Gv/77kCElsUDzio1d6vQBYebTX/EwvVjCqoP098FRd2mYjk8QsrWWiid/e7HsUbvPKceVdMXlUeHuIIeUCu1kkOHzvU3FW+LuNwUm1jYsMwWtkLKnQaC2S04e2rJMHvo/TdAqQ61mgcJ/iRcfRtBuHMWFBkIyk02edED9dy2ZPKcrtog2YNtyUE5bdeFqLz7wzWYIek0fmmbNSYVLW/ZosjEFzHLpVbheMJ7+SUF8+hzn6dhQDOgUwVIgk8o9i3P6QD+VoqbuZWzzn2L6SndoW1aWesx50aLqEjXDRV+f2V897nFwBf99XFJRauStKM3qJx2riNhLDckl1oLIT6KMOO9rOl+8MQs7PJDBTBpulaEQFaMiiKtVDH/BuA5h9aG64MKGCeV42TUFu/ziqcH4/pHQLwxtFSu+oUe9hKUPZfG1jKOYfDIdLskfymzSfu22hvYoCiNNlWmLkoUCzE4qAiH/Z1HA8o9Et8YJbn6zUISvvDu1bhPGejLyDMFew25N73qHhBELqnQE3NDRYnxDO5aQts/RoYZ/dT9MGxs97WgbWAD6+e4oIlqZItYCqs2b8BSWmGsfTjLnhte8+hjYVgSoOge/wkHra0xFXAtPo4GDZ2qAGOw5xBiSsZmhT6pMVkd7Shh1Yw0uLkcw8LjGZsndirLFoijnosjUmVPr/OU1n0ej31tPiOWHbVMI8MRCFcTEAFedDU5kShHQpJ4ZnsmOLDAK89H1oR5LDUT1KNJBdTbK8wPp4K76fYUSLc9kOwlzaUo1eWS1vnpBMtHLjqKzO5nzUGYYYJZH5eSCAVbknp8B0bgd5RDEytH+DCBlsDk5nS5CoNsFZoegfs8t0e2h8wEf+v+G+kWDL6Bl4d8dQh/0lWCuGRlogw8mxRLqME
 Qzj0Kyjs
 9YGVEEQxn02Grq+ZvR2p7srXn16IHXw5uUDvntQj608Fg/aZfv9mAULorNS9Yg7bYM8uhslwhbl2OEgVu2twDHBBrOfsuEs0AupOZN/OZqQBJc7xmSU9PBkD5yXYBgY+v3tcukemyGWxryGB/BXdKOWmDX8XwimsEAKYkIsbt9Kzhsos3NE7oKua4r9Q9EwuU7DZQuZJjIntodcrfN+szu0dmP4RZqpiOQiawHOCJ27kElBCrWfRUwI4UkU7FgRvV8lUd0+jz4QQwg8xjMKcnRPCM2Eu4vBAkqNZM328riAdL4zcFIKhXU5uXwpClc+t9Ho7VoZge3wbf+aRNTuX4+jq55hk3e2hg/pkbF2xaOVSEYtL3OnZn780qJ6GY+sPdMXJk1zkNjF7jBnaHDML8HMA4m90jdjrgrRB1w/X3aDycYR+yeMp4RuOWU3UMizEOhdjbxak2LJUReFunyoOFmj6+j7l3ECLGkulhtrL4Zo/KJad8XG9AdogrFkUpCQIZ1wCe22lrTTSi6KE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Add support for retrieving files that were preserved from a tmpfs mount
> by restoring them into a file that userspace created on a tmpfs mount.
> Add struct liveupdate_shmem_retrieve_arg, which userspace passes as the
> retrieve argument of LIVEUPDATE_SESSION_RETRIEVE_FD with a file
> descriptor for that file, and record which files were on a tmpfs mount
> with a new SHMEM_LUO_FLAG_TMPFS flag in struct shmem_luo_ser. The next
> commit allows preserving tmpfs files.

I think it's better to start changelog with the problem description and
then explain how the proposed change solves it.

> The mount a tmpfs file was on doesn't exist in the new kernel, and the
> path, owner, mode, extended attributes and other metadata of the file
> are not preserved. Userspace knows what they should be, so let it create
> the file, e.g. with O_TMPFILE, and only restore the contents and size of
> the preserved file into it. Userspace can then link the file at the path
> it wants. Like for any other retrieve, LIVEUPDATE_SESSION_RETRIEVE_FD
> returns a new file descriptor for the file.
> 
> This also fixes a bug: shmem_luo_can_preserve() is meant to only accept
> memfds, but it only checks that the file has no links, so it accepts
> unlinked tmpfs files by mistake. They are then retrieved as memfds,
> which moves them off their mount and out from under the size limit and
> quotas of the mount. Retrieving such a file without an argument now
> fails with -EINVAL if it was preserved by a kernel with this commit. The
> new flag uses an existing field that is zero otherwise, so an older
> kernel that this kernel live updates to ignores it, and still retrieves
> tmpfs files as memfds.

This is buried in the third paragraph. Can it be a separate fix at the
beginning of the series, with a Fixes: tag, that makes
shmem_luo_can_preserve() reject files that are not on the internal shmem
mount? Then patch 12 can enable tmpfs files and there is no need to explain
the bug here. If you prefer to keep the fix in this patch, please move it
closer to the top.

> 
> The target must be an empty regular file on a tmpfs mount, opened for
> writing. Like the preserved file, it must be on a tmpfs mount, so that
> memfds stay memfds and tmpfs files stay tmpfs files. Files on tmpfs
> mounts always have exactly F_SEAL_SEAL, so there are no seals to
> restore. The file position isn't restored either, since the open file
> belongs to userspace.
> 
> A preserved file with unknown flags or seals, or a tmpfs file with
> seals other than F_SEAL_SEAL, can't be restored, so fail its retrieve
> permanently.
> 
> Fill the target like a write does: with write access to the superblock
> and the inode lock held, calling file_modified() before and
> fsnotify_modify() after. Add the folios while i_size is still 0, and set
> i_size last. Reads, page faults and memfd_pin_folios() don't look past
> i_size, so they don't see the folios until the file is complete, and if
> adding them fails, the folios can be removed again to leave the target
> empty. Like fallocate(), raise fallocend while adding the folios, so
> that splitting a large folio doesn't drop its pages past i_size.

This paragraph retells the code, and the comments in
shmem_luo_retrieve_into() already explain the locking, i_size and
fallocend.  Please drop it.

> 
> Userspace must not use the target until the retrieve returns. For
> example, MADV_COLLAPSE on a mapping of the target could change its page
> cache while the folios are added, and make the restore fail. Document
> that, instead of trying to reject every such use. Userspace that creates
> the target with O_TMPFILE controls who can access it.
> 
> Claim the target with liveupdate_claim_file() before modifying it, so
> that a file that LUO already manages is rejected, e.g. a file that is
> preserved in an outgoing session and whose size is frozen.
> 
> Like the other failures before the folios are restored, problems with
> the argument and the target can be retried.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  Documentation/mm/shmem_preservation.rst |  12 +-
>  include/linux/kho/abi/shmem.h           |  22 ++-
>  include/uapi/linux/liveupdate.h         |  48 +++++++
>  kernel/liveupdate/Kconfig               |   6 +-
>  mm/internal.h                           |   1 +
>  mm/shmem.c                              |   9 ++
>  mm/shmem_luo.c                          | 178 ++++++++++++++++++++++--
>  7 files changed, 247 insertions(+), 29 deletions(-)
>
> diff --git a/Documentation/mm/shmem_preservation.rst b/Documentation/mm/shmem_preservation.rst
> index e79bf8afaa9e2..193c044ca6375 100644
> --- a/Documentation/mm/shmem_preservation.rst
> +++ b/Documentation/mm/shmem_preservation.rst
> @@ -1,14 +1,14 @@
>  .. SPDX-License-Identifier: GPL-2.0-or-later
>  
> -==========================
> -Memfd Preservation via LUO
> -==========================
> +====================================
> +Memfd and Tmpfs Preservation via LUO
> +====================================
>  
>  .. kernel-doc:: mm/shmem_luo.c
> -   :doc: Memfd Preservation via LUO
> +   :doc: Memfd and Tmpfs Preservation via LUO
>  
> -Memfd Preservation ABI
> -======================
> +Memfd and Tmpfs Preservation ABI
> +================================
>  
>  .. kernel-doc:: include/linux/kho/abi/shmem.h
>     :doc: shmem Live Update ABI
> diff --git a/include/linux/kho/abi/shmem.h b/include/linux/kho/abi/shmem.h
> index b61687e358a22..30fac9a9234bc 100644
> --- a/include/linux/kho/abi/shmem.h
> +++ b/include/linux/kho/abi/shmem.h
> @@ -18,8 +18,8 @@
>   * DOC: shmem Live Update ABI
>   *
>   * The shmem file handler, which preserves memfds created without
> - * ``MFD_HUGETLB``, uses the ABI defined below for preserving their state across
> - * a kexec reboot using the LUO.
> + * ``MFD_HUGETLB`` and tmpfs files, uses the ABI defined below for preserving
> + * their state across a kexec reboot using the LUO.
>   *
>   * The state is serialized into a packed structure `struct shmem_luo_ser`
>   * which is handed over to the next kernel via the KHO mechanism.
> @@ -69,12 +69,24 @@ struct shmem_luo_folio_ser {
>  			     F_SEAL_EXEC)
>  
>  /**
> - * struct shmem_luo_ser - Main serialization structure for a memfd.
> + * SHMEM_LUO_FLAG_TMPFS - The file was on a tmpfs mount.
> + *
> + * Set for files on a user-visible tmpfs mount. Such files can only be retrieved
> + * into a file on a tmpfs mount, and never as a memfd.
> + */
> +#define SHMEM_LUO_FLAG_TMPFS		BIT(0)
> +
> +/* The set of flags this version supports. */
> +#define SHMEM_LUO_ALL_FLAGS		SHMEM_LUO_FLAG_TMPFS
> +
> +/**
> + * struct shmem_luo_ser - Serialized state of a shmem file.
>   * @pos:       The file's current position (f_pos).
>   * @size:      The total size of the file in bytes (i_size).
> - * @seals:     The seals present on the memfd. The seals are uABI so it is safe
> + * @seals:     The seals of the file. The seals are uABI so it is safe
>   *             to directly use them in the ABI.
> - * @flags:     Flags for the file. Unused flag bits must be set to 0.
> + * @flags:     Flags for the file (SHMEM_LUO_FLAG_*). Unused flag bits must be
> + *             set to 0.
>   * @nr_folios: Number of folios in the folios array.
>   * @folios:    KHO vmalloc descriptor pointing to the array of
>   *             struct shmem_luo_folio_ser.
> diff --git a/include/uapi/linux/liveupdate.h b/include/uapi/linux/liveupdate.h
> index 38ba1cf23d2ca..5ebd62e0d294a 100644
> --- a/include/uapi/linux/liveupdate.h
> +++ b/include/uapi/linux/liveupdate.h
> @@ -252,4 +252,52 @@ struct liveupdate_session_get_name {
>  #define LIVEUPDATE_SESSION_GET_NAME					\
>  	_IO(LIVEUPDATE_IOCTL_TYPE, LIVEUPDATE_CMD_SESSION_GET_NAME)
>  
> +/**
> + * struct liveupdate_shmem_retrieve_arg - Argument to retrieve a tmpfs file
> + * @size: Input; sizeof(struct liveupdate_shmem_retrieve_arg)
> + * @fd:   Input; The file to restore the preserved file into.
> + *
> + * Passed via &struct liveupdate_session_retrieve_fd.arg to retrieve a file that
> + * was preserved from a tmpfs mount. Such files can only be retrieved with this
> + * argument, and memfds can only be retrieved without it. Otherwise, the
> + * retrieve fails with -EINVAL.
> + *
> + * The kernel restores the contents and size of the preserved file into @fd,
> + * which must be an empty regular file on a tmpfs mount, opened for writing, and
> + * returns a new file descriptor for the same open file as @fd in &struct
> + * liveupdate_session_retrieve_fd.fd. Userspace creates the file, and its path,
> + * owner, mode and file status flags are left unchanged. To keep anyone from
> + * accessing the file before it is complete, userspace can create it with
> + * O_TMPFILE and link it with linkat() after the retrieve. The blocks of the
> + * file are charged to the mount of @fd, and its memory to the memory cgroup of
> + * the caller.
> + *
> + * Userspace must not use the file, e.g. map it, until the retrieve returns.
> + * Otherwise, the retrieve can fail permanently.
> + *
> + * LUO keeps a reference to the file until the session is finished. Since the
> + * file is open for writing, it can't be executed until then (execve() fails
> + * with -ETXTBSY).
> + *
> + * The following errors can be retried, e.g. with another file:
> + *
> + * - EBADF: @fd is not a file descriptor opened for writing.
> + * - EINVAL: @fd is not an empty regular file on a tmpfs mount.
> + * - EPERM: @fd is immutable.
> + * - EBUSY: LUO already manages @fd, e.g. because it is preserved in an
> + *   outgoing session.
> + *
> + * The following errors happen while restoring the contents, or because this
> + * kernel can't restore the preserved file. They are permanent, and retrieving
> + * the token again returns the same error. @fd is left empty.
> + *
> + * - ENOMEM: Out of memory.
> + * - ENOSPC: The contents don't fit on the mount of @fd.
> + * - EOPNOTSUPP, EINVAL: This kernel can't restore the preserved file.

My review bot notes:

EINVAL is listed both as retryable (bad @fd) and permanent (this kernel
can't restore the file), and it is also what a missing or unexpected
argument returns, which is retryable. Userspace can't tell from errno
alone whether to retry. Maybe use a distinct errno for one of these
cases?

-- 
Sincerely yours,
Mike.


