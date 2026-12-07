Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94E6A606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMJOTyox
Received: by kanga.kvack.org (Postfix)
	id 6E61C6B05B1; Mon,  7 Dec 2026 05:24:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 696286B05B3; Mon,  7 Dec 2026 05:24:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 585086B05B9; Mon,  7 Dec 2026 05:24:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EAF86B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:24:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A7FFDA865F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:24:08 +0000 (UTC)
X-FDA: 85516801776.08.6E42D21
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf07.hostedemail.com (Postfix) with ESMTP id C4C724000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:24:06 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uMJOTyox;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639046;
	b=RO1eGtxxh8zxieeyN+DnX6ybG+iCyDQZOEHDvo8UdNc7IBml8lqpJgklD4oOfRBEfybZhJ
	UvQVO5LlCSTctmD/0DtWb6Cpe01/DAer/WrqDc4L3BkaWPsMXYGO9VEWrdFVTpdTnRW8N0
	APJZ8Ffnf5au537QD7yQSHdIB5nsSFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
	b=J3ZIpPvgjRo0iTrDtapPjxvIimj6yMHStcw68bnuAfHeiCUsVMSAYnm8vJi8ojvgvq2WUu
	zUi7PvRCXgeXlKwxR8OMMSAraJFvwCyzl0nQvV7HjQaBMKVycYWwM2yUqVV7Y5EAK5+m0H
	HDm64HgcN5LfPZsv5mT3osLFFxOjRV4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uMJOTyox;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2750428f8f.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639045; x=1797243845; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=uMJOTyoxahMBeKdLDbBU9O/gyByO6AcBeuKhgLLD6h50dygJ35nIe9IM1Inrm+Chks
         pCpWpC4efYEt4f5ea5aje+7Zv56HqBSxCauKFz7xa8zPNB29U/BSP9pv6k5GNQqIEZ5P
         GbWcqEE+jNok6qgz2n/VcT88hs1da3CnvvNHitwq9SkNMzObnakG5zbIvI5k4xqk4vfv
         fG8U3BNqNl4qioIP5NUaeoUSIRLDMtWPmRZ73YfwPNoaqWxMNk9QADMF2ofd0LoMl1H5
         kh+nDNYj+9+X7l/F6cJI7uq+5RxGt1DMZz+GycVevYaHEnKQubaZLp8x6oSrHaNjZYXJ
         0mUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639045; x=1797243845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=OHCW49qlcegX/FBGc1IjJuLldATjUdjCjoYOwt5tW5fG6mFp42VizGCWspgYgCF6ic
         1W+UbWHvWerrua1uE0zCJrwI3UarZvsQ1wdxl6md1g+Un93Uo016DfU+KYhtV/T5Awe9
         W8oqOVyqjm/fsL+waN+OXVkZYjXJiKNDcYpxjLpqFJSWpF6TbmiyzWr9kNO2ACesvme+
         UXE8R1CPK3KsYFZoVPKQNsat5Rd38lk760fZNjwONkc6xz9POExvblAHL3EaWR7CRBTK
         h6kjZS7xQuK2f/PJj2JTQA2RFrR/LptMk8lazltb+Cu9sQBzwxtlIyY6MVotNdM4pM+C
         DdGg==
X-Forwarded-Encrypted: i=1; AL+hErHTzTYqhdSRshh7lzF5zU3DbEdXmnM6eSUpF/XifSYgPf4OODSLd5TXSoy31NF3ws21T8oMHut++g==@kvack.org
X-Gm-Message-State: AB4q+uEwCJDJ/axb4H4THT4NkU9w6WdMIR2b0gEfCEzdstV1CbJRf2Ls
	D24uZcHfRMQIc9dMY4ru5zXzXKn5a+yTcwsoiF0doqL7yocQmE15I5QN
X-Gm-Gg: AZFdTZfhwQh/qpnD4RQw1ov6KRg5bhNNdzk0gxoy89lsmBFSamLrHLPGUIH0PRGVyWG
	uCe66KuyErSaLF83EFvc0fg6pg08NeNQi8nbefe302nyYvf0KPcdIqMviYP8sRDVn59IWpWB4wg
	lYN8zEKGSfoEpnNwg2JEOS4JpsJ/wslTxjjGa2bjn1aYEde5Yb0zVf09yJaQKG54r9yhRQ9TVku
	clkgF8NXp7nAJaflhT8t9gyWF1ZNKU9B8OqFmYwQjqdEAHhLOREVKIC4iSAKbNeP9fzFS4A9cN9
	cljvHXAsXX/fHPBBTjhg+FAv0sMDAfhW1wluoNdWs2McF3rEunAyf3RwIcasCR6n0JmkLos4tyP
	Pc5cs37d35td8+//I4IClE5xnLhiJp7wVXH4J1ZQHWBJwdQss47+hWC9KWZqvFLHXcmlmgGnzkz
	kSgwUjzCVQqAgvLuY/MuBTK8Y4jC1RIb2C49xW9LZcAZ5uKct12VzQSXJZdBaZhDmAKWAG1fiZ+
	EAKqq+1J69+R+gGx7pJt55aNJhNwYPOmozrccHuNCyN43PP+SdhoIWiq4sVfAX0b4ieSRw5S67/
	jFEEc8x2DhCa4zpgDUK1Hw+u7ZiSZ1TQcsQ/KPzquShZrSpCdDCEBlc=
X-Received: by 2002:a5d:5d82:0:b0:493:f3f2:2241 with SMTP id ffacd0b85a97d-4d1e92857c1mr20227562f8f.23.1796639045341;
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm22712243f8f.50.2026.12.07.02.24.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:04 -0800 (PST)
Message-ID: <98e3b90e-5e4b-4a25-b106-26611ad39447@gmail.com>
Date: Mon, 7 Dec 2026 11:24:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
To: Chris Down <chris@chrisdown.name>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
 Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org
References: <cover.1796415960.git.chris@chrisdown.name>
 <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fno1ode4didg7mqmoaa4s3jmgbsupcpo
X-Rspam-User:
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C4C724000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796639046-524136
X-HE-Meta: U2FsdGVkX1/HZ+WfK8yLQ8GmRImN0SgTs1zPpYdJ4EbiZNBZatetAkOOw0HC1M/nBym6mQS8n86mlAJRh3x7jdTZlKaTbVTtBzj2fPT6n0/s8XecJdScJLotN06jASHDaXwQMzOQeg4dt3hqA6jec8ONezKCXs8ni9u4UiYimXEmFqKPYBv5wFQAnDl2rwCG+POAHJbXUc+P+5w3ewqz02Wwo61jxOhb/9dRYebHtbwYxEiXdBON9B5hGQSe/iOB9dArnW3+idLy6JebQD4A75WKMgjumyvo5D8GtnZrGKfhuvfn44PhLUMcjwxD5cKqUSOvdyMkwd4X//+vVv01cCY+ml2Wjys/cFz2f14fCIWZJyI4B7AZjPRhmKeqgTGCZJyrrzFFYCm13c044HSA4ImVEGdsi1Hkz9YQn3k+3sVOOgPLKQ6dqkqRPZqAl8ripvNdiFWqn/T7QyYagMezXQPx5wofHBAy7IFHSyb/v2U4Ll0eCKYDfCx9qO9oeKhQcYipykY+VJazog8jBuMsEd8Ad/9edx9QqWwYKljo5gD4kK0I/1hslsNd/7WIMLS1kxuATaq/j+U7aesvZEzZuuYbDIchLaOxThI8NkcUlMgfb6jSDYRiPRaCT73bG5LCOr9dVu9GUdWciDkm/Dchf2lGpN2mNiCcrLPkYk10JLszKhAIU7qItP1g44u+6Kv23szxLkleaHsvoqsDmWN8NWl6EMaFqU5B5kokIHR9Gqxr52R11ycud7umha9A5tZPkJczBRdOLgPnMn5jt9+PS6yNxAPWbyvm7F4sP/ONrtqvo+NvTs5dDzZ+Pu3VrzXF7VhaJboQLcN9lJLsl0DyVP6rRn5To4s8R/L0jH2wZNQIjzsSyO4dTYss5SIC2LvdmdoeQSNdmh2oXrky6p3j4pN86jXPXBI9CSIKT5I10LaHtzcky9Up/+a7BDeRJt8P82Qyp0aU09UqH7USCTP
 SvnFv9Rv
 +/tjdIue37DySWwf51PTYq8R7KDhzWjM9MZmt5/BySjXjRHocDgs/kwQBQUpaTC/o5Bt/Ux6aypgu2bQAZ6bEDoh3RbbyczLRmSh/iAsW+KmLb7p9ACF6Blts5xlffruNDPGB3PRsykGL/F0g9nAmBIw9Cvw/Zhvu7UHwHcYqrfqsUGGe4ZE2yPZ05QA3ZjvUVu1nZA1VXgJjv0owz4YzZoQDmfkDDPs22M453u5W7Vbw0n5PJufFiQC5hAz/2VhiC5mVDOKApaAu+0dARsIfkg1zOHRp321upgZF1AgOanlh+8pwMDITufcPrgRzPCcdQB5QGPnZ5axnKySjrKhp/ywlghIqmjQC8OAK/PtDx2hoTN9xVXb3HpMj9SW/OwnprEyCy25JMI+nQYy+2sPXyPbYk0x2HCtRidfStDpzT8hHglwN25u7j0DaAgamw/bnHI9M66+5Bj7fRPDyzpeLVUrQZL+kZ7CNlciaQvq434e4CSIKvuCzLAqlRvBXXRohQtuiyy1l7vhBu16wKIR3FoJOXYINkArENOQrRhQhKw+QbGLh8mCI87doxP26SUzGP7Vg1GXEnQUYSkmSvSFQpnG6gtKocEMMU+/U/wBIEy3GqeiM5hN0ic6XP9Etnjp4gKEovOpzY8wPReUQb6LbqvtiDPLLwPtL2xwabkZXtHbxcXZbjq9lbnvh+/vHk8+vVCoUlflHJdfYgUw6/Lksr4wrmOtyLehMJ1uQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 4:09 AM, Chris Down wrote:
> SLAB_BUCKETS gives allocations with user-controlled size and contents,
> like memdup_user() and msg_msg, their own set of kmalloc caches, at the
> cost of the memory for those caches. It can only be chosen at build
> time, so hosts which want it and hosts which would rather not pay for it
> need separate kernels.
> 
> Add a slab_hardening= early parameter which takes a comma separated list
> of options, so that the buckets can be turned on and off at boot with
> slab_hardening=buckets and slab_hardening=nobuckets.
> 
> kmem_buckets_alloc() and friends now have their own entry points, so
> building the buckets code no longer adds a parameter to the
> kmalloc_node() family. So, let's always build it and have
> CONFIG_SLAB_BUCKETS only set the default. Kernels built with
> CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
> on at boot for the hosts which want them.
> 
> When the buckets are off, kmem_buckets_create() returns NULL, which
> kmalloc_slab() already takes to mean the regular kmalloc caches, so
> nothing on the allocation path has to check the setting. It no longer
> returns ZERO_SIZE_PTR, which was only for kernels built without the
> buckets code. Neither of its callers checks the return value.
> 
> slab_hardening= is intended to dictate every slab hardening feature
> which can be selected at boot rather than only this one, so it also
> takes "on" and "off" to switch all of them at once.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

