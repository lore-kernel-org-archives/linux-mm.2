Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81749606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1lOe/ur
Received: by kanga.kvack.org (Postfix)
	id 73F006B063F; Wed,  9 Dec 2026 21:44:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7164F6B0641; Wed,  9 Dec 2026 21:44:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 605636B0642; Wed,  9 Dec 2026 21:44:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E46CB6B063F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:44:05 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7081FA064B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:44:05 +0000 (UTC)
X-FDA: 85526528850.08.7677BBC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id CA706140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:44:03 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L1lOe/ur";
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870644;
	b=cYijsYj+QGHk06ePJ6MkXPZhqsYigKM21kjQZl1496zNBkZ7OiD5GCNK3igbe6vfF3woRS
	+JQdIvImCkrKXFfBLql3WrSUr9phEb4yAWH7eup8iXC+ILeGADZkBdBUbYp41VzZj1u7tf
	WktbnFvkSXGjjFHUQlCSftruYSKsu7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wDJZnL8ecYm5JD6SCs1Mmi+NucZcN7qhZQPtUNpRHN4=;
	b=4ckk29Xq8ju00PzpRAmm5y0FW9E7xptZIKaGSvGih0CmgFJrwzqQfz/S7QwkRrqdHFXBT/
	CDwoGokErtFDZsW2mLmvs/507exq+k2uibguwBVD/FgZkeiFktdIjFXOtOaHN+RaSWNjpg
	esmlLudMOXUKf8dMKrn+m3jQS86dL9A=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L1lOe/ur";
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C5EB40014;
	Thu, 10 Dec 2026 02:44:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9121F0092B;
	Thu, 10 Dec 2026 02:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870642;
	bh=wDJZnL8ecYm5JD6SCs1Mmi+NucZcN7qhZQPtUNpRHN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L1lOe/urCYBkvcPNtdBDFgnKeC21SarcbHS6dtq9g3VtPBaJ6bPr2AgCWqBQfIPx+
	 dM/4Vvj0MawJEAqgKUc/MYZ95nboah6WJLltRbbpNncpYGXNoEKKMI08hzSkv0OLIe
	 dxk90qs+eSI8RIENvVdLZLdcdre4/CqeC/OwgAqmsZCTQg6LghQUAh5nOmzJtE/LGX
	 ISnfvrUwKENhHUfynl79JBMyt3290TGqtmHnyl5U3qt10qxCIhUvq8LYgY3Zp7vHbc
	 DHTByhsNQWdPeYDLv9F8ejZwN8AZXIE39IL6LwMFTP+LJnNtyIDmGZZPVXtunoD0G7
	 qCa4NBxrkF2Mw==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Arijit Desai <arijit.desai@crusoe.ai>,
	damon@lists.linux.dev,
	hannes@cmpxchg.org,
	Kairui Song <kasong@tencent.com>,
	linux-mm@kvack.org,
	ryncsn@gmail.com,
	yuzhao@google.com
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
Date: Wed,  9 Dec 2026 18:43:55 -0800
Message-ID: <20261210024355.94712-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179683307705.459353.15076767731974111661.b4-reply@b4>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CA706140006
X-Stat-Signature: zythw6epik9rphixud1yzw93iiqdua9o
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796870643-422862
X-HE-Meta: U2FsdGVkX19ys1sLHC8yg8LM8YYrL9KfekUudGdcs4ZE70rcwYmQlkPd1Vnxp1ndUDd8oegKEdHOz2Y/35DsqBG+uobXjWeZBJzmuIoK8NuQpu7cka82hrB/r0n3zOe2iP69LGbGoB8rrTlkjeIKwdicWYyfU35KqXBgPYupPcaKhD9YMTPn2YzdSExt6NAxWMjLaWdmu3YC8LjQAMA5b2fZdA+c1zf59GybzcHUM9gcvUlEzJJp8nGJwCfbRSYn+luU5ZThiVEm7jvtiZCG3XsJJj+dgmmp5xpwk7NegBEciktEdVGTAFMVR+0JSFelouH4vqVtVhVle4uyKSFvjvOG9/cT0ZdqaxIpg3DuHDFLCf1OZuKOjVvPFrXXcGGy6dvK6aAuuGFM1Hl1JpArzYI2IBiy2Hgnw/ytCAx+snksoZ0eHu3LtEavSepFKJm8QEzoQVUszvbm2+JMtOT0xRph3eXKrNiK4k2r67m0GnAO9iECS64qwUgh0+n1ttQ5QJzGLwI8AbrEoUwCb+JeECuriEfDNZBMP1CiLXzCR9d8KhGgseAzBEHL+7gD/RdtUC5kdtsAsBvUlG8Bf+xjuAFL5nGt47HJ6rbPf+4cnAnjZqiczPd79hNuJFTUVF7VhgjfHdULf5JXw7uI2VJP2mrTS0tP/xk21OeBQ77YIy5FyDaazONdeI/gsbymAyAfvprhvW7MJaLlgjFUGK259GDOfK9f+AK+hO/00M3p9Kb5fPrwfoJh4M2DUisY3+1YhKNZ4OD4vbHRXvk8n18BbvM8c+bOaAAsVUxDVk/rmtWF6eYP4oN6PWDFoT+h5TCMsJAIRL8lx71fjd5T0z1cyXsoDB30WPv0b7XqjrVRuXM+WSdhf9yvwq/L91u1obJ5ecPeGO/NNctzVs9JOR0FQb6onJpVMX2c5aloa+vlS1ooUJy1VCvo5iSQjdTYXPQgDZele/p9O98DgbCZRwP
 jixwBw/O
 eEGaCHWUh2q2vrHPT6Tef2stoIwgSkCP9cyEKHio/xhiTQRRkv/o3H/LnhmNqtKtXGk3bp2zXkpo+kUWXEP5RRaprc6EoqbOpwG9v5t6viBn9NQy7qPlBA5lOnWbMINt9NeIwEeauwVqWdg1/9tYzzIPQyCDXmGC818O9GZ8oKahgryGtvUWI9egFuzOhezV8pG9rdML0zoZ/FfdRZuLRqnEIQ1WMqjOiUQpehkYjsMxTpKh14hA/jNn+4Y3y9rQN/pwpAFPeAcIoDyMBW7Bl5atnj2GRD1SUgYnRlmenP26EGKSICujyAcUv2Wn6f1gAng8FU1k+d2Yov4I00uXkSLhM+JgeQ2ioymHtEI5VqW8qGkQyiX/jI80yzmJy4uF3xwPqvllzuHrEBm2JEQMvyevMxqPbW6v+HQdt/HW2aBn6Y0xpQQrozHITjxslS/zBWuSkwYOxFNGDmTw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 03:17:57 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi all,
> 
> I looked into this a bit more.
> 
> On Wed, 09 Dec 2026 22:08:28 +1100 Aveline Noir wrote:
> 
> > That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
> > refs rework; PSI still stays at 0 there.
> 
> This also happens without DAMON. On mainline and on mm-unstable with
> FG v9, repeated MADV_PAGEOUT and process_madvise() on MGLRU leave PSI
> at 0 on readback. memory.reclaim doesn't have this problem.
> 
> > I've tried a few approaches, but this seems trickier than it looks...
> 
> Without a scan between two pageouts, a page read back once and a page
> used heavily after readback look the same to the kernel. So I see two
> options:
> 
> 1) Count the next swap-in after one recent refault, like the classic
>    LRU does. This also counts some read-once pages.
> 2) Add a separate access check between the two pageouts.

Because I'm still not familiar to MGLRU, I'd like to first hear what MGLRU
developers think.  I would prefer to have a way that we don't need to change
DAMON code ;) but definitely open and willing to hear any suggestion from MGLRU
folks.


Thanks,
SJ

[...]

