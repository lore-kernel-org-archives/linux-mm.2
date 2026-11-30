Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D962E606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1fJE9Pa
Received: by kanga.kvack.org (Postfix)
	id 010E36B05B6; Mon, 30 Nov 2026 06:10:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F03F56B05B9; Mon, 30 Nov 2026 06:10:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E197A6B05BA; Mon, 30 Nov 2026 06:10:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C75CE6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:10:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5D36414013E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:10:25 +0000 (UTC)
X-FDA: 85491516810.22.E607B90
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id A4831140004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:10:23 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X1fJE9Pa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796037023;
	b=R+qZRWlKO4v0tFp7gjcPz+1crmwmQPzcB6Yi0ShWPK8MUOGPPHDOM4QaEXfYYtFtzi0Vjx
	pJcEBFr8n6s5DFrR9xl7pgqBxkdBKT68HBigUNIMiaGWcF4d8Llq+XW3cpBkI/7lj8Mufw
	f5RTYVG2uwDmmV5OMjWH09aK0PF52yE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796037023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bc8+pqks/BiHSId9LJ1soAdqlUQ2eu1i0FcjOvJ6i9I=;
	b=0bGZwuwHVSDr9ztcICEDn+mSubiMwvdIMu+ebtVocoVYRe1wqoVXrzdvs85Pic1sArmEvf
	FjowUfopQS1tTwWbXUzc92XDNSnKzPO5cOqhNm1GxYPV2AREIOWJQZZ6W9c+77z1XrOwVD
	yWej1ndK9VYv8EUFDfzeczA/cr/1Z+g=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X1fJE9Pa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CCEDC4326A;
	Mon, 30 Nov 2026 11:10:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14C11F00896;
	Mon, 30 Nov 2026 11:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037022;
	bh=bc8+pqks/BiHSId9LJ1soAdqlUQ2eu1i0FcjOvJ6i9I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=X1fJE9Papew0BqlbtiwgPTKni1yeXyb6ZYrEYq2EngF4ovMo8NH5eusg+Rrae/XY/
	 DDbgvmHG+q2syiKQbILqd78RWOTLfsWVLAZAmSWkw4jqaZGr2RZRaVfqkussRWOsKF
	 t6NI6mdRj7O2jv5r3Tz6h+CLLyiWsZbLWtF2y9O7mFFMt5LPhXZyPT+w7M3/gmRe5f
	 A3UPkfrp4GjnGqyCDKHMi96445MUpru2x74HGAGXbd9q7LEhRsZHRb5RGeurAGp6DD
	 zbj0VdpThtQIdi8ZTWthmk4FW6mrRJcb+4N0VnjU0p0m6aLCkTPSSzSSf4QhLKkvoI
	 gMkjXff9D/ocA==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <hongfu.li@linux.dev>
Cc: linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>
In-Reply-To: <20261127-for-mempolicy-arg-v1-1-525295a1b31a@kylinos.cn>
References: <20261127-for-mempolicy-arg-v1-1-525295a1b31a@kylinos.cn>
Subject: Re: [PATCH] mm/mempolicy: remove unused mm argument in
 lookup_node()
Message-Id: <179603701968.5630.3711045888475281151.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:10:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: A4831140004
X-Stat-Signature: tsepiqx4dztiobwy4js4i1ngq6q6a3m4
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796037023-538985
X-HE-Meta: U2FsdGVkX1+BPvldViLYC5H29fIz8P4dvyvrKw9DSBJKg51zG5rA1eORG7HBTa5o7cntjGB5nitj0YrCTo7TDKCqd3GUDreahoiLy4Sf/UMxg7FW5LQ10kqQ5B0agxwU9iZN3J6D0NZc5VORpcTOwfildQ5WoUG3IBHZjxz3IU6ZP7cCA+S34cjrf/ricPkaK+kke4StM9/0PovT3w8NQoC+Cx1vMo1LwWHxHW+1oT112KfVPNI8a07YTmBx9gVuzXyh8s/TOAdRKeb+DllurDM8c42lFlTqx/ieZBCfOsk6i0ZbsniQhOTOCJAOM/TIX6xWSnhfjN6ZBOEMMVq4jDiFSId+aquK+rZFjuftyVZg+BcoSca2tCBV+HXZK71p7raLjqMP39XUcKwjp8mVYyhR3RIpWvocrfOqD0xHDtSZdynu4acWNpXiTRrp5zwo7yy40jC6qwzAlvwLaY/Eznqv9uK4JzBfsYebErmCndhb1bbhEft/QCiiJ6TdWUcXb1o0OTDeeqfvkJ+8UBRVuk25PnE1NjvuFhts2uhC78FL+mZ+Ai2bSm1rE1kO3o3H7ZiCF4uBKJHl3/7dYkTm8uVURpswPW4edfigKztkqKXVpUJ4pRwCmcz2g+vXnYIgRC3+vJ/2JCRuRLSnZPKv6/xCIbgLZ5T4YamoKQZY/7kvIURo61G9gU4Xa/Pa3snTN5M62/glqklko0SXZZx0J4XjXETN63uMKfpig81r2VD60R7oT+LAi/cQEaJUGOGzFqBmA3g3XAcuRVTiIsQbkzwxw+yAIJ2GX0qimHAK1tpLqUgCizjbdTZewiNWL0ChhkIfc2fEc4N5aoRXuAptAL0JLRx0Vaw9CzMsQA1bK7RxZrR73jwkqfFwtJreOTVU4gXZVS8hLQ2m0BUw8lzwxPplM7oJwFkGwXKVvDeFgugL1Eh0I68xhdULYUDrX/f57+xVTURBOYS0qs4VTia
 XE+cHPOf
 oSiy6azEqVY8ews2LOKGsGCY1YsYOZt1pgtFeUkRUo3A7pX49n3KCK1MhNifEYB3N4FDxhgbOZqK43yVq38gOSp3hAVs1wdJrAw09B7FGRMuZ2aLhz+kCuhrq+iR0tvMXYisBiosyGkBMy0LVzDdRk8kqLCPYU71FGk4AbWKXs4q88odrIUs2VzeUROdSSacl/FCgUAVvkYxNEQhe8CRGC091wf+wDtVWM3k2a73zfZcqfkG0so++EltdNq4YGjLQkG7/di5XHecIUJFpCojDiuZs3Uh26da0CZSEcYryIa5IP1UzQ5FVIJj8vGF0+sZGetbMWlt78qasK52CKdI8Cg5MQA5xLSmAUaIS8m7dR2BwVoGnu3MvxJozkmZNfkS78bVBDSzKTeMJ4+0ADBYQSxOMaSuuBPnk96Dum3PhDmNhvYAKfQuSl6etoZQrrwbi/iyiRRbuiQBp9MG0sUMqU/BN9UIdyb82DGzKm9SLsLQBBiJOLKJNKhOwdzI1kCBXFHPqEJlyi9jtMeUL5BKd9odAk+9yO+2zSnpA+5+VTir80NDySYnKv7OIOPlV+EOJdjhxUA6+06UiDSsMuCho8MF6Sw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 18:35:46 +0800, Hongfu Li wrote:
> The mm argument of lookup_node() has been unused since commit
> f728b9c48d56 ("mm: change lookup_node() to use get_user_pages_fast()"),
> which replaced get_user_pages_locked() with get_user_pages_fast() and
> dropped the mmap_read_unlock(mm) that was the only user of the argument.
> 
> Drop the parameter and update the call site in do_get_mempolicy().
> No functional change.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: mempolicy-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/mempolicy: remove unused mm argument in lookup_node()
      https://git.kernel.org/mm/core/c/cbb20d18

-- 
Cheers,

David


