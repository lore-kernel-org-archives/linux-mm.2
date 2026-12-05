Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6368606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHf2rL42
Received: by kanga.kvack.org (Postfix)
	id 1328F6B00EF; Sat,  5 Dec 2026 07:49:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E4186B05B1; Sat,  5 Dec 2026 07:49:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F13E96B05B2; Sat,  5 Dec 2026 07:49:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D326C6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:49:00 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 79EF0C02FA
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:49:00 +0000 (UTC)
X-FDA: 85509909240.10.49943C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id D450F180006
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:48:58 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IHf2rL42;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796474939;
	b=xtgFYnxVG6A+mpodtkGlnxXRRxeYX+rMqOuzwRgV1m9rr1klCJqlJaBHFK7E1AN6q7qtL3
	dORTfcvhzGimMqxlHnUYS092qUpgGOenrZadDEIxpRydgP9w73NPeMiFzf3LLgF352qUUf
	fI+CN9ICrUAMYdWLHf58YJKo29OmQ7s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796474939;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VBkRKyeO0BkGzgSzFsJ8z3gR3xz3j8FgO3KDajSCDQ4=;
	b=aLT672HYUXMMhxYUm9pU0UgTU6ZuY2kl+eOwDieMRgDXRRqR/qTr+BWs3XbfaSHDDSeORs
	tGPHa9ofArM0FlOC6/CwBN0bqf3meNM6vIDgZFSPGhFR/6DYluY6RjxTZczVIdn5zXTwyz
	D26UGGsfcWkFO9q0+/AADO4AkFREaRg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IHf2rL42;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC4F140264;
	Sat,  5 Dec 2026 12:48:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB221F00A11;
	Sat,  5 Dec 2026 12:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474937;
	bh=VBkRKyeO0BkGzgSzFsJ8z3gR3xz3j8FgO3KDajSCDQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHf2rL425OALDuTUMKoLbF2RICLmsKaKkSCUWjx+ICNVLWuTKEg8i5VtYnaYWeRTh
	 4bo9ypNqY62wgiyp41SRLbhQozPj2oyCsXhAemvv/klUh4sLzx0kkrGBBJvyhZ67wo
	 SiGttfsGY5367ep6/a/40pFtri/tVErd2nK8jMyVQ29CwMLHpXR6mLb4mtjPEbEMCW
	 m9/cR1Gtu+SnPMlsIGD9uMoAQHQMgo/y3mQWZUK30xBS4KIn4wcphsIsCPHVekBqQP
	 QyjkdShxvJ8nDtai7Q3UDfJ0ImrGQKc/KdTVJmSYY4rMduZ6hwPmpEQ0rErlPfMpQ7
	 J1ChZNvGXPz6g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	lance.yang@linux.dev,
	ziy@nvidia.com,
	david@kernel.org,
	usama.arif@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	Artem Dinaburg <artem@trailofbits.com>
Subject: Re: [6.18.y] Please pick the THP migration deferred-split fix
Date: Sat,  5 Dec 2026 07:48:48 -0500
Message-ID: <2026-12-04-2-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204211807.9645-1-artem@trailofbits.com>
References: <20261204211807.9645-1-artem@trailofbits.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D450F180006
X-Stat-Signature: e9s616tqmzjydene3pttgc9rmtw3drix
X-Rspam-User:
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796474938-330576
X-HE-Meta: U2FsdGVkX18KBms4qcaL8fsZSkyKaZdPJe8H8pqhB4xgOnsSWqaZi1PMgKZdZJ1Hi/0e7Dup3nJ8/+zzGI/IXtL8mxsbnxEvw48mKfzfJv9Symtxkxd9s6pI8BqBR4wa0/a53/AtaRVca5ZF2/Oa8+dLoafb76DQXPv2/UcczdQU8sXSkc0EWL7QqvlOVQ6H15QsBs9Pz8ZfXrFEzQRK8CSMpCRKDOwlltjJxYMNYY6CTguOqh+iaeFlGXqMJnE5Fz0gtmty6IbL/luPF8Nj8CuQbxVMhvmpodWre5sh7vfJYbXVUilfs1WeQ4Cgk7p8QUy8wdRm+QcRmqREmw95yHO6S0L7v7pt/H37aO8iQCxKKgJw9F9jpzheCBG1/3WNagousfEsbmkN3xfAfieQNNy6c37lpioGbUSdekorIQ0NlkOV/4614qD54HXRQxmfHTxH28i0Vy3A68kxhbbdByVTbZ/fik5jDdxC0Kzafkf5keAwUG83utIyPEk6lA4Epyl3Jzgp26ltGj7qgMFouFEBukbA/yNqvv/I+tcDId11ykkaPJz3nAAfmbA2mlwkQ9XoyoWtW/9vaSEsy2DZPiD81bdMg7V3Ypn2axfZEtLrWnl0C2ArsNOp7AR3ZefPB24R0gHdEfAxqEm1tD6PI5HzYKexdwiQ/x+325CsibkSkjaYc8BMT31+SHDU/N9A8lm8kIkmiBZXlicS6Lo0FIsFWq9ZS1mmSihKVqQ7AVxGssK/6Aq5ff7EuT3NE8QYTzovZwQ8eRcTe2/mgGkqOCehAQXY51uwR3FQz0oQo7nu61N9Xfn57xrU1UMmE7mt/eQ/K/WemULTiJ/XkISSyDhcp4b4JKogkGw7EYc+XUBqsiQaC8bkMZp7xXI3YWM7mckUEVas2ar0YGpUpVTNbVAUPuzAExfUUkhXj2KKvfi/anmwpzIHJUHlo2FeS77us6Ql21PMR2uSau3RsCB
 55Y3bTA5
 y6zUJCQtj04bvpu13D/H7Gs3sFuC5enZuRmxBZOkt50QpmHMmJz/o9he1HMfHQgAhTDv6Y0qZ/H7FMVQx86/gEd6zbyr6LRz3TSVRYia0PVxb+kGeLiYMAvy8cOpQV7dfYFBzfkcQV2FcLX4W0DaWisJFNs9Dq/XshdDrEb/K1RZ0639pYw2YgCwGFrflIFfQ3NDOZRwSIkVUTQ2xqqAfOPci2WzO1Zp7X06rbXLZONzvf1DdTCBoma1cJgdBed6KepNpm288GmMM0DVgVgw/us/2X6mA+2RuEHhi5hj/tJp2HjyhzzNTZQqaKLwV7JN/9vRKzZb1qo+Bwt4JsDy+dVYm7XUe1lWqaYTzsBnZpmuUPNlRDX2LVMKfYiDb+EetqZgdp9jpZvlxf3e02XH7g8xvP9G1tnTHMmRitHZWCfzTGXMaf79l4SBCzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Please pick the following commit for 6.18.y to fix CVE-2026-46017.
>
> commit 3bac01168982ec3e3bf87efdc1807c7933590a85 ("mm: fix deferred split
> queue races during migration")

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

