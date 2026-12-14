Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04264606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uIVAcD1G;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=51UasQhx;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=y47ZI2/k;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nc+RFAzz
Received: by kanga.kvack.org (Postfix)
	id 202666B00EF; Mon, 14 Dec 2026 09:50:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B2AF6B05B4; Mon, 14 Dec 2026 09:50:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07A996B05B5; Mon, 14 Dec 2026 09:50:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC63B6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:50:35 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4548EA8B56
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:50:35 +0000 (UTC)
X-FDA: 85542874830.23.5DD7AF4
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf09.hostedemail.com (Postfix) with ESMTP id B93DF14000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:50:32 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=uIVAcD1G;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=51UasQhx;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="y47ZI2/k";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=nc+RFAzz;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797259833;
	b=6G/MijPdEqVjTGSrbpXAYfZ+XxUCoqLmqnO0h5hufLPnu/YqY16ZOFubEO3tXGGPBlG3JJ
	CCC9B9FiUsahSnoeUqMuzfiOn4YpPjWVYTp+C5dVUavBXzsKaLlCbuB1OycSctDnCeYAX4
	IZmrzC9RgFeqxWuN1t6Hz69Lxig+k7U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797259833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=Jnc1N4YCMoUWxTCp0Ehpg+SxzBBGHyrRo4VyOVGrwWo1a7Oz2N7HWUcJcM5tYlavZhQEdq
	kuGUhBC2ZkWVBZe0v8pYqS6aFcMEoTJ/AztC2sFphmafGvsCtWo8MP2JjwezheI6MBy+CZ
	+rR3Cn64fHR0kbM6fIizrY0eJP4QCw4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=uIVAcD1G;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=51UasQhx;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="y47ZI2/k";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=nc+RFAzz;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 24D3E1FCBB;
	Mon, 14 Dec 2026 14:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797259831; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=uIVAcD1GB3WE+cySXhdxemizuBluP3vnEtwS8Xl/qsLIwyaYQRuB2efNPHmpYbwHwurg4O
	G94ZYWJnV0qldrgpus8ekwp9+ae7Sm/yzWJ+Ge5Wt7IUreKXgQfMS0ds5ZJFbnZdDAi6XL
	xXbHL0hT/RM+pLsDhpIQP5aFBB5z7Go=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797259831;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=51UasQhxVPLiavUVN8k+Qim5CKHiU5FSaX0Ge3/CmPFBth1IH5pneQdiUTNiFrH7ZjOX5A
	usqg4h7lFo89rwDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797259830; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=y47ZI2/k8P5Wxp83+M+LqZ3PAnkqdywJ3QEX23ocAjJobt8tZngJnMlz7Velr5mZ5x2Smp
	2z3o23NAYMEnQL5qrbLEZIFZBLQv7xeAL4ReSdOlCbFq4i98Wfnl7r8F361BBzja+S/OYm
	7caFEYtfLoYX41kuZgQUd2BZ/BTxwVw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797259830;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=nc+RFAzzzssQFhfpFx9Kq/gnI747ShqhgYGY0EuG8LqNtV5LMBbRQn52IRKyvpKXqm0TiU
	QzVd9nUU7cOYlBBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EA13413353;
	Mon, 14 Dec 2026 14:50:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gelXMTUCIGsYUQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 14:50:29 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7E3FA11E718; Mon, 14 Dec 2026 15:50:29 +0100 (CET)
Date: Mon, 14 Dec 2026 15:50:29 +0100
From: Jan Kara <jack@suse.cz>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, 
	"Eric W . Biederman" <ebiederm@xmission.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, Kees Cook <kees@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Matt Bobrowski <matt@bobrowski.net>, Andrew Morton <akpm@linux-foundation.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	netdev@vger.kernel.org
Subject: Re: [PATCH] ucount: tell a failed allocation from a reached limit
Message-ID: <4k2sppvspqic6qsgvj6iz5vtccjy4mdkcj7i5h5zmdtoj3pccz@uigxok3rptl7>
References: <20261213141540.86693-1-dingf3ng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213141540.86693-1-dingf3ng@gmail.com>
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -13.01
X-Rspamd-Queue-Id: B93DF14000A
X-Stat-Signature: oxp4wx1mu7zm37f8r7udfgaxk7fkqsoy
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797259832-866599
X-HE-Meta: U2FsdGVkX18LWWI7sc3rSlDKjXFTgkO9jIRY1gyv6mLJKxInEMG1J3HJmrcCYW8+K54v3JLzktKOpCnyOC3hnQIp7jNmZHaDrPCH3Kmk6q8Y2MuMbjrLQn/1APo26tjIUg6mma8oV7r+qrRf/B6PIC+wyPvGef6Ih8kVSv9eU+QdZgFCvh45wXzFl/t0bo7pTGL91rVkpc1cR4MzrDGUoRi2zgSR5mj6i6ZVMKUBBBFql5NfcyjLlRFh9SSFIw2XJVgBMJPQRGwfcryKSABseGcio2CaDV/+WbBkLHAfiDchlUa7LGLBJdSaMAGstZ2R28chUphyBEpGkLGh+wcIi516S0ye5Lh+bYA+UI7P2FapoqAPZaJNvSXNXL/N0gBp0DP/5SYt3yL7MnF9d0DkI4gLCoSwAGM9aPkPX/ww+PIzKMXmjTAQ9cd98+C+iakpTvNaC5Q0bg8+0uPxm63aCIEPI7HgBHQyeIqw4vDDxh87jA+jhHofIVABM0mpsKET/TY8XTm5Tv1QC84tuI8LhTki5zZ4xquZ/cdLztEsuUvckKDdNehywneFegy05cv6Lu5UOCKp2Lr8zIWeRXbFVgoIVta3kmvesVbYYRy8FGBH56LzcCCwe7TLTRzROxfm9bVnRzzIK397qdA97NugpKvJ9k75qA4XIFY4ueES8zEKMjlkAASOSYn26m7QuYGreDkiLYucdp6W3FtPxM4DNaWm9rNVRPUxCT8nyg8tGBYH/EeHkXfxkcxfOaxWKYk2fKuEei0o6zGg+0s25HCptDWAiFBXSGfC3RT450IewsgNS7EL9ktAVVQ+PA5AUAEB7puE3tJxutE6bTrS9wDRivIK+Ebysp7h59m0yfPsXK4RE7cez1KItCJNlKAner14fgCoVFXWGJOxOBK8zq50IbwCtn69fHs5jFLorgN9XeMK2ausiWfAQlo3k7KUF3Ik+8ef8zZHgRoWjrXGp6E
 rsGpa3Bt
 Bj2Y0jDNfcgwXUKtHh0VKTFyIRe4v+ryLYbgZcDMbQqUMxVbT+4oAQGPkBv3s9AKfGugqHeErc5VwhUQszwBlmhJB7fgniAgRBCeptriAfQujLJ81YoqpLRa+OEs+AvR8UaYit6myUtDFVgNtVhyU9Tv1vaN0bVjYR8H2d2vKHniPId7/GZcdInlrn22JmZ5olS218WCeIMjgdn+Z04iUwssMSSJ+xm4XMIL1pXIgCTEV4zGwDr7A4h3nkHosCRAZ4HOviz5qTEyfzHcXFYFBEQdobCXlcsFfvbjxHPZ89tdpfLzOvbplfyN41SkLaVjx1l1yPrj10/PcqgUlFXnyA8Fj2mZWtLMW2qshpwa4OzzH4yjpRf90t796bQ/1X5xqGzlElspowgccFqy3piax26BBl5sBqQj8s8W1Ot2GUbjWgONKaX2RljEeTEF9TyZMWO9YQZXjK+NfvVPv8Dv+0IVyddwtwvTxLblL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 13-12-26 22:15:40, Ding Feng wrote:
> inc_ucount() returns NULL both when the ucounts cannot be allocated and
> when a limit is reached. Its callers take NULL for the limit. So when
> memory is short, unshare(), clone() and open_tree(OPEN_TREE_CLONE) can
> fail with ENOSPC, and inotify_init() and fanotify_init() with EMFILE,
> although no limit is reached. The man pages give ENOMEM for a lack of
> memory.
> 
> Return ERR_PTR(-ENOMEM) or ERR_PTR(-ENOSPC) instead, and pass the error
> on. inotify_init() and fanotify_init() still turn a reached limit into
> EMFILE. They also store the ucounts in the group only once it is valid,
> because freeing the group drops whatever is stored there.
> 
> Found with the help of our verification tool and the AI coding assistant
> Claude. Claude was also used to write the patch, the tests and this text.
> 
> Fixes: f6b2db1a3e8d ("userns: Make the count of user namespaces per user")
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Tested on v7.4-rc6 in QEMU, by failing each allocation of a call in turn:
> open_tree(OPEN_TREE_CLONE), unshare() of the eight namespace types,
> inotify_init1() and fanotify_init(). For unshare(CLONE_NEWNET) these were
> the first 399 allocations. Without the patch, one allocation of every call
> gives ENOSPC, or EMFILE for inotify_init1(). With it, that allocation
> gives ENOMEM. A limit of 0 still gives ENOSPC or EMFILE.
> 
> fanotify_init() was tested for this only with the patch.
> 
> With a limit of 1, inotify_init1(), fanotify_init(), inotify_add_watch(),
> fanotify_mark() and a binfmt_misc registration with the F flag behave the
> same with and without the patch: the first call passes, the second hits
> the limit, and once the first is undone the next one passes again.
> 
> The calls fail either way, only with a misleading error, so I did not add
> a stable tag. I can send the tests.
> 
>  fs/binfmt_misc.c                   |  4 ++--
>  fs/namespace.c                     |  4 ++--
>  fs/notify/fanotify/fanotify_user.c | 18 +++++++++++-------
>  fs/notify/inotify/inotify_user.c   | 19 +++++++++++--------
>  ipc/namespace.c                    |  4 ++--
>  kernel/cgroup/namespace.c          |  4 ++--
>  kernel/pid_namespace.c             |  4 +++-
>  kernel/time/namespace.c            |  5 +++--
>  kernel/ucount.c                    | 10 +++++++++-
>  kernel/user_namespace.c            |  4 +++-
>  kernel/utsname.c                   |  5 +++--
>  net/core/net_namespace.c           |  4 ++--
>  12 files changed, 53 insertions(+), 32 deletions(-)
> 
> diff --git a/fs/binfmt_misc.c b/fs/binfmt_misc.c
> index d945b4f..aa8afd2 100644
> --- a/fs/binfmt_misc.c
> +++ b/fs/binfmt_misc.c
> @@ -334,8 +334,8 @@ static int entry_attach_interpreter(struct binfmt_misc_entry *e,
>  	/* The binding keeps a file open, so charge it to whoever binds it. */
>  	ucounts = inc_ucount(current_user_ns(), current_euid(),
>  			     UCOUNT_BINFMT_MISC_INTERPRETERS);
> -	if (!ucounts)
> -		return -ENOSPC;
> +	if (IS_ERR(ucounts))
> +		return PTR_ERR(ucounts);
>  
>  	/* One allocation, both strings in it, like the entry's own buffer. */
>  	interp = kmalloc_flex(*interp, name, nlen + plen + 2,
> diff --git a/fs/namespace.c b/fs/namespace.c
> index 229b9be..6c99ec0 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -4412,8 +4412,8 @@ static struct mnt_namespace *alloc_mnt_ns(struct user_namespace *user_ns,
>  		ns_flags |= NS_COMMON_KERNEL;
>  
>  	ucounts = inc_mnt_namespaces(user_ns);
> -	if (!ucounts)
> -		return ERR_PTR(-ENOSPC);
> +	if (IS_ERR(ucounts))
> +		return ERR_CAST(ucounts);
>  
>  	new_ns = kzalloc_obj(struct mnt_namespace, GFP_KERNEL_ACCOUNT);
>  	if (!new_ns) {
> diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
> index 63c9759..5a1a870 100644
> --- a/fs/notify/fanotify/fanotify_user.c
> +++ b/fs/notify/fanotify/fanotify_user.c
> @@ -1414,9 +1414,12 @@ static struct fsnotify_mark *fanotify_add_new_mark(struct fsnotify_group *group,
>  	 * in the limited groups account.
>  	 */
>  	BUILD_BUG_ON(!(FANOTIFY_ADMIN_INIT_FLAGS & FAN_UNLIMITED_MARKS));
> -	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS) &&
> -	    !inc_ucount(ucounts->ns, ucounts->uid, UCOUNT_FANOTIFY_MARKS))
> -		return ERR_PTR(-ENOSPC);
> +	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS)) {
> +		ucounts = inc_ucount(ucounts->ns, ucounts->uid,
> +				     UCOUNT_FANOTIFY_MARKS);
> +		if (IS_ERR(ucounts))
> +			return ERR_CAST(ucounts);
> +	}
>  
>  	fan_mark = kmem_cache_alloc(fanotify_mark_cache, GFP_KERNEL);
>  	if (!fan_mark) {
> @@ -1589,6 +1592,7 @@ DEFINE_CLASS(fsnotify_group,
>  SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
>  {
>  	struct user_namespace *user_ns = current_user_ns();
> +	struct ucounts *ucounts;
>  	int f_flags, fd;
>  	unsigned int fid_mode = flags & FANOTIFY_FID_BITS;
>  	unsigned int class = flags & FANOTIFY_CLASS_BITS;
> @@ -1676,11 +1680,11 @@ SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
>  		return PTR_ERR(group);
>  
>  	/* Enforce groups limits per user in all containing user ns */
> -	group->fanotify_data.ucounts = inc_ucount(user_ns, current_euid(),
> -						  UCOUNT_FANOTIFY_GROUPS);
> -	if (!group->fanotify_data.ucounts)
> -		return -EMFILE;
> +	ucounts = inc_ucount(user_ns, current_euid(), UCOUNT_FANOTIFY_GROUPS);
> +	if (IS_ERR(ucounts))
> +		return PTR_ERR(ucounts) == -ENOSPC ? -EMFILE : PTR_ERR(ucounts);
>  
> +	group->fanotify_data.ucounts = ucounts;
>  	group->fanotify_data.flags = flags | internal_flags;
>  	group->memcg = get_mem_cgroup_from_mm(current->mm);
>  	group->user_ns = get_user_ns(user_ns);
> diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
> index 5f19c24..3fed786 100644
> --- a/fs/notify/inotify/inotify_user.c
> +++ b/fs/notify/inotify/inotify_user.c
> @@ -579,6 +579,7 @@ static int inotify_new_watch(struct fsnotify_group *group,
>  			     u32 arg)
>  {
>  	struct inotify_inode_mark *tmp_i_mark;
> +	struct ucounts *ucounts;
>  	int ret;
>  	struct idr *idr = &group->inotify_data.idr;
>  	spinlock_t *idr_lock = &group->inotify_data.idr_lock;
> @@ -597,9 +598,10 @@ static int inotify_new_watch(struct fsnotify_group *group,
>  		goto out_err;
>  
>  	/* increment the number of watches the user has */
> -	if (!inc_inotify_watches(group->inotify_data.ucounts)) {
> +	ucounts = inc_inotify_watches(group->inotify_data.ucounts);
> +	if (IS_ERR(ucounts)) {
>  		inotify_remove_from_idr(group, tmp_i_mark);
> -		ret = -ENOSPC;
> +		ret = PTR_ERR(ucounts);
>  		goto out_err;
>  	}
>  
> @@ -642,6 +644,7 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
>  {
>  	struct fsnotify_group *group;
>  	struct inotify_event_info *oevent;
> +	struct ucounts *ucounts;
>  
>  	group = fsnotify_alloc_group(&inotify_fsnotify_ops,
>  				     FSNOTIFY_GROUP_USER);
> @@ -665,14 +668,14 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
>  
>  	spin_lock_init(&group->inotify_data.idr_lock);
>  	idr_init(&group->inotify_data.idr);
> -	group->inotify_data.ucounts = inc_ucount(current_user_ns(),
> -						 current_euid(),
> -						 UCOUNT_INOTIFY_INSTANCES);
> -
> -	if (!group->inotify_data.ucounts) {
> +	ucounts = inc_ucount(current_user_ns(), current_euid(),
> +			     UCOUNT_INOTIFY_INSTANCES);
> +	if (IS_ERR(ucounts)) {
>  		fsnotify_destroy_group(group);
> -		return ERR_PTR(-EMFILE);
> +		return PTR_ERR(ucounts) == -ENOSPC ? ERR_PTR(-EMFILE) :
> +						     ERR_CAST(ucounts);
>  	}
> +	group->inotify_data.ucounts = ucounts;
>  
>  	return group;
>  }
> diff --git a/ipc/namespace.c b/ipc/namespace.c
> index 69a7c94..90b8576 100644
> --- a/ipc/namespace.c
> +++ b/ipc/namespace.c
> @@ -43,10 +43,9 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
>  	struct ucounts *ucounts;
>  	int err;
>  
> -	err = -ENOSPC;
>   again:
>  	ucounts = inc_ipc_namespaces(user_ns);
> -	if (!ucounts) {
> +	if (IS_ERR(ucounts)) {
>  		/*
>  		 * IPC namespaces are freed asynchronously, by free_ipc_work.
>  		 * If frees were pending, flush_work will wait, and
> @@ -54,6 +53,7 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
>  		 */
>  		if (flush_work(&free_ipc_work))
>  			goto again;
> +		err = PTR_ERR(ucounts);
>  		goto fail;
>  	}
>  
> diff --git a/kernel/cgroup/namespace.c b/kernel/cgroup/namespace.c
> index 7666033..b78bf7b 100644
> --- a/kernel/cgroup/namespace.c
> +++ b/kernel/cgroup/namespace.c
> @@ -63,8 +63,8 @@ struct cgroup_namespace *copy_cgroup_ns(u64 flags,
>  		return ERR_PTR(-EPERM);
>  
>  	ucounts = inc_cgroup_namespaces(user_ns);
> -	if (!ucounts)
> -		return ERR_PTR(-ENOSPC);
> +	if (IS_ERR(ucounts))
> +		return ERR_CAST(ucounts);
>  
>  	/* It is not safe to take cgroup_mutex here */
>  	spin_lock_irq(&css_set_lock);
> diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
> index 127a5fd..f2f16ab 100644
> --- a/kernel/pid_namespace.c
> +++ b/kernel/pid_namespace.c
> @@ -89,8 +89,10 @@ static struct pid_namespace *create_pid_namespace(struct user_namespace *user_ns
>  	if (level > MAX_PID_NS_LEVEL)
>  		goto out;
>  	ucounts = inc_pid_namespaces(user_ns);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		err = PTR_ERR(ucounts);
>  		goto out;
> +	}
>  
>  	err = -ENOMEM;
>  	ns = kmem_cache_zalloc(pid_ns_cachep, GFP_KERNEL);
> diff --git a/kernel/time/namespace.c b/kernel/time/namespace.c
> index 635f7e5..f452cc4 100644
> --- a/kernel/time/namespace.c
> +++ b/kernel/time/namespace.c
> @@ -85,10 +85,11 @@ static struct time_namespace *clone_time_ns(struct user_namespace *user_ns,
>  	struct ucounts *ucounts;
>  	int err;
>  
> -	err = -ENOSPC;
>  	ucounts = inc_time_namespaces(user_ns);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		err = PTR_ERR(ucounts);
>  		goto fail;
> +	}
>  
>  	err = -ENOMEM;
>  	ns = kzalloc_obj(*ns, GFP_KERNEL_ACCOUNT);
> diff --git a/kernel/ucount.c b/kernel/ucount.c
> index 94b7050..52e8fb4 100644
> --- a/kernel/ucount.c
> +++ b/kernel/ucount.c
> @@ -215,12 +215,20 @@ static inline bool atomic_long_inc_below(atomic_long_t *v, long u)
>  	return true;
>  }
>  
> +/*
> + * Return: the charged ucounts, ERR_PTR(-ENOMEM) if it cannot be allocated, or
> + * ERR_PTR(-ENOSPC) if a limit of @ns or of one of its ancestors is reached.
> + */
>  struct ucounts *inc_ucount(struct user_namespace *ns, kuid_t uid,
>  			   enum ucount_type type)
>  {
>  	struct ucounts *ucounts, *iter, *bad;
>  	struct user_namespace *tns;
> +
>  	ucounts = alloc_ucounts(ns, uid);
> +	if (!ucounts)
> +		return ERR_PTR(-ENOMEM);
> +
>  	for (iter = ucounts; iter; iter = tns->ucounts) {
>  		long max;
>  		tns = iter->ns;
> @@ -235,7 +243,7 @@ fail:
>  		atomic_long_dec(&iter->ucount[type]);
>  
>  	put_ucounts(ucounts);
> -	return NULL;
> +	return ERR_PTR(-ENOSPC);
>  }
>  EXPORT_SYMBOL_FOR_MODULES(inc_ucount, "binfmt_misc");
>  
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index 5b04619..247e201 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -97,8 +97,10 @@ int create_user_ns(struct cred *new)
>  		goto fail;
>  
>  	ucounts = inc_user_namespaces(parent_ns, owner);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		ret = PTR_ERR(ucounts);
>  		goto fail;
> +	}
>  
>  	/*
>  	 * Verify that we can not violate the policy of which files
> diff --git a/kernel/utsname.c b/kernel/utsname.c
> index 1ebf87e..486e124 100644
> --- a/kernel/utsname.c
> +++ b/kernel/utsname.c
> @@ -40,10 +40,11 @@ static struct uts_namespace *clone_uts_ns(struct user_namespace *user_ns,
>  	struct ucounts *ucounts;
>  	int err;
>  
> -	err = -ENOSPC;
>  	ucounts = inc_uts_namespaces(user_ns);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		err = PTR_ERR(ucounts);
>  		goto fail;
> +	}
>  
>  	err = -ENOMEM;
>  	ns = kmem_cache_zalloc(uts_ns_cache, GFP_KERNEL);
> diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
> index 217021e..1fe3980 100644
> --- a/net/core/net_namespace.c
> +++ b/net/core/net_namespace.c
> @@ -565,8 +565,8 @@ struct net *copy_net_ns(u64 flags,
>  		return get_net(old_net);
>  
>  	ucounts = inc_net_namespaces(user_ns);
> -	if (!ucounts)
> -		return ERR_PTR(-ENOSPC);
> +	if (IS_ERR(ucounts))
> +		return ERR_CAST(ucounts);
>  
>  	net = net_alloc();
>  	if (!net) {
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

