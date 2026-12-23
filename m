Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 989AF606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRCayhZd
Received: by kanga.kvack.org (Postfix)
	id B15D46B05BA; Wed, 23 Dec 2026 01:25:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEDE66B05BB; Wed, 23 Dec 2026 01:25:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2ABC6B05C6; Wed, 23 Dec 2026 01:25:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6E63F6B05BA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:25:25 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BF1461A060A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:25:24 +0000 (UTC)
X-FDA: 85574260968.06.367C430
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8D10A140008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:25:22 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XRCayhZd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798007122;
	b=NQys2hHVWoSAKLQkeAQjSy7QurOPSdqRewvFMhB6i2dvcu33pLASLgAZEZE+dbgCoFMnAH
	peR2QdS9BHWSCrugCls9JzLlz76B+i2MuJj5cXtOEpNBv/cS2KvXwqc+r2vXn3nphCjTxV
	FEbrW7708YV9emlEoylTkOwlAa6z0sc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798007122;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xskrfQa5UaOYS36MeExrcRM257RbYM+m5PDDkdHdPAA=;
	b=SSHk4vAV2ubhE2tLThoCrPOI8IKgQcFbZEr5ixA01TtnB6ma9jNsQDNJ4d+Sbj5eKHe8Hv
	LJNjzjnY7ntYVL/kbY+dgH2ZIMo48As/yZO9lU1FbFqbFItYGoEyZvNgRSTlSyRKPZf4N2
	Vb97zHldXQFcVm4mBP9024lfrGh2D8A=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XRCayhZd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1DCAE618EC;
	Wed, 23 Dec 2026 06:25:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBA61F000D9;
	Wed, 23 Dec 2026 06:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007121;
	bh=xskrfQa5UaOYS36MeExrcRM257RbYM+m5PDDkdHdPAA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XRCayhZdXFRQo3amKIQWU8A0uLKjCmc3amt4l+Cb/lC8Pn1bswxfVRn+JneEeyd/r
	 ZSWyQV25rvxOyGRzv2O3mCb16hSXvwaKlTS45+H+9EHlgL47XHQw979V/LJ2EOSOhy
	 tMxkdkha4PBNYdssJEf8V0bSq6n1KBA5uUypkEa0/oabZawoQ7H6XCQPCv67Pn4+qx
	 9Pay6DEy2Uv++V0Oz5VNXLjbE8tFDW1C8jBy1HK4G+EjOFz8wZnXZXvabAWPDtzl8z
	 pQVlPYK71h03hXRnhG5DOIu70Auo0YDA/EO5LuyjXfWDXlyD6hAmmo9ulfLfG2q0ZC
	 yAfWqpIOgF5iQ==
Message-ID: <c378c438-7099-4003-9339-4a814bf5982d@kernel.org>
Date: Wed, 23 Dec 2026 07:25:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mempolicy: fix TOCTOU between access checks and suid
 exec
To: Syh-Xiong <1850029304@qq.com>, gourry@gourry.net, ziy@nvidia.com,
 akpm@linux-foundation.org
Cc: joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 linux-mm@kvack.org
References: <tencent_B481B41FF2D3D7EDA8645F0E6E5CD5D56E05@qq.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <tencent_B481B41FF2D3D7EDA8645F0E6E5CD5D56E05@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 8D10A140008
X-Stat-Signature: nsjf9jgb1bbywazekqd5xhjbf116egwb
X-Rspam-User:
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798007122-447850
X-HE-Meta: U2FsdGVkX19sYq9ikawMf/5IaYv9fTOcgT2ElrAPWtHlLDx2DUadifoeE0AABfDh+QVYFkIDJl4NRcKaiD+Zr/rK1xLr4oejtvRe+pVlbv1yNC1xDk5rx5XDHCLWjYibyxHOrwVZ/GL+CeNiDXZkw/U7dAYgCGw8ic4x6fHUrtBCtBy3Q438MZV9sGqFNuIppytts4CZE0LnPsfGXs3HvBqqsbtlO+T25LCFcQlVjriPY7hHo9nXOJrN9efghf5jZr8Qg7PTnaE/n6ye7tp1rjKnl/jljCRwdmu9xYdKjzP49UQC0eEF8OpZW52ahrIuf5zR4oST9pTeJIog1p2gEJnAqhWwC122uevw2T1QCSzLGY3lyUvzMI+F/B1KJRh1/qWVsci0Yn19tqXryt/YHMPejV5I29HQf1jrGL/o4nNQf+nMILYq/uzCxtX19D434YuZDMZOz7DtZ51I40esugvDxv8MAFuOtSq7sCbKtZz8VEDJWDmA9ZcZlLhK94VLN5wdFBE5RtGoAha5GI0fTMS3VTV6xP/I2I0d+cjXeTL8o6XtQn7Cw/GmpaeIW4daSwuojZ0TAMVyVyJ19nYlAQR5jZ79Y0pMfzXGcXmZ+3RKQnr2qg+N6yyuAj3LE5bgLFbc2ao7p+I8pjmdKuIgXG1OLYb4Imr2N04dhU0dTVxf01wMM09jZ/nix2jTwwvo4UB9t3ODnt8Gs//MZdv19B/Z2/mzDGuGq9wKQWwgvbS/K9oY62t+D34j8lMgQujKTrJ7Nv0Rynv1DE+GI04mv5XIEaEcZuGKzGrsAKNiHYRFfVWcrWIAVov7uDdUKazqOi84VpsiSrdTP9nEvPQwpwFKR6Bc1lRF7J4rE1t75ltjfAhxuuwHuSGD/A0cjUMXxCgTw7/sveQegkpEuoS1qjasD6TxRUkudJNhyX7eGqedLu38BLF7AwsRtpXdsJOuI4Kwfia30nKYGjtWPdm
 w2zD1set
 1fgFIXA73apoeStFebN347JIXNCK9PtXlorepb/5XxRGyc8QrhVg55NP8A/0FC7P+ZVH2ExNcVmqVSKbc8rmMqyeVCbS0rcHCjz759RZ7v1uukGQPOrgR7g1KjA8f2tzFI62Bonp14yU+2RJG5CgILOZ+PzslSqCyG/0HJ0NJ6BLG6GsrS8xXFIy4Ykg2Dz0ueotaNgFfbrI1TAWzZK20AH4xAFuskXu2SwCE/EgUn+cSFzWIAb1Ty35yXUeG2kvjCiN9L+mRHbWenuysw8BNg3w+Il8ODqZUjLmc3GyoHy41SdkuSvK1X9A08Sak/l1qKAObGpW9oazF84M8Lto8fIcIpfeUQHndFqliLspDXRoiQyHF9+0LDW7cztFy6jNjMiHjo5R44IW7yUi/VWazyeCJZ6CJZ0ki1jO+emgwoDSaW9Gd6VJS521cL14/z9+cMa2ddez4qkw4xuJ0bQ6dGJ5HvWiLhi9BjHatkw/Ja1Ke0VP5Wx+K51Wba/LJTmrgahP++Jri0zlCaccrlWBqK88v9kc6Fi+qV2eeHy8iu3k6tiqffDDel+vGarC/DVU3/x17sWbnoOxqSdnmoX7F7/AbMjqPB1ghR7Ol
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 12:53, Syh-Xiong wrote:
> kernel_migrate_pages() has a time-of-check-to-time-of-use (TOCTOU)
> race between its permission checks and the actual page migration.
> 
> At check time, the function validates ptrace_may_access() and
> security_task_movememory() against the target task's current
> credentials, dumpable state and mm.  At use time, it calls
> get_task_mm() and passes the resulting mm to do_migrate_pages().
> These operations are not serialized against exec, which holds
> task->signal->exec_update_lock while replacing task->mm and committing
> new credentials.
> 
> The target task can therefore execute a setuid (or file-capability)
> binary in the window between the checks and get_task_mm().  The checks
> observe the old unprivileged task, while do_migrate_pages() operates on
> the new privileged address space.  This lets an unprivileged caller
> migrate pages of a more privileged process, violating the access
> control established by the checks.
> 
> Close the TOCTOU window by taking exec_update_lock for reading around
> the permission checks and get_task_mm(), matching find_mm_struct()
> after commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race
> between security checks and suid exec").  The mm reference returned by
> get_task_mm() pins the checked address space, so the lock can be dropped
> before do_migrate_pages().
> 
> Fixes: 39743889aaf7 ("[PATCH] Swap Migration V5: sys_migrate_pages interface")
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

Hi,

please not that anything non-urgent will be ignored during the holiday season:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

