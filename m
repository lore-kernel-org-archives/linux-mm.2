Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54205606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TuBBpKI7
Received: by kanga.kvack.org (Postfix)
	id EBC046B05B1; Tue,  8 Dec 2026 17:21:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6D3F6B05B2; Tue,  8 Dec 2026 17:21:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5B0A6B05B3; Tue,  8 Dec 2026 17:21:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B72606B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:21:16 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4A359C0265
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:21:16 +0000 (UTC)
X-FDA: 85522237752.24.E3124A1
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf23.hostedemail.com (Postfix) with ESMTP id 24814140002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:21:13 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=TuBBpKI7;
	spf=pass (imf23.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.174 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796768474;
	b=KjNQt7p1vrIV/hHjIH+qEiFpATTMGN9jmt8xUM7Vg3V+mySbSj4lepQlE3k4dJM2n3OAWN
	+7erZX6SV0JDI4aYQL4EdETq6yeRjEwASX3hSCt6VNyzcb0qHh7NYcuiCN8RYIdgmHs0uw
	wHwKPrOqWonaHo89HZh1ZS+8nFFn+fw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796768474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GkXGBLGb1uS534k/s6aWls6wlmeULkes+BASgQwN/U4=;
	b=6tApeS+i1BSofvUHDJ/y/ZCi8gg/H+w+6kO4rBeE9QXc2+SkvbU+WyfOQ1Mk0ZsbaJHUNO
	lPrZZsitTTimIQeqzfMwoS8Y9d2t6OWpxhY4DtSw6wEmcj0cyGEaXMB6SICE/84ThbILHe
	qnBUqAoXZ5OzBiD/8CyrYpcqVSMpApc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=TuBBpKI7;
	spf=pass (imf23.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.174 as permitted sender) smtp.mailfrom=axboe@kernel.dk;
	dmarc=pass (policy=none) header.from=kernel.dk
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so425424eec.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 14:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768472; x=1797373272; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkXGBLGb1uS534k/s6aWls6wlmeULkes+BASgQwN/U4=;
        b=TuBBpKI7AoUciKu6QP4UtfIPZHHER/F6WuqB+KaPAtPZTv5sC9U8zMDEFvHL1wvuoQ
         yRGkjXJJBtlSoUdCTigqEdodIw3J9i+abFZPqGvBnwIqp1C9OCwmL+Vm3QSSgAAMo4n1
         cpj58yMWhKspJ3mzvKtlRdNuqPWNBNuFFwPgPUjWs3G0aVGmVKiwB7c77aXkNPJYMlmk
         6b3AU30uMeUWEh9mhO99+Wo0Gil9Dzvgf86+Snmm1Jo791p8UBi5FoEMDUaWM4Ch68hC
         C3DdM0d4Pp9xOb2usGFu8Bch8POOkhpEQuQvUKngfcycFWewjVqk5zmCHOrWCtmJ05K9
         WuKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768472; x=1797373272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkXGBLGb1uS534k/s6aWls6wlmeULkes+BASgQwN/U4=;
        b=s2PQH9nbnr9VNyX2TtGMa6Ojq3/F3INFk2DJD86padjKJPsp6YZwOPwPVDxbXZqKYs
         Yxvy2S5lThWw65OuF6/hBYjDnbaGGe0N3eHWuFCOejKJkjCeJ/+FZENXA2HQ9qGWhbUR
         0y+fJxbvc/STMBxNM+ahpzFvsIV0xWoeixaLErFBQXWLh8VB1FLH27SptmAGihq0B05W
         UeNircwXMPlB//rdITdnSqBqkLx68Lx+jQqaGcDTRAGBwCQhtnHIlQ120GWGtFSdmCNm
         WrhjJGE2C5tYUUmkw3F64g/TXmtxbEdbyHBIb/vM4dF3HwJMgplhgHs0Hzl+J09NV1pP
         skpg==
X-Gm-Message-State: AB4q+uFsXeIqtdBE/GNO836IymWTp2/N5NUrv8aJOlrY7M+mDaP42uVR
	oT8Ed1e7sDyaMIcwb3PfqEQ1GCWDch33esJn8jnbct8Y8MegldFVLgS/X99IblJ+0Ew=
X-Gm-Gg: AZFdTZd1c7NPLgs+enGVUq+Nn5b+55oo3F4xSWgJMkNSjMKG6uEHqxaLcGakdXd8E8U
	Q2x/SFW3s7tpnEt4MZmKFutCd+wB1onx8wE3ff4XfA+RvHN6iJ2ZifJAd0xQMQq2rxyzi+Jt18h
	rMuqJ0z1GrIiu0/LiqcXM41DRjjhH7iyW7X5YlIXhD/Shh3YsC+s7gWLKZBUR/OC42NlTc8thZh
	ueyi3+gsuwOlQLXml5JLTBwNQjth4t0WwngMZ4nd4kdETV3d4DZ25SG9XDWiNczR1JlH56N8GX0
	5RzpcRnQbj19dPFeSSb4V0raD+D4IbViPVSqwisgLD1o+cTKjAF3GH+Csetjj+xj0oIbzdbaWGW
	RhdE32ovgiyGpUJeEkwHixjzxJQkb/G5XqLv+m4qbySU72ic4dzA4K5uYDzvTWO26edKNxCErtS
	LfcG0F4oZ6RoWSEZvHrSf7JrdGVE8xIG2J449HI2ueMRYF2rN0e4nWS5NTkzoFiBEJqt90nr1tY
	xmEWnjjwuPHbWTdM9dLIinDFyEeHezE1Ns0CBGY4+mvQ6ufMVdbXX1s1gaKLABAJmpDB59NGzW2
	R5roqqHjTUeOJay1pUhaeKPR98Qll5ZpupI1GCRNMxRcQVglSq8/8Nyge/lMIHGGzLgigpgTEH/
	xRCL6aFXPVHbRRDkA7UqnSrFiHOOQvd2r8iPGH1YRn7qL5f4=
X-Received: by 2002:a05:7300:214a:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389c0770e6bmr54991eec.10.1796768472415;
        Tue, 08 Dec 2026 14:21:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm825290eec.20.2026.12.08.14.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:21:11 -0800 (PST)
Message-ID: <04f41c21-8968-4928-aad0-83b1f34231bd@kernel.dk>
Date: Tue, 8 Dec 2026 15:21:10 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] printk: Convert /dev/kmsg read to read_iter
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>,
 John Ogness <john.ogness@linutronix.de>, Steven Rostedt
 <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261207-nowait-printk-v1-1-c1a082a7bd98@kernel.dk>
 <sashiko-outbox-257521@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257521@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: b9etbuoec58b5r67ii194jogmnj3pgr6
X-Rspam-User:
X-Rspamd-Queue-Id: 24814140002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796768473-623149
X-HE-Meta: U2FsdGVkX1+pkAs9NBRIiEhflEPm6rcBHIO+GGqwn6N8W+liHzTk6H7xqTq3hsj+xGWqKkGSRHnHqNHREE2GXEEar9Sxwb+P1/WbOyqVeFP1+rdtLtjSzfy/lteVWyiWeeZun67Z7jAIn+MfftzdMhMLczwzygAdU5dfzCSnljNaDY7rDlwtzoga1iibkO8N3gBKyxi9bD0Bksxpb0e5BDm7uWeQT///aXZ2hSVx5UJ0umQpBsBsJLBeGRGAD5MoQbbyNXCA7Y9JEw4+I4B9RPWjdr/6Lr2ht9VBqVQc/jWgga5lvAT078aypnI9ZeYv8288axxjVMPgtiYVZc1g3iWtPUOvfCr3dANTZD5KR8pbBu0YSx7R2MO0e+8BqguFIACYvO3KLboqgcGlXTE4JxUtspj08bwimNDebiB9korse8aAaoJqSR+qswJvhbutLh7yUAr37xt0ND6vkuauLfC3cspZseLkJQ5bx4t60F0HYrcx++MHcLjEHBVeyxno1DwjVYjzcG88T6kLL3APHuyMqB+vAUTc72D+9EYi/vm30pB0yRApFKLjgpC4TORUkWC+1hjLJkPdMHG04Vlg/Qy1jj1nJB1ZyT+8hK76HeXtutsvk8+vVCQHOW7SKkdm8ra9bAPOkFTi/AfqM+3n5Igzd37zlSe10DPzajpX4Rm0oh6iWE2zz1US4A42mMyhTqHWbLJqjyOTYiOnujqIc73TmRI2cF6bGYx2F/rms4C9toCSCwFO4PMJOPxgIpgjh1Wobuyt6vfR13lDrbVguAyxC2TStmzoFA0YVpx82ZJTg466JzmCH6WDFaDdd0ESKabD7wkXAK3SfQxrsmkwmc1FlAFvhMwYy95ZkGMA/j9XWqh1QoOJ1Ag7SQu9f0YVLhOM6SJxaLXjBpkfY87+i0n5OMUSQvIZdeldJJzRuqSMR6So5bP12M9k8sBp0trtz3GIqfv72qpobAoTnVC
 aIqCvcpN
 0O182DKoxTLIj9XgFAiPZCEGVuCDsiqPYzVmgWVHhE1ZuZSOi1AhT3ZjCvVeYjae4zBC1aO5UjKyBE5d3bzIfaEPYjLNNmOfotLahI8lnk6FZI5/41G/W1eE+ZRPFVcveWMALw3qTfQDyfFspUNczBY4g0Rb4luIy51ybNLxjF8SbiHMIMi560ct60pmarXLxUIO4pLZFI7NGhwgkeItXRmmLSWt4EE4wtWc25SaRllEF5jBArPFInHNqWHmIuDuIGW3OB0+SH+J69i4l7zXoqDUpmHOiAMFN/iz/9bf9wEBOsrwLYWS3mGvhKVryFbKdgnTROjPrjWLzvccXwsjvVBVr8Oa40O03RPGYJE02kM9iBb7vFJ5ZMczIv/hqdmjKNTzlyiAwvVE4BzDCMgyPhO3LDAfWi85vtQbJrYaqSnKMAqu5u0MRvarAiT3BK1Hllmhd4gp+1UinZhGo2GtkKE+ikHK0/r3AS8+es1MaamJ9gYzsb6TbOiuhSUoau4zNSTRiuuLCaRCnKAku4cLCr6C7IlQDmCX1HCOgnsr5GLhMO2PaOuxH1WISjirY0saAXGMSvE7uPNvhlkabMj/rh2xK9J4aRxm+ro6a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning -EAGAIN on mutex_trylock(&user->lock) cause lost wakeups
> when devkmsg_poll() still reports EPOLLIN?

Yep looks valid. Poll only checks user->seq only, hence a nonblocking
read that fails the trylock gets -EAGAIN with records left to read, and
nobody wakes log_wait when the lock is dropped.

V2 will:

- A blocking reader drops user->lock before it waits for a record and
  retakes it once there is one, like syslog_print() does. The lock is
  then only held while a record is formatted and copied, and O_NONBLOCK
  reads go back to taking it normally. poll/epoll users never see
  -EAGAIN because of the lock.

- IOCB_NOWAIT still has to trylock. If that fails, it marks the lock
  as contended and tries once more, and whoever drops the lock wakes
  log_wait if the mark is set. -EAGAIN is then always followed by a
  wakeup, which takes care of the multishot read and edge triggered
  cases.

-- 
Jens Axboe

