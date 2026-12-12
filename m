Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E16B3606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cf1/adHZ
Received: by kanga.kvack.org (Postfix)
	id 783756B00EF; Sat, 12 Dec 2026 02:14:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72B2A6B05B1; Sat, 12 Dec 2026 02:14:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61AB46B05B2; Sat, 12 Dec 2026 02:14:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3933B6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:14:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AF58C80C5C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:14:34 +0000 (UTC)
X-FDA: 85534468068.29.CFF8496
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 09F97A0007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:14:32 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cf1/adHZ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797059673;
	b=L0zK6mKciOzkCX0FQn1zrLxXxcwUoVnuC65CZV76+e/tXfX0mzR3Eqq00vbXeVxlTT3YiS
	3B0v4xMjSTuzHlZ077wWIy1z+XKjq2hk286RgSPw1PwfqZXbJnoytL3xGcy0kQIhofNR1q
	IOr2XTJQPZs58NI0JzNEwrJ/bbYi4sY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797059673;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qjXJZBC1ti0T3cJ7Ar9jOmDUxS/5toXt6718u3248Ow=;
	b=zuWG5lEx0Uca3x7OkO/9zVDr+OXKHQ/kLZfbPX51693bNqMWzlT2vXKm/6Rotid5/m9LU3
	nhWwwa3CSTkuHwLst8/fraV+GXC6exRRMTKhKequtJJXCOS0P5ejVz7JHyI0hv4ulTS/eZ
	gKStiqXiZoLL5QpzUSuJNzCB7QQqDpQ=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cf1/adHZ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DDCD160CCE;
	Sat, 12 Dec 2026 07:14:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6C01F00936;
	Sat, 12 Dec 2026 07:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059671;
	bh=qjXJZBC1ti0T3cJ7Ar9jOmDUxS/5toXt6718u3248Ow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cf1/adHZYYZaBdgHNV/glm+GglnNQo0YpQWFzJit+p29YlP4Uemv6TZnpxpphZYXP
	 WaUv/UBg8hV5BiGhEp47CCH7qLJVxAF76KvV7y8WvOLkX+JAEWqGloeoskCu++hFzP
	 kAdMHijluQOzafdn+3QG/QI0dRVhTv6LWjWepexkwzvgmr8LYnErfKjvX/SYg2aPEK
	 JLryBDima/t9LHYTixtCiqj0X5PGhoqeJ1pIpyU6pnJnKTzSzSB361dvEijUfDSsmG
	 02nz7Zo9xb/z+3sDo4YCo5XjHJJmpSOUAogTVUDekkL51yWbv1jwu3VkNbiT+CtKM1
	 4B1eEQg+67AbQ==
Message-ID: <sashiko-outbox-265154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memcontrol: migrate lru_gen mm for every task in the
 taskset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ridong Chen" <ridong.chen@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Yu
 Zhao" <yuzhao@google.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nick Desaulniers" <ndesaulniers@google.com>, "Bill
 Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>, "Steven
 Barrett" <steven@liquorix.net>, "Suleiman Souhlal" <suleiman@google.com>,
 =?utf-8?b?SmFuIEFsZXhhbmRlciBTdGVmZmVucyAoaGVmdGlnKQ==?= <heftig@archlinux.org>, "Brian
 Geffon" <bgeffon@google.com>, linux-mm@kvack.org, "Ridong Chen" <chenridong@xiaomi.com>
In-Reply-To: <20261211071357.3145640-1-ridong.chen@linux.dev>
References: <20261211071357.3145640-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:14:30 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: agrtkrqya9wxwjymotp8fsinuhn3ofow
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 09F97A0007
X-HE-Tag: 1797059672-936127
X-HE-Meta: U2FsdGVkX19AwPJlzBNKk0yYKeOt+6wmsBe6H3l30mgRAIzzeiq5ofaJHf74S1CX921Nzw7gzi63XdQMArLWcXnYVBfuTpYdyS0VqMwyJtSD2Y+pDD9YWSYrWxdQR9DbVkZHqegsqaDvM5df/GzPCUBkBillWdn2eNlmWQAbzm42j4IhbsTExsG2u7y908yFhYnl7LWX7uqZqSCgAP72L5st1xv/GSUQ/jFMxhhupvDuqW3as2lyCzeMKHdZTo8SEMLBkN5cgmYUKo4co0BIERcl7HF9nSp7MIVYNBK8kRbpVWh3SxhJBSwUuL7tj9Q43a0Njc0TdZK8ncPwLeX5L04IRCybI8NH8qVbqcaWN6HgMnsKt+yXCIPjp0n0zd98kycFoV0XrRDU5Gjey2/0/4saOOk07/6C/ZDoOxCFUwcYgdvSZiv5pFC8kMxK8PtCk1nlpwUm/Yy1/qeMEYRK2ytijz14lYqWEqca7DFQlL1M4xGfgP2IQDRDCV3rbw9mXp9Zkqo2EmSCmjcaiZrAfscYNkUXyPjh/9MB3E96xREUJoSZjv36TDXsCSfzDdKPDdu/DFRtUB3umL19pwo5NQjz6jzOBR3wsGcN5jZaD1Fe7uL3qmmQpJO9sKmPiZZLO2OeWeOb3wr16yVnqLL6rWBWagEax/RW8k1HNUcH2qGzxGWNeVQicOPOAo6H3fb85o7Linge9WpUKIiQtTndBKoJZIUey9QkSf+AarXQRvYTaNZtfgtxjDlRBiU6B4otcXntayNdIYKIT8AEv0ncbDdOD5cupJ9sfYgt1iCT7rAWIZ120rHbawaObGdvLa13+xKN70ywD21/nCkGpd/RA4Zmj5dhDoaTE73JuhfOnHCw0vunGghoPreJYP1YqPLWusCyAtfNXSm6KGLU+z4ptoOPoqEJ4JzQUQr43SRK1IdV3XgK8wjTwnEWHAXHy3SyjU0aGniJPk3LilPff95
 IbpyG9kn
 yNOMtT92uEaMgSXZgJppk5BMQDKttKqZcTRqI+e2HcRYC6UMWxJNbDs/UqP+2ZQUptKwN+8Z8ZxxwhpOcVVr/YH1RHW4XJPm/Pm9/l5oVZnihGJSv1PL4XqgsUAZF+D/SELQi44XWvjF3e9JT6+KHUcMsdgEXvSvhLCOHsHzFZRsACjGxVL1xggd1NJ0EyY/hfV2ajWAhUJFK991umfZ0m+3k9CIca7o12dm/mFg1ibeN3u6Jd6DgCp1x+O/AE3oZXd3vgXMhz1XjhrtzcmrX7m36yOEnR6C3mmChnf3TFnAnmU8h20ExpEHjh0HGSGG+0tK2OV9hSBLjPJQOdp0+4CKyfRE3+c5o/Ur0wFJT7EW+WKSU9meC549pNscBn82p+jJNUFFZQ3A/S5LRbiUn/jksCyD/Hi/g8g6K2bdnbYz+w5nA4isjrvVZ4KOxQetpD5E7UmBomM+eRmFWzzw6ZL8C5PG78opo827wJtLZmMUEzY7Wo5uQywySeZXCA+fs6ehQ47h0KYvnTv82wO4CY/Nr9Kv7JGqWlFNd2pIu4gkw8Eo/8XbBJXoOotASaFT6BGkkEE8Au4L5xK8S3PZiE1MksvW0rPJdg/U1LZSpBBNYM1I9vc3s4HzmrY8iQYrKjlEQAKJ5vF16i4AsNXYbH1b+2tVDmYmaTW+6/cxinBZWXfxHco0kmGDqXZNLGY/wAJ/5zV6CSvbAL3oCi+UAB/jEP1lbI/B9pssLU6FQPsXXCeKHEIuQZOnH5HPwOW6NhlNxEiZHEjbmq0jGFd4P6ooeyqfv6SDT6YDqwkW1frR3xn96tnjOvF6YTY8FeMK9/ZUNGYYm3S9Vsiw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memcontrol: mem_cgroup_lru_gen_attach() uses wrong Kconfig
  guard
--

commit 5349f8d4803e004d71b5e483b58e2cf697424fda
Author: Ridong Chen <ridong.chen@linux.dev>

mm/memcontrol: migrate lru_gen mm for every task in the taskset

This commit updates mem_cgroup_lru_gen_attach() to iterate over every task
in the cgroup_taskset instead of stopping at the first thread group
leader, and removes the now-unused cgroup_taskset_for_each_leader() macro.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3db9a0084198f..78671ce1dab28 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4818,17 +4818,18 @@ static void mem_cgroup_lru_gen_attach(struct cgro=
up_taskset *tset)
>  	struct task_struct *task;
>  	struct cgroup_subsys_state *css;
> =20
> -	/* find the first leader if there is any */
> -	cgroup_taskset_for_each_leader(task, css, tset)
> -		break;
> -
> -	if (!task)
> -		return;
> -
> -	task_lock(task);
> -	if (task->mm && READ_ONCE(task->mm->owner) =3D=3D task)
> -		lru_gen_migrate_mm(task->mm);
> -	task_unlock(task);
> +	/*
> +	 * The taskset can contain many processes, e.g. when the controller
> +	 * is enabled or disabled in cgroup.subtree_control. Migrate the mm
> +	 * of each of them. Check all tasks rather than only the leaders,
> +	 * as the mm owner can be another thread after the leader exits.
> +	 */
> +	cgroup_taskset_for_each(task, css, tset) {
> +		task_lock(task);
> +		if (task->mm && READ_ONCE(task->mm->owner) =3D=3D task)
> +			lru_gen_migrate_mm(task->mm);
> +		task_unlock(task);
> +	}
>  }
>  #else
>  static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}

[Severity: Low]
Should mem_cgroup_lru_gen_attach() be guarded by CONFIG_LRU_GEN_WALKS_MMU
instead of CONFIG_LRU_GEN?

On architectures without ARCH_HAS_HW_PTE_YOUNG, CONFIG_LRU_GEN=3Dy leaves
CONFIG_LRU_GEN_WALKS_MMU disabled and lru_gen_migrate_mm() compiles to an
empty inline stub in include/linux/mm_types.h.

Because cgroup_taskset_for_each() and task_lock() cannot be optimized
away, this loop now takes task->alloc_lock for every task in the taskset
while holding cgroup_mutex and cgroup_threadgroup_rwsem, only to call a
no-op.

Changing the #ifdef CONFIG_LRU_GEN guard on mem_cgroup_lru_gen_attach() to
#ifdef CONFIG_LRU_GEN_WALKS_MMU (matching kernel_clone()) compiles the
loop out completely when page table walks are disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211071357.3145=
640-1-ridong.chen@linux.dev?part=3D1

