Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15A65606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtDJWcWE
Received: by kanga.kvack.org (Postfix)
	id E87296B05BB; Fri,  4 Dec 2026 10:31:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E37DC6B05BD; Fri,  4 Dec 2026 10:31:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D744D6B05BE; Fri,  4 Dec 2026 10:31:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE3596B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:31:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2F2B6A6AAB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:31:30 +0000 (UTC)
X-FDA: 85506689940.01.5DBEF35
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 82830140018
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:31:28 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CtDJWcWE;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796398288;
	b=JO/5RAplrJwx4VvA+Ovvzt7GH05hr4AaDYk3L5+xFSMhiB+ko68nOWUEhZ0XRtpWVGYOf1
	bC7z83IzjIuDRq5BtT5kjc8HpvcM/xVHD9N/R5N9tYE244JhLUhDWZUklu6BvPBLvG3Dhm
	pFAeO+wB9LOG2LeHuiAgRmBI8eLcEl0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796398288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T63TRVkZWjIwIqzuGyfhpGqBTPjQlYzzbZlQUOZ1P+Y=;
	b=nzsza8b/+MNF7maJhQJtU3bmxGZRjXPheuKgv+6290rcCCBjnco4YWTfAdfiA+zlHSPVyd
	Kdtq/Lue/n5nNpdVC5Ykh095KVkSjmA2UZEBVLIFJc3R404Nby/6BH2FAs0yMsECuxgmRn
	ysq3eZZ7MoQX6uqYn9rUize5JpljaOw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CtDJWcWE;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15D4E61F26;
	Fri,  4 Dec 2026 15:31:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F4F1F000C2;
	Fri,  4 Dec 2026 15:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398287;
	bh=T63TRVkZWjIwIqzuGyfhpGqBTPjQlYzzbZlQUOZ1P+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CtDJWcWEP3IwqyqYTlVTXIcI96hrzJcwGb3i6yWzIRrT0yaMr8L0b9Hmhr3lJE8nU
	 OJWm+2SEopCrtQWXSgOxuR7ydp5bDjOTu60sHEGn1xekqSJqu7hk1Aw2zYW1m8w1Hu
	 12igd5Ieds1Uc8CsPjDL7NZpILaWSjO8FiV5WLwB50iShvdNgsHXZmcsK/BGDoaT6j
	 vmejUYbid/QpZ08oiuvY1M3gGxHMLoC/jVQzx9qajh1zwQfGvj+D3BUcyjIbG/ldmr
	 kqMUleinXm7cMEiR7WGL1gRBWZmlXhYEIgzeCFzUcnXTFj15F6IEJ24TKV4ZPaXCmv
	 /AizMN1rFBjKA==
From: SJ Park <sj@kernel.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 07:31:20 -0800
Message-ID: <20261204153120.583277-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 82830140018
X-Rspamd-Server: rspam03
X-Stat-Signature: 9kdpbxnzfajdzufof3x1qd6xxe4635ub
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796398288-542443
X-HE-Meta: U2FsdGVkX1863viGqEjPsrQ18Ne2lSgOjG63umOQdXfNY31vOAfJ3UmLwLHlP4rScVQA1a2aOoBVhbDT2YDSea/XA/VyEEF7YTlIjNYLcMheNxQvSirJ1BJ+bTCrCddmdTFf9vMg61SDHaoMMFeQx1/e07MXigpWktmpsUBbJdZ4OfAIbKgImHD5KXnk1rO+0RSOIFxCEDTzKZoHZN2q6YEIxY0q9Vk1cRrYjuSaTXgIX/NjLhKvG0MAooaDjqvQ5BVO8RFWoTbvLqMXV3r00V+XtRpNBMNyDMD0H/rrBgIApkPBq2f7WmYSGM3/0wbgJg3V1+aAW9sHmx8EjCGpFfBwnxfT/rGoZwgXFx9OIryqboNB6hlBBrE0YhUr1U+GH79ZKqWxybztYwCqO3J4my8VkFfcSXcLZlE3CDgM619W6wn3SHQVT5P+/B9+DRM3raLBncU+javR2WpQgjnwCePNpVzQCk5xnJfZjVh6RSci8eWHdwwwlzX+wIDeGyIHJA0rTydZJQYgWqJUjcSK4cYmMS8AVhlp+o22GEib4P4Ji0Z2l9cLXABCkmsWrNjCasEVsG+VAvgc4bXmUaAaTzSlhQ+wJCQbgF9tNOd1Xgt440J8b/CcJqfge3elJ6pKXx+fkZAMsBYmVIj1JNnN9kwanJ1GJwopCLytvivmz+cc94ppEKN6dl2E0BN9+JKZlOm3zIZB0Ukuz3upTF9M2msITlJaLsAWW7CTuDIzKNov0UJsu2cQKcvV8Z7Dgde5GwD2qIuv+fdzGUvrCnjDqvgtCoKvCJVGGxd0jpzJwy1hTcvMJhhV2kMQb8epA1kJ6dNKkNDvok0fAmOgWlvau/R4yeHgyJSewW47RFg1wG2xuCXfP+aiKot+kn66yK93/JFoBTFo8eOaZOTC8w6zWIFkXNr+3ubSLlBxIlc12V17l8EFInc973+X82GY/Y+/agw4bNzd/3QZNrXmfUS
 VHmYntZv
 mZQ9MZDRC5gbXr1yF+b21TgnNHdzIkV1jtROU60AmdCX6FktF9vdQ15V0CP0BnQgztyKKg34FGvLCvkajrrC7N5nGR1vImCx93aiHxL1OpwNWvjmwt8ytkjMD0cMLedH9ibcFOfih+HqcVZzEhqdSpizRRtg2tRV/9TdRLKVXmwy1ss8BDcHxOCByMa8dDBnoZuaB5s4rKZDdn0h+PTq2G4koT5n09ooAIjgSGHB747bpBkbyQlXKlK2DMb/ig4wjZdjCKhSPXK1SQK2HLKuZbZ2EpyVyiorxLg+lq2c45AEj3GzVIRIwPdUq0sPGlfy7QNY+RhW2LmuBQmJ+YdT6t7agfI5ckK37/v44Cd65Tf1mv4l2cQubnSp+KvEfj5MNeZS8K1dcr6YZV1bQv5zFyYM9ZDsp6eFzAX1Cwc+Lf+sf36CLqplBI+Qx8oGzyGDdtlua2LqkBSzngfQyezxi38J6zNboB7NwiUoS8hAPnvs5bKAr3WDQ2188JwQqedRpNzKFgWS5azB2pBrw92ZPruBG1sATpFKjkIWe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 16:02:39 +0800 zhaozhengzhuo <zhaozhengzhuo@uniontech.com> wrote:

> Fix typos in the DAMON sysfs selftest failure messages:
> 
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
> 
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
> 
> No functional change.
> 
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports")

checkpatch warns here:

"""
WARNING: Please use correct Fixes: style 'Fixes: <12+ chars of sha1> ("<title line>")' - ie: 'Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")'
#18:
Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports")
"""

> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Other than the above,

Reviewed-by: SJ Park <sj@kernel.org>

I fixed the above Fixes: line and applied this patch to damon/next [1] tree.  I
will repost it soon (~1 week) as an mm.git merge request.  So, no action from
your side is needed for now.

[1] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]

