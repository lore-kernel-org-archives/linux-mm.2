Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48C59606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CgF+lXA7
Received: by kanga.kvack.org (Postfix)
	id 67B296B05B2; Mon,  7 Dec 2026 00:14:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62B9B6B05B4; Mon,  7 Dec 2026 00:14:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51AE46B05B5; Mon,  7 Dec 2026 00:14:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2824E6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:14:07 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9EC04A7B15
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:14:06 +0000 (UTC)
X-FDA: 85516020492.14.3CB79E5
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id 01B2220007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:14:04 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CgF+lXA7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796620445;
	b=jzPBG+DVx6xsGl8Pbt+1vQRfzxRUbGsQa3LX8qNi02x6mJs6qxefeTrXbw05mwgbU8U9qR
	2kUCkr0XRaSinqRLBHvE4NVhMdNC/3EqEziSmLaAT/LaM3BS3TJUc2UjJYXavXL02bBVoX
	qree0hEuwrqT+tpBsDEaNaDQ9GXY7SI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796620445;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=1kmuoXoJJgiMQPkv17G067jEfMtCGhGv/elveKlgX8Y=;
	b=oKUnVRJQuHxV/0udqGZOAZKqSaBXjbA2uwP9U1KBVZSJb2GhjKIeQ9cE+GQzkoV+ZfUw5l
	JrnVvW6XbVVKciIKKCUWtSVN6Wq6C7zPCkHKyn7Z2v2HJeKwatwZB+MP5QVHtCyR3fxyaN
	veeO42/RugFE2L47uGLlbQtt3DzeNNs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CgF+lXA7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f146d5607aso60165ad.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 21:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796620444; x=1797225244; darn=kvack.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1kmuoXoJJgiMQPkv17G067jEfMtCGhGv/elveKlgX8Y=;
        b=CgF+lXA7BLQ6IIvMlXG6BiMOO68MVXCFPYSY/Ht9mJpw+zxcONRxLudmWnREYAEXVX
         F+ge3QTWL1IzS4jVI8b1rCSYHrSi+pu0AR35F8cezUW5O6pa8QWTlmmDQO7xUaSfTogh
         sL19UKjGY3FTsRSRxoIc3E/v5s8TwvT3TSMZPQB2X43YzaKBEeTtA3eA8vR1SAqp0oHK
         VVBtAJ8QJWlgdSx6oNo/huu9Zh6YNBtw6jFtvAgDw5DBRwoyiEd4/izer7yrRzky9be0
         aIEnVwsft03hu/21UPrV2HRgM+KPeRNcEEfx9G6RrA5MR/MK6mcwpqiYj/sQnc/ncucl
         g3Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620444; x=1797225244;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1kmuoXoJJgiMQPkv17G067jEfMtCGhGv/elveKlgX8Y=;
        b=FosjCfuE9vqq/VKd2LgCJbuFrdjeT6GEexJyqj3PywvbBWOjdj/6fEKFQUhQOf0+jx
         UNS/7EF5Pm61Gu9GFBndKpy8+/b14cIFGLnVN3UIwL63NlfNzyultQQyi4yG4DjrOiU1
         suhkUcM6FlztgEjxZG+4gXnKFwVf6VOeL6qREFSFaU1r+nXPz+pM/VVcp1dsFscsj6Y4
         OXqiBbeEgu6pR8ImmZt4FpYpaeYb9sZxGWdZcPihWU79+ajDYdE4Bj8ZXLg+ZsCr01a5
         LlKsEHzq4rVYIXWP4aV07vCpW6PpVfNV30JtrA9yC2mx2vPXC4YQ9u8xvEtr14bVkfLc
         Un0w==
X-Gm-Message-State: AB4q+uF2Ytkoi4JMbLSEYZ7zeVrFKfolfKhhnjHEBu+e7ggIu0BL87wl
	4TXjSKuBCgXwEd4lNH7ww8AvYrCVDm1Z28iuugr1YAZp0FOPGXRWaoCyMPLQ6kZ43w==
X-Gm-Gg: AZFdTZesYoWafkag8qPszAub6rwiBLmt6GJpDOq388A8CQSFxFJ/IW7CquatT306E4F
	31nENCCLUfrwuAZA/u9Y01R4O9dIe6GlqL06PaQ6ZsWK4kIpNUVS8pS7G8tkw04UvW4iUL82vNY
	kCPyFfTReuMHVF40ruzgs9yvp0CU77dW2Ka+qytAJDhk2+i9mx1FXiH70C36DHr7XXKxDMC1sFy
	hNz0MIqf76E0Q++hUXnw4OP1I5AVqFqvTTTVD2jl66RGPCd22dXvj366U6pgUErB272NyQ99arU
	5Gd2//wHMIPCGv259i3H7RkZWuzoLI9qQVC/R13tU6O4PEkACmR985I2J6oKqnAQ8WlW/iS4S0D
	NiqSRJ+YMmJQ1TuxAqCjX9qlFuXhlitmknedvCr6Hh8cIg9SgWs+IlsJyiPB8hZWwYPihGrqtfY
	T5C7M5wYLnMrK5Xab1CPI+Zcu0oLpkbv2ZhEAyx3mvYZgW7V8mAWGsjB7Jz5GGFzDKSYLhmfDQc
	YckFC8yMerEZPMFyN4fPn4RA1zyHFhsziOAFaiIgum5ZYABfHzs9rsXDmg3uHz/eWnI9vQwVW6K
	U051tfQqp9h2t4PnsvWx/HF5Eplm5N8sVvQEzH5YOVAjueV77xwVTU6FE+D9Of1q1zHSlY0WU0y
	hygwPwXECOZ7c7Mvk794FzcyXGhbpfQ73ETDLYflJYM0zZXEhuqJmAUK9UPUWqMAl1ui42zsKQD
	r7WV0H5EvJHPPCgKRRmc7gG3oP4ydNZY6Tpm5Xp/1/MUN64A==
X-Received: by 2002:a17:903:3c30:b0:2f1:b8a0:222d with SMTP id d9443c01a7336-2f1f4d45907mr2619295ad.25.1796620442957;
        Sun, 06 Dec 2026 21:14:02 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:4cac:eda8:148e:9928] ([2a00:79e0:2eb4:9:4cac:eda8:148e:9928])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm5114527b3a.21.2026.12.06.21.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:14:02 -0800 (PST)
Date: Sun, 6 Dec 2026 21:14:01 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Amit Shah <amit@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
    Aneesh Kumar <AneeshKumar.KizhakeVeetil@arm.com>, 
    Christoph Lameter <christoph@gentwo.org>, 
    Dave Hansen <dave.hansen@intel.com>, David Hildenbrand <david@kernel.org>, 
    Davidlohr Bueso <dave@stgolabs.net>, Harry Yoo <harry@kernel.org>, 
    Hugh Dickins <hughd@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
    John Hubbard <jhubbard@nvidia.com>, Jonathan Cameron <jic23@kernel.org>, 
    Joshua Hahn <joshua.hahnjy@gmail.com>, 
    Kirill Shutemov <k.shutemov@gmail.com>, 
    Matthew Wilcox <willy@infradead.org>, Mel Gorman <mel.gorman@gmail.com>, 
    Michal Hocko <mhocko@suse.com>, Mike Rapoport <mike.rapoport@gmail.com>, 
    Peter Xu <peterx@redhat.com>, Raghavendra K T <rkodsara@amd.com>, 
    "Rao, Bharata Bhasker" <bharata@amd.com>, Rik van Riel <riel@surriel.com>, 
    Roman Gushchin <roman.gushchin@linux.dev>, 
    Shakeel Butt <shakeel.butt@linux.dev>, Shivank Garg <shivankg@amd.com>, 
    Sterling Alexander <stalexan@redhat.com>, 
    Suren Baghdasaryan <surenb@google.com>, Tejun Heo <tj@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>, Yang Shi <shy828301@gmail.com>, 
    Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
    "Liam R. Howlett" <liam@infradead.org>, Kairui Song <kasong@tencent.com>, 
    Frank van der Linden <fvdl@google.com>, Qi Zheng <qi.zheng@linux.dev>, 
    Brendan Jackman <brendan.jackman@linux.dev>
cc: linux-mm@kvack.org
Subject: [Invitation] Linux MM Alignment Session on Gigablocks on Wednesday
Message-ID: <42dcfe1c-de62-daf5-8fb4-80c2c8d4460a@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Queue-Id: 01B2220007
X-Stat-Signature: kj58cxternxahfnoe8sengt8mu34a1oz
X-Rspam-User:
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796620444-484156
X-HE-Meta: U2FsdGVkX1+5v42TbB2OpePpafN98GWXWl7QyfP6AvVIQ/EuICf5xIVdO6tazhc3dwN5gxEgO1H3tped5XN/wlXdBz80bnUsvfPOoMez1CZJieaDvZIOXDcA3Cq4BScAxneEcNXfY8k+3siCtzk1OUuPrrQ9pr4hvaV6xXy0kZced+diB+cFukBh4mQ7I2dE2SJtp1Oj/2Q00woYMhe4KzLrKYDasvA3pRCWOYqwteXDOBqbRp4InlNjlB+UA7SJCz2lydRQu2PQEXOooOTdzZKECHUScovgUxgTSEE0mN0zYFExU3cKFEpUU0UpWxtwbWL7iUuzeWUmWHI2CL7sjAzxSaJupFuOCcjdck1PvBXSBuJTu4Z4NPdn/BS+85NljmmQhcv5aG/nsaVbzedhQSUbiLcjWhqRb8dvL2kjzZnoij0wClYv8U9UItXzTm6WWa5VdiATrM+iGfh1VqvNPyxqhUW96FpOlXDOrBI6349JaxYGQ5bpYXwGwVu583mIHQ8TrdSyoAKDOFxxmXWnuBmcGoSFtmZbhvLtWBOV5xbqXQZm02ikfFEPElJUJhZOYGOR5+J2tOiB//1sAsSfIXsRB/iapfjFKLAqkZTwrvu+zCugDnFXtDie+C1cizgp/+bqfdEVyscq3mciBAvclZTpuIio6futs9MJ416ru86MsNksiEs5WP4deY3b/jVNvUE83nJh51lXInNXy0C7+S990gBn0dEua/UrkmeQg43jN0tfr43OGzQt3xyyrCMVTj9uYah3rDLAB/CXxedeK9sJEK1VjkC6jX6dEDe+srz9aJvPBfI4so0NeKhGqtyTDkyBKTBShNmM+AkB3opUExzazTM7fssdO3Yq3oTQHVciWvstv9t2/e6QW0E79DU3WLgYFR63nLczLrqcKMwFA+4E0FM7oc26+adUdaZMzY27YCHgt0rfsVxzhscikLBEYXaH7B4Vv1Lr0YBlFUs
 +fFJZ2R+
 +i3rKh4SAlzXVn2LoQHN+zwnE7lmsOEXHZbwBtwAj7MXMWOkCBf0FJzVqXG+8vekXl/GQAAbEc/mVycxu6E/V/Il/07KXoBgpP7JXCe5nVl7QDwnhtQ+IbDG26WwfD1Evbhr6navO6U4EukMj9je7NLipRc7kdmUQHsF6LHmmnLs0/JMFUxBo/HqyBJdI8NbQahJOzNy6+9mahlBRQmuoUlok4Ipxo3qhpGs8a4wOgFvsSokunpCCzX2xoo4hpPjFl3koxbso9GhWbMjMHuf3rpe841PtQRe6RpM6U5JSoxhuLKfbx5BuUISGv3eLts5uEnrkkI94frMKgyar/kV2M6LdpawWsghkx6jo2jHlthLKefMCB4SzwOQxB/D3VzsheGlfjsJlzTPkb2Mp33x/HTT6VVCWSYHlnwHmo3fmzjd81c3jBgMb8Bit9hRrrkNUsWi2Z+ML0OKnHFh+tT5j9lLI9hSQHgxBCEBZahOvvY9OzmwH9uNTSLI7fXvyBU6fYk0mskFyCR3ruisfTY3uoDvCtDBM+2k0OHgWnOwjL0BMFlbI04ql2wnpUQNIRlG199eEB4g/l2GjVE11yy5u3lUy1/W8vYZTKykav83+n8N+6lxgetiENoY+RGobIrUIyzBZMSA8Sx/tAMUkF7RI15VyWzkLGS5cz0+JvWgLSZkBlWwkkweRNuTl1NfRSdBf0ux8v0yaWMd5pILgFHYKrIF9f9hfIMDsD5gXYweW/F+ikDaObT8Dsc2ywu7va5buEq291ErEUv3oIFo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everybody,

We host a biweekly series, the Linux MM Alignment Session, on Wednesdays.
We'd like to invite MM developers to attend and will announce the topic
for the next instance on the Monday prior to the next meeting.

Our next Linux MM Alignment Session is scheduled for Wednesday.  The
details:

Wednesday, December 9 * 9:00 - 10:00am PST (UTC-8)
https://meet.google.com/csb-wcds-xya
backup: https://tel.meet/csb-wcds-xya?pin=1301132214803
doc:
https://docs.google.com/document/d/1QQfZFPHa-pGEGf4A06cSqS0jdJwuZ8ro9JU5H0YSUQ0/view

This week's topic will be Gigablocks (reliable 1GB page allocation) led by 
Rik van Riel.  See 
https://lore.kernel.org/lkml/20261004013657.03a63c4c@fangorn/

If anybody has ideas for future topics, please let me know and I'll try to 
organize them.  We'd love to have volunteers to lead future topics as well 
as requests for MM topics to be presented.

Looking forward to seeing all of you on Wednesday!

Time zones

PST (UTC-8)		9:00am
MST (UTC-7)		10:00am
CST (UTC-6)		11:00am
EST (UTC-5)		12:00pm
Rio de Janeiro (UTC-3)	2:00pm
London (UTC)		5:00pm
Berlin (UTC+1)		6:00pm
Moscow (UTC+3)		8:00pm
Dubai (UTC+4)		9:00pm
Mumbai (UTC+5:30)	10:30pm
Singapore (UTC+8)	1:00am Thursday
Beijing (UTC+8)		1:00am Thursday
Tokyo (UTC+9)		2:00am Thursday
Sydney (UTC+11)		4:00am Thursday
Auckland (UTC+13)	6:00am Thursday

