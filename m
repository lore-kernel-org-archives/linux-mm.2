Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40581606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 13:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aAPzkL67
Received: by kanga.kvack.org (Postfix)
	id 5435D6B05B2; Sun,  6 Dec 2026 08:35:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F46F6B05B3; Sun,  6 Dec 2026 08:35:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E3596B05B4; Sun,  6 Dec 2026 08:35:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D7B2E6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:35:16 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 63306C0785
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:35:16 +0000 (UTC)
X-FDA: 85513654632.30.CCF4A38
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	by imf06.hostedemail.com (Postfix) with ESMTP id E144518000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:35:11 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=aAPzkL67;
	spf=pass (imf06.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=wsw9603@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796564114;
	b=oXRHTHnBxdvjG6DwBjNcgiMLYVv+SP8TCC2zVQLzpoym/9wiALjB4dW7+p+ybV/coMzsPp
	9huj1TARjTtbQGp1tJLC5k6BoZysaxvYuoq1/QkTS0+lFvtUErae4b6f9AMU1pUTgnzUSq
	J9HnSyh6gwl80fdry3qdEcZsLkc0fW0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796564114;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PI7IVxypLXvY03/OudnOULtxUsX0osxGVGM/GjEDnBE=;
	b=fjL9uQwvt3GfmEEDjwpwin1uLfU6z12FDz7UNKk2bEXQ7al0W93UCIntsjrRwCq0MMfQGv
	VKIl505M3N7buVNdnzWqsFf8dPgQJJNCBTft8Aq8q4Qsv79KLrXvwl5vP5JjpzyYFBa3ze
	Sh1g97cD/swvJHuUKiq2I2oDOvvQkjM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=aAPzkL67;
	spf=pass (imf06.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=wsw9603@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=PI7IVxypLXvY03/OudnOULtxUsX0osxGVGM/GjEDnBE=;
	b=aAPzkL67RuVckLaP4uR7m5Q977cIfTrzh7LmVTSB0M7k+dfshloUeNoinMHnnF
	WzytWHReYA5j1VewK56UAWjNaVJWytcfufFe48IDRt4WoBZPw7yaTmKsoVBkmIwl
	cqpotMSSJPHm8pKAQUfuOFIDCeCIqKpFF9fF1HQq1K7Gw=
Received: from [IPV6:2408:820c:8f88:f630:87a1:4dd4:8f00:1aed] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3B4lxZBVrebH3Mw--.50259S2;
	Sun, 06 Dec 2026 21:34:42 +0800 (CST)
Message-ID: <a1d9381f-4cdc-4652-8c87-633d5f509bfd@163.com>
Date: Sun, 6 Dec 2026 21:34:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/page_alloc: Move PF_MEMALLOC warning to nopage tag
 in the slowpath
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, hannes@cmpxchg.org,
 surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, akpm@linux-foundation.org, chrisl@kernel.org,
 kasong@tencent.com, nphamcs@gmail.com, baoquan.he@linux.dev,
 baohua@kernel.org, youngjun.park@lge.com, david@kernel.org,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-3-wsw9603@163.com>
 <b0320d46-3790-4f72-81e5-402ff3ec9d7a@kernel.org>
Content-Language: en-US
From: wangwensheng <wsw9603@163.com>
In-Reply-To: <b0320d46-3790-4f72-81e5-402ff3ec9d7a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3B4lxZBVrebH3Mw--.50259S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW3Wry8KrWUCr13tFykuFg_yoW8uFy3pF
	W7ur97AayrZryUKrs7Zws5WF1UWw47X3y5JFyIgr1YvFn3ZF9xKF47Aa1UWFyjkr1kGayf
	XFW8AwnrZF1UuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pNQ6GUUUUUU=
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC+RRWXmsVZHSIswAA3w
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E144518000E
X-Stat-Signature: arjtt69yspsmc4bi1z4ojbndsm6wnhiq
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796564111-436283
X-HE-Meta: U2FsdGVkX19j8ufZeOVJnzk6a/4vYRFlWE/RNbIWrbaQv+73Zs+48pY9/1ZbLl82U8Svd4XGBrJ7vtKbOyIh2nb8k2sfVQ4boOBH9QEnvWjGKy0VkfqILEPR5D39CpkIbXrop5OF7f0kgOpCdYj5qtCsjWCKlTNVpzKTEaqwUpHgS2yEN3jG5fujHyrT1VcscSNo8vVwHdwrzwDRrs32X5jxNWt1LNfXG1z3rTB8F3kcm4eIt7OJ0yXrLNVWRwcy4Sc0f8v/6eu2iz/MGuRWtO2SYApovHzIK1JHTspnWoceyCWdCywYxT6vOrpM9P+gkLNR7lLsqC4XLeuGYeyoe7yIJklg0e2A7lilQqn/yeksJN63iGYiksQ1UPRlk9CfYHf3p7ymIMtyOr3FHkbKgm7l6Ze0+N7v76E5eR03LyTK/7CsB1hg18swQtaUNPdwaz5PceJRz0WyAvDw7A3GTv9aE0rC3+Dn1sE1n7e+pDD/4hmOqIckDejSTvGO623qHiA7QybyaHJ7P7gYCFRN4ZqOyXjYsq9MG5c1gJR8mMqu6HZeRxsWSSJs4ymeCNHdw8ei/diS2qz2q33nuhufl/IobPPNH+/jvSvaoRRpbS0D74++/WAOemKIcPskKb8aIAFv+g/Tzb/exG8QubOKiY/8QEpKtLSXQEdm0qwblGTUgtmoSxlddWxUROnWGVIhhEyG/oBam7EWsTDyY9Hd5BOyWQH1HEaP7R0q8erJr+7dexlhzWLKIAJ34pNRswUoP9hfRKMbWFEJgfPR+ETrwBNq2CDaPGpQzIYQDehCUiyD5D8pHdShUXYiJqBICzunEST6xe2qP5NAmQxn8dX8Zi6jyMYXk4AanjSlrAzgIyvpk81S1rwNR1IxuKcisJ8JgsInZTYvxowHdPpaCnR9qq5lRuhwAvhYCpzFmH86TOcQFyaoCJ4GzwWjpQR3aSSHJ5519ykWnck2A6t7BRv
 Zp4iXoYZ
 w/TntAqKY/U1+vXyvmASW4TniuZ44vLdFgeSDmu9k9S0Wjik2Nt8MiVbhouLF2ADNd2Wtzv2syHCqa7Nwbzi9Os+EP37UN1dZjwzxA4WYwZPpyr9F87/KJnTuO6WLQVIKanwB35LoZJsKNXmczG1d2xdqRme1M9LXV+Q3VwqfK7MiEyN+zmZ/lfFn0hEPCo1n/xKCk4FVPXU0zF0G8E8tx5+5q4xp+WG5Dl6080zMCB9p/vE3wzQNRb7U6ikn39wjpSIuQPqGKEKoZbpoDJHX/RZoLezygS5jSj37RUu9Jp1R4q87TlH55HDt5LYR/m8lbH95RrxLsAswAYLomLWOlli4tliskxz5QzVe/4+XBCJmFf4unu77x/s7vvJrdkwOadL5jv8Wpzn3uRGwxjDiv6xGoO0JAK5sqWOXG1ikT1j99rH8Mv3z/i/s+/SIBG4DL60QphYB7jzzuqUs1zLj5WfPnELHTS2KfmdLZVkhCaQckoQwlVwciYFQ0qog5WEPcVQn4EVJL23A5sy6Q5AOOzNyzvhJ5hK1USbaxek652SKHkPi6njA9+dM5zAtgPcZ9IZwfZWVgw0WsboPq6Z3xkrKx5fGCD3ySwS6ZkMlgpX49vjd2ZZRGgirkvVRDh5t1mIIW9n/bbFqKWOYnVeoRhUsSEpywno7fkpckbgd3vcH4j6LDW8GUc6YcZQmh71Nuhmm1ODBaXuuLpI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 17:06, Vlastimil Babka (SUSE) wrote:
> On 12/3/26 15:23, Wang Wensheng wrote:
>> It is not uncommon to enter __alloc_pages_slowpath() with both
>> PF_MEMALLOC and __GFP_NOFAIL set during memory reclaim. The original
>> warning was placed where an allocation attempt had failed, intended to
>> alert about a potential silent stall: with PF_MEMALLOC, direct reclaim
>> cannot be performed, while __GFP_NOFAIL forces the allocation to keep
>> retrying.
>>
>> Commit 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in
>> a more appropriate location and manner") moved this warning to the
>> very start of __alloc_pages_slowpath(), before any allocation attempt.
>> This causes frequent false positives: PF_MEMALLOC allows allocations
>> to ignore watermarks, and the fastpath only checks the low watermark,
>> so the first allocation attempt inside the slowpath is likely to
>> succeed.
>>
>> Move the warning to the nopage label to suppress these false warnings.
>> The following calltrace triggers the spurious warning:
>>          __alloc_pages_slowpath
>>          __alloc_frozen_pages_noprof
>>          __folio_alloc_noprof
>>          __filemap_get_folio
>>          ext4_mb_load_buddy_gfp
>>          ext4_free_blocks
>>          ext4_ext_remove_space
>>          ext4_ext_truncate
>>          ext4_truncate
>>          ext4_evict_inode
>>          evict
>>          iput
>>          dentry_unlink_inode
>>          __dentry_kill
>>          shrink_dentry_list
>>          prune_dcache_sb
>>          super_cache_scan
>>          do_shrink_slab
>>          shrink_slab
>>          shrink_node
>>          do_try_to_free_pages
>>          try_to_free_pages
>>          __alloc_pages_direct_reclaim
>>          __alloc_pages_slowpath
>>          __alloc_frozen_pages_noprof
>>          __folio_alloc_noprof
>>          vma_alloc_zeroed_movable_folio
>>
>> Fixes: 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in a more appropriate location and manner")
>> Signed-off-by: Wang Wensheng <wsw9603@163.com>
> 
> This is just shooting the messenger. The real fix to this issue is here:
> https://lore.kernel.org/all/20261201105733.18997-1-jack@suse.cz/
> 
Thanks for your reply. This is indeed the fundamental fix. Hope it can 
get into the mainline soon.


