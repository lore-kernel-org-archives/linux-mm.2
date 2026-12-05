Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CCD7606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 15:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZCgRmcxA
Received: by kanga.kvack.org (Postfix)
	id A85056B00EF; Sat,  5 Dec 2026 10:25:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A35AA6B05B1; Sat,  5 Dec 2026 10:25:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9009E6B05B2; Sat,  5 Dec 2026 10:25:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5F94B6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:25:18 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C8CC4C04A7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:25:17 +0000 (UTC)
X-FDA: 85510303074.26.23EE557
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9842510000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:25:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=ZCgRmcxA;
	spf=pass (imf05.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796484315;
	b=J5wz+6uRFN0AEgWsXsDp5+X8Wsi9ed+n/8HGO/u+TFfXnhF9QyX98pyNUI4MfiY2QUiMlW
	V7yDYXIBqTOajFSqFrsX6DfYMWWuAvvf1XdJ+PRtg32nQ6sMysC35NtmdD87ZhwmE/d59U
	fqgUDSLVeYlVB0qZ8UCrhfXXoNIOfU8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796484315;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fngNPZIZZPScAr065cJFvjDrKDS7IgBYPc5aDxvpCzI=;
	b=pGskFLCa1+TyrzcmK3sDEINQTCW5RoCNErJoW0MTVo3IpdyzbEBaNSpb12K878M0qmiy9e
	u5+v709FZbHR7nWnDV6BSZFaQbeBiF/eZ2jk3r2aXPKvYXeMzx6lGWB/cCoS1ljDl6h+7j
	/lKwAfA0fsCuYZPM6elC0YL2L++m3hA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=ZCgRmcxA;
	spf=pass (imf05.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484315;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fngNPZIZZPScAr065cJFvjDrKDS7IgBYPc5aDxvpCzI=;
	b=ZCgRmcxAlMYEKXLcIwFPVJ84QmojPrfvtdxRR7V5yeNj4wTp9s83N9Clnz1OOzrDAS6Mqv
	KyNvuDAylmAD6U+uJu+v+3YRHcqqMBjZXwX1KZTaAub+e+LgYzmZmgKUE8asVboEzXITtH
	ZLHLAqmJ8Bl+S87NjIBkEzFdnEmtKQw=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-85-2-UBD3v0NNWi2aSOeBGJWA-1; Sat,
 5 Dec 2026 15:25:10 +0000
X-MC-Unique: 2-UBD3v0NNWi2aSOeBGJWA-1
X-Mimecast-MFC-AGG-ID: 2-UBD3v0NNWi2aSOeBGJWA_1796484306
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2C2701955D86;
	Sat,  5 Dec 2026 15:25:05 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 8A6B4C03;
	Sat,  5 Dec 2026 15:24:56 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:25:04 +0100 (CET)
Date: Sat, 5 Dec 2026 16:24:55 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Message-ID: <axQsx5oQQZVvd39o@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261204233428.14861-9-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: YU6Lf_4-yG4XLnEfiLcC56bmtfU4pVPsMbLCBsOpPPg_1796484306
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9842510000C
X-Rspam-User:
X-Stat-Signature: 6xwuabzm38t56zeakaug1ut86w6mnw1p
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796484315-729994
X-HE-Meta: U2FsdGVkX1/5z/nsURDImAKlZM2zqHaL9IAcQpDKEXEah0xRyA7Iek7vPfKK/vZ1WjzDVd5MrD+HlkbzfoVoZsV/Zvk6OXrN+gYOMaWe15GP2vBNJQ8Rz6A0Sl0nnVkmU9Ggf56HjGGqDFWZF+EFNCt3ahhI+Jl3K7fwjZOyUM+/fLlgxhYwl3t2OLTGKOnN5B4y2zEyan1YSTIRVEgBQoBiT6+62F50dPa54bqbkdykxKeAssOSWnIfTU/BwmLiwH59rh3vK2aBfPEars0nee5pmoNMf7Y4IHC67c4d0T8ZLZF1fU9Y4zMPyAErkvJHMkGxenUQ5MmJwVtOGqkfVEOkj3xBPmFR58UQ0LZn/miQAkPb+np3mOVlMtdWIzLpF/HuHNWDsWJPnWZDO1vt8ZIV4FU4P6N0epmMJAOVMpvBt556vcrLOIpW+K3PoalbTzzPOtJM1HBXISSdmdpnm7aaQ8q6yMnzZZwduuszHQ5aQJ4jzaDVc9ihSnTihd1MAcuyyiW8I73MgtGPEPjPBQcqafsFBlJQTSFT9lgL8Ffyf87w8CPPiCo63muvY0F3LNtRX7P4ewQEO4+RcAzbuxiLHSXXGUbrKDEWuztAHvuMuaGs2AIUuiTdJsv2K1T4JSxCn/qUTHvRQoCURQc6inwBd9mqZw1CiGxp75aunwNpjYAM69HVZ4Dsgla4yS+koYGJkhi0QCfoXgAGfiR+i3tpPAmqrJMF6M8BcHAdmXYFODNRuQMGuponCChP5iPvWw6SA8qs44LhTATcRUmFF0MzYZl0vki/8LlaQ9V9zmMjQmfwNPGxaI8mBddFPb4fNGFeIK2n2ciktb5CS5tymihTOKWgEC+35Le57YNzGzwv36HlXqJzhevIKPiBOfsCYrT8j6IKh8yTUdRd/ixoZLKXs6Ng6oMq9FgoiWBb5n+bzr3pCzu9eB3xc+L8XOMpfzhKJj/YmtpRHvEfkbC
 zu/zsDrZ
 Hoidq7GnlWW1kX5oZOe2IHlSBB/iYnmSxTywNfdBlE0ngJpymRRteyZ4SYmu+luArDWIjmcjLynXGowG1QS12aLiex6gs4UBi5GSxOfwtsMtBGg2/yMJ0N8i+omUSdQBpKsaPAp5u2Ztj42Ny9M/jK72neNgSf125x1U0prOgvHHWZn67ym1ZuNDReOYbO6BNhV12LUjLfIQdmEL2BZOnXxgOwy/Uvbq+WzPa4nA3UEHtzCEjin41tPTVkBo8HfcN3B9cGiGs+UctKZZum5A75hakRowpakNgmizibpIr9rkfwDu9cilMlzweW593HcCkPt2iwrIOyYoF9sSKeliljpHO/804aqRqWDGG4fkhSngl40L9rLNIFzIvOYVOqrltl0ygOw3SBSgJa2aySnGF0/MJTVaS7vzMWBeFQeXlUkg/l5zdv26NfJEyQRCtWJ6U1pSY3JWeLAepDqJW0qrT06YqGvgci2W0fnCZD+jkn7+cZfMyxCEVRKC9h3f8A+nWAJxIeRu5SDKcebMK6sE2vi54jnZfTJeG1EUb2siv/yRBI6p+ymzqWRI0dF6U6OUEs4VA/qV3e0wuNCcZmVGKR082zxWgyfK7Wrie5WZOXRyh13HB0DQ8zKZ8pEKCBi6B04ix
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oh, I'll _try_ to read this series tomorrow... Just one question
for now.

On 12/05, Chris Mason wrote:
>
> release_task() makes a thread look like its own group leader to BPF
> programs.
>
> All threads of a process have the same leader, but each task_struct has its
> own pointer to it. The leader can be freed while somebody still holds the
> thread, so release_task() has to reset the thread's pointer.
>
> The fix used here is to share one pointer in signal_struct, as Oleg
> Nesterov suggested, and to point it at init_task when the leader's last
> reference is dropped. A task now keeps its signal_struct until it's freed.
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
This looks confusing, a task alredy keeps its signal_struct until it's freed?

> +void __put_task_struct(struct task_struct *tsk)
>  {
> -	struct task_struct *task = container_of(rhp, struct task_struct, rcu);
> +	struct signal_struct *sig = tsk->signal;
> +
> +	/*
> +	 * Somebody can still hold another thread of the group, and follow the
> +	 * pointer under RCU. So reset it a grace period before the leader is
> +	 * freed. It can't be NULL, as BPF programs don't check for that.
> +	 */
> +	if (READ_ONCE(sig->group_leader) == tsk)
> +		WRITE_ONCE(sig->group_leader, &init_task);

Yes, but perhaps we can avoid this? I am not sure, but I was thinking
about _something_ like below.

If this can work then bacct_add_tsk() can just do

	scoped_guard (rcu)
		delta = now_ns - task_group_leader(tsk)->start_time;

without pid_alive() check.

Oleg.

--- x/kernel/fork.c
+++ x/kernel/fork.c
@@ -773,10 +773,15 @@ static inline void free_signal_struct(st
 	kmem_cache_free(signal_cachep, sig);
 }
 
-static inline void put_signal_struct(struct signal_struct *sig)
+static struct task_struct *put_signal_struct(struct signal_struct *sig)
 {
-	if (refcount_dec_and_test(&sig->sigcnt))
+	struct task_struct *leader = NULL;
+	if (refcount_dec_and_test(&sig->sigcnt)) {
+		leader = sig->group_leader;
 		free_signal_struct(sig);
+		free_task(leader);
+	}
+	return leader;
 }
 
 void __put_task_struct(struct task_struct *tsk)
@@ -792,9 +797,10 @@ void __put_task_struct(struct task_struc
 	security_task_free(tsk);
 	exit_creds(tsk);
 	delayacct_tsk_free(tsk);
-	put_signal_struct(tsk->signal);
 	sched_core_free(tsk);
-	free_task(tsk);
+	leader = put_signal_struct(tsk->signal);
+	if (tsk != leader);
+		free_task(tsk);
 }
 EXPORT_SYMBOL_GPL(__put_task_struct);
 


