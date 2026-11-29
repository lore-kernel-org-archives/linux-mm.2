Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B4DC606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 06:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXMq1fgf
Received: by kanga.kvack.org (Postfix)
	id 3D2FD6B05B2; Sun, 29 Nov 2026 01:08:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 382D96B05B3; Sun, 29 Nov 2026 01:08:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24AF56B05B4; Sun, 29 Nov 2026 01:08:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 003226B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:08:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 74A521401D3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:08:36 +0000 (UTC)
X-FDA: 85487127432.21.ABFA859
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	by imf25.hostedemail.com (Postfix) with ESMTP id 79D12A0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:08:34 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sXMq1fgf;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795932514;
	b=PxWgtij4TePv1gT4M7n3IE+PggTdBrkRYigKFlITe+3+YbVAs7TJaqgrRAG2ctsbfcEGX+
	KF/YtduYEvPr7+HeV1DNcP+gD4K4s2SOA1pCN5RezP9flKe3ZZom64rH9cNZrq4KSh5hGt
	s5rBKgUiXZZFsKvsNv2JErt1oXkx6Xo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795932514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
	b=jcZ7AiM1uK0QechC2iyIbMKwoY8GoYbT842kxu/tNyBDT6Uwc8lWImm0QDoAwHNFLqNRSz
	Il1t2Ljxy2Nv6wr/Co928Fft/0sUqc3skz5ddNvTlovT/rob28yK8XbuOPNgBy6RUHAdgh
	+Hd4VXkvdemvsV0w7CABn5aFR5kC9/U=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sXMq1fgf;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-861b66a5ac3so1259094a34.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:08:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795932513; cv=none;
        d=google.com; s=arc-20260327;
        b=ibMk85C2vKQefp5U1pSBRXN5fe6amGpxmvhdZokWdW2JJqiLtfDTa2SzMGsZ6dqAkU
         kxFCQhOziJwccjYg3nTeGDfGAAKyYsFaR3MVoxToCoyEu5cg1/5cypA7g0jUXuee8l+C
         hTqqekvJjXQ9lKMMQ/teqB4JUTB9cupq9rdapi/wobgHz9kCnvCujUPJ8TfGr6bu9JTs
         VuFDClF7J+gSJPhN0jlZ2IeKMStD42HJR1PZIxenOETrEstHV/qhDwqE6oqRhw3to3AN
         WkjltsgdP36pxBpNEIdbJD9hjWvo+7kl1FomdN2C6QVHKfSWNqLZQjF5ZOVOVgXz/Oi4
         /L5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
        fh=mbiz3FRjzbF8xeyOHC4OxL1I1WdxCi+0/uVzN3/ucvc=;
        b=cZ/0lPgT3fojtHfvqqw2l18uV5JnJkF1hIYcCTosXLk9SNqwVaLywzXo3iyp8jtX+5
         fHXA53Qu9UzmoUCjswYFz/Kspnwu80hNyfcLm0C4dRHfPYQCQCSPZWWWxbqZstdXexrV
         vzRtkka9Z1KICD+HViIR3w57+9Yvl1I74IF+k2aqPJ/RGuZzt+pAYfo6qBBkizm8tAI2
         eKqrDjgF1af5JRcUdxN0KVyrEotgFH6DpWfXU3vG9c09edHBh/jebD9M2hyMyZqSYXyn
         U7ZrgXokNwfqj80a+CqFEGfJmvtBoB2ZoAmDvB4w2CsfJyqOvrYQMzr1J+79fszEprjA
         2eNg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932513; x=1796537313; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
        b=sXMq1fgfHgPhdBygMRad2LQ5U/1jqKzWmaZOy23G7iftSlWgmqWXimACgwzf3HIBfx
         EO4uHewLuv5s5yQ2PHwCs1ycu9DDSa9uwTv68pG0FFfnaxycONoyunZ7dDU3ALVlupno
         TnjHXyph1qMAoubfxZcRrT+HLSRxQOo+T/PhRWrH65gfzwOy9pXFMZ3jHIW7NsSdLBeI
         jOAnHacJkkVt3Iwx8fiuFdUi3BtQlIutjoD03LM8It4SeNwWH4RIlOTLec3BLndqJVKJ
         3xNfM+sWMI+Bc6H6EZ7Iml6fi8TKxdZ8AdY2zWTef9bHoz7H08iXkqHZ9+lYKiIqAVj9
         uocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932513; x=1796537313;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FMSGRQh/MHfZKoCkFZQznb9H3LD6wNh3hSZnNSJyyCE=;
        b=tNDdAUfNzyDMP8u/u2qz1t/l0SIJNv3Odnmp6/XBxX/iLvjcMS92A4aPi3AMWA1j8A
         PxT3E+L/yvlSWmM9JYsjFMq5vSKshgRrvTJW8BFaCrLAYqLV1s6MrpQXp2yp0cBjFMKq
         eYtZ0jmEBTA0ODpXVlHX+Y0p2MkQ3qs0FfdNGkmz503mGZ7K+gQ8gik0CotwUrl7aRH8
         ZIpAUFZYQ6FczHU5w0iH7gs1tGt/X6MiU6gwol6ZqZS7CQttJ0v3WXCOd8u9fLNJBf3i
         J1+FReun7+hce0S6B4atRvt5DAs00p3xcMFzHYossnmyM11yU0qoa70/XO1IK3KHNK4c
         jmaQ==
X-Forwarded-Encrypted: i=1; AL+hErF38snIo8/QT37on1x0D7hqnU3lxI3DWRq83bl1IpBxrvLi1D1U7aWQrjyAknaeiZeBzkepnRwViA==@kvack.org
X-Gm-Message-State: APuU4Z+DhsA53pgPRizO1dfMU3GUuU4l67umk0SjJit2aKKuuIhCTZC9
	DPTcSeREDj8TVhgWVQOVY8kobN5FsV98ddIzyL4pGhAIzE0LPaoq7PN0Y5JHYpd0p1zYEQS17ww
	7f0pby3wqheC1ApukglP7+HNexiG7+ZLD9Y3ccFdxhgsc
X-Gm-Gg: AZFdTZffTYaal/AMLtiLEXlT8aL8POQTI1q9fGlUwxuuTORSEVM3lSquH9NRJ2VJRQQ
	yLlBRcwjICuBCNGzzW7dNkICKbl++ysKEpcQo8hi9FKmgsex7cb+V/LEeGc9E3HGzOuCSrIweK9
	W7QqAmPpK5Nd+RM7C0WBuDh5PDkdYSgB3yKw5J7I28boXZB+Z82+prG7Yt827f7F6bCpNB8rQXM
	hjZNFfFE+maB/H9sH+mka+makv/+8VksU8pNxRIv1z4ObhSojHZSrEQ6GhqI9jWk7Troutxlbyb
	16ZKV+RT7x50qQRXCX1705zEjpL0ZceSQx/CiupR4m5etxNwsdX3nrgN0/IKiOYke28GY2zEoud
	mgY1UmDSNBbKQpwyFjYq7hbLSgrS8j6GeX3NPQoXC5JqGej3X4n94Tc2yPPaZSWLCwjRHvtR9mE
	vSyiPM7BfK72psaTueXxEl+/IW3Qac4to=
X-Received: by 2002:a05:6808:190a:b0:573:5cd9:3111 with SMTP id
 5614622812f47-57a06b1eb3cmr30543792b6e.9.1795932513216; Sat, 28 Nov 2026
 22:08:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <91ff543c-613a-4416-9f34-c9efbfc40bd0@linux.dev> <20261129021912.158977-1-sj@kernel.org>
In-Reply-To: <20261129021912.158977-1-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 29 Nov 2026 17:08:21 +1100
X-Gm-Features: Aa3M54rQrlsp4AwiXxQ_DCNdn5sO9hUwC-669cQUy0q-tN9qy663YCzdyjNEU-s
Message-ID: <CANOyQmGqdxUNgPQ7reEZ7DCVRGnJP9MtVp0RKacpsKS92hKfhw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name
 type and array
To: SJ Park <sj@kernel.org>
Cc: Enze Li <enze.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
	linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 79D12A0009
X-Stat-Signature: 7311cdd8nt46smytxf6zz64a55g676aq
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795932514-118175
X-HE-Meta: U2FsdGVkX187vOTngtWxqVUhayEdYDVC8e6J7hsoX3oVDKfn4bfUd+GSLwrT4PgfW6FkldWt9o2yZr3/cIMIOS/0HsULSXHbeLl+3Kugc2cZ3mp7x9yFzkcquTBAV8HdqDTx9V8UHQTNBsqoaAjtBGzA/YhF52S5BfJmZmzXh1XaM2l9ecs38rAdk60iWCPsHMCvqs29RtdTH2xiQ3pA+fyn8lHZSiu24AdTU0JAY65MAaexINl5ZluvcqNTJXQthLakHVhqa587obtznSWsm3AShNVRJxwmbQNw09VqP/J3MI30EJ2HAQk3bcq5wrkQsxNK+chobjFGXMpESiw38jLG3wDAwJyUPyVOpHiuNR2zpphnsVxA94YKk5NwGXb9HgRBKjN6hLHjSTv1ai43iH+YS1p8+50Kf3R4bwQXWKEsmBveNS0xvYztpDiwXiZAXb5uUCIG+AMx7096q2+ykVRLZMU2UzqvVw9mHOTQ+9Ygaf6d5xRCLRbRwr4IVSoEQQaMopbxZwInMv6sQSLm+p97RSGYVrFlMdwqjAnyz5mluC3KH55Z65auSqrgY7OA8hV9n5kUpv7Pyzmfb3ZCfVNqcEhK3CK7EPisRPn/AsIH9Bz3l762b4RqlKuTcsQEJq5pxZjEPxuPYkjll1odUMWWp11Jn/CEdIU87K8wZw5O81+gUKtdd+/7r4EtYD019hsBiuWq5Bf1PsOwO8QMZyXemJdp/eFhRbqAU0rdRb97c9AfzVeFPBxh8RAo9xzAZvyg5DLPT8u4YYOgK6I7pdxvFk3hUP9+Hw7F6TRCtZHDIRZeg60hbr/spKHvWsGjUN5NknsUw4Jj6A3UsgJrl8nSpqVRniPx1ulQTlpwQaxGIExrAMFZDTaF5zfk++djOOcMk9IlPzNd6qLa+sCGMlMHyhgs3Xi0NgA09O38fzjqOlUnPkFZl2FLHJYD+1o6UNgZXFVykso3dHWrrNf
 9whGNPXn
 pr5opWeZNaEkG6ejX3tGnl2hMVKJHXDv6ZNeIasAc5rqaNBBSNm2ZS8tx5kF9BZjpWw47d3fu7DvjKE4XrDQeAbsBD9NqQ3Q8rwANMmvr7Re+VSVMogdLgG6OEprT5xqcwvYi6XUvONQ+Shyi3C4RY2Y9jV1wdUQwbgokC5i+We/NHYnOFu+M7O0Cv3KOotjzdLzesd5witUxUkjWG7NpJuLIOlaLFex4Hlvqw7r2H8cnX3VmhArvYFGlDIWhLLsoqIzuUXhyx/VTB3Sb/2CBjquLwL1mhj+S/zti/vB/2yEZXEXYfywWOKhGvHiK5/2z7jV71Vt1L9p2mKhUd0iGwIGyfCSF9VBbuFxDzrepiakKKPne3zbsKz5EF2dRWfyXJWp0BTBrJhvv+xWK2vca5hbxLmlJBVjFeXkID7DgJnt4VJbBht3bk+5/mVkvfpn3qYA3p2gBKF/yBwu34iEj2zPG/K0MEprmVwZL3rcfj4zVkXQHhKpRoUnMmRKRJCU6/DkgkM7HLMsjNUVjzouekiV/SDgkIVVE/xdrsyf0nJke81fKpxw3iMGi6xgVCvD/jgqlFT9HZ1+AXlWQI+KV/iuWyGkSclTYCOKghLioLhG4YeXbazrdkP76j7AlIv5gYlfjw+/NWn21ODlrzaDzQluKZPBMof1Xvv3f3dxb346w+nK80B9571f+o8TJ21g54GVtWsKvRlFJBDEY3+H1X+QhHpliflBLusPaI6AqohlEQh5BPyuk0mBxfln2lquhhuMgsaC7lcXwDGVOVxPDyejgQqDUZBgCcgAj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

LGTM :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

