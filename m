Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DC6F606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhC9456p
Received: by kanga.kvack.org (Postfix)
	id 1175B6B00EF; Tue, 15 Dec 2026 10:11:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C8626B05B1; Tue, 15 Dec 2026 10:11:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF95C6B05B2; Tue, 15 Dec 2026 10:11:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3A2CB6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:11:29 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A1C091C4717
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:11:27 +0000 (UTC)
X-FDA: 85546556214.29.5253A43
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	by imf29.hostedemail.com (Postfix) with ESMTP id B38F112001D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:11:25 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HhC9456p;
	spf=pass (imf29.hostedemail.com: domain of jinjooo0321@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=jinjooo0321@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797347485;
	b=LE0C5lpn6cUyDiXGijHGH/rVAj0VecjB/E0LJTH/5oVVM59tFgXFGWanZO0OfgKyierbAf
	zIncreoWfYO6d+2jmbN3cUT0O+IiXiGLtFGwxSTJIzP1MvgMUHXpERPOo3whaJ1tTpxUPr
	UtStnFDrm3YYnjTM9YwvI0v1OSRxf3U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797347485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
	b=WA2R8sAG2H9I11ctWhWb1jdzxvpFgODKDwzNL491kgsVNrQsVue0Rjp7GUYcgkGsj2hrfa
	/DVCz/8mXWaSRzIdNpyuXTjTYw8gTfDIiMlYAdBdvQVZleynW40Gs6mJkPxkRnCIMHN5s3
	MVc59yMuS4b3XexZChGSD4av0xLM1DQ=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HhC9456p;
	spf=pass (imf29.hostedemail.com: domain of jinjooo0321@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=jinjooo0321@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67990a45e02so908459d50.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347485; cv=none;
        d=google.com; s=arc-20260327;
        b=AvTBUaxXkid+aUXfQB/qoO4S7mihn4HNxJRmGexjNoTU7QqAgneNGfxld0KZomWonX
         ZirRR0YuaP5V+ROe8PykrNvUwZIDSQIjKGK9I1/PtxkbtIzMIf4qecMrRuV0S8rDiYv7
         wjoXx1vNUB0ggmEirsmjjZCIDGoQtDA4keyxERzXfdBu2PbSWQEd9GpFL/UtyIr5a2iS
         PaKtbUqpnN8INUSPnJMz5Co73F7GYKU3wEX7CxrDnBJt9S6y/OKGqiAQZ5OhxklrdwWH
         PcFxXf14n8fLGSaxwNfpvqO/W3IbjK1dq1Adlg4xg3p06dJRoWTGfCBIqnXhp9weAZhi
         hQfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        fh=uYlgjKRbAo1DFbgJRoKkwZU7DeDaTfbXXMbXxaGGdXg=;
        b=kTL8sriBm7UiKkj87VZL5DkRxtV8KMHZOMjtJDQm1VaM4NvjLCnzh2hiYvfG9AD0yM
         5A0a76Ake9+lFDnELUe4+WGm9eG270lsZ5bSkcsIuBNeWFCF5giUMm4gCX8pehUxbdSs
         3UdCeCunrjXjU1K1kSxjvydpnQ9WlFBi4pP+TT1dndg5Pc0kBTdzJlyG8IoieEITNSRY
         Kimr5zto02kz5jIKZaqhoj3QOiON/Q4MpKYfXFWIC0Q3l1sEP/57CPCZc6cMJzOAvCR3
         cHZKEMoAbfawKYPVtBLicdaMpdvEzw/Co7ctuUWyZ2/Ac7D2jlGlizys16Ml5VOmIj27
         SLrQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347485; x=1797952285; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=HhC9456pvhpDXU9ym/ikAYxYHl+S8CHPxHqvdcGGZrnHxn9BoxZbiK8TcpEnabdc4z
         MWfH3I82d9QZ892oGa7Ur1HwDznqun73cw9SFZr1MKBe7DUmgkveZOcSdiQRDdpJyfLV
         QHVOCYqOKi5jSj62G4aYQ+qw5Kffw6Ko9aWLWd5L4T17C4hu0Bc1WGzNor1vI2Qu06/J
         MnNm4xEmQz2xLWLHFqLJGx6PmngWKkztgbK7Mp9fI/+2jV2eP+Uozb0liz/AlZLAa0Bm
         kF3uyOmriP5niYM7dff67dMS1hrx/cn5ZoS5F7ZX2+Sx/sFgeH4QksYvjwtYA0thKiqm
         7L2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347485; x=1797952285;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=md6xm77kgZRLeqT5SbAORtCdVNBJp3IzJgjEP567uvVDWQGvjXNAtZ4ybZ5n6RhVpR
         FwiUtaXaVTs+szdW8yZLkhQczHJV7octINgJ84vU4bm1SplroTts3TnEsV3A9d2zbikq
         alyEGe5LK/etev1+kpnjRHX5KdnW6l7x5Z2tVw7VRuM1K3Bc+k/ypF14ZmidX499Q2BA
         ECpHvVjPjfYh/hi/m4iCnky+oN8AgJ2BAq6jHYbkNUfHhz3QjiPRa1yLh8HtUKjpkNqs
         ZMQJrQ402yjymZvjGUDggY+ru8POkw3qSfQ4LbTdLNdKqy6uemxCcr6w6q70ACCAqGs6
         UghA==
X-Forwarded-Encrypted: i=1; AL+hErFM6XVCUbAojCrVtbNJOUfxJPzWkMZlC1DhoIccBo1rgTHGTemishYmUtk/C7Ot5JDcIHPYmByjVg==@kvack.org
X-Gm-Message-State: AB4q+uGW7DLKmTVed1wllx1lxOjgKFWvhLAl234VOIVikpsxyi4ehOvs
	fkMfs2pdGumgo6s9lWNx4jtgNGXrc2z65poY8cXogomwuQIQ/bFfaDS8u5UHXjvvYCoa/Hit31p
	7Bls2klFbF9iYO0JTxi/+aLgbKPTJ6yo=
X-Gm-Gg: AZFdTZfPFuVNpXmZaiEwoUbBf7UdwujzxUOPrVX9nrvY4aj506aYd2krw0VqtrIR0rP
	aUS0xYNWDPpEsJvA+zFtHzX8Xv0W7rkkNqjjINSPZmK7fhZTzKhEye3C83U9HyVaX2Q+omfdGw3
	kY/tf8m0C27vFooiG76mDHaz2szmATjU+D75NZCKvJLDOLZiSacc7W82TQ3eFwExp2OEhV2DBFJ
	J/71v+2eDJqp1hy7cZEig6sKocfJavvZ2x8Vi8PM/4q7WWnAwVmI7WWwMqJTlYA7rMoCKmUNlpS
	Sbw2A5eKV8KXs5XUYSyNqsHCAvmxoQwmV9hrOtJ0WwKOM4WsTBSmKp1Pk04LU/8Jto0+57lb8uF
	RDAZ9Q+YLbtx6k7a+j81ddNFWW/mo58o4cw==
X-Received: by 2002:a05:690e:1202:b0:679:9e0b:dc48 with SMTP id
 956f58d0204a3-68093de3518mr1316741d50.102.1797347484511; Tue, 15 Dec 2026
 07:11:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 00:11:13 +0900
X-Gm-Features: Aa3M54qldcl-ta08nJnA46qCqWd9fqbAsMl9thY2oKiLtubBjLWN7sXN85PoXo0
Message-ID: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: georgi.djakov@oss.qualcomm.com
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
	peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
	linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
	gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
	ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
	apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
	brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
	baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
	pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B38F112001D
X-Stat-Signature: uojbogzcwus7jytxa9zf5kuschjtepto
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797347485-989413
X-HE-Meta: U2FsdGVkX18Nq3H5YCELWoTmqvsvwfQsgDl7AiL9BXuS4K8JRGliD+YhL8ZRKJiLtoLDX85UQh6GQFOhI6ov0pAq3M1ZRdsbNNsloKB4ezedPYDeTL+H/BYpQ32EbxRxY1WxL5mxYuoONFTtUo8MbTC1O8iElatiit4ETgnWBHtcH0URTC6sqZcWD1Nukw0nrWVnX0zy+YuvkaL18hXekg6lHS0UTix7fYOz014CnmuP0zu3iiOAipvGAvdqtBHCH3qJyfy3bdRmfg0qtT4t0MoFcQ3o4h0YWCV1LrSybO/0/W62Q/iu5n9dg/q4AwZvO/Q4FVxelDCqZcKBnBoQv+6Zrbr4YPtuh8D3p0Bt+AptG9GNNK/0P/VdxhE2TnMSlU3ECNmuH9m4Zy2m0eyc8ZXyNVzTTXSHs8+8SvoKZDtGJJnbMzEDCAdGboHfna8djUN29tY2vv3nA0vgydAa0WEq+2e8M6igRW87VvUhB0PjuC2JfJ/7B1VXh6+n0Z9IQH9Mhd8Xw8w2oSHBz9TsFP567L/n4pjQIVvGrLuoJYqcKawdO2iuspkl1CxJB6Dt7qilPcbGIGdKhmhy76qz4Gs0XvIMar8mowlT3zQk4TQITHhKSTbIFM8fxeRy0kmIt5iLnjH5JTaIGNwhUpIPKDQV6vWl/iPLqlGGOtD1x3OaSjNga9XJ0/jpuOnCvCGpVdnxiUQI4FKpCz6PWzcHzOVbEmVMPQULGKKVnnn8GQNfQBhywM31vkucZ8vE3KkQ7TPbmUfTm8wgMVWxf1BcaxK5yF+6E/C8Xi0GUp4OSpnd3ZSCbJkwdEMhQRYNoZkhKLGHyhR6DPApBAej3SlJaL+rw6onMLApIEKz5N2R4r9Z4oT3rtgkIqI08i8cKh4l5alxXyE+Sq8AZf1F12HqVcOT10KaIWRiqxuaftklXQlKYrhj/SwzUbc+CcW13QRppgraWSt9TQsxwh+aCQ5
 NER6cMw4
 HVMJCO42Ab0DJ5/CB+CPKH6qRbyvAHoVAT8FYGaqF5If6ynPjxh9BEuIaFpdkB68+pWjZ2plYLbv8bbLFgWP5JMzAPhvd6pVAJ8TPlGtY03oNVaSyGULQ3N8d8nUHEFmBgo+CfU8s9z+DR0jDNZ7HsSzFH51bUKzq9i4TZR4V1ofpdadXx7gObU9g0vVLDr5Rl5Gu69lD+7lVSau9NdQE2mS8Rpue+48F4wk6V7WWKAahKeKcVh/Q15Na0/qJe5Vj8+mpav/INuFrAGN3o17J8oqYF2RgYvWFgiXgKzTKJwj1TzgChN9OQLkQWbJyerZbjGvZtwrXNghStfTEINtGAGAFbQoza8NxV3+67vfJt/lsLj2zIdPZAFwcyKqOd5Az0ceaCC8z0f31hmGI2vAV/2lMFZZsaLgrQ2Ef/9sjjvEkjbDUf0as3VTJKKXudZQlpm6d3+tWb8EZXo6dYBRzOrE8y2G6bei79V1+WyvTMso4Ees6j+A/Vlr6I4tkyp/+8z8zlprQ6I9xUOTH3cWy8ikKuiJLnfqNNiE9XEFJHgjte7xYFhGMc7qIZmpdE60pBlBVi3tJloYshm3na13r3ddDlRoH+PuAe2xYqkjqB+xChxQ8HFpccX8teiQeHgouqdw8cnBWr/oHz2J2tKoW+kzxIIHpooue/RftyRt8zuGhXdyhvwVeK53GE3JIJsJTGGA4i+LHLOWxk/xpA11bcdgaIg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Georgi,

> Figure out if "ceiling" the right exposed semantic, or should it be an
> exact target that fails rather than falls back

I think an exact target would be more appropriate for the
ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
ZONE_NORMAL and the migration succeeds, we incur the cost of copying
the folio within the same zone. With an exact target, if allocation
in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Is there a DAMOS use case where falling back to a zone below
target_zone would be useful?

Thanks,
Jin Jo

