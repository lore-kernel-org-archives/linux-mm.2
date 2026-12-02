Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5426606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX0G2I8p
Received: by kanga.kvack.org (Postfix)
	id AD4986B05B1; Wed,  2 Dec 2026 17:41:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A85426B05B2; Wed,  2 Dec 2026 17:41:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 973EB6B05B3; Wed,  2 Dec 2026 17:41:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6E08C6B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:41:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E48E5404DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:41:09 +0000 (UTC)
X-FDA: 85500515058.17.8028269
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1751E140002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:41:07 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kX0G2I8p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796251268;
	b=0b4LbWhOdql8vscAlso3w+gd3X7c/knrhbvijxm0MHOjhGF4n/QTp3FUY00IUxx+gpEZM7
	yiz4Ul8sFjPbB4h8L0YRdKDxAPMGCGWloGR71C3Q3lPLzjDxRtuSDRcjLwmzdciEU97Gi7
	L/fBJ1noYDzDsJct4XbW32NZX2Sr1KA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796251268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CkcVMtiANg942z3PbwEiX+7qDChtmaa/BskDRRH2XX4=;
	b=8KmJ/W+oPxzUZRtgZQ4wJFpHOmeApZm1DzVBbhqWbvC40rz+8DcSArgJIHYsj/Z+ztk8UW
	RD98YJ9i+GYyL5OIEW4rD9HjkbVoSnkPEm1VRfiYCWq5ehqHlQ5wSKmDpzUkQGhWEkrckL
	vnqTqh409bhHDe3vBTBRdXpQLsqf2Is=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kX0G2I8p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A074620AB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:41:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433E91F0089A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251267;
	bh=CkcVMtiANg942z3PbwEiX+7qDChtmaa/BskDRRH2XX4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kX0G2I8pReRrZvLmSV6uoZ88o7Vm1a9U/m4D6CumMq/conZvVn/cTgCPXHkNNiyw4
	 8NHiegLnG2aDcCAExJrM2JydtH2Lb+3NCf1lXJeMYiNl7Xnm3Gu7Sia53K1Zylhf2i
	 Sdm4CHGCoI0uiPhSifW22xIpnZVQY/QOExtzJzpebCxfagbLI3JeTdOG6BmMeIYOB5
	 TfxeIBdpAc6bKJZsAppyVvKzrA4WKDBWbmIpWZeKyEMviTTBCVTWhtrB256UdwICd4
	 PhmzE2lPuJ9+k0M6jRlxh20tSOwqBcmfWx8qIMgYJ9tdmUG3fQ3ZSYUKb2I1k54KFN
	 gCrYMTBRDe9DQ==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f20c3aaa5so1110225885a.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 14:41:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGvIKHHrYBXkSj4qmUZR+W+waC0c5hF+EL+6ZZ3ZDQfJ7ZHIrLZXZq5gQAALXxZq0+CW7EzzcCrSA==@kvack.org
X-Gm-Message-State: APuU4Z8BGU3QdHhg+paNNKMTlFK8XtL3/pqT0CgbB3glXid/Ivh5s4qB
	NAYHzi7lyJX0kcEFrPbSy4G9O7/R0756jF+T9+luWWwDOjA4Z8gbO4eVbnLIUmNyMmivN2LXHOA
	o8NwEaVKKCr2i7Iup8lol7sQX03ULotI=
X-Received: by 2002:a05:620a:a995:10b0:949:f895:1845 with SMTP id
 af79cd13be357-949f895192emr3877632485a.74.1796251266701; Wed, 02 Dec 2026
 14:41:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202061720.284064-1-baoquan.he@linux.dev> <20261202061720.284064-2-baoquan.he@linux.dev>
 <CAGsJ_4wSsE0iEJOA5sN_K2F18cGDA4yKZwhYzm0dy4ae3j28qw@mail.gmail.com>
 <aw_aJ9wp4Nri-lzl@fedora> <20261202134936.066527d5f530eb43f91fdeb1@linux-foundation.org>
In-Reply-To: <20261202134936.066527d5f530eb43f91fdeb1@linux-foundation.org>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 06:40:55 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wxz5PUVVyNsbaArpPHc4mGgbTkbUedJySYt0zQsz2e7w@mail.gmail.com>
X-Gm-Features: Aa3M54pzu86jGK3AW8gMI0zaVP3wrKL68vw7IPQeqOE7J6Ln5vWNRpN2StOU2p0
Message-ID: <CAGsJ_4wxz5PUVVyNsbaArpPHc4mGgbTkbUedJySYt0zQsz2e7w@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm/mglru: use a common helper to check evictable type
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, kasong@tencent.com, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, baolin.wang@linux.alibaba.com, 
	hannes@cmpxchg.org, mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: a6kqx1qer1xkq8xuryaf7mwpba9udojo
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1751E140002
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796251267-461365
X-HE-Meta: U2FsdGVkX1+cdig+JVYsFPKIka8UDEKcgOGe/Bnp6cswLcSrGr40aweFPYJVGJ6m0PjGw2hhGdsXln5QJz/6f0oQkDqtK4KQc8c9huJ0dCa07lTqnS9k9DAg3ny/nQmUFewOglRiMbWzFC3O5r34Oj0VnaYDWR0+e7gRrCpRjaYmOg7GcDsCId3P2Mqb4PW2DUTPKaihAzSmLgmHiHsc7rYSqH61ExsxvNkYYt6lHkaNthn4t3zAwHRMOgo15+DtuXcvW4qUKCcFtYHs4CC87sAGl3M4ge4cHIesQSv96r98W5VSM0vrJn+L6DoO/4aEhbXxGvNws+EkNFCKiSjyCpC4hHFpJt1rbXG7OY9rUCasl4FWmtn8OA9J9V7OyblIdh4iXbVQvlAA4i/q5uN7RvadYZggLfIxjRFHdrT+CqcpQnOuxT0vX93dfibSJ/WJusk0F0s1+QhIWOiz7gRNAJRM6Gy1/dQ9hLrUdRu/piH91dzpaoTeInoko8M5HTj2MpJk6jKbkHW+tfgB43RwicrlsISPemAsombbBfybKcV3iHXsp7J0d9TA0XNw26wyyl5XrXUkcGSaPrdteITed4pitP+6WaGxX/VpHIg2aDbmERmGC7nBlD1ztuRnC9BlENVshgn+r2D6VfpZmDuciYGmYCGzXzvr4HiWgI5IRLqkdm1RLTbKV18L4JheaMDhFcKck8pwlmJvF2sKpGxXsknrQz3PGu35kvHm/faLJQeiZ7NqgItyDei5mGXKcNp6nJppEcbun/hinjo580HCDvjsDNQQh3qghXHzCnmPIhLu1DYRubWyFUYlLY9MlpI4cV0AWVpTQrLBRY8gRua4GpTrQd29bZNRh1elV+oo0jnF1IZj/sKSlJPCdvW1gRqzY2YL5AuFy5I0yZk7I396b0Twr2qp0Z2VjcWmHaGETbKOV1o+iUWmccEUmIUBX3OFolelDZEThzLDk2A+RWd
 CkBrxhDs
 qttwYqi9xibIDs5fT9bZIyT/ESIlviBaauVU3IYIudBJ3vAxg7O3qfCE50/W2LQzFuIIwiqnDJiLBH6MfONDoaEkuw7FRJxk/Wcpt9YbTq2nU5itTu2PtdX7R7oQ7/WuDM9W9FSyJALhK3NzY3KfVnuzZrX+F/LQnn/K7PHoKaU4ckUP+E0v0/PmvmexPNiIqmODoVL1DPW14Ub9UgxSNiCqSOvcVNWgxjkD0cs3Ca0XSUrcosiFaRRN1ZmJY6ey2FYoh8+DX9j6u91mICU3Ywnd034eXKWYEnmJ1l3HMHuEbktzQkWiG9Wh0DwT0GWTBrX80Cish9rPTwUZkM3j1naSzoOCYi2ghr8cGLr6A5HT8TH2G/hVgYa+Y+lPQ0G3dA6w8/tOj7kaIY57ztjQNPkhQDm9eNgdVwbk5yMNXQc7809HhAOqUESO8WDo8wf7nM69/zuFPxj8Xc30Fff3lyTQSHdDPaS0NNONWV+f994sid6W4KW63tY06uNf79phG6ErUtEdByt6Pe+MmJUK9Uixc1kMZEFQF+VYMEbscGHDCdM27h2WwGbhR7+SKHYzJfPEldxCWF7hSsEFRCESQjMkySQz2ECF13p4/hHrX1EdU4sY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:49=E2=80=AFAM Andrew Morton <akpm@linux-foundation=
.org> wrote:
>
> On Wed, 2 Dec 2026 16:43:19 +0800 Baoquan He <baoquan.he@linux.dev> wrote=
:
>
> > I will update it as you suggested.
>
> Whimper.  mm.git presently has 56 patches which mention mglru in their
> changelogs.  Can I ask that we defer new changes and focus on what we
> have now?

Sure. Thanks for all your hard work, Andrew. People have been
contributing to MGLRU with incredible enthusiasm lately.

Let's defer the other cleanups for now.

I guess revised versions of these two fixes [1, 2] could still go in,
as they are both very minor and entirely independent of the other
changes.

[1] https://lore.kernel.org/linux-mm/20261202135055.5703-1-hanchuanhua@xiao=
mi.com/
[2] https://lore.kernel.org/linux-mm/20261202121419.4026587-1-hanchuanhua@x=
iaomi.com/

Thanks,
Barry

