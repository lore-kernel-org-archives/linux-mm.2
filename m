Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24EB6606A688
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 13:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TJtWIOQO
Received: by kanga.kvack.org (Postfix)
	id 2251A6B05CD; Wed, 30 Dec 2026 08:19:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FB666B05CF; Wed, 30 Dec 2026 08:19:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1124C6B05D0; Wed, 30 Dec 2026 08:19:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DCA616B05CD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:19:04 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5F047A8A33
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:19:04 +0000 (UTC)
X-FDA: 85600705008.05.980517B
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4F29310000E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:19:02 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=TJtWIOQO;
	spf=pass (imf14.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798636742;
	b=F/+cNh4ocUXrB4vDbXhQ2YUg7gfnAw+6ph8B+FMXdhuUSoHFGBR/GeQsYjVHhghTM38Pop
	ZcUflWWXQYah5Di6RFLHQTgPxedatOmrBFLzaoj4+vgx+HsjeIj28us6mSu1Acyjrfo3L7
	RIbZ4S3UuC3sU6LQsy986DlQScLTrrM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798636742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
	b=CqMKEDz3ymBi8NNZZH2sTYeWXzQ08HoxmDJJ8JO5YQ5jX4P9Ogi1pMLTYv9jWoWfBGxwJC
	9fZ7lPs/5pKTcRW/99atdALn6GKYZ7nBN7WnCRc6drwIYtiXsdGPMc/+wBFWQadi5rKh6w
	HBUp4dxJ4rEZ6cTlUEf0BqCHtLAUImM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=TJtWIOQO;
	spf=pass (imf14.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd84544573so47844745e9.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798636741; x=1799241541; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
        b=TJtWIOQO2lym3mR8ObiwMoYAqhxc5BY+5RsI37Bk7gUyNdJjUnRq8gAoFCsk3CMGQx
         gQWVjU4X7kSsghVnBA9X3XnzcVdme8oSR/svHcO5X0HsKXAHEi2kjePjdZFpUjdjt41w
         tJGabqGJZ0Ro4aJsPGBtO9vd/rOY0n8FyRT6XaQ+sRumwwFoRc8n3N/qGchU9rfcTd26
         vnmuLWuj2xitTMqbcyR4YVdc2BRk8UY5sv3s4rKvG1j6jZCWXWKtOQz+C51yMkdc+Aaz
         LrLi3muCFLXWgCUnSVHlOOJbodr6vrmDjaSUamTThE6pu+JGutdbDOmxdoypbFg2CP2i
         ZvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636741; x=1799241541;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
        b=SbyiSKHdY6HrLsumv2inWBsUljHNEEiPCEFn8L6mPG9+Wnqhd9fAVSyjVvA4boHP6h
         iXj/A6TP7DvFdlHmAEPnQKAJWKNQn3gs2Tbd48NvFEPqTSE0JF3KZmUqhQHBE5WOqrrk
         5cxoco7PwBuYeaTbzJm6hAPgDw017d2nyc/03G6VfYVXdjosRACwWY7d89Oqirfb9Muv
         6MXvpR8BH4MG9X2TIlJ3jvMD7aNNowxvmn7+L9IVg2IoEWJ2TbpW335GlzLcHdcbB5cp
         WPaG6vK6dY9Cfh1czemgRqPGbKhwN4CEpJSxxdIacuO9pyZ9dVOaq3Wt9qHYH5HLj15W
         EZhg==
X-Forwarded-Encrypted: i=1; AL+hErGL9QuV0ZA9DkVue0Vu0iwvw4bd3rHPj7TtaWzZTm6KsoosYq+pEiI21kkL0Cj1vztKp1AqukKjMw==@kvack.org
X-Gm-Message-State: AB4q+uFm+qOU9P9vx7E7yVa5goqpVM2zKBDbv6cJhtSXqmjBHf45t9jQ
	GeQSSq/cR1WSfswVIPkI8WtPmdaBmEHIkROmXNVJNcBSf2BJKE+WHk+r0n4Y9O53zqU=
X-Gm-Gg: AZFdTZdLfhAlWvIBnIYwq9gmvR7NOoLHCC8m0eqGDEMNhz/fO4EnuentRLi07hAhTMp
	iuhYQt6Pw1Js1oEEw2p4zhxjheHcKOCwAXY7GMom0fV7JKU015Ygg5dFILkZL4dPL4rh6raCTC1
	4hW+h9b7hi5pfsuCBDMEIRQ0dlfb61Xs20zURMmYq0Cmda1g4PT4J261f9uJvyLkGKzq5iOt9x7
	7LJpeGAGYduXN/9MCCBJ7QnGdg5uH8+xqw0+Vz3pzgiUNxIhtXaGY023kXHvJbSxtzbuM5FImY3
	HlwRM+ifKL8bltTJyHHKI5CC0Ah6br7iBrrpAvzXyrzzVaqYX6W8bsK/59dgVn4kmFU8t8yf9b7
	UDqlqm+jzhWo4o0T7ZFHo5kaJP179URvGWP0khSJ1dbBH7v159QRyr55T0NTJ5KmvPFGSDpK9sb
	rvaPRRdhbfr5RSHx0KsQqrF0r2CMd/7lYHgiqvGH4ilkHYPGbf7/o/BtN3qiqM1/MXEwJZlNLfQ
	/BjdMKSq6i3T5J/AAM8kQRiT5ArLb/uX//NSvRsv/njvtGKeFh9JT1AdmoghuYDxjRlYq3IXatS
	HSi9x0HUAN7UT0qFaiToRA8rCFD0DMJ6f/y91xsi9gBmgdmBe13mRyhhFeUvXQ==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr432898125e9.19.1798636740858;
        Wed, 30 Dec 2026 05:19:00 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm838260235e9.3.2026.12.30.05.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:00 -0800 (PST)
Date: Wed, 30 Dec 2026 14:18:59 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	hannes@cmpxchg.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed
 charge
Message-ID: <azUEw5NZhLbVx9t8@tiehlicka>
References: <azTn6LM9GN9YkXrs@tiehlicka>
 <20261230113115.90043-1-aloutndoye.an@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230113115.90043-1-aloutndoye.an@gmail.com>
X-Stat-Signature: 9ky1upm9qennbfexd4amzk4fshudti6s
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4F29310000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1798636742-610974
X-HE-Meta: U2FsdGVkX1/TInnH339wymhLgEbouDpRLfWGlzoFgpl5JoEdY7t8LmCByI8fpa+MgSpSrpP5dODRzPuVp486iaRuUZVGKL3O4cEGVuq1CAX8MmaCDAUope2foWDVQvio9948E937yePq1qPZnO3ZXS0NnI0ASBIYa4KnI9IkYk5nKrhkVsjQIAzNijcD5y+n/LXJsg2KlmQpICQSaC1niUsxwDrmk8vO+BZwvAHfPPQ71NlxDS0OxdwLTexh1xWOPrWeMSVAF48QyMjurH514mT4FunS3O3CupPFJXvEEMp2Rgqd2q6wzXH0PuabCDZdEho1wWb/GGNQ2up0IAhOafQh64K62BTT9iZByxqI5KcSicAkaXKT+nilmVHOotCuMNYusVEV6C+dGsyUgPosswbqDu2ZR87Z7SQoY5wBtxmAtYzLLcGQx0sDjGRAtBCWh6lLnoYAm7zo+EtIeFHbNLYv1QZzHPIVlv4d9avvFX2hH2P1sjyu7ojzRgImARFII5p6QZEWV4Te0oMshU463LKOTpAsr2nKk4glMF9yZTLqLQ635anXjO2Qz3AWUlDQJqMOddlnmC8fIT0L2NTlwCfIaRDooYPfiiWyoxbSz12ZxJGQTTPhkBqrFNx6Ti6BNTsCaVev0XJe8Hvg929ZVj/Qnft8yw8N/uvREehAK0QdWsS/1Ls1A3hqk3uWclydL7y316jTjGU/Ev77SF8JbBEXQGKFYnyiDRzhLpvnzu6k9UtEnysHguGPBFjuYt/+jpvSJcIDkeO+a1WU8YM1dMScDzXr1tNlvfrSLF8K7J5gB8hwedk1h4UrKYNNlzutarKDxlCg9SWkfCWgS0wQCcsUOxT+1iyCDcE2BlmFY8NAvkzzXaIOeBZgEOdTOBq45hwxKm3gamrW7KdJJcMtbv5OEsBj0c5Bi7Tqhn+hfTJiB7iUKDDeJIY3qYc1WLVL1olmrdbD8f0thrdCqZM
 T+AmmzOG
 FmCHN+/JxPUm43DhuTZ/eb05ilX/923mhfw6NTIQ/qc8yib3G1ORHz5Km5/n8pFVZOxqK23m/NloXRCA8tuL6YzGx0jMNPhq0k6UOfzEez+ILIQJfx4bcatTCtB8JsRrMszbBhYWwSMAtzrsuO3M65gRX0rI/IqK3QduYgNDrgzHIaw65J4XuffrbhnMaN3hEGuvJ4pKJRKyisSyhY1nvascdE0s4iIyYD2sKacaNvp28j1Qs1tAWkSKMh0dhatIueEsdB2DJayvNm8fg/JIqOMaemcI1x7lfperTztimMpkPHD9cZXJP75KoGKSjxXsSc86THVWwppN1k5ElAg0zGGHFJj0vIirBmj5m2YJd2He0n6msujAYQQWqmW75gcab7UGGwDVkU5DQ59O1d/238AjgrY6iht420UwEPiapB4etOSLQV96H3aONnpuGbwn0ybwfJ2DLU0GTJcfe8ziBWjN/DkRcYGGXFJUMwIWyg6mvew9tXfhBCazoRzly3oCqm130ZBO3qmVFCEg1p1kHGGr1axEsFi3DBgxopdCQTSsHTIHc2/S6X+iTj7P1QeH4BwPj83gT8KygjByHueGIbMH9f28IZeLLsWKolyyFt5wJc+KgcGZhP9lqBHbj9ZdL6USQRTjYNPC8nxpo69ZGojGMX4w35VEqXAxAwYhSlEoT6KO3sjkHTbp4s26LjgOAPD2n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 11:31:15, Alassane Ndoye wrote:
> On Wed 30-12-26 12:15:52, Michal Hocko wrote:
> > There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
> > currently waiting to be merged later this release cycle.
> 
> Thanks, I missed that one.
> 
> > The real question is whether this represents any
> > sensible workload and thus whether this is really worth fixing.
> 
> Not that I know of. The Launchpad report is a manual setup. The closest
> I found is an old OpenShift bug [1], with conmon and runc both
> unkillable in a tiny pod. It was closed as NOTABUG.

OK, this is a useful information and leans towards wontfix here as well.

> The spinning does hurt other cgroups though. Time for a killable task in
> a different memcg to hit its 10M limit and get killed (median of 25,
> 2 CPU arm64 VM):
> 
>   no stuck tasks             7.5 ms
>   8 stuck tasks             52.2 ms
>   8 stuck tasks, patched    10.4 ms
> 
> Probably oom_lock contention, I haven't profiled it.
> 
> > All that being said I would rather move the sleep to out_of_memory to
> > catch all callers.
> 
> That would sleep under oom_lock. I gave it a try and the test above goes
> to 1107 ms, because OOM handling in every other memcg waits behind the
> sleeper. 9bfe5ded054b ("mm, oom: remove sleep from under oom_lock")
> removed something similar.
> 
> Sleeping in mem_cgroup_out_of_memory() after the unlock avoids that
> (8.3 ms), but the caller can still hold other locks, e.g. the inode lock
> for a shmem write.

You are right. That would have been a better option.

> I am also not sure the other callers need it. A tmpfs write() gets
> ENOMEM and a read() into an unpopulated buffer gets EFAULT, one oom event
> each, and that's it. Only the user #PF keeps retrying. So I would keep
> it in pagefault_out_of_memory(), unless I am missing a caller.

Valid point.

> > The warning is not particularly useful here. I think we should drop it
> 
> I can send a patch for that. It probably makes sense with or without the
> sleep?

Yes it does. Let's go with removal.

> > As already said I would leave this alone unless this is
> > a practical problem to solve.
> 
> Fair enough. If the impact on other cgroups doesn't justify it, I'll drop
> the throttling and only send the warning removal.
> 
> [1] https://bugzilla.redhat.com/show_bug.cgi?id=2002873
> 
> Thanks!
> Alassane

Thanks!

-- 
Michal Hocko
SUSE Labs

