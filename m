Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31234606A338
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdA9153M
Received: by kanga.kvack.org (Postfix)
	id 582AC6B05B1; Mon, 14 Dec 2026 08:06:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55A236B05B2; Mon, 14 Dec 2026 08:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 46EEA6B05B3; Mon, 14 Dec 2026 08:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 288CF6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:06:09 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 92F001C3ADB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:06:08 +0000 (UTC)
X-FDA: 85542611616.14.6A66698
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5B4A614001B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:06:06 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LdA9153M;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797253566;
	b=ph/4mp158FqUit2xerzjhUUQyM1n/CTxIP2zFkpAkRZM6F8Q8dDcKB9qJxd19sExIlTBkz
	QthWFVs2iGwQf9hIniznpv3L0GSegsuip26s7YhCvCjQ6S+kmKXXNiW4w+pgN+Tqfmd6Id
	expnj4o6AFwT4V4uOPDSmHEDz0xZoyg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797253566;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+KhKsgKRLjvqHqsEEQ1att8fNLgdStabWZYUGuiiLLM=;
	b=qZMx9CuMWRoWuH76VADw79wDMdHh4+ZQToVdFj5BWZcdSo4Pt5FS1NDgQOtGj144cMyhpd
	vqgCXCYe3xsMeCMzSKAhgNrHi3uHiysycqWdTekwp/xYAcxutDi0QQQV6XezLI4bfhsXGK
	0GqtXHynGMSgBm7UTl5r4+uxRx7xjTs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=LdA9153M;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797253565;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+KhKsgKRLjvqHqsEEQ1att8fNLgdStabWZYUGuiiLLM=;
	b=LdA9153MCOmL1RM1pZV2n6eInrKTdcXoliXf0k4sMEPyf2k2+1ETc5U3C9tRzbt/5uAwOC
	SkSfzzkoOoRLTch/sgFi5YGtEo8/ZGDQnqCGxL7rBznFo/W8Ha2PdSwmACVu2FryL5xjR6
	hn3u6TRx20DBEmXONm8NRvYuTqNBBRQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-132-YDLs5WVRNaqxM1OCYRuMCg-1; Mon,
 14 Dec 2026 13:06:01 +0000
X-MC-Unique: YDLs5WVRNaqxM1OCYRuMCg-1
X-Mimecast-MFC-AGG-ID: YDLs5WVRNaqxM1OCYRuMCg_1797253560
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4D798195608F;
	Mon, 14 Dec 2026 13:05:59 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 479B830002D3;
	Mon, 14 Dec 2026 13:05:55 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 14 Dec 2026 14:05:58 +0100 (CET)
Date: Mon, 14 Dec 2026 14:05:54 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ax_psgvWUO5g8MqB@redhat.com>
References: <20261212013028.2105011-1-tj@kernel.org>
 <20261212013028.2105011-2-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261212013028.2105011-2-tj@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: qpTklKG8Vf67pVZh2yb127pc6Hbr3vuglRmTEnRdbx0_1797253560
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: 7kqtxgc7w5fkmagrqujokiowkynjbabi
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5B4A614001B
X-HE-Tag: 1797253566-518779
X-HE-Meta: U2FsdGVkX1+m+knwfwtvighrk9KUPgZrl5tbtNB/UDNgd4s118/eJ2y7X39qwrNVir+Sju/6Ail8HxCMRvbkUf6j1KPl861WkJQVhShk8wn/JreGb8X6hF1VDe1r5CmwlBDwJ13Br/8fdt7NFPuADDVo6KF9xkekt+n2nQ+j0He1SRhQgDoCXkwLWslSEthTT7cSsB78SJoYG5N6Zcpr+Y4i8Tl65GI1gOjZZIiQ5mRghcXyb0mE4982hI38olGedGdz65yXUVh509ygJxvGqvLUFh6G+qQY0/n2IUcuXRwQQ5w/UT8rFcxzwoIPRzAg5bTXs/LGnxFniX5hMUOQEySp1fQ07Q5yNsqkgDe+m28o+CCz2cgGYDj5ZMA2MUzEt7gOwjJ1+xc23FSt3RyskVgl26Yxeul5f31oa0YwCHdCWxamkvuhLRSN69CNAvOs5Zwyc2UaDnp+N4ZwhD0dIqSUoD+wff1eJp9ahwviEc8fAD3vymdY5LYfiFCCoElIt6z5ClxlKU7YSmh5sILP8UVzdH2DrBla3dDxTJuL4QwdBxBAYW0OUjA3TqV4pnzUE8AyWvFCfla4JkfUs2aCZ6lauKreyIXkB4ElIPoxmHkdmQdg2SRqvp2aoXGEg13aIy9tFZFqRpQAvHYIQDKElw/N9KDSMTAfVikH+CuCJX2L05B66bwC33om4Jhu6io+acN5mhOCdM4KOtwv89xjpXpVCfnIXeVRA+Zk1fbZAwySfj14VBHJMlk6BAOgWVxyyP4+nfOxx+6WEfqA/J0GzKpdLwBIfh6ZTmOkpJQoSyIHKWjL7wi2asVS3irQdQT94zZvgL/RmCNPyJIAFzWOpGxUGS+9jWDR4qX9B7QckfVPYHxe0lpt2ecRwnG5mtShr5h1ObZjhdqj3cQXnbIWwCyHgtu7EDFRrTFU4S5FZEW8AE0kuw0thU6MI4JziutqbXYtRP+rtrLiMZu0CBR
 pTEmv+EC
 T+Wlu3sFziDesclyursKPIV+Y3gdFWGR3NJPHC04MTCAE79+/RioZ/SYrOP+cDtlvNZhxp13oYuFW0/c2RDErA0tr0lMjIuYehetVV+PTQD1fme5X0DnJNezQSS5endnj1Vm3YAQQIwCZ47VmK+ggUp94VUDSas3I5BfOxY7d0ITHEXvJLiouj0NvVPwatYWOJcFeCnbFpf6sTT6AoeUZ7cFtJVhsXIakvLUMivjc3L0hdoOX/f2N+yYlTRM712zqNgjPqkLTQMQbPV9BpquNb76vHGJXfYIJ3RFo1AQgvmr76I0hByOapsRzeyDsh84oa4LNaSauKb84ic4o0+VVYxTbqgr+hLraKFqxk0liGb5tfMwdcotTvg6nzNlkaUqyrENyx6Tn/EF0d4TtmRDOSqWiJ90/D1IzHRdEMdxAQAP1cyZnKnZ73YCSGSqeRqwbG5COmprSDeYDqU0FAlDf2Emyng8/8NanHP8sMStBr9uUArFj2ODzvr+YHifg129sUvXXg8JwWzhGmducdlE0hHCOe4EP1qDIqpVBgBGwtkWbpY9eYBkTewT7PB3AfH8O772jxQBLM7Pl+OWbE2kNJLxD5arC67ZqYpSndJuCjrJWeTTxucL6aLDGEn8LvDr15ho9rCX8SqDQ8SpKvmar3937gtr7RZaVpKObnoKSytsYfvU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11, Tejun Heo wrote:
>
> signal_struct is shared by all threads of a process and lasts as long as the
> thread group does, but nothing uses it to refer to a process. Only the tasks
> of the thread group hold references on it, put_signal_struct() is static to
> fork.c, and there is no way to get from one to the leader.
>
> cgroup is going to track which cgroup a process is in through its
> signal_struct and walk the processes of a cgroup through them. Prepare for
> it by adding the helpers it needs.
>
> - get_signal_struct() and put_signal_struct(), now available outside fork.c,
>   to pin the signal_struct a walk is at.
>
> - signal_get_leader() for the leader with a reference, or NULL if it was
>   reaped.
>
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Cc: Oleg Nesterov <oleg@redhat.com>

Tejun, this is the only patch in this series I can understand ;)
And it looks obviously fine to me.

Acked-by: Oleg Nesterov <oleg@redhat.com>


> +static inline struct task_struct *signal_get_leader(struct signal_struct *sig)
> +{
> +	struct task_struct *leader;
> +
> +	guard(rcu)();
> +	leader = pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
> +	if (leader)
> +		get_task_struct(leader);
> +	return leader;

Or simply

	return get_pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);

Oleg.


