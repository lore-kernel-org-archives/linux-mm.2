Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A5E1606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 09:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zuhb0rCN
Received: by kanga.kvack.org (Postfix)
	id 411AD6B00EF; Fri, 25 Dec 2026 04:05:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C2296B05B0; Fri, 25 Dec 2026 04:05:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D8036B05B2; Fri, 25 Dec 2026 04:05:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0B5E46B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 04:05:23 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 71B6B1C46C7
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 09:05:20 +0000 (UTC)
X-FDA: 85581921600.29.4C81212
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf26.hostedemail.com (Postfix) with ESMTP id BB6C0140002
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Zuhb0rCN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of congnt264@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=congnt264@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798189518;
	b=U4lAlL3imCw1Ld2W/1tpc8SGWVTv3ORjE1rIzvfKdzsH8XNPkL7QqsG6TMjkMoQYtmNNiQ
	mp9vj16drfjRLwHFovuI8aGsiOB2+2LoANNuZcJAPtRAVl7D0GyYCeEM3JYkk5mpzaKtbz
	9ECCNWkktRSkH1JceChaCTHBZfHp8+Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798189518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
	b=KDuYVHxtsawXDpQKf5YGDSY2Ce98qrKlTPAGH9El+hyu9KrI6ArRkEuR4yY5elGD/ff1xB
	3aFlnG/rzjKdKGnt4LXVLA6Tv9rFmI95mUsTecpKt+qUEyZk3z4Ao1qgLocDrElsXNWmp3
	hamuS+9kQ/1IRjbe33LOmuyC+oQJ9dg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Zuhb0rCN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of congnt264@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=congnt264@gmail.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f775b08c86so20683665ad.0
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 01:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189517; x=1798794317; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
        b=Zuhb0rCNOCrC1L8vs8ac4B4Y7oOQmKu5iR5zo+jRP6WoVGuciSLX06wOQBw6rzkoZ/
         hFPdwvV8mXvp53AaaKftxl06ag0wAZyWrxl0a1tfKGRK6wZ0VyQPwjTSj3ykgwRHLjLL
         VZbqZWS62LPylHsohuRY5O+KJJvQdJ2jBHMg35HlL3xwmmgQzyYxz8L0BXNwo+2q1fPI
         3APGS8hwv0N3DSoW7c+e0FSiuPDLYMko98EPB4iUAY6Gii5h6nalAyspfw/O5XPXzz7Y
         gUNAjWbMkHIWeAanohJAe7ZUVxxgWzBvjrb9efOpQrq3XPcvx0ZPhVC+jtTwsCtx11Qj
         fyfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189517; x=1798794317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2IFGIHzCu9l+Yc/KuFVPtgu9oiPhGcGjuqZgvI8X00=;
        b=zmsPTJmK/+ymVu/Vij1ru8HAOlKPGCkY6z7/vMHle34oa39hJiQmtiTejOBeKSkeBX
         fnV0uwEabuW7BBakFgaax0wiU9Eoubnrua5sgfhSUCmJwVSNXa47/fe0iM64zMDlZDb1
         kQpkhmMhsZOhUa0LMNWuE+ZmIMwsjNtudEVSPx9x7DhOhRB+pbOt0yEKSO53Dg0sTs0a
         1LwjSlimwyw4xQSTDkAtWAY6Zj5jSpAKKSgJWAJJIbXMclBtLgTtA71smJys6evbyDUt
         tMA6M9OmJt05N3K3VuXE94jFavG5bZ3xC+pnY0iNILWOYRfzjnepCh+hZPBSebILajH6
         yJ7g==
X-Forwarded-Encrypted: i=1; AL+hErGmWF2UghqobAzSGY2I6WuGGzdCouqu/Nv4NugbSeoGU1wHrXziRaHjkEqbcoEHRH1h4GqNZ4q4Iw==@kvack.org
X-Gm-Message-State: AB4q+uFYMjUt8sSwWZbVxayPui6Co48N3phB7ZoGEjhdrrYXPxM6mKxZ
	L1GzgUk7lzdfKvUStRH5REaxc4v3zOIMruiOUi0O5Rjd6+6CbSy+A2vU
X-Gm-Gg: AZFdTZc0J3yjdnXr9aXpkKqU80oX42I7qB4d9ZwM/MyavEWRyfNGwdAWphVfOXsIUqx
	bad+qdvY52D9qHT1LDTSHAByblxp3yVLWubTE5Xi8TZ5PHlEdXQyNuJ4My3BPmnnkgbnSX0rA4u
	1l+WVQ14BaJ6bJeNa/g41oGlrMOp/yfMA0w52L4KvVIJpguYpwaZdotNWG80GQ3pI/697w2g4CC
	LXroosmT3yRCBSrL4W2C8SKJJcMFn4f2epr8lnzxFYPJrjS+mcidi7iYbw9guDENKhp4jAA9tE3
	Kv4a8cN/Bull2336zuQS+UB2rNCRaDxnD3GG2IWBYbcbZRZZZmb6nEA5MAIMigiPk2dS7VCi9ah
	29RqdJtZgqQi6cEozgVlBc+TGZH3BdUgF04vDyRGti3gCoZAENbX+4tzPDEbPX76zqUx4nu2u9A
	hqjH5QFTdVJf6imlYB21345L50434FBpQ9LyOPp9g8Iy/q/4nnpWL4UoxPqEEqU54+7OP69mcmY
	SwBRYvqSUYmtREoUxeEFsDjvTGAkFLv4wx/jekb8NJc5NTcooJjYEzmt1JmG3AMNCeFDPN98te1
	M7uKsDdESV0nAbLFehuoASUPPJ7ihZBgI+XkR2fjwqxQ2EIknp6a4Nl9xrnMj0mF0YA=
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr88181545ad.37.1798189517269;
        Fri, 25 Dec 2026 01:05:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm14653106b3a.9.2026.12.25.01.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: SeongJae Park <sj@kernel.org>
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] mm/damon/sysfs: multiple contexts per kdamond, still wanted?
Date: Fri, 25 Dec 2026 16:05:11 +0700
Message-Id: <20261225090511.468301-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: BB6C0140002
X-Stat-Signature: b7hoo6tgggep9n9ee7ickdoywjogqh3e
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798189518-326855
X-HE-Meta: U2FsdGVkX197UDQYH4x8EAN/RKioVTvfpl8V+2Q4qdL5/IMHRFxRM/lIQVYjzT/9wLwH+mCeJGZtfPmgH9VK4EPaUXdDQevDVVcSgJjZp9D0pjJ/MkHf7rS/iDqjA3x1w2/68H45PRves1H4tMFPGdDud27vgl5eVJtFRtWvKIULprRFtSdXfGpq9ZqM6mPKIb8mgQg2lOb42fci7iFtQTkbstEbxCIGS6Azz5F+fmnFot9Nzx7zOmp2MszHORm3gxEXbRtUyg/ecIxNvXspo37zsJtVgWfIe9/5imtlE/U/ea/oNPZvCKl3BsId1zp022NwNqFQXQZkb9+d+pFXVRiJ9xVAj3F4kCX1QIV+Uo+E3KgXSfikX0xuEM9DoyVyXsoFNh+BnryHQxCg0d87qPyCHRVROXWUP6pra7rxMax9J5zGS835xYY103q4MD+zOhd7T8K7lYWaKYhB010GFEOcidW78JjLLHbc+s2MYhhi/FtK3YBL2+QaAqLcuhKz0D8ganCX2QKzlj4ckQWngql24+wkFkjDmWtABaqt13OSTBUV1SAXVwC0uhjYYtz5tZHNLjOKpVyHW6qryi0/ADwFUIbJ8V30PiNul9UB62HVaYfpSsgyB/7hQXxjZlUHnkcFODyn0SsdTS75pSEf3MhwpUjqZwxrs8NvAa+oAyilmCxfAxgtFA/seMBLMwzJ++vj4LL3Pm/QY6mHXpz3lUUyNYG3nY7o1CFR+rlFBE9V771MEol5n2qWiRekjK+w7yDdC8gvw1TAauG/W0iBE6+HhsyiG5Pc+C27BFHhADYu7ZDhxh5Y5iWPTxHrOPL39CmFYBxo/ZRqdh35Kniw2xZEVNDj67JASvMU/yQ7yz6UeJty3zCU75D96RWmOdSqZ3Y7YbsWkhjBiFw0NGgnCUO8qbdqutedZP8U8x0SvwyhDtOCr/zuqltmtGonXEec503uA3xgFpWEmavdQT0
 r6mgi5tq
 DsBj6a7VvQ7dcnHBLkXBtiu/RnWZYlZTyNXAOSoeRS2wnhpu1J3o3dRDgkxSb/lcDOk8/uR12hmG3aF8nWIKki0RvpzMAgY/gDB4wh6OcpOchsO5+TvL6JZLdWVliKTybkDQCk9guYuGjRKY00McJqlURNHqRZUnrSzQBlaH993NYW79yyR+su1VQnMVR1lpSSSrMW3FDEXnezVUHu4Psa4/mqZAW4ZVjmBJ+TO2kpIY+V9MeIEWelMPZhdEApwLpX9QJjgC+EP7sCmp/bK3BPU85jqCHqVnimliBsOSt+lAVYM7FxmWzAdEOqDzug0VvMDW+FmdRTE/0sxj55JxgQEhU03R1mo45JSvmcO0dK6F8NmAJv+c0gXD/rCOC5ppKvitxPB6ZGNI2LCeR0zLeOmsIQye0RDruUTWC7c/NEgCiRhPdF/dDN6HSInzoN2lvGVxV5+f2ARDfpcKJa3Ui4TyoNs8DZGht+/DShBeTZRb7PSsoYxQErgg+3MIUXV9ZcKbXcuB28DL7lUg9tXIBzxCee8zECH94l/6gcxdwR0bMfjxhRel0oyWduPhRlbcd4QGJqLSFxxI+khw4Mt/Mi1eCyBNfM+hitvHftLt3UlSCXigxi2t3T/LNWR+saPZepR/dXiADuBUq9TQyJNQ5zv9joJ49tLiBDREOHe8yJNCJiFOqugRUxzB6cee5Fvau7ANN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SeongJae,

mm/damon/sysfs.c still has "TODO: support multiple contexts per kdamond"
and usage.rst says only one context per kdamond is supported.

As far as I can see in the code, every damon_ctx now has its own kdamond
thread (ctx->kdamond), and damon_start() starts one thread per ctx.
Multiple kdamond directories already allow parallel monitoring with
different parameters, so I am not sure what N contexts under one kdamond
would add over N kdamonds.

Is this TODO still something you want? If so, I can first refactor
sysfs.c to be index-based instead of hardcoding contexts_arr[0] (no ABI
change), and then lift the nr_contexts limit in a follow-up series with
selftests.

Thanks,
Cong

