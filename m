Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53CA9606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EM/RsZUG
Received: by kanga.kvack.org (Postfix)
	id 64A786B00EF; Sun,  6 Dec 2026 09:40:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FAFF6B05B1; Sun,  6 Dec 2026 09:40:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E8F46B05B2; Sun,  6 Dec 2026 09:40:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 23C866B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:40:20 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 92A1AC07AE
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:40:19 +0000 (UTC)
X-FDA: 85513818558.14.69DA224
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5E11D1C000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:40:17 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="EM/RsZUG";
	spf=pass (imf18.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796568017;
	b=tpCgsus7pK7d1gXAtGHXxw5EBWKqgwIo9Dkxh5k/HCvXY5TuBcut9iittjKTtH/ExgiH1a
	OjXmN8evQMcUYmjg/nPQirfjp4qOeBP29fDI2RKI7h5r453Pd4eEdcOzvjBy+Kvr6RXkDz
	++J415LBkt2y+7DaIe4u61JsFnUgDjk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796568017;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7+MoBgrlmdRO2e8v4aHkGsWu67Bc0ZVybep14OcXuCY=;
	b=jpkjVsMvpEY2GHKNKvxZ9ZZJvUvprJjQMdMdecftugK6u4C/33KODPvy1XmU/jqhEQOkWC
	gHgp9cdRnxuUUYZZTjoSmWiu2Jv/lgHCA6vRD0nurJ59C1QqA+3k3hwCqDtnNqazX4K6GU
	O0XC9j2iSTlUM5DQviQeel5kVPvcpaI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="EM/RsZUG";
	spf=pass (imf18.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796568016;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7+MoBgrlmdRO2e8v4aHkGsWu67Bc0ZVybep14OcXuCY=;
	b=EM/RsZUG00ja7dmNHtMOLQUj9AQKRdwGG5GmJpuP8QYQK+vjaKKtZKn4wT4VlzlF5nn7db
	hw2IzrV4ssIw3xiqzgMdU4sUkotoZWIX3/8NZFj0UZPikkRugun8HF30jt18Ls8luI9BtW
	KEYc+M2zC2PzpSU+5AjxuQIn8RAiVJA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-587-aN5oaIEmMUOkBp8csXiYtw-1; Sun,
 6 Dec 2026 14:40:11 +0000
X-MC-Unique: aN5oaIEmMUOkBp8csXiYtw-1
X-Mimecast-MFC-AGG-ID: aN5oaIEmMUOkBp8csXiYtw_1796568007
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E701F1955D8C;
	Sun,  6 Dec 2026 14:40:05 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 735E11955F1E;
	Sun,  6 Dec 2026 14:39:57 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 15:40:05 +0100 (CET)
Date: Sun, 6 Dec 2026 15:39:56 +0100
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
Message-ID: <axVzvMlqygT2xz5V@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org>
 <axQsx5oQQZVvd39o@redhat.com>
 <axVANhbORkGcrITl@redhat.com>
 <1796557165.1.218.0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <1796557165.1.218.0@kernel.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: XCpubeWbuOh_w3KXr7shdMWUXEKLIbnHsU5hwCK8XaU_1796568007
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: 1xch9r1hsr9fjaacafzfbfro43ds3b79
X-Rspam-User:
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5E11D1C000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796568017-140443
X-HE-Meta: U2FsdGVkX194AfdMvQOrs6Bsvf3RDKHDgdm00N17Obkal7+efbjuxC+PCul/4g5NQMgTHMZ/5G0UWuVL4r0Pz6hIpJ2Osz+Nrpi4IKKdKEdZW1ESl54pzZvVsRUqfMnBRmYXrPPAXdvmCJO3YhJze9cv12khulhvfIsTZtDQc7odVjx6JcWlmGA1Qj4VUO9pQo9gwP0wIyHwry+cTFjMi7iljyXqtQUB/NovOi3JBTt2BHaZEYivh8CALruRVUBoHvTjR3gfALRGHc9+Y+wyRMqBcsqfYwxdIspin9OvOU86x4wHCoAwnm7ha+CBmqH+OGf5+2FNfQXd+b6Psnk4Nf/nYKnObdlqkRPA4X/pD9bHnXznju4CeyVE7detVcPh8l6zMO8slPlHsZTWhHHXjZV2ZVMoXsP1SuwNIcBDXvLiXkKeh+xvvX9yZdbeyUZs4Fd/QktXZnpvABnO0IRX1NpcyNqSdSGuIzKZWUlJi7aW9lGWacGlW+N87p5zi4WumjpErQEUljT2n643byHg5zY9hdtHVxeNJ8jJqP9SiQvqIHKyl36sFG/crCl60Np9DA24ljMxQoXcGUbHhQKaRMORFNND2o2jffMSI6c3u0qVN569f0sZnRQ0Wt/a63bXYvNb824miM2lZ7lqs11y9fAwTM5hl9thcqzjuGp33Wjjipj61+aMPVja02zMp8Pn1HyqAt3ucj8FtnG3QpaebVDnggx71JT1J0ojAjE7ulrMQ9WeT4kPcW3+v9EXO89lB88PtEjFEU9wnphQ8eVjK6jpfZRCHNXvE8vQNP5T5oHi5EGILTLw2K3wXWjPIhRSO6acfJWD+f1j836h27/1R89uZKd9pMQlL4TuvT8qmjmL1HT0g9VM/v20SCjiu+TQZzonmUQKvawtgHwXFmdr3ldrByeYqsSCvfbxvVS121N809XXScC0SfS5F29U6xNxS+yWi7ue4R3gXcwuFLi
 JLh8ZDY0
 +9y1NN6N+4qMT6xsrvYH8pNs5m6NOPF/efh/gzS1rdTQJdTUsP9x4sJ51/I/u9xnZNU8azWGOMdc39fuFHg+cuu9aELvRbUXNVifTYXn/7hm1Q6bQLXOwrOyLE5oKpS0FZWvKvUp9xL9eFVmHwKgpeIfIzhJG0aUaYWUI7/C4xmYlMDt7ZoI4yYHxqZCTo+z7pRy2IyXmhk+f6Y9mceljtEvcqXznn2zM5XovEk0lnj8G4KUJusj/sEJU3VOp5DtsuSJS9Qro8DrTnUVf78C/xxajgxToc/Za5QakFQ6GjCuwLCjgqD2uBUnPTcRTO6O2wXMvn+UxeQNsVs/cqJI5pmWSyRYdwzODdCmQmDmm0tPekA3U+ygP7HDF8wtDWvrzul2tLdPq6Dr08qwFekS2jfIK5rQITYZO7iMXxUBndjO+qtahDXzaej3NKetfPvptkKIkVxJF5TThaQR2g7u6xqBJyRQhphVybpmqEtOIJvv0uC2qzoX7yuKzSbX+wElmNBpIqpqN7HU5etwcJqrBUq7ysJ7w6iKt3jduJtkPGFJOENfTPtwE00nU62TJJurl629i8NoWWu5ORlSzWu9PfQDNn2xG07H14noYyBpe2FED19pfscPr0mSeNOt9JHPmwQOwzkiJMrJqw5O1TjUdxtbojQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/06, Chris Mason wrote:
>
> On Sun, Dec 6, 2026, at 6:00 AM, Oleg Nesterov wrote:
> > OK, this won't work if somebody increments signal->sigcnt, but probably
> > __put_task_struct() can check tsk == tsk->signal->group_leader before
> > put_signal_struct(). Still not sure...
>
> The last put_signal_struct() frees the leader, so others can hold a sigcnt
> too.  The end of free_task() becomes:
>
> 	if (tsk != sig->group_leader)
> 		free_task_struct(tsk);
> 	put_signal_struct(sig);

Not sure...

> The catch is that BPF programs can still reach the leader in the meantime, so
> its ->cgroups, ->exec_state and ->bpf_storage can't be left stale any more.

Yes, this was my main concern...

Chris, I can't work today (can't even think) but I'll try to make/send another
just-for-discussion RFC. IMO, we also need to simplify the transition from
task->group_leader to signal->group_leader.

Oleg.


