Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EE11606A337
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 15:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aFwcY9FH
Received: by kanga.kvack.org (Postfix)
	id 3B27D6B05B2; Sat,  5 Dec 2026 10:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 362A06B05B3; Sat,  5 Dec 2026 10:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2516D6B05B4; Sat,  5 Dec 2026 10:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9610E6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:30:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AF62F16065D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:30:07 +0000 (UTC)
X-FDA: 85510315254.23.8512192
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf03.hostedemail.com (Postfix) with ESMTP id 659FA2000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:30:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=aFwcY9FH;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf03.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796484605;
	b=IukX7E2MgW6bHSo5clsuSnMvCxHBbDYVwRYav/Zg1R1d4qbtN3qAsMTglmKZVzQfUfhP4I
	jKMO1WwHGfUoiH4Hp3ihPw5/UKkpGjbQA7+RaCcFHt7/sZ9MGK/t89Y803nAIK+GTSuuI0
	uHPr83vF8gWolrsxek0OVcgm1SK3PP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796484605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C+ByLzvzXnNP9s6O2UlRogMdnPfEu3xdBnzNyS5BVA4=;
	b=pJ92sbDAVrkT5Qofa9jVBN85ZkBrp97bl0oeXdWuDtVniOnilFYrtmNHXq3Y8Q5eTPlnHh
	3qs36s/qnkJ4/fve1oLUo0BPJkyngsGTGHxMkfzWcRZe6wQTJREaTfG8zbrTvzOTI/xBTa
	pk5xdVg+qtufENwuKwd/OojdZdzIPUQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=aFwcY9FH;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf03.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C+ByLzvzXnNP9s6O2UlRogMdnPfEu3xdBnzNyS5BVA4=;
	b=aFwcY9FHQc4SUe0OHxvaGqYAKw9/vTiKQeHKI/zo2FxDbkZvEfPAAvQd2nKyDP4XjUFtuV
	or7iZGL28DJ4FGcUBWTaY+fr5frfqp3dG5nx+1zNoMZejrYG1PfODQaE614+dwqbYf/WRq
	yVGUQP1bDIU8N/DBOLM/baEVB4kLa1g=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-55-RO1Nfjo4NhKnxz8bjBhCSQ-1; Sat,
 5 Dec 2026 15:29:59 +0000
X-MC-Unique: RO1Nfjo4NhKnxz8bjBhCSQ-1
X-Mimecast-MFC-AGG-ID: RO1Nfjo4NhKnxz8bjBhCSQ_1796484596
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 355C118002C3;
	Sat,  5 Dec 2026 15:29:55 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B3BE7180A85E;
	Sat,  5 Dec 2026 15:29:47 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:29:54 +0100 (CET)
Date: Sat, 5 Dec 2026 16:29:46 +0100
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
Subject: Re: [RFC PATCH v2 7/8] signal: add task_group_leader()
Message-ID: <axQt6sQ3uaT6nDsm@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-8-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261204233428.14861-8-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: e-yqsv57f8QtlL5BsPrdLyD6i18fmIj16REh4X433fo_1796484596
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 659FA2000E
X-Stat-Signature: 1i8t56gh7jjo4mz1imb5domht7o3sbkx
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796484605-303314
X-HE-Meta: U2FsdGVkX1+fqCTHrOxa9NnRqR2/WS26C0HKzKzGCy4s3axKmCztMzCiYVxOIOKC6AYbqknogxtfaN+sRO9I5RJtdSDCISbhACiDrKlVaOnQ60pqIeY/wqvX8vlwv8uChpqVv7/h2oLGfMeIv/XMfBMROc2uqIjYG0iCGG3cUwUcVY3045Q6isW3f8xYKnHRymq7CLgx1ezy9Rn0j/iHY43dQ1K2CJpdzflOSSYjPZPpciyCSPGtySsVkKChKI/vQhsQgJ3mxf1ziKUf7F1VXPLT11K/AATeIxO0s56pGfi8ufxm8zIJG3B47qhhObRg9YvnaNDxJ7uEK3F0lXCaz7VT160azbfl0Bl9zgrOf61tlqQXOHT+Lks0gX+/xW6FgYAPXlQ3GF7wOSfsO+c09512o4RW8vbPxPtt1p8RXtjPmw62gNlRrLrNythN8tREawLNY9vgkoTHqBjijq2dEfLm1blrgTYIDjxR3rT0MAJPWR/1Kpw9CJAt4ppL/HewRAaGFkdv2NjSW3tqlTFdwlA3dVUiha6lr4J1a4zTc1lznqJ/dlwEpecofy1YhKrVTA5DUy8xe3Ny23+9wFKsLo4UOM6rDllCkaVxFgBMx4vtTO72U6nsP6h2xNB/Lbc1bhJqVPRyQnUuJaQDtvjrITQPBO3mDeAlOmgKkb94JY5DXsu9q/JB/aYK5F5oNWUgRGXpcuegrCu+IjWiK89n0oMslFKKAildt8JKWrjBF1KR1+l/V35CEdMBP14yasdvj32IdmDew5OMKnmEiqXZATXfJoa8uRiTZGSgCKHqkMo0ZuLsgdS1cGxYKk+e2/zVpJz6foahL55KKHAoeE0KAZCDIMH/3BRajn9vc6ZlTyCtmzfnea+yDwxmfGTomZRHpePXc8KlXNck5mKCRrATDg0ZungHnZ7MQwbJYN24DlDbqYnT+dIFj1NIC6K1hUHdjISTVGoftHYwrFnVd6t
 IDQD4DrV
 0Z0ayYULMtuBFpTIlw7FTRZazWonHhYnSyx+8oU7BPm8YpDbD6J1WTg6K92Py61ZPy2LK+SgGFosrMnI3yFdrG/GgsOfHaiWjUh3EFuBVRLWycUGuKw3/71dw3FICK4/VnxbIp6gJCA/pMriFcid8QIQrah+OGfDwtSxyJe+JEhrNkClFGuf04tkjTrsXvY9/MCi0ThI9KflOAlBVRugeCPvgfSy+1c5e3nx18F7JwEDwiIG9Tn/s0s1Q6K4Mx/k0fKwBHdylgh0o8UZPaFqkBzwEKdlhyDv/Y2NDm/Q+2YpwwiFCfOcbpKPcOct35isDKiH97PdQOpeK6W3dGyFYbtpNj0AGZ6/s2xGXFpiarCAowQ9vtND+ObIEBEkFRMmtzH4VnY/wpbzm5iMHWiOVvyi6nP83ojq6mnaD8tH14bBHOm7dCwuTB1ISFqKCc4ppV8gukSIkZtimKBUh986UoT++LNMf2A16Ub9bwLMkEFOvsrgKOGswvS7vKJxNrso5yx1+ye9cXayC62bRhwe86CjMSFls88yJNUrIg+RvxCmfgTShTxPSUupg2S/afM9wKr2KXUT4tHTluIIyvOtY0NKvkyD0iHVDovuh44TEy5klXGkkeI75hLSuNu9iaqh+vpeZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05, Chris Mason wrote:
>
> +static inline struct task_struct *task_group_leader(const struct task_struct *p)
> +{
> +	RCU_LOCKDEP_WARN(p->signal != current->signal &&
> +			 !rcu_read_lock_any_held() &&
> +			 !lockdep_tasklist_lock_is_held(),
> +			 "another process's leader needs RCU or tasklist_lock");
> +
> +	return READ_ONCE(p->group_leader);

perhaps rcu_dereference_raw() makes more sense...

>  static inline struct task_struct *next_thread(struct task_struct *p)
>  {
> -	return __next_thread(p) ?: p->group_leader;
> +	return __next_thread(p) ?: task_group_leader(p);

Well. next_thread() should not use task_group_leader(). I'll send
the patch...

Oleg.


