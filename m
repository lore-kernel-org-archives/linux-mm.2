Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63582606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 12:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYFtEBe+
Received: by kanga.kvack.org (Postfix)
	id 8F1CE6B05BE; Wed, 30 Dec 2026 07:19:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A1F36B05BF; Wed, 30 Dec 2026 07:19:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 790B96B05C0; Wed, 30 Dec 2026 07:19:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 16E066B05BE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:19:10 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8C58180B8F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:19:09 +0000 (UTC)
X-FDA: 85600554018.16.10F8BBE
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	by imf22.hostedemail.com (Postfix) with ESMTP id B4A70C0008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:19:07 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MYFtEBe+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798633147;
	b=TdJwDlvATQ34MQTQjGkcB8zGE3CG3BZ2gNzGUWiNRspldHbmuunDM3+0WhJ0SyL2Iomsjh
	fO4Xnkivvb0LNY94ibmBnwQncSwQRHz9ElbGyTvcPTMdl6AcsoDBKqfEF2I5KaiAf19OZ1
	KFY6GEfjaFqkaouaBBQkLcPte1PGNV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798633147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pxVfOviDuuJwkBi6Vb9VMTnhOc3/KSszsFd3CpHhHew=;
	b=pJl9xhKLHkxvrzFEStu5inFBa1qadFpoUfFp64f2o92DRlgIEzRDUkwDJbA9Q/TnZewbhW
	+B8Y/WTJyLS359WonuaPTki13CuGr5B0pP09T5UncCW3yCEebEk0jc50oZp0c/hfUoF3m/
	bhOKhxmFhCzIDSOPqIg9BtSBZkJoNb8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MYFtEBe+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so1384927a91.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633127; x=1799237927; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxVfOviDuuJwkBi6Vb9VMTnhOc3/KSszsFd3CpHhHew=;
        b=MYFtEBe+H3ip4/h6zSQiEl9q1xHHZl0Nhl5bCOvWuL56tQbV7/fc4zTpHM4jxWph8E
         RONygwWOJthUnyJvRx8nkaWsuHHX3geho4Ag2HOYyKDffEp7Y3QOcAsIKFuVTCkxNq68
         1dF9KX4ql2CePDS6bJiZYmXBWLbWqRLHbYl0FrONxh0OI1D4VXnBEvat52TU/uDdYbI6
         mR5tm9UOSD0oWtaYUAdT8XGY8P48goxW+eBH3NPYNphW+7f3BoE2ZzS/l9+/dpykqiHs
         eUr47pQ6q+hDOgbUl77ApW6qZ8623EoIPlnbl/4CAhqmAYA43G9I4h6aoKuiM6D3Fy2A
         sFAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633127; x=1799237927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pxVfOviDuuJwkBi6Vb9VMTnhOc3/KSszsFd3CpHhHew=;
        b=ZDnyAnPAF/3HZhU/tORPrpuLr9prv2hk0Xpna5tYcdVbS5ooNqXv8zfMo3lZvQoGel
         8Ny0o9vDooHX9rVjl5gupY5lDj+fmoUIz/1QxRbT3iJ78/OKYI9C8iX1qCvPlVo2N51U
         ZZKYE1WgDannj/CHe6o4j7xz4w+xP45BtVAkVxRx8RQ2yz3OqMuhAs/oSwFV600MiUek
         ZEMhpRlnMCej2BZQ9uZC+2teuVAQy2x3mBkJg+fU0pX7pAnhYb5x+VCWcvdZYbRfCqdQ
         RWa/kSppLe09VoW8RrNyRadpNNne2pqeLq9gUR7McKQjlS7PPkLSypArEEYLqYhZLf8w
         QL0A==
X-Forwarded-Encrypted: i=1; AL+hErHvZEo17VogDyk6+hEVizNuH9j5Nv5lwafmJfByYgJtjd7LWsTcs0KA0njgkrkYfRc/wLBMjxxHXw==@kvack.org
X-Gm-Message-State: AB4q+uG9Nxj6+lYgVO2GxkpBeYb1EhBfiGepnRyS8PVgu7CTWFIZsaeM
	eE8jY5XhIk8xe2Kvrwd/1FULrtEi9gAfzyfo5ovFF0hVyi0YvsLd0YSv
X-Gm-Gg: AZFdTZd5tANpng8yNTXWwklov4FkmYDJYtSuzNobazCksi0I1B24B4YzaHFPz3Rg72Z
	8r5Wy43RrOb2AotuvmhxeHGgmzVhDbXHZ1cyHAGsOVET22D/fqKB6ES4uVDN6xMtDWFux02ntxU
	KA2a/ArdYnFdn8zc21dkJJqe2aYSX2XMtLHhu+byLd0ABqVJK6kaOD1s3jTkhLyyznk6hfaF16t
	pXjPJ+Ou+kgqUD0Bu2bu+uRLraa4mcvf5ueZt2ufdzjNUZxnnQzIOYCJAKM5mCy89q10XT7+BSK
	shXNIhZ/m7LfKkVwbXNgiNrSbZywM4/yXmnRIqrwjTliwajocbbaLvwRVKrb8AFRYnGV0TPicYF
	qJ6d0mkm15rjKQlgHX5nlTdy7ci8gZcSoTYFerzn4uMJv55Vv1to0l3Bd9nok7G6Eaca+ooFwPM
	5kUgyht65LEjG63k0jjlsfGUINd7/ghCbws1vpnNVlrwja98NuGRC/mlr1QywqCYz28stqAWnke
	Y5kZZgsxedVMQeNCgCeti4oCsE8TJAEDN/WSaub3caQmWzv9z+931x9MPu35WcCxTqm82M6akI+
	/Qobx/CJWMb2jw4m8yiXc1WUZAwSSW1s3P8IlOukqomfyvqbcTYRZJn+lnJqSYGCfiQPRKhgIae
	DCKZj4cn2fDyGt3UWMPvT78XpYJAcNOk1zWSX8j6cbSbWYlauga0WVSt7jULsEo1eN5BE0f2/8S
	+sB91qSY0MjWXdQajaRfGassMBsvZDSGeevsunBY1tdzaWhvz1SjO+kbkl
X-Received: by 2002:a17:90b:2f4b:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3bbbb7c652fmr22117008a91.38.1798633126540;
        Wed, 30 Dec 2026 04:18:46 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm5640040a91.16.2026.12.30.04.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:18:46 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org
Cc: liuxiang.277@bytedance.com,
	ridong.chen@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	david@kernel.org,
	ljs@kernel.org,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	lianux.mm@gmail.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Date: Wed, 30 Dec 2026 20:18:39 +0800
Message-ID: <20261230121839.856497-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
References: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: a6b9qg3tthqmsn5fq754e4byip39wook
X-Rspamd-Queue-Id: B4A70C0008
X-HE-Tag: 1798633147-197622
X-HE-Meta: U2FsdGVkX19mgntrZemw5Hxe0xhCDOS68CIhxpcReriLQ1hRqBjNVbjZj7Z6d1v0EdgLfWbZzN5pcc/HoC7eaAsDzNb3fSLccGNIb02ArauQDVl586cH7Ei0e0TiMx0bNR7e0clcnESpA/5JjMOciGQ3GNYgesIssn4pVB27RC51f/uq5dqDCvvqawtkRn6z4RpaPtQQDEVCmxVUfR4+GxISAHm3Sgd56nn7aAXuNRyJAAhtuLONqCQtXr3o3FB3TC96c4thpXXMHnEcA5fXp608KT30aBxut61JlfFbWWuhSYNdcIt7AgDyLqaHZ3Gg6AEPftL99f7yO9aXZxklhT48RTpd1Qda2Rg948dnpOHSp4CIY2/ihUsWRt4iynNxf+S7HKaNW3wHYq4MX5x75fSzJW7SvTdjtb85hcNz3gVzX2zx1QrjcfJlsoyZVqmmVaQfRynnpu7/fEjAP12N3aB3HvP7CISz30pPdWUj1ZYJSipMZJMwxzDqmiyLdxinB9vdaATdDx1HhTe9TpoKPtPVK71r0ITDmhRaiiQlD0ObX9el8sVg7Uk0G49Cq0v04/SHWGQZotFWZVnTOxlDwpXLajRrS0qVydxR4GpNCoyVTst8ttj3I5djgQX4V6Jo+T8IGY7WnpnXdr820IpOyF/ztdkU+OIyV9lle7I+N57dPKi5Zf1LNfUvXGttglTsWoQrZe5t0LibqkeTZZy9vVgahfBuvt5dPjR4dvSZU3QpgJHS1Qgn+lDash811r1CHTj2M6sFT5CxqvDPE5k94iYcVUbmHkz/+6HjCDxfF95QAA73dxrwztOxBeiGOw4duXJkVW8vK+vaKbv8GSrwX/TZU5qBHObKoyTVU37l5YEUVOTgHS6kD9vp14srqPJHvI5w3G2HzLbKMj6NEsFSST86u83uCqIQR/2y9akzEXkARyZXxvj7Kndul+chDOcbo77GPdzvnS66z84PC2L
 wEjhGziT
 dFlwXZBxalsMwg3Z1WP7Q/TTpjY7RbqKpedsiyYNb+0PilZVK+EJ5w9gcFLHYc2/7XpH4MxUra4IlQ1V7uVOUAYP5Zo74gIUFtZZKWkTTO2R7Uy+qaaoDkbcZ8A2eBkP3XPGuOHdloRGJfVFRKrqAC1efBCvmBbUYBPMuGWTm8fYf3Yb4CgRDa/kGHiptgV1jlq0ayjrCCroBSzpTNEay1xaaoSdWgqtXhCe5kCAJz2dsPEhdRWKYICWZ1EaKduFK8QybPRo4eiYUoTNzE4X9vfId7EFhHa8+Z9RBRon2HPB1EKeItJMQHCnlUy1fSRBWzSHU/10qhmBNYzYDiCet+LXcRTO6U5DwCAuwC7pl3V/vi+I5y9nRO+ocxWoK6NedntCCty7Tu44XcxIi3edvdBEezY/lWU0iYQ/gKzGOwaXQMGnOVUcDB5T50XmoOzzDztsrzXbI3AmXo47JIgmrK2Anu3lxTso5ReRstVsGd3NcVqLd89+qQBliek+TXiE2taMm3WE/mZgmazW7grV9Lh8bSLWPDqs06c4Y7oa0wzo3sm0ODFlTF37LmpePFaxIDg8jtST3MiwLKbI2BPG3kZx+gu76E+awzOJzOs7evP8/OAWuc0gKt/NIa6Wu+9p4p1FkkWr98sOUjBxI5sx0mcKiN0fKYEv2K8D6GG4ydtH/mopEDD9D5J1z/Uo91rDBoJsuuWdb2wN/ledU0RNlGBR0507a/pP5j9eUwzxi6ETlAFuGBPDIQkbQIleYrj2YK6RKp4bziBP95qD1GKzoMBI5K+BqmVAcWrxzXf6OaO5F+Qc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Sorry for the duplicate. The first copy went out as HTML, which linux-kernel
rejected, and it squashed the tables.

On Wed, 30 Dec 2026, Andrew Morton wrote:
> It's ambitious but I'm thinking that what we could do here is to not
> put readahead pages onto the LRU at all - don't add them until the
> read-IO completion interrupt.

I had a crack at this. Adding them late works, but putting them at the tail
makes things worse, so I don't think it's worth a patch for speed.

Disk reads compared to mainline with Xiang's patch, in emulated guests (QEMU
without KVM), with a small memcg, 8 shuffled blocks each (95% confidence
intervals):

                               late, head         late, tail unless
                                                  someone waits
  16 sequential readers        1.00 (1.00-1.01)   3.00 (2.93-3.08)
  1 MB files, all of it        1.00 (0.98-1.02)   1.17 (1.14-1.21)
  1 MB files, first 16 kB      1.00 (1.00-1.00)   0.67 (0.67-0.67)

That's the classic LRU, and MGLRU looks much the same.

Your rationale holds when the speculation is wrong, but I only see the gain
when the rest just about fits. With 4 MB more memory there's no difference.
With the 16 readers, nobody was waiting for 99% of the pages when their read
ended. At the tail they get reclaimed before the reader gets there, and that
happened at every memcg size I tried (48 to 160 MB).

I also tried the tail only for the part of a file's first readahead window that
nobody asked for. That fixes the sequential readers and keeps the gain for the
first 16 kB (0.66), but reading whole 64 kB files took 2 to 6% more disk reads.

Others have run into the same problem. Lei Liu's RFC with a separate readahead
LRU [1] about doubled the file refaults. Ehab Ababneh reported that moving mmap
readahead to an older MGLRU generation (6cbdd9726fb5) cost a Cassandra benchmark
about 20% of its throughput [2].

The filesystems turned out not to be a problem. They all end a read with
folio_end_read() or folio_unlock(), so I mark the folio when it's added, and the
first unlock puts it on the LRU. It's about 110 lines, all in mm/.

What late adding does change is running out of memory. Reclaim can't see the
folios any more, so I had to make the allocator wait for reads before it calls
the OOM killer. With 56 MB of a 64 MB memcg being read from a disk that takes 2
seconds, OOM kills were:

                                classic LRU   MGLRU
  mainline with Xiang's patch   16 of 20       1 of 20
  late, without waiting         20 of 20      20 of 20
  late, with waiting             0 of 20       0 of 20

That MGLRU figure depends on timing. In an earlier run it was 5 of 6.

That's a contrived test, though. Have you seen this happen for real? If so, I
can clean it up and test it on KVM. Otherwise I'd leave it at Xiang's patch.
That one is needed either way. Without it, late adding does fix my slow disk
reproducer (0 of 16 guests ran out of memory, instead of 16 of 16), but it
doesn't cover khugepaged, because that isn't a read.

The test patch, the loads and the raw results are in [3].

Matthias

[1] https://lore.kernel.org/linux-mm/20250916072226.220426-1-liulei.rjpt@vivo.com/
[2] https://ratatoskr.run/linux-mm/2026/09/17493463/t
[3] https://github.com/matthiasgoergens/readahead-lru-experiments/tree/v1

