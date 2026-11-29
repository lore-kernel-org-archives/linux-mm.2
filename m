Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBB95606A330
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luID7RzJ
Received: by kanga.kvack.org (Postfix)
	id D356F6B05B9; Sun, 29 Nov 2026 14:00:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBFBC6B05BB; Sun, 29 Nov 2026 14:00:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD4FF6B05BC; Sun, 29 Nov 2026 14:00:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8D13B6B05B9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:00:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 811C6A08D8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:00:29 +0000 (UTC)
X-FDA: 85489072578.06.DCA364A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id DEC2B40004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:00:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=luID7RzJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978828;
	b=TZWtQjgOrA2IFGzYJHVFNr7sAZ6Jzr67vTM1XPJLNo1NVZxia8xlHDUjrUAF1pRVyoaV31
	rQDHv6ipq5OpwVkOJ8PXnqkadSCWHrprYsLLUb7kP9GvKPZ7mcm88WC2yxH0bbut5qA2wk
	f4pqQyheyU++OL7Mupt06mIvCbWP8eQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NWn8NnJqvwskY4gvr7lZHtwEIvyP/q9b40SRndGZnZ8=;
	b=occHUxuwuMfHW9ECvzj/tHs4HBAjm0wcqllfdgEG9dOSWu2llFQ75DIYOGO7UdbrHE2D8f
	ve7DPMQjI5M+xgokw2w5Rhdzxm7YWL0KKMRVkSIz/+9HIheMS0eTMdsYZlFPNjtmZ3YaMm
	GvtdnazvXE0K2abaRvfk4QUa8ouheqc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=luID7RzJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6875261879;
	Sun, 29 Nov 2026 19:00:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057881F00919;
	Sun, 29 Nov 2026 19:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978827;
	bh=NWn8NnJqvwskY4gvr7lZHtwEIvyP/q9b40SRndGZnZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=luID7RzJ54oxxKBh7YspgGpfHWeIBgIs9JjOvdKbFCt9Fab9LaGhp/rNQ+VYzIq7d
	 19wq3Oa0R+1jFrawu+yFE11SF3dKgrxQvTWdDK/Pgqx8VfXnzMOCVO+edIHzyQp3Pq
	 +Q3aZAlhW6JwgM7N17yfJz2drbyJx1RINyylKf7TqFWWBkXi8JuLuzlk0UQAKbQjfY
	 1F9Y/eOamKi6/a5iyQqKqnN5FWlQwgndlU2gT7R2IKa/vL2/E5HBIo0KNsGZfxsqq1
	 VHB4oAZAk1Tr5T47PCBo8XIEJ58J1tDEwhR4IR0WSwQLKyeIBc/5DSv0BpAj4zxGqT
	 LcbU50+OBEMIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Vlastimil Babka <vbabka@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] mm: list_lru: fix UAF for memory cgroup
Date: Sun, 29 Nov 2026 13:59:45 -0500
Message-ID: <2026-11-28-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-listlru-66b-v1-1-38119b440740@certik.com>
References: <20261128-listlru-66b-v1-1-38119b440740@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: z68yzcuetfk6bq6honxnynx5au7ukzbu
X-Rspamd-Queue-Id: DEC2B40004
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795978827-324128
X-HE-Meta: U2FsdGVkX1+x3BpvPqzXJhnUFi8nLUyPXSfPD0mk0B0XJoLvZ+w+ezsxfVE6M7qgmhxm8hfNVRgATEDdsyzDorktjVJxT9XE6AR0vxUD1MTPi7lm5UCzxYhJzWG8hC5Pgqod8qkUZ39gf70DiuKXpizhyDE2N3smXQT5lOaF1IXdOdNKZ7bXoD0Q/nLU7ie4vRq3UnYV39EaPxT8sEbTMEEyEZpfDethMOdPZCoxqcNOkBkkBeE4rxjox2lh9NDrLb9Lx/MqSXDUUVA7vs8aZZt3XBehxeDTFDAFNN3kOeN0gKzfnL1ioWHj0vxaHuiWlBGTaSWCIaBJZGBgPYv1zBOpN4ugENVF4zBoBgVcaL7Gc7CV3X+JYtHPJuxVK5o6u3vL7WFllo5aI4qGTee5GJKZMVflGZyZVGW7/dYQZD4z70+d3volUPRE2GFCtDJWCeZMAUdm56bx7ZaeYBqW41bjCev0rcXYsC/jtL29x4rXClqx3f+uWJEExXs5n6s9Qd4GIPC4ZJLgkUmU8m9mhp5Xf3o0SLxUErYWZzpV6EgyYcz9DajWT+VrrrTHMlroLtd1sHGMb8+fnA0t/L1LVXHa2cMyI3GBHpxgDwTyyBBoQbK5Rnzq88TgZZ6xLf4VobgZDrsJ9j2cSfGJco2f8gTtT17EyQObFUO7GzT8Q5Ya71uP0TDb63xRZUYRvQcCnvl15sp7JRlRDULZU+lghSFBzsGIe0+ugiyHoMOVDQeTk4gDHqlii/BfyKoyqKADGbY/9WBa+5RgmRBIb/k70CLLk4CazkAvRNT6HYSPcaCeIEMqjW1l2vpikmYoWbrpZOJRrBEEuOf2u4Aszjr0+PfBVkYU/dyIhwqLpXPESjEIVfqAJaAgjel1NcSsJjBgr56GOdW4zLHFm9vDqpBIzaN5cmJ6OqZooC1qEYLKut/WBeI/OMyuFN37H8xtHft7lMBEZ/BNs3XRf9R+Riv
 gqgV3K3z
 13FXvPEmE3KJezD45ICHtIuvm3NAwpzJAHJ99nCrdaAaFyaLjhMdu3EscUFJQAFO9L6s6PaoKIYPLZV6LIDKsSEl8iGnY1OQX3yolzRWcLpRNAx++CesGZPker2OpI4fMw5PgrIJiBir0FfwMcb90jMGUAsG9MOHZHgnDqnhcTXxNjXBUaxuGIEF82yluRwHxBUr0xzNCLS6wzjg7qHLBR9wLxYnUKrRaCkH01mCF79ixYlM37Fj6A35a/FSWhlisopXUf+VyBtS0lXHz/5OgSHMP3KOKwjA1+fdiGUdbe12FcB4o1rkeiOuNd1ipvc41GF2O6Ma9DD+izlk943d9ZX51QR/fCC/RfgHyYtA3/YGh7eeKIT2OVKSJYPEVuo1Vi+8UOyu0EM7H3vGl4gZcHdDK4AfCyQTZyS2q/0aFqbYAizhwVW7LPAuvUJklZKUZydWIU11ZO5udy6x2kRGzvsjSv39TFAw+zfoJ/I73hC9xp5sHcYY8LgQjhzo8OviorLOo0gkil0k9GM3JAoO4rBTyJdbnEqXHhaxKtdR8HVmiXkwUgSpxF58Xrm9OZgAkrQverTO53ooQYSzW8BJ5ImxMltAy9tZoc8J1sbAUOsdjInE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> 6.6.y picked up the code this fixes later than the other branches:
> 0a97c01cd20b came to 6.6.y as 32d7120a499d in 6.6.160, but this
> follow-up didn't come with it, so 6.6 has the unprotected
> mem_cgroup_from_slab_obj() calls in list_lru_add_obj() and
> list_lru_del_obj(). It applies cleanly.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

