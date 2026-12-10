Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28335606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hMQQqRph
Received: by kanga.kvack.org (Postfix)
	id 364896B06B7; Wed,  9 Dec 2026 22:49:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33BBF6B06B9; Wed,  9 Dec 2026 22:49:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DC396B06BA; Wed,  9 Dec 2026 22:49:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A19016B06B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:49:23 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AF9DA12062D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:22 +0000 (UTC)
X-FDA: 85526693364.28.BE4C192
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	by imf17.hostedemail.com (Postfix) with ESMTP id C9D2940007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:20 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=hMQQqRph;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796874560;
	b=6jmgQ19xsW6D6f1GDaL3xX8ciIqH/05+0/sPgpLZHnNYlS9dy2MC3z/mwHA3CdyO333xM8
	enVrVcK3H4FLMfzyOBI+kmYKVtWKagGSzUmQSnhA40PjPcQxVhnEqKbAg9WvjOZnJAYieq
	pQoxGLe0yYnEriHbrKth+E9BWqvFJEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796874560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
	b=jNGmhj82M69ZVbjxIBmDjFtQe61+Xggie/ct3IST/cMGz0krU5Ol+spfWqT+WpZF+Pe86Z
	2ucIq9SES9Nl9xsngQNFKX7xZMtI8Hr4Q+7TgdukRLR3G8PsCBTewgZpfZVTS8V6YYfV2h
	Wndd3MBshm8l3nNHEjvaGK8Yf6Fn1jY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=hMQQqRph;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db6d4054eso1652503d50.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874560; x=1797479360; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
        b=hMQQqRph+fAuNXXFVc0TJTsECgTdW6qckYlQmXQ8ZivC3eYeL3yub4TxvVGgTQo/E9
         sk5pMTYlR7SpIydbG8wlwkcm363nuYY5yeiKJ/MTUFhLD7x3AkVlu18I6zgOWHlPH0yO
         IAToEf7uQ2QSQvrAYZpgC/yy/AQBsfkCV3guM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874560; x=1797479360;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAYaeGXJ8s0+bQmIwONKxmPa/7nQLEpDJ4xFfCvUvmQ=;
        b=MCGNQRejJcl8osZ2vO8fax4FUtvgGnUbm1tyvgtpmr3ckiF1qLdjWju+KopSRGnK7g
         YdE2Ruc7Z3QS+o3oqvB9s/Ge9inWaKtmjBN4MwfEof3NswWiXBr9iKSDU6FM+WNysq+T
         YZNMb+9HZB3yZREmPXPF3TKwuQhmGeXO72x1QEl47zbVaJ5JFg/DPmY89Uy4ocz0FdXU
         xv684D4oHFepPsiPg297E2IJ9KsyRoOY+aDu/TwdqjoyJzrEPHypJKPXvrNTJgx86xsB
         O0wy+L3HG9HPLZS4rQodwJ5Ojzy5t4uW0MdfXcRAgB/VL0UnZVvHwJ+wIsndRMW5vUtl
         siaA==
X-Forwarded-Encrypted: i=1; AL+hErF61g7zvKIEZOGt1GEdkzQkSleSHwCRPs7Oe3hzCMqPvBll5mpoHWixJ57xDgwQkXrglbIXgsvu6Q==@kvack.org
X-Gm-Message-State: APuU4Z/+D3BGd+ZgomHM7Ko2zaq/21BeHCGPYDUgFaTqokqaa4kf1JIT
	etPiwpFJT5fUxHA11wU87A3sQ/BmYAdAz0fSkBWnvUBk0jqvQcPcR0E8QhJKIW9GWz0=
X-Gm-Gg: AZFdTZdICSfndGrMAYy10tNZttMls21/EjMg+42vjm3Nqw3XMmU/qd1HVEYKnWhWcyb
	0OmHNYSjGDWhQob5fwXUtWlX8LQj4Z5W/RyhEaGUA9OqbQAbW9fmtlHDnDL5iaW/xSIG6RG4vqD
	07Y3y6bRt+QUGWcrycvRBNwzRoWMPkjO+HuOD7lKAj+1wSEJdP2kY5wp4v5k8bNi7UFLlLFqZpu
	YppSH7hg7OQ0nkM2gimue4FdJlHy2ArNwI/3IReyGXBR9RErAWLDtFJ3l295WSRl0azGkDWDEn0
	S7GntO4B4GrnJDe+pMvjUdf0b34TtYTBbc6iacaEIiWDoToT/DsPBhUYTkTsHjxBzTeoxIk8MH+
	+n3MZXpkSwCisLInWS7IE6m0yQHLDmk5dG/XvLaXeiyTS8GP0D0hnQv7NesuX1VjDI2l6Jf/w01
	r3aGBta4Jt3+qIjAQEZY8NmOAfutDEvxEHj8DJEwLaf0u43KpIBwIYJTtFkKSzOVAycNOyVPvuZ
	rq7uNU2/UXDqzrnGYN4E3+5QF+up6Bct3xRRjgkCGFg87jlXqmbidubUEYighz2g1Gkhcx6ybN6
	r0wDfsvMpMPq6yujH28Zlk5Z1nVzh0CStyt6bMG42lz1IvZukAmEZIV0nP2Up6UkMsnqk8y3uoV
	L0RyX9u5zvF7MrGNA6Y/3HjutIWj/0HU1WYltk2cD4e67vrSOrMx28u6ISKMmRzBMaaYcrrON/q
	1mfQ2du0PUmIr27ecacnjFGpnjF/E9Ajh3Ggf9darcxEB5BxCw+vt8j4P4NJL8GK5G3FDmVckjC
	bl0IYjvCuKtQQ+Vy8F3ghmTcxJt3bO84mmodHhs
X-Received: by 2002:a05:690e:144c:b0:67c:2488:b2e7 with SMTP id 956f58d0204a3-6802db178cfmr2773304d50.62.1796874559811;
        Wed, 09 Dec 2026 19:49:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm19379667b3.14.2026.12.09.19.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:18 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:15 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
In-Reply-To: <20261202142513.2951661-5-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
Message-ID: <axohO716m1gKfhXF@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: ib1yqimtho88erbf3d3zbpug5inirebe
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C9D2940007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796874560-635893
X-HE-Meta: U2FsdGVkX19TnQYHRbBDeKmF2VHaJ/4F9xdf3Z99xhlllfozs30+qho67RNPCYmq2Ydobrc++ign9AZbQR0/C8lNNDdxgWboV8e0fyMZ4vqF9HWCahGd5ZhdolLqCrVgW7dpot5c/tw4+f6AQ2HvOIisLX30PVDQAzGMlvmvJHmgZKsOoYqGbAi63ayUXpdeUkdoxAbdzxzRaZ/VfR89hJU0c8G54VLmp8/yLYBuAzXZcacHglFDgZmh8+b6b1tUrgU/po0/oR3ov4YBJ/OnbzU0nqdFOVtuG5+0zwwKUNC8zeHipuTy3UGXflH/jP06wwtRfi6lCnKNH0OyJSO2tc27Vv3pnWT8HpJxvytLqndXiONnVHTH8+5y56QniIhN5YS+fmrdFyGadHJZDe04VMYrb2KEKJ9QggbKwcpbF57CokuYSwlYm3M50uUWkg12LpfLKnQzbxtlsg8eUy/JP8QHCLljht5haCQbd9jsa0ZNlEoJFkqgNljzwOooLOWBle8yVw4D1+0nSj4N2uieWDQCHThZ2ltoldvpFW9fREmEQz0ffluG7g33TePTMcwiPOdkO0hYfs/VFvraQ65MEv5/DycHcY+QN0LgR/b6jAWCBjxsig5L4N9BPWsvmV0qqgj/gx0IxGFAsvc+wqUYklBSvnWNh5QM4hY0/PIMrWRlmYG8gRP+557JFtYpPvBVMMlChTfzMlYjdWN2ryhMMSooo2E4XIkV52inEg8zQPmEfoLkG3VdkGwVKP59OkAELfJUaAyolgLCBJKBKAjj1h6EaOWNRWyJe8NOBvO4RZiUZiQYzi9NZihuMISdJLBQwf/LaIVt91ldkf9YyBZ9DF8ZpqEGajgOMWs40jvCQHa+t6522jhCy2K5WhOHxyyCaTJI672BW/vXAbhDQQTtY4Io9LJb4/L9EzHAqQ05I7gamVE7kpo7Lc+gogCf36uDEocfN74DbTEkMx3c8rH
 kgCuEKVm
 ZXvLeKG4J705BJRSq6lH9s/VuvQUMwbUhOaemOt2xp5f4xgBD6S8PMnhcfWhayQUNG5L9k2xkgiBDEsFSncIg85qDfxgPDDfwcXt3Jj0qcS8pakd75w3KANhXI83jhn+6GG/fYPUbwHSQYDUmcETzbPQvoLwVv1jqEqiUb0RV9KnpX+JKlZ6MXhxrZCg+r96fu+Hf6CsuYqAsZ1E67XVvy0j0eGAVqro2yZIg1cvK7aCX2UDC2BmXt95LSbJVDqI5V97bhDUHVDs526xW3WWMP11uDoJsK+QHfJgI74m+MiDxLhtHVaIDUixxRJ4tFsGCFIWbhth1AXciuD8+sG/hHPx2tmL/CeA7XQK00Y/ORp0NmJ0nfAIN2coCWJDhUZwXXfW/MquEmLP82oQgC/4W+ndfsD3tvrpp7AClODEIZfHKIJ8pitQsMiDmjLLI5NkFgqyoDHXSdrRWULPO67VtVZ/NET2N65kFHeW6oqMAlkTKI+CMQbckUhl2UuZqDAEzFmYg+67Hi56q/zE+zPIxKFxp4vCUD1CwH/zp9oWnk8UJmumwB1Hs/k+GRO35qihYfyy8geXJOa1wFUB4wfChq5oCna9+TkYabmU+De11HN2LrOC429SqxGHvqLtGmq0MDMOflI0Ju2PxExc89bJD3im+TfZNR3YNJb/BOlrnAAkbX54HTwDxr0aa6DCgOJhs3Zbg8kHjOjCm3XRGfq10uOUEx+Hc11cbg4CRSOyyeqEwrSlTjExckr3KiYuuK2A0B9DphxrJu78/vR27hlHtjrIRa7Badp39K6f3rGRQXIzyk85v46WQ9hwckDibIZXQ1XWfF5FPkpz9Ehk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Usama,

Usama Arif writes:
>context, where they can be dropped. Folios that were already under
>writeback and complete in interrupt context stay cached.

I might be off base, but can't the following happen?

1. Mark a folio under writeback as DONTNEED. Let's say its bio was
   submitted before the mark.
2. The bio completes in interrupt context, so folio_end_dropbehind() leaves
   the folio cached with PG_dropbehind still set. The memory is not
   released when DONTNEED asked for it.
3. Any later read() of the file then drops the folio through
   filemap_end_dropbehind_read(), which seems a bit silly.

Tal's patch [0] seems relevant here. I think a folio that DONTNEED marked
but writeback couldn't drop should end up the same as without the series
(that is, cached and without the flag) perhaps?

>regular files on filesystems that support RWF_DONTCACHE: those are
>prepared to drop folios at writeback completion, and unlike block
>devices, regular files rarely dirty an unmapped folio without its lock,
>which would race with the WB_DONTCACHE_DIRTY accounting.

I think possibly some negative interactions with NFS here.

NFS sets FOP_DONTCACHE and it also redirties folios that are still under
writeback from rpciod without taking the folio lock. So the
PAGECACHE_TAG_WRITEBACK pass can end up like this I think:

    fadvise                             rpciod
    -------                             ------
                                        filemap_dirty_folio()
                                          folio_test_set_dirty()
    folio_mark_dropbehind()
      folio_set_dropbehind()
      folio_test_dirty()
        WB_DONTCACHE_DIRTY += nr
                                          __folio_mark_dirty()
                                            folio_account_dirtied()
                                              WB_DONTCACHE_DIRTY += nr

Chris

[0]: https://lore.kernel.org/all/20261120-filemap-dropbehind-read-v1-1-a373ac3fd993@columbia.edu/

