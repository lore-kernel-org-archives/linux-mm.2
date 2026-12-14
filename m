Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0290606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RblDzXso
Received: by kanga.kvack.org (Postfix)
	id 10CB96B00EF; Mon, 14 Dec 2026 08:36:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BDA36B05B5; Mon, 14 Dec 2026 08:36:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EED0F6B05B6; Mon, 14 Dec 2026 08:36:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CCBDA6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:36:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 67ECB1204CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:36:53 +0000 (UTC)
X-FDA: 85542689106.04.CAF8DE0
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2BE814000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:36:51 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=RblDzXso;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf04.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797255411;
	b=R/DZi+16VPORIScdAV/NXrf9GGejqpEPenQpOi0HnhZaM3l2htVUKZ/lSX+Vpdf8+/d8TA
	M511HvtdrnbUVd6VHHd5mkPnMUbsd/XJohNEffHXiF1f3u+r1cp+0CY7itA80ss+PhfoD7
	14lZn4r++AZQY9AlBv2sCpnptjVDoA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797255411;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ErI3wDePyE4x2cXH6qaDaLGKdKNlGnGtIFZdpNhRcgk=;
	b=5dVzxcYejQK2CIwFlGLHsX5oTDg8iMRn0aIiHzCLyi3Gp9embXNeHt35ltB5Gtrfsmmk3/
	tce7dAPPps41y2Gu12SvcOTtzN7+AOssB6HO42v6T8WIyaEyU1e/lPT5wKABk6ysmPrGnR
	D+0YVZkrZtNl3ylcZ4SXS6eeA/OIP5E=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=RblDzXso;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf04.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797255410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ErI3wDePyE4x2cXH6qaDaLGKdKNlGnGtIFZdpNhRcgk=;
	b=RblDzXsouOUYIt7maPf0b9Rv+d+arfQ6AvXK9iRZ2q8cI8aHDsyVlSBWeUU6q6zZz2YP6J
	hlNpChmoVozgs0cns2UeZjLt3P/ehYFDXrPSwdE9qirxxx1FCDkSPKloyZ5Cz5FXtxRUWl
	UcW4a7HKkgWEjb4u/c8ezxjctR9NWvU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-612-_am3OJtXNRWrJGOX9_iaeA-1; Mon,
 14 Dec 2026 13:36:44 +0000
X-MC-Unique: _am3OJtXNRWrJGOX9_iaeA-1
X-Mimecast-MFC-AGG-ID: _am3OJtXNRWrJGOX9_iaeA_1797255403
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D86FE18003FD;
	Mon, 14 Dec 2026 13:36:42 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id EB2C8180034F;
	Mon, 14 Dec 2026 13:36:39 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 14 Dec 2026 14:36:42 +0100 (CET)
Date: Mon, 14 Dec 2026 14:36:38 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: Re: [PATCH 02/13] cgroup: Use signal_struct to track which css_set a
 process belongs to
Message-ID: <ax_w5jaYeSvV_I2S@redhat.com>
References: <20261212013028.2105011-1-tj@kernel.org>
 <20261212013028.2105011-3-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261212013028.2105011-3-tj@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: vfrOLpjNp8TCUY-t1_9lyEycX-PVwuoJ9lMQ7g9x5Ts_1797255403
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Queue-Id: 2BE814000E
X-Stat-Signature: jf3kibq4gjz89myaxyrjdj1sjftizt9b
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797255410-222042
X-HE-Meta: U2FsdGVkX1962WbcJ44guXoyOnZkD3Q0gEoGiQ1pnBUtWC+Fz4m6XhK4kafllmYr6JgMX8CSmmB/J2+Q7E0dtvrv+lyOSGf4+f1cIphkitZ/rYjpemx5VonQp4RrNEg7FKFeU6l9jAeatq00NLfc3R2Qgdv1oR8CaSUg5IHRh+IfipiB1Gl3p7KoaqLqRzmlI7eA/fdGrrLe25jmCEbo0JH8iPohBDDKtlsmsOO8iF+y56kJl+rm/yKMaHKCKEwSqZxP+LkMR93WXWhr7uyJyDcJFhGXziUff6PemSnvNM0LURfdN+MvcJyft0pT8HIBQufVu5X+WAeuGmUG9Iw4MAz9UNJpd5MmITUPF+GL6mvdtapde/zLPn4W5Sstk1gogzJ88hBZyl6uKiPQqZpNL02i6g8XEG9og5UOHuSad9kGImPl2PUgjuSJqiUq1txjek+1WOw8K4ixGHShJP5PseXHdKy1ukc+zDI7+Iee0TDVlhZ5q26m1GEOWm6qHcmG/+BoCMbUxjaR1q/gCN3ORYKIjROyU7eCI06/gDDtaHvgaELhR2ZMc0VZFwVTxLkaOU2niaC2avJJZNehbjkF6ijabEsOZeE0P7LSCUgBwfW8JL4/iffJvx6WLCzialz+8HnsEK2T5FrAD3JutWr8WqlNpNX51riRxD7EpuUfkni8XK4D6ayN6UucbYLG8E40sA4dqomIutxMpvAWCydcoXyk8yfVkUqWQ4RnI9FK2boIxlWB2XXtWVIrv5dn1Bxl5wNP7y0P78FWQ6hurZoJ6ZlbTnYXWTs8wDquFw5f2WNcvW73zSqefbC/seysn7XKdW0RB+yP+WMWsCreYXvXvqqWTWRfLQSDXKjKqE0p1DDP4bPUg+b2zz3ET5WDvZfC3LvGUuChXXxTjHPKUXPj4C5rUrROpV8QbciyYRxBPY0wyOi2TzWSJ55E55dglCGYh6i3XFtGurJvjLkLRdn
 h20JVDGg
 BuSUqH7fstLid/c6p4R8sc7IJ/ykynpk2kllk5R7AafIDzM7Ymu54QB2k4QFEfxh5nOtqDCCCXTnaduAHg49eu+h7KCjaYSPsVKqPBqrkjm1VB3ps7wLVsJHxw8jkALmuPjb/WUN+HhHkB7xpefC2pNBrT3v1URfhhl269ZyI2dqOtX46hnda8c60/uJnm4Kam/U1S5mY7IdcTNFWXqt1p9wIuOwqFMbJWR45y1KUcd6mC2NPXhHj7UeEFeOoI9mK5/VEV57A9rIGRF/r7ujBT+TIboISdcLYoRT5JBa1ug/SVPWNPcMgl+TPmBd9tiGH9BHT1cVyQXzrXLEr8AndEG45ukikrkhQ/c+ihZu3k9Wr/P1BVQvZ/9JBDmXokmIwz/rMIpWzhWSe+LQXxcUKk8Q+EYjVg3FwoLHrEXPPo4RHH4tN5FEyxmtgzMGqRLNFsH4F6wJ6l6cnweMNHZa5o6JUXZuqTnyR4QtoiiPwNjR7GF4qmyzVC6lX6jFfAYTwzJXr/n/ordgZ8p/13iNfmkuoAKBINEPARrJ3Z1Ny6ZLtGYvTeGFmF+8GAwGA82JjlOONiDu37gbDb3Iy34ctYZIQZza6ihYlSEtJLfgW8QdTi+V9dkaBAl6UHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11, Tejun Heo wrote:
>
> +static inline void cgroup_signal_fork(struct signal_struct *sig)
> +{
> +	RCU_INIT_POINTER(sig->css_set, &init_css_set);
> +	INIT_LIST_HEAD(&sig->cset_node);
> +}

...

> @@ -6756,6 +6792,7 @@ int __init cgroup_init_early(void)
>  	cgrp_dfl_root.cgrp.self.flags |= CSS_NO_REF;
>
>  	RCU_INIT_POINTER(init_task.cgroups, &init_css_set);
> +	cgroup_signal_fork(init_task.signal);

...

> @@ -1791,6 +1792,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
>  #ifdef CONFIG_CGROUPS
>  	init_rwsem(&sig->cgroup_threadgroup_rwsem);
>  #endif
> +	cgroup_signal_fork(sig);

it seems that cgroup_signal_fork() can absorb init_rwsem() above,
and we can remove

	#ifdef CONFIG_CGROUPS
		.cgroup_threadgroup_rwsem       = __RWSEM_INITIALIZER(init_signals.cgroup_threadgroup_rwsem),
	#endif

from "struct signal_struct init_signals".

Oleg.


