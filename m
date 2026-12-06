Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 310CA606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eZJVFQIE
Received: by kanga.kvack.org (Postfix)
	id 4D1546B05B2; Sun,  6 Dec 2026 06:00:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45B536B05B3; Sun,  6 Dec 2026 06:00:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3231C6B05B4; Sun,  6 Dec 2026 06:00:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BCAA16B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:00:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 36E5C407C3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:00:38 +0000 (UTC)
X-FDA: 85513264956.05.81CA3DB
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf03.hostedemail.com (Postfix) with ESMTP id ACF962000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:00:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=eZJVFQIE;
	spf=pass (imf03.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796554836;
	b=f4N365WFjVQswhELSxwJE6ExPs1idKKBLmjCcqZc5DvfFZ6IeBVx82m2yp7rb8MhcVMQyr
	KI/PD58a60dUOLjU05aZGn46ak/Fhn3YXfJa9asPA2mY5S8MPMCe7SxQx2JbSLLRCcS9qU
	Ekzxsq3mjRNAFrzSKNL0LjEmbcmewcY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796554836;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9d5IForXKe/0lsGVZIykFI93LgY6JyJrwzF4M9KzD9c=;
	b=JqL35pCW10KdfrK88PTOV07pQuIpXtUcXRMAGBmpVwrwBREuOAIvzBUH7XhPRlOuKS7NOg
	4jf/UdkxyHKM3SG1NFE/jszGxw8iyXqNAosBl2ylSspKqfZ7OLawG2YsaFiM8IvYsE05LB
	PxZvLcJkn03Wrirlf6PTtg4QCsp5FH8=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=eZJVFQIE;
	spf=pass (imf03.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796554835;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9d5IForXKe/0lsGVZIykFI93LgY6JyJrwzF4M9KzD9c=;
	b=eZJVFQIEOIhXAieeKgl24O7IW+p4yv0g88w/zh6VXUZxZpru8DvUTECzlpDkqx7LmNQL08
	awTvvM87n0sdzhW5lQ2QYL+1igDF0JzzwyJNyKtome/kVm++GKKDRE/h49WbL+Vu+MepZG
	h4aSzPibBkrJBoSse9homAGiziELyBg=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-211-AoKqqwNpMWa02aXkqclkGw-1; Sun,
 6 Dec 2026 11:00:29 +0000
X-MC-Unique: AoKqqwNpMWa02aXkqclkGw-1
X-Mimecast-MFC-AGG-ID: AoKqqwNpMWa02aXkqclkGw_1796554825
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D749A180058C;
	Sun,  6 Dec 2026 11:00:15 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 34F98195608B;
	Sun,  6 Dec 2026 11:00:07 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 12:00:15 +0100 (CET)
Date: Sun, 6 Dec 2026 12:00:06 +0100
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
Message-ID: <axVANhbORkGcrITl@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org>
 <axQsx5oQQZVvd39o@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <axQsx5oQQZVvd39o@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: QKWt1CtrZfpaKLqduAls7ifVbaSxgo2PdCgO_ETriHY_1796554825
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: bchitjgi8wq9b4zezb55rfujk4tbme85
X-Rspam-User:
X-Rspamd-Queue-Id: ACF962000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796554835-540274
X-HE-Meta: U2FsdGVkX18hgIX9BjE3NXLV+I+d7FHu3Pn28jBpwOIXpbp5H3/iaNawWD9fuPj7svpTowjPA7lPySvxUErPODccYeN1sECpzWWY53kM883c4aJB8EgcW0cOrzQSR3RNMRJuLSj+uxhicw/4fpA/YJdxgN5qAqLDxXCsrXnNQTPM9m1UQS4S3lM8lO6wAQnQoLtGCjUZD8RozFjQNsk7SrYyUJlN2A75zlxC7ubYk9NtZihsp6AoWOSn5vLBkFA6n2KNPWpEJDCoFIG2afzM88qSzgGCN+KqjmBFpgahGkTudCC5womcNB7g/0VFxZZquRno2wRTw1i2V2tGi7iRmOo2C/TM9mle2WJk7RrBTnBgGKZOtEoaTGSbVzx/i/dYAevpvx697Rg6kywrtfBSkeAv7BMq094GHftcTQ0aEjHZP70VD+K6WAlSzZA4+XlaLeGwrMqJJSad4ooi72X76xs+zFF+u/BwOlqoGQQQdmvryA1eiy7shHsaOCF78GIaTnKYeBTY/MXglsJ1f+zhxNDnJ0HsrVCPGAU07j2JctQLXTmETR5/rQuPNaq5nFX3KQ5CTU3aReC4FmJq+hAta62cnwYOfX84OmmCrvXw9/NDkhJ8nI61syQcpiOFXgry3e+dUoGPTXer+03E86TpfArTrb62QZN2q44OVvdEWdKSHEPheyO/otuuc6kAsiSO7MLm/1CMPy/FqYlbin1Qfd/OFI69e17pEA5cU4YWl/3KrL4f4IEVeFKPfWG4xP1iOGP+bZAE8eFAUhFLrHFCabRYWiXKxFhtv6hy6nxaNcjQA/cQWT2Raave6bW+y0WzmExhN6f4hMmq6GwHQDbVBU/1HhfB2ccOoN9pd7jtegns/XnVegwAkBqVStXrX/mPp2xumiSq96QS79nXnq/MAWWHEdWFrRVgeY8KYulkKdQNi0jKInjsnyYlxb0AIom8mGt9o3yL+DoCUTmjcd7
 Ks8FYdt3
 wi7SxF2TRi0IirzJxcwucRaWx2unfPXXfo0f/45b5NBDz+9U84Va22cFIH+u6ZXxyygmYiVoA3XpFCAZAaZdmqBdMzjKWwq613HOzff3nhsu6+o3XPUBCIGwkeF99uJu9bl2fcHZRz1hAYq43IZz2A1gSPRzIBLNgqQeDAmkvIc8ZkrSgIS62bvxn2en9oT4WsaiQxF01sIhlPAZF1GgRxQhJd1AVmN+/and0qRN0nej4LF4+UHrUd/ppZeRhrfKj8NTXoHDzGVM1tTDx174gzrnBz4K422UuWc9T9gAtRbyj3cOO3NqwuKS4rYxYdYhQfpeH8wM1oJ5RwMpdyRPKmuc0+lFBqfq7r48YK2EV5+YADjC0ECiFNXUDZnawTbt+602BYlcZcpl683TTLuTcpVRVUfg9m8Nyqssn0sMNClc/DU4yO3DRYpLTJYCNXqWH6qXnqs/rPqn9I08ae+u0u7JVALJlprqKQli2nfyTSoAh1pHPSaMqFonndyxoc4fG/D3A9HCme38q1zE56j6LAQR3Ln7ShMsRSd4iwL2nNAJOlYLtcuv6LYjUmnOI4D6ZnBtyNgcsl3Nzxr2tOzjAIMQ3HfvdN52142wynUt+33lcjK59tDkLwfYuOr3UwXGe2agA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05, Oleg Nesterov wrote:
>
> --- x/kernel/fork.c
> +++ x/kernel/fork.c
> @@ -773,10 +773,15 @@ static inline void free_signal_struct(st
>  	kmem_cache_free(signal_cachep, sig);
>  }
>  
> -static inline void put_signal_struct(struct signal_struct *sig)
> +static struct task_struct *put_signal_struct(struct signal_struct *sig)
>  {
> -	if (refcount_dec_and_test(&sig->sigcnt))
> +	struct task_struct *leader = NULL;
> +	if (refcount_dec_and_test(&sig->sigcnt)) {
> +		leader = sig->group_leader;
>  		free_signal_struct(sig);
> +		free_task(leader);
> +	}
> +	return leader;
>  }
>  
>  void __put_task_struct(struct task_struct *tsk)
> @@ -792,9 +797,10 @@ void __put_task_struct(struct task_struc
>  	security_task_free(tsk);
>  	exit_creds(tsk);
>  	delayacct_tsk_free(tsk);
> -	put_signal_struct(tsk->signal);
>  	sched_core_free(tsk);
> -	free_task(tsk);
> +	leader = put_signal_struct(tsk->signal);
> +	if (tsk != leader);
> +		free_task(tsk);

OK, this won't work if somebody increments signal->sigcnt, but probably
__put_task_struct() can check tsk == tsk->signal->group_leader before
put_signal_struct(). Still not sure...

Oleg.


