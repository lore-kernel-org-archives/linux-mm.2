Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 109D2606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 03:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MJ8oz2yk
Received: by kanga.kvack.org (Postfix)
	id E37456B00EF; Fri, 11 Dec 2026 22:29:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0DF56B05B1; Fri, 11 Dec 2026 22:29:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D241A6B05B2; Fri, 11 Dec 2026 22:29:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D6A76B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:29:57 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CFE301C4609
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:29:56 +0000 (UTC)
X-FDA: 85533901992.12.8CDF8FA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 126CE20007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:29:54 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=MJ8oz2yk;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797046195;
	b=FHH+f0LJufS8r6YZVLfKBb0hWfJ5jAZoCzdOwoEdHDhqGpaioF2OOHOpZq4hisIkY5edZ4
	AS07o0zFZ9bRLidLVFbLtdwNqICTLDbuA8E4OAzowDzczOdeXb3tMRoGkCBZWOWbgsCKhz
	gnikQW66ew9LI8M3864nrSTlIcATBgI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797046195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FsuH4pssbVMfsBNwDE2i7zBQt7ndwS4+2TZDrmlWPh8=;
	b=ysY6ok5513zcnUc86bADa4bZ0XwwEn81URcXSyEc1zoH9om6o2gpQsaboK3vu4GTbD3ySb
	3k8QMTj/wnTIIzflbiGPalWWV/vEp3eb4XT0WvjBhEUxoazVEk8MV0hzVnKcHUY38MzcR1
	fJH1Zl2YGBWnHl8T/LlfEX3xtjNC7PE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=MJ8oz2yk;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0E2E609FC;
	Sat, 12 Dec 2026 03:29:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 344A11F00936;
	Sat, 12 Dec 2026 03:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797046193;
	bh=FsuH4pssbVMfsBNwDE2i7zBQt7ndwS4+2TZDrmlWPh8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MJ8oz2yk7Gbj7RCX3PBii1VVwGGLt1JCmtxpQ4w93CW6D1qfRcxXi0bYI5CXvqbbe
	 sg+25cUzdyD07aUXXPkkWKl4SZbVfWkW+tVB0zD/LFwXEvW//beSLB8x8W5nevOWK7
	 qKRwwel9q4/lPQg9M14LojK+LwUlkGVJvyEpYB4w=
Date: Fri, 11 Dec 2026 19:29:52 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>,
 Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org
Subject: Re: [PATCH v2 0/7] mm: Centralize vmemmap optimization code
Message-Id: <20261211192952.62ff3572288c860bad24cad7@linux-foundation.org>
In-Reply-To: <418F528A-91FD-45C8-B84C-3270F5766E8C@linux.dev>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
	<20261211144116.13a516f87b026440fd0c08a0@linux-foundation.org>
	<418F528A-91FD-45C8-B84C-3270F5766E8C@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zq8aeieqzbgbo9zo8brbixkhswmnioc8
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 126CE20007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797046194-534776
X-HE-Meta: U2FsdGVkX19wJVgMvBRwGK/M792wouO6e0aV6xOs3toq8BvEhfm9lREfAaT4wUy/FQw1NjMR+DiYHkcXgUOfY0MXX1pn8DRYtLmmHja1ldEKxzwqSTMF4L8CUle9y95AQFkrmeDJev3Z9pp7UcBjEOCWDBRyyVCCk3ptwSrKUzaDCuvkTkCMSxNlqSHHbLbKFzdWVq5B0nnQHKkhlRrAtWQ045xPG2W5AoR7XXAy+Mt/q7Uyb2roElx+iPrmyJtnZETFbd4oJXWCAbaoWHNEU4ezOMUcppwUEw6ZjzRaHs3DrKPiGQ3VYt8UFz5kAYmo9sFuAt5Sn1BQwpqgLlYut8TAxJzjRpV5XYpbDAkudL+10AM0BEvCmhz4YUsz3LZrFH3iPD8DXyQ4OE/++w9YNZYQbWXOkIzwROGYjbg+0AwfyhcVFYIUVMYd6sN0z8dzg1rGi3A5x1kRlit42lwnUsy9uxliYMqjB9ZFTubEJ9GEXyOrVSJOzUzkkdMgirqAZRQeYK58MoqgB5tKs8MCIOrS/NGyJcYSg9y+zQMLnNK/YGm9SdC3voaSaX0tq1lOJ7M6gs5iN/eHcfjYYeBtM/pwZ9R+H/jBhNJSM3xphDLEkXYVR2oUjeNtzmi48cXyLYHTfEv6WaHHvq6Xh4e5E/OSj3wmcM4xpyR9+HBITO5w41ZK7wExVPf8/C3KN620sdIXhhhlY5pkMWU1E+va8YrEo81VJeF96WMWpZZ5L7P6SN7dTBd9t/hDWO2MHal2Ib8cAvuT5qZ4d8mHSLvI69i7Ee+3T/luglfDRSX+9RZpJ3KcWaxHLP1PEvqNbKZhWmJLJ5fKeMFkTet6theZ+gR3V9Qoay8l0xV+vfQo/UypYV6lFZsdSvh5+IH6+Xg3ojCMehJx/jkx771OOBpCIX7vZJW92FIK8RvNZKyczyONpxZ6yBLJBC/cfHokN7gB3riqnebjZ8DZwOJVMK4
 D1w9fKPl
 fy6QJJY3ImmR6upmW6fCO+6ubjKkFLhNX6ImIuNE5tubU+env5QUZlhQsEPk23YbNO++IBBlT5FcoH4VOHON9FSPCxKjW3Ybm5Zeb4YbySO8xHJeP/dtKoYu/CC03CmLKoTEjCtvmQ+OQrH1yq4kyjv2mHN0vFGMElDc7JLaz0JJ9I7vt0k1TpjijIbmt94+tlH4PWiaXbIHV93OVdMJDzvO/gk1gXPI/xf0Jd3tJ/cQ9TYn3S5oSfNs8suVgRcHJbq/GB30IPD46tg34NaBFFDrIfGwpOpaEFVBrX2DZab7iNY6HuuimeI2WdFAOyhahnfFbfVADV0NfSyhbmAcHsvyY3X2t7m0chfWWehr+piUEz2COZ/EKf0X+6NHzZYugU4H76pBGrE24c5/TUGhXqEj5B6Eo4Et3hW4fzMlBKEdkBL6LtsgjUheHUeEPfnLs82Hko0hdcS+ZgH4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 09:26:59 +0800 Muchun Song <muchun.song@linux.dev> wrote:

> > I had Claude check the "no functional change" (it's getting very late
> > in -rc!).  It claimed to find one thing:
> > 
> > : The vmemmap_remap guard is now controlled by
> > : CONFIG_VMEMMAP_OPTIMIZATION rather than
> > : CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP.
> 
> Actually, I realized that before sending this series. What I was thinking is
> that HVO is becoming a general-purpose feature. For example, the architectures
> currently supported include x86, RISC-V, and LoongArch, and support for ARM64
> and S390 is also on the way. So it might be acceptable? If not, I can respin
> to fix the issue. What do you think?

Seems harmless to ,me - both sites in memory-failure.c now take an rwsem
nothing else takes, under mf_mutex.  Just checking ;)


