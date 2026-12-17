Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 357C6606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=YIi7hBx/
Received: by kanga.kvack.org (Postfix)
	id 482C76B05CC; Thu, 17 Dec 2026 09:20:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 433906B05CD; Thu, 17 Dec 2026 09:20:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3721F6B05CE; Thu, 17 Dec 2026 09:20:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1625C6B05CC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:20:54 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A1066A76C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:20:53 +0000 (UTC)
X-FDA: 85553686386.28.11F3173
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4641616000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:20:51 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=hallyn.com header.s=mail header.b="YIi7hBx/";
	dmarc=pass (policy=reject) header.from=hallyn.com;
	spf=pass (imf08.hostedemail.com: domain of serge@hallyn.com designates 178.63.66.53 as permitted sender) smtp.mailfrom=serge@hallyn.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797517252;
	b=b1hT70/RBe/ilGxq3pMfP5+i42k4j5Dy4+RPGCX4UCMygNb4iK4dD4gRrgjU58kDPOyD8b
	DnZlcv+D0rVXGhYmoWJ+DWe90QYbBV1SFYf14Trd3WiRGHHkYeHhKDABpLNGcLccF/xXg6
	apwdFAaFs9ak+ddDjJ25EdK6uSJZ9PU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797517252;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=60Xd68XyiTwofTmwe52AEBQb+c7SQ3wn/LKSqIC+Rx8=;
	b=UOb0olBiqICPKTEh6Mb5T7DqGYN+GvHZiidwlMMqsMYdscryBo3AIG8CS7lPZDBpgHc6p6
	4I8MSltk6XzQJT+c1iaQUGMnIWnorUx2Sqlce64zVqAiSaxOuH30jVLCA+X2u9GaiQImZY
	a/PpRTxOHQQDiSZZ5AOU7fKQB2SzUAw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=hallyn.com header.s=mail header.b="YIi7hBx/";
	dmarc=pass (policy=reject) header.from=hallyn.com;
	spf=pass (imf08.hostedemail.com: domain of serge@hallyn.com designates 178.63.66.53 as permitted sender) smtp.mailfrom=serge@hallyn.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797517249; bh=KvmSZOHXO7eV8UPL1BXvpZkD7yxS4ZvUz7xzviIUiP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YIi7hBx/71bESBX6Tpm5AlBkciycR7eX3oSMQbbtqrX5s2lIIXMTEPswMqh8TtKpZ
	 LytrAKoVFQYb2/xK0al1MLf3bVNNQL9GIPfu8yP5lCRmLfqtCjcU3aD2Ha3fuAARcq
	 jDeFdYX3Hdc2gekIT6x2PcfJzEy6pHqYe8tlOqlhdtAHkE697o6ID3QAwzWUeL2Z6c
	 gs/mBxvUd5zgKLEzdQkIqOwWQ7u/EwutbhCeNbN5jQYq/Qo88YppRJttkMTXWeEIUe
	 ptjtV0aCG5qgb+YP2OGzryfNDWQMv3Ce2e6aUIo60UTf4lBJmxkRD+dUBLbQozEg0B
	 /9iKTRfoPmV4w==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 0C826623; Thu, 17 Dec 2026 08:20:48 -0600 (CST)
Date: Thu, 17 Dec 2026 08:20:48 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	linux-security-module@vger.kernel.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lsm: skip the vm_enough_memory hooks outside
 OVERCOMMIT_NEVER
Message-ID: <ayPvwEzBZzxFbqTt@hallyn.com>
References: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
X-Stat-Signature: xfea1f1x44iijrw175aiptdhxokoibmh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4641616000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797517251-137120
X-HE-Meta: U2FsdGVkX1/fF5hPe4SdDR8at+iH/UNTcgxLbMGKJP/KzqlZSgFm1xS/6iTkNf3OdVg6ZeuWyv8X38xRfNZytSslsDW+nxBUPPQIBxd+c0bFqFkzE0nQM/1WnxH6QYooOseoBaYgHZOiIoU0+3khWH14WF7W73NFKeH6BKo11sn3VluZOm2eFHHsadVPd2r8LKJErMKJxPA1L+g2v46lThK4yRm6KChVDIAS88VuZM6Y/ciN0ODIXy8KGvD35W/zYjr9e/0M+Ht7lRwjgi5pFYnCf0US9qdUKk7tpFd8+svJfG/EGkC4+xztfvMRCTe7AxaLaavTTja+ZjU2qIm51Ami4UhISCepvm1W4uLN/3H2453wyUmR6WTweQwgfHiOh8VqHvVJ+whj/RvojTh14oTBalF5vkbCUAmH0GXLL89kRyRXJq+ACvsZztZjjFTBifDJlIJ7xcp/J/41Bn6xVR9kfFj/HpIurC8QknDQD8ErkwUix0frUf1CKkVYXLZZIovD98byETjisPyFREd/ugi8jgKilUNouBiJexnPsUTbkEV3wWFh9UTHdxiNX7kJCld3Fs2zH6/XlJrTO46IIWurtZ22jM0gs8PXSk6bD8yr2MA0ilzOlXNmiihtLxEm+VSDFmN7zs3vCXJoEGhsgD9RN0hgsuZGLdMpasBcsXprkoOQZUTdfZGEONp9W35igWxXUZ9NrH2tOSddKW0h/zQvMLLWXqQHpqMKTiFO6Scf9otLknKmTjroXuRREOq2DIqVJLWn6Nvwob+h6D9a5SGfjFPcDERidTCZXFkyBOKUzQjfXljj9o7+vMv4EKFH0MHuJgCFXEq+VlcnMLQkFPNk1hPRBmGnN9hIMFgQMxN5gKoCcCVPmNLqlPRvWNlO3CUJIh7s77ZyouHUOobxefGyKM0+7q2h7B18MeBmIfCxvAhJwHDHRMRoLey853UBflS4StcONSQh8heqCGv
 SEuLggXc
 KvIXv9oNIyOx/EeK5FrW+VlAHHN4i76YJlKXHhTxBt5UQlfrJuHsR0tJ33adM/g2+9QrsUvLh46Yt/6c69f2x+m3R/GWbUe41uYH+K8rMEk6lEXeEealKE7Dy8JSxiIqzyZRBjAj0ebxhoMJ1NEZw9bQNVeJKxawyE0GckHzmc0nHEvU9pCRgxdpMfDF9JLbE20DowYkQgZBILT60lO0zZZcmI/iF/Y3ZFrYal/513GjBGMh77Gjktw+Ub1XrDh207CvZGecmuAFwc9I4FGmwzsDEsgOy9m65sw/eR5I6xZp/dsPxkkkJ8XdYAy6C1QIQreoUlvwEnI/hom92sarJ+L/sLLm2Sv+LTAm0FTSC+RhW3Tbk3v7gUjZiHJd3rDK+egKIP9S6ko4mSfGtsZDKo9BHzbRn3ri2Pnltt/Bn3WDyQVXoWDx6ysF323KfFDDdxDtT+Ge44u88BVXAGfMukhZQKYbM8Z3fBatt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:57:10AM -0500, Qiliang Yuan wrote:
> security_vm_enough_memory_mm() runs the vm_enough_memory hook of every
> LSM, which commoncap, SELinux and Landlock use to check CAP_SYS_ADMIN,
> and passes the result to __vm_enough_memory().  The result only decides
> whether the caller may use the admin reserve, which only
> vm.overcommit_memory=2 (OVERCOMMIT_NEVER) keeps.
> 
> The default heuristic mode and OVERCOMMIT_ALWAYS still run the
> capability checks, and shmem charges NORESERVE files such as memfds one
> page at a time, so allocating 4 GiB of a memfd runs them a million
> times.  This takes about a tenth of a memfd fallocate().
> 
> Run the hooks only with OVERCOMMIT_NEVER.  For the other modes, withhold
> the reserve in case the mode changes to OVERCOMMIT_NEVER meanwhile.  BPF
> LSM programs cannot attach to this hook and the checks are not audited,
> so the cap_capable tracepoint no longer firing for them is the only
> visible change.
> 
> Allocating 4 GiB of a memfd with fallocate(), or with
> MADV_POPULATE_WRITE on a mapping of it followed by process exit, on a
> 32 vCPU VM with the capability and SELinux LSMs and
> vm.overcommit_memory=0, median of the per-boot medians of 10 runs over
> 3 boots of each kernel, range of the per-boot medians in parentheses:
> 
>   step                before (ms)             after (ms)             change
>   fallocate()          895.1 (885.5-900.0)     798.4 (786.6-814.0)   -10.8%
>   populate and exit   2881.8 (2853.6-2973.6)  2687.2 (2660.5-2743.4)  -6.8%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Acked-by: Serge Hallyn <serge@hallyn.com>

> ---
>  security/security.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/security/security.c b/security/security.c
> index c50f833d55a6a..20d83458a6619 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -30,6 +30,7 @@
>  #include <linux/overflow.h>
>  #include <linux/perf_event.h>
>  #include <linux/fs.h>
> +#include <linux/mman.h>
>  #include <net/flow.h>
>  #include <net/sock.h>
>  
> @@ -741,7 +742,8 @@ int security_settime64(const struct timespec64 *ts, const struct timezone *tz)
>   * Check permissions for allocating a new virtual mapping.  If all LSMs return
>   * a positive value, __vm_enough_memory() will be called with cap_sys_admin
>   * set. If at least one LSM returns 0 or negative, __vm_enough_memory() will be
> - * called with cap_sys_admin cleared.
> + * called with cap_sys_admin cleared.  The LSMs are only consulted with
> + * OVERCOMMIT_NEVER, the only mode that uses cap_sys_admin.
>   *
>   * Return: Returns 0 if permission is granted by the LSM infrastructure to the
>   *         caller.
> @@ -752,6 +754,14 @@ int security_vm_enough_memory_mm(struct mm_struct *mm, long pages)
>  	int cap_sys_admin = 1;
>  	int rc;
>  
> +	/*
> +	 * This runs for every page charged to a NORESERVE shmem file.  Withhold
> +	 * the admin reserve in case the mode changes to OVERCOMMIT_NEVER
> +	 * meanwhile.
> +	 */
> +	if (READ_ONCE(sysctl_overcommit_memory) != OVERCOMMIT_NEVER)
> +		return __vm_enough_memory(mm, pages, 0);
> +
>  	/*
>  	 * The module will respond with 0 if it thinks the __vm_enough_memory()
>  	 * call should be made with the cap_sys_admin set. If all of the modules
> 
> ---
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> change-id: 20261217-feat-lsm-vm-enough-memory-b01be8d27164
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>

